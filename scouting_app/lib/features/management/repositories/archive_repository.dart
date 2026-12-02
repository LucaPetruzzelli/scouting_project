// lib/features/management/repositories/archive_repository.dart
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/anno_associativo.dart';

final archiveRepositoryProvider = Provider<ArchiveRepository>((ref) {
  return ArchiveRepository(Supabase.instance.client);
});

class ArchiveRepository {
  final SupabaseClient _supabase;

  ArchiveRepository(this._supabase);

  /// Recupera tutti gli anni associativi che hanno dati (soci, eventi, quote, ecc.)
  /// Un anno associativo ha dati se ci sono profili creati in quell'anno, eventi, pagamenti, ecc.
  Future<List<AnnoAssociativo>> getAnniAssociativiConDati() async {
    try {
      final currentYearStart = DateTime.now().currentAnnoAssociativoInizio;
      final anni = <AnnoAssociativo>[];

      // Controlliamo gli ultimi 10 anni associativi (o dall'inizio dell'app)
      // L'app è nuova quindi partiamo dall'anno corrente e andiamo indietro
      for (int i = 0; i < 10; i++) {
        final annoInizio = currentYearStart - i;
        final annoData = await _checkAnnoHasData(annoInizio);

        if (annoData.hasData || annoInizio == currentYearStart) {
          // Includiamo sempre l'anno corrente anche se non ha ancora dati
          anni.add(annoData);
        }
      }

      return anni;
    } catch (e) {
      print('Errore getAnniAssociativiConDati: $e');
      return [];
    }
  }

  /// Controlla se un anno associativo ha dati significativi
  Future<AnnoAssociativo> _checkAnnoHasData(int annoInizio) async {
    final dataInizio = DateTime(annoInizio, 9, 1);
    final dataFine = DateTime(annoInizio + 1, 8, 31, 23, 59, 59);

    // Controlliamo vari tipi di dati per determinare se l'anno ha contenuto
    int totaleSoci = 0;
    int totaleCapi = 0;
    int totaleEventi = 0;
    int totaleQuoteIncassate = 0;

    try {
      // 1. Conta profili creati durante l'anno associativo (soci e capi)
      final profilesResponse = await _supabase
          .from('profiles')
          .select('role')
          .gte('created_at', dataInizio.toIso8601String())
          .lte('created_at', dataFine.toIso8601String());

      if (profilesResponse.isNotEmpty) {
        totaleSoci = profilesResponse.length;
        totaleCapi = profilesResponse.where((p) => p['role'] == 'capo' || p['role'] == 'capo gruppo').length;
      }
    } catch (e) {
      print('Errore conteggio profili per anno $annoInizio: $e');
    }

    try {
      // 2. Conta eventi nell'anno associativo
      final eventsResponse = await _supabase
          .from('events')
          .select('id')
          .gte('start_date', dataInizio.toIso8601String().split('T').first)
          .lte('start_date', dataFine.toIso8601String().split('T').first);

      if (eventsResponse.isNotEmpty) {
        totaleEventi = eventsResponse.length;
      }
    } catch (e) {
      print('Errore conteggio eventi per anno $annoInizio: $e');
    }

    try {
      // 3. Conta pagamenti quote incassati nell'anno associativo
      // event_payments usa has_paid (bool) invece di amount, e non ha paid_at ma updated_at
      final paymentsResponse = await _supabase
          .from('event_payments')
          .select('has_paid, updated_at')
          .eq('has_paid', true)
          .gte('updated_at', dataInizio.toIso8601String())
          .lte('updated_at', dataFine.toIso8601String());

      if (paymentsResponse.isNotEmpty) {
        // Per ora contiamo solo il numero di pagamenti confermati
        // Se in futuro c'è un campo amount, si può sommare quello
        totaleQuoteIncassate = paymentsResponse.length;
      }
    } catch (e) {
      // La tabella potrebbe non esistere ancora
      print('Errore conteggio pagamenti per anno $annoInizio: $e');
    }

    final hasData = totaleSoci > 0 || totaleEventi > 0 || totaleQuoteIncassate > 0;

    return AnnoAssociativo(
      annoInizio: annoInizio,
      displayName: 'A.A. $annoInizio-${annoInizio + 1}',
      hasData: hasData,
      dataInizio: dataInizio,
      dataFine: dataFine,
      totaleSoci: totaleSoci > 0 ? totaleSoci : null,
      totaleCapi: totaleCapi > 0 ? totaleCapi : null,
      totaleEventi: totaleEventi > 0 ? totaleEventi : null,
      totaleQuoteIncassate: totaleQuoteIncassate > 0 ? totaleQuoteIncassate : null,
    );
  }

  /// Recupera i dettagli completi per un anno associativo specifico
  Future<Map<String, dynamic>> getAnnoAssociativoDetails(int annoInizio) async {
    final dataInizio = DateTime(annoInizio, 9, 1);
    final dataFine = DateTime(annoInizio + 1, 8, 31, 23, 59, 59);

    final details = <String, dynamic>{
      'annoInizio': annoInizio,
      'displayName': 'A.A. $annoInizio-${annoInizio + 1}',
      'dataInizio': dataInizio,
      'dataFine': dataFine,
    };

    try {
      // Profili per ruolo
      final profilesResponse = await _supabase
          .from('profiles')
          .select('id, nome, cognome, role, branch, created_at')
          .gte('created_at', dataInizio.toIso8601String())
          .lte('created_at', dataFine.toIso8601String())
          .order('cognome');

      details['profili'] = profilesResponse;
      details['totaleSoci'] = profilesResponse.length;
      details['totaleCapi'] = profilesResponse.where((p) => p['role'] == 'capo' || p['role'] == 'capo gruppo').length;
      details['perBranch'] = _groupByBranch(profilesResponse);
    } catch (e) {
      print('Errore recupero profili anno $annoInizio: $e');
      details['profili'] = [];
    }

    try {
      // Eventi
      final eventsResponse = await _supabase
          .from('events')
          .select('id, title, start_date, end_date, event_type, branch, location')
          .gte('start_date', dataInizio.toIso8601String().split('T').first)
          .lte('start_date', dataFine.toIso8601String().split('T').first)
          .order('start_date');

      details['eventi'] = eventsResponse;
      details['totaleEventi'] = eventsResponse.length;
    } catch (e) {
      print('Errore recupero eventi anno $annoInizio: $e');
      details['eventi'] = [];
    }

    try {
      // Pagamenti
      // event_payments ha: has_paid (bool), updated_at, profile_id (non user_id), event_id
      final paymentsResponse = await _supabase
          .from('event_payments')
          .select('id, profile_id, event_id, has_paid, updated_at, profiles!profile_id(nome, cognome)')
          .eq('has_paid', true)
          .gte('updated_at', dataInizio.toIso8601String())
          .lte('updated_at', dataFine.toIso8601String())
          .order('updated_at');

      details['pagamenti'] = paymentsResponse;
      // Contiamo i pagamenti confermati (non c'è un campo amount)
      details['totaleIncassato'] = paymentsResponse.length.toDouble();
    } catch (e) {
      print('Errore recupero pagamenti anno $annoInizio: $e');
      details['pagamenti'] = [];
      details['totaleIncassato'] = 0.0;
    }

    try {
      // Documenti censimento (la tabella si chiama 'censimenti', non 'censimenti_documents')
      final censimentiResponse = await _supabase
          .from('censimenti')
          .select('id, profile_id, document_type, status, created_at, profiles!profile_id(nome, cognome)')
          .gte('created_at', dataInizio.toIso8601String())
          .lte('created_at', dataFine.toIso8601String())
          .order('created_at');

      details['censimenti'] = censimentiResponse;
      details['totaleCensimenti'] = censimentiResponse.length;
      details['censimentiApprovati'] = censimentiResponse.where((c) => c['status'] == 'approved').length;
      details['censimentiInAttesa'] = censimentiResponse.where((c) => c['status'] == 'pending').length;
      details['censimentiRifiutati'] = censimentiResponse.where((c) => c['status'] == 'rejected').length;
    } catch (e) {
      print('Errore recupero censimenti anno $annoInizio: $e');
      details['censimenti'] = [];
    }

    return details;
  }

  Map<String, List<Map<String, dynamic>>> _groupByBranch(List<dynamic> profiles) {
    final grouped = <String, List<Map<String, dynamic>>>{};
    for (final p in profiles) {
      final branch = p['branch'] as String? ?? 'Non specificato';
      grouped.putIfAbsent(branch, () => []).add(Map<String, dynamic>.from(p));
    }
    return grouped;
  }

  /// Recupera i dettagli completi di un singolo socio per un anno associativo specifico
  /// Include: profilo, contatti genitori, documenti censimento, campetti
  Future<Map<String, dynamic>?> getSocioDetail(int annoInizio, String profileId) async {
    final dataInizio = DateTime(annoInizio, 9, 1);
    final dataFine = DateTime(annoInizio + 1, 8, 31, 23, 59, 59);

    try {
      // 1. Profilo completo
      final profileResponse = await _supabase
          .from('profiles')
          .select()
          .eq('id', profileId)
          .single();

      // 2. Contatti genitori/emergenza
      final parentsResponse = await _supabase
          .from('parents_contacts')
          .select()
          .eq('profile_id', profileId);

      // 3. Documenti censimento per quell'A.A. (filtro per created_at range)
      // NOTA: la tabella si chiama 'censimenti', non 'censimenti_documents'
      final censimentiResponse = await _supabase
          .from('censimenti')
          .select()
          .eq('profile_id', profileId)
          .gte('created_at', dataInizio.toIso8601String())
          .lte('created_at', dataFine.toIso8601String())
          .order('created_at');

      // 4. Campetti (specialità, competenze, ruoli) per quell'A.A.
      final campettiResponse = await _supabase
          .from('campetti')
          .select()
          .eq('profile_id', profileId)
          .gte('created_at', dataInizio.toIso8601String())
          .lte('created_at', dataFine.toIso8601String())
          .order('created_at');

      return {
        'profile': profileResponse,
        'parents': parentsResponse,
        'censimenti': censimentiResponse,
        'campetti': campettiResponse,
      };
    } catch (e) {
      print('Errore recupero dettaglio socio $profileId per anno $annoInizio: $e');
      return null;
    }
  }
}
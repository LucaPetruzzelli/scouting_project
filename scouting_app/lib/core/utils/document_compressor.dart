// Dart imports:
import 'dart:io';

// Flutter imports:
import 'package:flutter/foundation.dart';

// Package imports:
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Utility class for compressing images and validating PDF files.
class DocumentCompressor {
  /// Compresses an image file (JPEG/PNG/HEIC) by reducing dimensions and quality.
  ///
  /// [file] - The image file to compress.
  /// [quality] - JPEG quality (1-100), defaults to 70.
  /// [minWidth] - Minimum width after compression, defaults to 1200.
  /// [minHeight] - Minimum height after compression, defaults to 1200.
  ///
  /// Returns the compressed file, or the original file if compression fails.
  static Future<File?> compressImage(File file,
      {int quality = 70, int minWidth = 1200, int minHeight = 1200}) async {
    try {
      final tempDir = await getTemporaryDirectory();
      final targetPath = p.join(
        tempDir.path,
        'compressed_${DateTime.now().millisecondsSinceEpoch}.jpg',
      );

      final result = await FlutterImageCompress.compressAndGetFile(
        file.absolute.path,
        targetPath,
        quality: quality,
        minWidth: minWidth,
        minHeight: minHeight,
      );

      if (result == null) return null;

      return File(result.path);
    } on FileSystemException catch (e) {
      // Debug logging for development - print statements are ignored in release builds.
      // ignore: avoid_print
      if (kDebugMode) {
        debugPrint("Errore durante la compressione dell'immagine: $e");
      }
      return file; // Ritorna il file originale se la compressione fallisce
    }
  }

  /// Processes a file by compressing images or validating PDF size.
  ///
  /// Automatically detects file type and applies appropriate processing:
  /// - Images: compressed via [compressImage]
  /// - PDFs: size validated against [maxPdfSizeMb]
  /// - Other: returned unchanged
  ///
  /// [file] - The file to process.
  /// [maxPdfSizeMb] - Maximum allowed PDF size in MB, defaults to 2.0.
  ///
  /// Throws [Exception] if PDF exceeds size limit.
  static Future<File> processFile(File file,
      {double maxPdfSizeMb = 2.0}) async {
    final extension = p.extension(file.path).toLowerCase();
    final isImage = ['.jpg', '.jpeg', '.png', '.heic'].contains(extension);

    if (isImage) {
      final compressed = await compressImage(file);
      return compressed ?? file;
    } else if (extension == '.pdf') {
      // Per i PDF controlliamo solo le dimensioni
      final bytes = await file.length();
      final sizeMb = bytes / (1024 * 1024);

      if (sizeMb > maxPdfSizeMb) {
        throw Exception(
          'Il file PDF è troppo grande (${sizeMb.toStringAsFixed(1)} MB). Il limite è $maxPdfSizeMb MB. '
          'Per favore riduci le dimensioni del PDF prima di caricarlo.',
        );
      }
      return file;
    }

    return file;
  }
}

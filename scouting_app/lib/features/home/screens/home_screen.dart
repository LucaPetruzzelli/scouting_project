// Flutter imports:
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Screen displaying the home page of the scouting app.
class HomeScreen extends ConsumerStatefulWidget {
  /// Creates an [HomeScreen] widget.
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  // TODO(2024): Add screen state logic here
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // TODO(2024): Implement build method
    return const Scaffold(body: Center(child: Text('HomeScreen')));
  }
}

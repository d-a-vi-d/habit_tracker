import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../main.dart';
import '../screens/home_screen.dart';

class AppShell extends ConsumerWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final user = ref.watch(authProvider);

    // 1. Nicht eingeloggt
    // if (user == null) {
    //   return const _Placeholder('TODO: Start-/Login-Screen');
    // }

    // 2. Fehler
    // if (familyAsync.hasError || profileAsync.hasError) {
    //   return Scaffold(
    //     body: Center(
    //       child: Column(
    //         mainAxisSize: MainAxisSize.min,
    //         children: [
    //           const Text('TODO: Fehlerseite'),
    //           const SizedBox(height: 10),
    //           ElevatedButton(
    //             onPressed: () {
    //               ref.invalidate(familyProvider);
    //               ref.invalidate(profileProvider);
    //             },
    //             child: const Text('Erneut versuchen'),
    //           ),
    //         ],
    //       ),
    //     ),
    //   );
    // }

    // 3. Lädt noch (warten, bis BEIDE geladen sind)
    // if (!familyAsync.hasValue || !profileAsync.hasValue) {
    //   return const Scaffold(body: Center(child: CircularProgressIndicator()));
    // }

    // 4. Eingeloggt und alles geladen
    return const HomeScreen();
  }
}

class _Placeholder extends StatelessWidget {
  final String text;
  const _Placeholder(this.text);

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text(text)));
  }
}

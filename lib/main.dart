
import 'package:flutter/material.dart';

void main() {
  runApp(const FF2025App());
}

class FF2025App extends StatelessWidget {
  const FF2025App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FF2025 ARONLIVE',
      theme: ThemeData.dark(),
      home: const LobbyPage(),
    );
  }
}

class LobbyPage extends StatelessWidget {
  const LobbyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF101B35),
              Color(0xFF572D29),
              Color(0xFF101010),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Text(
                'FF2025',
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.w900,
                  color: Colors.orange,
                  letterSpacing: 4,
                ),
              ),
              const Text(
                'ARONLIVE',
                style: TextStyle(
                  fontSize: 20,
                  letterSpacing: 8,
                  color: Colors.white,
                ),
              ),
              const Spacer(),
              const Icon(
                Icons.person,
                size: 150,
                color: Colors.white,
              ),
              const Text(
                'LOBBY PRINCIPAL',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              lobbyButton('MODO CLÁSICO'),
              lobbyButton('MODO CLASIFICATORIA'),
              lobbyButton('PERSONAJES'),
              lobbyButton('AJUSTES'),
              const SizedBox(height: 25),
              const Text(
                'VERSIÓN VISUAL 2025',
                style: TextStyle(color: Colors.white54),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget lobbyButton(String name) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 35,
        vertical: 5,
      ),
      child: SizedBox(
        width: double.infinity,
        height: 48,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepOrange,
            foregroundColor: Colors.white,
          ),
          onPressed: () {},
          child: Text(
            name,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

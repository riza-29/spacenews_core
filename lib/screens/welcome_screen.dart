import 'package:flutter/material.dart';
import 'home/home_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Gambar ilustrasi jurnalisme dari internet
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  'https://images.unsplash.com/photo-1495020689067-958852a7765e?w=600',
                  height: 260,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Container(
                    height: 260,
                    color: Colors.grey.shade300,
                    child: const Icon(Icons.newspaper, size: 80),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'Welcome to SpaceNews Core Application',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const HomeScreen()),
                    );
                  },
                  child: const Text('Mulai Membaca'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

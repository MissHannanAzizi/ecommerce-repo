import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          _heroImageSection(),      // 60%
          _contentSection(context), // 40%
        ],
      ),
    );
  }

  // =========================
  // Section 1: Hero Image (60%)
  // =========================
  Widget _heroImageSection() {
    return Expanded(
      flex: 6, // 60%
      child: Image.network(
        'https://images.unsplash.com/photo-1540420773420-3366772f4999?q=80&w=984&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
        width: double.infinity,
        fit: BoxFit.cover,
      ),
    );
  }

  // =========================
  // Section 2: Content (40%)
  // =========================
  Widget _contentSection(BuildContext context) {
    return Expanded(
      flex: 4, // 40%
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _title(context),
            const SizedBox(height: 22),
            _subtitle(context),
            //const Spacer(),
            const SizedBox(height: 32),
            _ctaButton(context),
          ],
        ),
      ),
    );
  }

  // -------------------------
  // Title
  // -------------------------
  Widget _title(BuildContext context) {
    return Text(
      'Get The Freshest Fruit Salad Combo',
      style: Theme.of(context).textTheme.headlineSmall,
    );
  }


  // -------------------------
  // Subtitle
  // -------------------------
  Widget _subtitle(BuildContext context) {
    return Text(
      'We deliver the best and freshest fruit salad in town. Order for a combo today!!!',
      style: Theme.of(context).textTheme.bodyMedium,
    );
  }


  // -------------------------
  // CTA Button
  // -------------------------
  Widget _ctaButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          Navigator.pushNamed(context, '/onboarding');
        },
        child: const Text('Lets Continue'),
      ),
    );
  }
}

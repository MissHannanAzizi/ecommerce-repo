import 'package:flutter/material.dart';

class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          _heroImageSection(),       // 60%
          _contentSection(context),  // 40%
        ],
      ),
    );
  }

  // =========================
  // Section 1: Hero Image (60%)
  // =========================
  Widget _heroImageSection() {
    return Expanded(
      flex: 6,
      child: Image.network(
        'https://images.unsplash.com/photo-1600335895229-6e75511892c8?q=80&w=987&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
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
      flex: 4,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _title(context),
            const SizedBox(height: 22),
            _firstNameField(),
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
      'What is your first name?',
      style: Theme.of(context).textTheme.headlineSmall,
    );
  }

  // -------------------------
  // TextField: First Name
  // -------------------------
  final TextEditingController _firstNameController = TextEditingController();

  Widget _firstNameField() {
    return TextField(
      controller: _firstNameController,
      decoration: InputDecoration(
        hintText: 'Enter your first name',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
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
          String firstName = _firstNameController.text; // dapat dari controller
          Navigator.pushNamed(
            context, 
            '/home',
            arguments: firstName, // pass first name
          );
        },
        child: const Text('Start Ordering'),
      ),
    );
  }

  
}

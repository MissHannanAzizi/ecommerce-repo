import 'package:flutter/material.dart';

class OrderReceivedScreen extends StatelessWidget {
  const OrderReceivedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _successImage(),     
            const SizedBox(height: 44),
            _title(context),            
            const SizedBox(height: 12),
            _subtitle(context),         
            const SizedBox(height: 32),
            _trackOrderButton(context),  
            const SizedBox(height: 12),
            _continueShoppingButton(context), 
          ],
        ),
      ),
    );
  }

  // ------------------------
  // Row 1: Success Image
  // ------------------------
  Widget _successImage() {
    return Image.network(
      'https://cdn-icons-png.flaticon.com/512/190/190411.png', // ✓ icon
      width: 120,
      height: 120,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) => const Icon(Icons.check_circle, size: 120, color: Colors.green),
    );
  }

  // ------------------------
  // Row 2: Title
  // ------------------------
    Widget _title(BuildContext context) {
    return Text(
      'Congratulations!!!',
      style: Theme.of(context).textTheme.headlineLarge,
    );
  }

  // ------------------------
  // Row 3: Subtitle
  // ------------------------
  Widget _subtitle(BuildContext context) {
    return Text(
      'Your order has been taken and is being attended to.',
      style: Theme.of(context).textTheme.bodyMedium,
    );
  }


  // ------------------------
  // Row 4: Track Order Button
  // ------------------------
  Widget _trackOrderButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
  
        },
        child: const Text('Track Order'),
      ),
    );
  }

  // ------------------------
  // Row 5: Continue Shopping Button
  // ------------------------
  Widget _continueShoppingButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {
          Navigator.pushNamed(context, '/home'); // kembali ke home
        },
        child: const Text('Continue Shopping'),
      ),
    );
  }
}

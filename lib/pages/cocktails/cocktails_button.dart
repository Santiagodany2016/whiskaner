import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CocktailsButton extends StatelessWidget {
  const CocktailsButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8.0),
      child: ElevatedButton.icon(
        onPressed: () {
          context.go('/cocktails');
        },
        icon: const Icon(
          Icons.local_bar,
          color: Colors.black,
        ),
        label: const Text(
          'Cocktails',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFD4AF37), // Golden color
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }
}

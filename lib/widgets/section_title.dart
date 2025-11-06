import 'package:flutter/material.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final VoidCallback onViewAll;

  const SectionTitle({super.key, required this.title, required this.onViewAll});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color.fromARGB(255, 36, 113, 202),
                const Color.fromARGB(255, 255, 123, 72),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Text(
            title,
            style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        TextButton(
  onPressed: onViewAll,
  child: const Text(
    "View All",
    style: TextStyle(
      color: Color.fromARGB(255, 64, 131, 186),
      decoration: TextDecoration.underline, // ✅ menambahkan garis bawah
      decorationColor: Color.fromARGB(255, 64, 131, 186), // warna garis sama dengan teks
      decorationThickness: 1.5, // ketebalan garis (opsional)
    ),
    textAlign: TextAlign.center,
  ),
),

      ],
    );
  }
}

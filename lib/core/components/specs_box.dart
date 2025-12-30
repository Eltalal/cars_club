import 'package:flutter/material.dart';

class SpecsBox extends StatelessWidget {
  final int? hp;
  final String fuel;
  final int? mileage;

  const SpecsBox({
    this.hp,
    required this.fuel,
    this.mileage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _boxDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _title("TECHNICAL SPECS"),
          const SizedBox(height: 15),
          _spec(Icons.speed, "$hp HP"),
          _spec(Icons.local_gas_station, fuel),
          _spec(Icons.directions_car, "$mileage mi"),
        ],
      ),
    );
  }

  Widget _title(String t) => Text(
        t,
        style: const TextStyle(
            color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
      );

  Widget _spec(IconData icon, String text) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Row(
          children: [
            Icon(icon, color: Colors.white70),
            const SizedBox(width: 12),
            Text(text, style: const TextStyle(color: Colors.white70)),
          ],
        ),
      );

  BoxDecoration _boxDecoration() => BoxDecoration(
        color: const Color(0xff1b1d22),
        borderRadius: BorderRadius.circular(20),
      );
}

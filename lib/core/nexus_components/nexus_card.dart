import 'package:flutter/material.dart';

class NexusCard extends StatelessWidget {
  final Color color;
  final IconData icon;
  final String label;
  final String change;
  final String value;
  final String nymber;
  final Color backGroundColor;

  const NexusCard({
    super.key,
    required this.color,
    required this.icon,
    required this.label,
    required this.change,
    required this.value,
    this.backGroundColor = const Color.fromARGB(0, 255, 87, 118),
    required this.nymber,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,

      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: backGroundColor,

            child: Icon(icon, color: Colors.white, size: 40),
          ),
          const SizedBox(width: 12),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,

                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Image.asset('assets/images/downScale.png'),
              Text(
                change,
                style: const TextStyle(
                  color: Color.fromARGB(166, 255, 255, 255),
                  fontSize: 12,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  color: Color.fromARGB(166, 255, 255, 255),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(width: 20),
          Text(
            nymber,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

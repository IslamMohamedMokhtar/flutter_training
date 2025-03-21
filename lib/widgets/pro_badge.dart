import 'package:flutter/material.dart';

class BroBadge extends StatelessWidget {
  const BroBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 7, right: 7),
      decoration: BoxDecoration(
          color: Color.fromARGB(255, 95, 72, 209),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 5),
            child: Text("👑", style: TextStyle(fontSize: 12)),
          ),
          Text(
            "Pro",
            style: TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    )
    ;
  }
}

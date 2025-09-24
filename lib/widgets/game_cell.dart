import 'package:flutter/material.dart';

class GameCell extends StatelessWidget {
  const GameCell({super.key, required this.cellValue});

  final String cellValue;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.grey[300],
        border: Border.all(style: BorderStyle.solid, width: 2),
      ),
      child: Center(
        child: Text(
          cellValue,
          style: TextStyle(
            fontSize: 50,
            fontWeight: FontWeight.bold,
            color: Colors.blueGrey,
          ),
        ),
      ),
    );
  }
}

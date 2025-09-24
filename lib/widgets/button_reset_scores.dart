import 'package:flutter/material.dart';

class ButtonResetScores extends StatefulWidget {
  const ButtonResetScores({super.key, required this.onPressed});
  final VoidCallback? onPressed;
  @override
  State<ButtonResetScores> createState() => _ButtonResetScoresState();
}

class _ButtonResetScoresState extends State<ButtonResetScores> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        elevation: 4,
        textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      onPressed: widget.onPressed,

      icon: Icon(Icons.refresh, size: 26),
      label: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Text("Reset Scores"),
      ),
    );
  }
}

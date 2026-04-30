import 'package:flutter/material.dart';

// Util
import '/util/my_button.dart';

class DialogBox extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSave;
  final VoidCallback onCancel;

  const DialogBox({
    super.key,
    required this.controller,
    required this.onSave,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      contentPadding: const EdgeInsets.all(16),
      content: SizedBox(
        height: 132,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // get user input
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                ),
                hintText: "Add a new task",
              ),
            ),
            const SizedBox(height: 8),
            // buttons
            Row(
              children: [
                // save button
                Expanded(
                  child: MyButton(text: "Save", onPressed: onSave),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: MyButton(text: "Cancel", onPressed: onCancel),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

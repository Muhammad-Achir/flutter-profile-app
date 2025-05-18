import 'package:flutter/material.dart';

class FormRow extends StatelessWidget {
  final String label;
  final Widget field;

  const FormRow({
    super.key,
    required this.label,
    required this.field,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: TextStyle(color: Colors.grey[500]),
              textAlign: TextAlign.left,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(child: field),
        ],
      ),
    );
  }
}

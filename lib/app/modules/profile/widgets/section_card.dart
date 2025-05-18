import 'package:flutter/material.dart';
import 'package:flutter_chat_app/app/modules/profile/controllers/profile_show_controller.dart';

class SectionCard extends StatelessWidget {
  final String title;
  final VoidCallback onEdit;
  final List<Widget> children;
  final ProfileShowController? controller;

  const SectionCard({
    super.key,
    required this.title,
    required this.onEdit,
    required this.children,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Color(0xFF0E191F),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Spacer(),
              controller?.isInEditMode.value ?? false
                  ? GestureDetector(
                    onTap: onEdit,
                    child: ShaderMask(
                      shaderCallback:
                          (bounds) => const LinearGradient(
                            colors: [
                              Color(0xFFFFD700), 
                              Colors.white, 
                              Color(0xFFFFD700), 
                              Colors.white, 
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ).createShader(bounds),
                      child: Padding(
                        padding: const EdgeInsets.only(right:  18.0),
                        child: const Text(
                          'Save & Update',
                          style: TextStyle(
                            color:
                                Colors.white, 
                          ),
                        ),
                      ),
                    ),
                  )
                  : IconButton(
                    onPressed: onEdit,
                    icon: const Icon(
                      Icons.edit_outlined,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
            ],
          ),
          const SizedBox(height: 8),
          Padding(
            padding: EdgeInsets.only(left: 18, right: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [...children],
            ),
          ),
          // ...children,
        ],
      ),
    );
  }
}

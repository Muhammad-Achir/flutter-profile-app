import 'package:flutter/material.dart';
import 'package:flutter_chat_app/app/modules/profile/controllers/edit_interest_controller.dart';
import 'package:flutter_chat_app/app/widgets/background_widget.dart';
import 'package:get/get.dart';

class EditInterestView extends StatelessWidget {
  EditInterestView({super.key});
  final EditInterestController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leadingWidth: 100,
        leading: TextButton.icon(
          onPressed: () => Get.back(),
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.white,
          ),
          label: const Text("Back", style: TextStyle(color: Colors.white)),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: TextButton(
              onPressed: () {
                controller.updateProfile();
              },
              child: Text(
                "Save",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  foreground:
                      Paint()
                        ..shader = const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFFABFFFD),
                            Color(0xFF4599DB),
                            Color(0xFFAADAFF),
                          ],
                          stops: [0.0264, 1.0, 1.0],
                          transform: GradientRotation(
                            134.86 * 3.14159265 / 180,
                          ),
                        ).createShader(Rect.fromLTWH(0.0, 0.0, 200.0, 70.0)),
                ),
              ),
            ),
          ),
        ],
      ),
      extendBodyBehindAppBar: true,
      body: BackgroundWidget(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            kToolbarHeight + Get.mediaQuery.padding.top,
            20,
            16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 64),
              ShaderMask(
                shaderCallback:
                    (bounds) => const LinearGradient(
                      colors: [
                        Color(0xFF94783E),
                        Color(0xFFF3EDA6),
                        Color(0xFFF8FAE5),
                        Color(0xFFFFE2BE),
                        Color(0xFFD5BE88),
                        Color(0xFFF8FAE5),
                        Color(0xFFD5BE88),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ).createShader(bounds),
                child: Padding(
                  padding: const EdgeInsets.only(right: 18.0),
                  child: const Text(
                    'Tell everyone about yourself',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "What interest you?",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 24),
              Obx(
                () => GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTapUp: (details) {
                    controller.textFocusNode.requestFocus();
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      vertical: 4,
                      horizontal: 12,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0x0FD9D9D9),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Wrap(
                      spacing: 4,
                      runSpacing: 0,
                      children: [
                        ...controller.interests.map(
                          (interest) => GestureDetector(
                            onTap: () {},
                            child: Chip(
                              label: Text(
                                interest,
                                style: const TextStyle(color: Colors.white),
                              ),
                              backgroundColor: const Color.fromARGB(
                                255,
                                49,
                                61,
                                78,
                              ),
                              deleteIcon: const Icon(
                                Icons.close,
                                color: Colors.white70,
                              ),
                              onDeleted:
                                  () => controller.interests.remove(interest),
                              side: BorderSide(width: 0),
                            ),
                          ),
                        ),
                        Container(
                          constraints: const BoxConstraints(
                            minWidth: 50,
                            maxWidth: 150,
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: IntrinsicWidth(
                            child: TextField(
                              focusNode: controller.textFocusNode,
                              controller: controller.textController,
                              style: const TextStyle(color: Colors.white),
                              decoration: const InputDecoration(
                                isDense: true,
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                                border: InputBorder.none,
                              ),
                              onChanged: (value) {
                                if (value.endsWith(' ')) {
                                  controller.handleTextInput(value);
                                }
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_chat_app/app/data/models/profile/profile_model.dart';
import 'package:flutter_chat_app/app/modules/profile/controllers/edit_profile_form_controller.dart';
import 'package:flutter_chat_app/app/modules/profile/features/edit_profile_form.dart';
import 'package:flutter_chat_app/app/modules/profile/features/profile_show_list.dart';
import 'package:flutter_chat_app/app/modules/profile/widgets/profile_chip.dart';
import 'package:flutter_chat_app/app/modules/profile/widgets/section_card.dart';
import 'package:flutter_chat_app/app/routes/app_pages.dart';
import 'package:flutter_chat_app/app/widgets/background_widget.dart';
import 'package:get/get.dart';
import '../controllers/profile_show_controller.dart';
import '../state/profile_state.dart';

class ProfileShowView extends GetView<ProfileShowController> {
  const ProfileShowView({super.key});

  @override
  Widget build(BuildContext context) {
    return BackgroundWidget(
      child: Obx(() {
        final state = controller.state;

        if (state is ProfileLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is ProfileError) {
          return Center(
            child: Text(
              state.message,
              style: const TextStyle(color: Colors.white),
            ),
          );
        }

        if (state is ProfileEmpty) {
          return const Center(
            child: Text(
              "Profile has not created yet",
              style: TextStyle(color: Colors.white),
            ),
          );
        }

        if (state is ProfileLoaded) {
          final ProfileModel profile = state.profile;

          return Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              leading: Padding(
                padding: const EdgeInsets.all(8.0),
                child: InkWell(
                  onTap: () => Get.offAllNamed(Routes.AUTH_LOGIN),
                  borderRadius: BorderRadius.circular(50),
                  splashColor: Colors.white.withAlpha(25),
                  highlightColor: Colors.white.withAlpha(15),
                  child: Row(
                    children: const [
                      SizedBox(width: 8),
                      Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.white,
                      ),
                      SizedBox(width: 4),
                      Text(
                        'Back',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),
              leadingWidth: 100,
              title: Text(
                '@${profile.username}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              centerTitle: true,
            ),
            backgroundColor: Colors.transparent,
            extendBodyBehindAppBar: true,
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Padding(
                padding: EdgeInsets.only(
                  top: kToolbarHeight + Get.mediaQuery.padding.top,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Profile image + name + zodiac
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Stack(
                        alignment: Alignment.bottomLeft,
                        children: [
                          controller.isProfileCreated.value
                              ? Image.network(
                                'https://picsum.photos/id/202/200/300',
                                fit: BoxFit.cover,
                                height: 190,
                                width: double.infinity,
                              )
                              : Container(
                                height: 190,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(255, 45, 45, 45),
                                ),
                              ),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: .0),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '@${profile.email ?? 'Guest'}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                controller.isProfileCreated.value
                                    ? Row(
                                      children: [
                                        ProfileChip(
                                          label: profile.horoscope ?? '-',
                                          iconPath:
                                              controller.iconHoroscopePath,
                                        ),
                                        const SizedBox(width: 12),
                                        ProfileChip(
                                          label: profile.zodiac ?? '-',
                                          iconPath: controller.iconZodiacPath,
                                        ),
                                      ],
                                    )
                                    : SizedBox(),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // About Section
                    SectionCard(
                      title: 'About',
                      onEdit: () {
                        final editController =
                            Get.find<EditProfileFormController>();
                        if (controller.isInEditMode.value) {
                          editController.updateProfile();
                        } else {
                          editController.enterEditMode();
                        }
                      },
                      controller: controller,
                      children:
                          controller.isInEditMode.value
                              ? editProfileForm(context)
                              : controller.isProfileCreated.value
                              ? profileShowList()
                              : [
                                Text(
                                  'Add in your your to help others know you better',
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                    ),
                    const SizedBox(height: 16),

                    // Interest Section
                    SectionCard(
                      title: 'Interest',
                      onEdit: controller.editInterest,
                      children:
                          controller.profile.value!.interests!.isNotEmpty
                              ? [
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children:
                                      (profile.interests ?? [])
                                          .map(
                                            (item) => Chip(
                                              label: Text(item),
                                              backgroundColor:
                                                  const Color.fromARGB(
                                                    245,
                                                    45,
                                                    45,
                                                    45,
                                                  ),
                                              labelStyle: const TextStyle(
                                                color: Colors.white,
                                              ),
                                              shape: const StadiumBorder(),
                                              side: BorderSide.none,
                                            ),
                                          )
                                          .toList(),
                                ),
                              ]
                              : [
                                Text(
                                  'Add in your interest to find a better match',
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        // Default: initial state
        return const Center(child: CircularProgressIndicator());
      }),
    );
  }
}

import 'package:flutter_chat_app/app/data/models/profile/profile_model.dart';
import 'package:flutter_chat_app/app/data/repository/profile_repository.dart';
import 'package:flutter_chat_app/app/modules/profile/state/profile_state.dart';
import 'package:flutter_chat_app/app/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class ProfileShowController extends GetxController {
  final ProfileRepository repository;
  final Rx<ProfileState> _state = Rx<ProfileState>(const ProfileInitial());

  final Rxn<ProfileModel> profile = Rxn<ProfileModel>();

  final RxBool isProfileCreated = false.obs;
  final RxBool isInEditMode = false.obs;

  ProfileShowController({required this.repository});

  ProfileState get state => _state.value;

  set state(ProfileState newState) => _state.value = newState;

  @override
  void onInit() {
    super.onInit();
    loadProfile();
  }

  void editInterest() {
    Get.toNamed(Routes.PROFILE_INTEREST);
  }

  Future<void> loadProfile() async {
    _state.value = ProfileLoading();
    try {
      final result = await repository.getProfile();
      if (result != null) {
        if (result.name != null && result.name!.isNotEmpty) {
          isProfileCreated.value = true;
        } else {
          isProfileCreated.value = false;
        }
        profile.value = result;
        _state.value = ProfileLoaded(result);
      } else {
        _state.value = ProfileEmpty();
      }
    } catch (e) {
      _state.value = ProfileError('Failed to load profile');
    }
  }

  String get formattedBirthday {
    final profileData = profile.value;
    final birthdayStr = profileData?.birthday;

    if (birthdayStr == null || birthdayStr.isEmpty) return '-';

    try {
      // Parsing dari format 'MM-dd-yyyy'
      final birthday = DateFormat('MM-dd-yyyy').parseStrict(birthdayStr);
      final formattedDate = DateFormat('dd / MM / yyyy').format(birthday);
      final age = _calculateAge(birthday);
      return '$formattedDate (Age $age)';
    } catch (e) {
      return '-';
    }
  }

  int _calculateAge(DateTime birthDate) {
    final today = DateTime.now();
    int age = today.year - birthDate.year;

    if (today.month < birthDate.month ||
        (today.month == birthDate.month && today.day < birthDate.day)) {
      age--;
    }

    return age;
  }

  String get iconHoroscopePath {
    final horoscope = profile.value?.horoscope?.toLowerCase();
    if (horoscope == null || horoscope.isEmpty) {
      return 'assets/images/horoscope/_default.png'; // fallback
    }
    return 'assets/images/horoscope/$horoscope.png';
  }

  String get iconZodiacPath {
    final zodiac = profile.value?.zodiac?.toLowerCase();
    if (zodiac == null || zodiac.isEmpty) {
      return 'assets/images/zodiac/_default.png'; // fallback
    }
    return 'assets/images/zodiac/$zodiac.png';
  }
}

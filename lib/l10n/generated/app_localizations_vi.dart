// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appName => 'Hidden Corners';

  @override
  String get startupTitle => 'Đang mở những góc nhỏ ấm áp';

  @override
  String get startupSubtitle =>
      'Đang khôi phục hồ sơ nhà thám hiểm và chuẩn bị các chương tìm đồ vật ẩn.';

  @override
  String get loginTitle => 'Bắt đầu khám phá';

  @override
  String get loginSubtitle =>
      'Đăng nhập hồ sơ demo để xem game shell Hidden Corners.';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Mật khẩu';

  @override
  String get signIn => 'Đăng nhập';

  @override
  String get invalidEmail => 'Hãy nhập địa chỉ email hợp lệ.';

  @override
  String get invalidPassword => 'Mật khẩu phải có ít nhất 8 ký tự.';

  @override
  String get demoCredentialsTitle => 'Tài khoản demo';

  @override
  String demoCredentialsBody(Object email, Object password) {
    return 'Dùng $email / $password để vào bản demo cozy.';
  }

  @override
  String get unauthorizedError =>
      'Thông tin đăng nhập không đúng với nhà thám hiểm demo.';

  @override
  String get networkError => 'Không thể hoàn thành yêu cầu. Vui lòng thử lại.';

  @override
  String get storageError => 'Có lỗi khi đọc dữ liệu cục bộ.';

  @override
  String get firebaseError => 'Firebase chưa sẵn sàng cho môi trường này.';

  @override
  String get unknownError => 'Đã xảy ra lỗi ngoài dự kiến.';

  @override
  String get homeTitle => 'Hidden Corners';

  @override
  String get homeSubtitle =>
      'Khám phá scene cozy, tìm đồ vật ẩn và sưu tầm những ký ức nhỏ.';

  @override
  String signedInAs(Object name) {
    return 'Đang nhập với tên $name';
  }

  @override
  String get currentFlavor => 'Môi trường hiện tại';

  @override
  String get currentApiUrl => 'API base URL';

  @override
  String get currentFirebaseState => 'Trạng thái Firebase';

  @override
  String get firebaseDisabled => 'Đang tắt cho đến khi có config thật';

  @override
  String get signOut => 'Đăng xuất';

  @override
  String get sampleChecklistTitle => 'Nền tảng game';

  @override
  String get sampleChecklistBody =>
      'Home, chapters, collection, profile, auth shell, Riverpod, Go Router, Dio, secure storage, flavors và localization.';

  @override
  String get onboardingSkip => 'Bỏ qua';

  @override
  String get onboardingNext => 'Tiếp theo';

  @override
  String get onboardingStartPlaying => 'Bắt đầu chơi';

  @override
  String get onboardingExploreTitle => 'Khám phá thế giới ẩn giấu ấm áp';

  @override
  String get onboardingExploreBody =>
      'Tìm đồ vật ẩn trong những cảnh minh họa đẹp mắt từ khắp nơi trên thế giới.';

  @override
  String get onboardingModesTitle => 'Thư giãn hoặc thử thách bản thân';

  @override
  String get onboardingModesBody =>
      'Chơi Relax Mode để khám phá nhẹ nhàng hoặc Challenge Mode cho trải nghiệm puzzle nhanh hơn.';

  @override
  String get onboardingCollectTitle => 'Sưu tầm ký ức và mở khóa chương';

  @override
  String get onboardingCollectBody =>
      'Giành sao, thu thập vật phẩm đáng yêu và mở khóa những địa điểm cozy mới.';

  @override
  String get onboardingRelaxModeLabel => 'CHẾ ĐỘ THƯ GIÃN';

  @override
  String get onboardingChallengeModeLabel => 'THỬ THÁCH';

  @override
  String get navHome => 'Trang chủ';

  @override
  String get navChapters => 'Chương';

  @override
  String get navCollection => 'Bộ sưu tập';

  @override
  String get navProfile => 'Hồ sơ';

  @override
  String get homeContinuePlaying => 'Tiếp tục chơi';

  @override
  String get homePlay => 'Chơi';

  @override
  String get homeObjectsFound => 'Đồ vật đã tìm';

  @override
  String homeLevelBadge(int level) {
    return 'Cấp $level';
  }

  @override
  String get homeCoffeeShopTitle => 'Quán cà phê';

  @override
  String get homeTodaysGoal => 'Mục tiêu hôm nay';

  @override
  String get homeFindObjectsToday => 'Tìm 15 đồ vật hôm nay';

  @override
  String get homeProgress => 'Tiến độ';

  @override
  String homeProgressValue(int current, int total) {
    return '$current/$total';
  }

  @override
  String homeRewardCoins(int amount) {
    return '+$amount';
  }

  @override
  String get homeDailyChallenge => 'Thử thách hàng ngày';

  @override
  String get homeFindBlueTeacups => 'Tìm 5 tách trà xanh dương';

  @override
  String get homePlayDaily => 'Chơi hôm nay';

  @override
  String get homeStreakReward => 'Phần thưởng chuỗi ngày';

  @override
  String homeStreakDay(int day) {
    return 'Ngày $day';
  }

  @override
  String get homeFeaturedChapter => 'Chương nổi bật';

  @override
  String get homeParisBakeryTitle => 'Tiệm bánh Paris';

  @override
  String get homeUnlock => 'Mở khóa';

  @override
  String homeUnlockCost(int amount) {
    return '$amount';
  }

  @override
  String get homeSettingsTooltip => 'Cài đặt';
}

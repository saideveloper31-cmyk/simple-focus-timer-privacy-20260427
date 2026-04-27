// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get menuHowToUse => '사용 방법';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => '추천 앱';

  @override
  String get cancel => '취소';

  @override
  String get howToUse1Title => '1. 달성 추가하기';

  @override
  String get howToUse1Desc =>
      '홈 화면 우측 하단의 \'+\' 버튼을 통해 달성한 일이나 기뻤던 일을 기록하세요.\n제목, 날짜, 메모는 물론 사진과 트로피의 색상, 모양도 선택할 수 있습니다.';

  @override
  String get howToUse2Title => '2. 트로피 재정렬';

  @override
  String get howToUse2Desc =>
      '선반에 있는 트로피를 \'길게 누르고\' \'드래그\'하여 원하는 위치로 이동할 수 있습니다.\n화면 우측 상단의 \'정렬\'에서 한 번에 정렬할 수도 있습니다.';

  @override
  String get howToUse3Title => '3. SNS에 공유하기';

  @override
  String get howToUse3Desc =>
      '장식된 트로피를 탭하여 상세 화면을 열고 𝕏(이전 Twitter), LINE 등에 공유할 수 있습니다.\n또한 홈 화면 우측 상단의 카메라 아이콘을 통해 선반 전체를 이미지로 저장하거나 공유할 수 있습니다.';

  @override
  String get howToUse4Title => '4. 카테고리 맞춤 설정';

  @override
  String get howToUse4Desc =>
      '트로피 추가 화면의 \'카테고리\'에 있는 \'편집\' 버튼에서 자신만의 오리지널 카테고리를 만들 수 있습니다.\n좋아하는 아이콘과 색상을 선택해 보세요!';

  @override
  String get categoryWork => '업무';

  @override
  String get categoryPrivate => '개인';

  @override
  String get skip => '일시정지';

  @override
  String get next => '시작';

  @override
  String get appPromoOpenError => '스토어 페이지를 열 수 없습니다.';

  @override
  String get screenshotCatchcopy => '集中と休憩を、ひとつのタイマーでシンプルに。';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsPreset255 => '25 / 5';

  @override
  String get settingsPreset5010 => '50 / 10';

  @override
  String get settingsPreset153 => '15 / 3';

  @override
  String settingsFocusMinutes(int minutes) {
    return 'Focus duration: $minutes min';
  }

  @override
  String settingsBreakMinutes(int minutes) {
    return 'Break duration: $minutes min';
  }

  @override
  String get settingsEnableNotifications => 'Enable notifications';

  @override
  String get settingsEnableBackground => 'Keep running in background';

  @override
  String get settingsEnableAmbientSound => 'Ambient sound';

  @override
  String get settingsHourglassAppearance => 'Hourglass appearance';

  @override
  String get settingsHourglassClassic => 'Classic';

  @override
  String get settingsHourglassModern => 'Modern';

  @override
  String get settingsTimerAppearance => 'Timer appearance';

  @override
  String get settingsTimerDigital => 'Digital';

  @override
  String get settingsTimerRing => 'Ring';

  @override
  String get notificationRunningFocusTitle => 'Focus Session';

  @override
  String get notificationRunningBreakTitle => 'Break Session';

  @override
  String notificationRunningBody(String time) {
    return 'Remaining $time';
  }

  @override
  String get notificationFinishedTitle => '심플 집중 타이머';

  @override
  String get notificationFinishedToBreakBody => '잠시 쉬어가세요.';

  @override
  String get notificationFinishedToFocusBody => '다음 집중 세션을 시작하세요.';

  @override
  String get appTitle => '심플 집중 타이머';
}

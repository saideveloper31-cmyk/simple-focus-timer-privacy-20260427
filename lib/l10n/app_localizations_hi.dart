// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get menuHowToUse => 'कैसे उपयोग करें';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'अनुशंसित ऐप्स';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get howToUse1Title => '1. एक उपलब्धि जोड़ें';

  @override
  String get howToUse1Desc =>
      'होम स्क्रीन के नीचे दाईं ओर \'+\' बटन का उपयोग करके अपनी उपलब्धियों को रिकॉर्ड करें।\nआप शीर्षक, तारीख, मेमो, साथ ही एक फोटो और ट्रॉफी का रंग और आकार चुन सकते हैं।';

  @override
  String get howToUse2Title => '2. ट्रॉफियों को पुनर्व्यवस्थित करें';

  @override
  String get howToUse2Desc =>
      'आप शेल्फ पर प्रदर्शित ट्रॉफियों को \'लंबे समय तक दबाकर\' और \'खींचकर\' किसी भी स्थिति में ले जा सकते हैं।\nआप उन्हें स्क्रीन के ऊपर दाईं ओर \'क्रमबद्ध करें\' से एक बार में क्रमबद्ध भी कर सकते हैं।';

  @override
  String get howToUse3Title => '3. SNS पर साझा करें';

  @override
  String get howToUse3Desc =>
      'सजी हुई ट्रॉफी पर टैप करके विवरण स्क्रीन खोलें और इसे 𝕏, LINE आदि पर साझा करें।\nआप कैमरा आइकन से पूरी शेल्फ को एक छवि के रूप में सहेज और साझा भी कर सकते हैं।';

  @override
  String get howToUse4Title => '4. श्रेणियों को अनुकूलित करें';

  @override
  String get howToUse4Desc =>
      'आप ट्रॉफी जोड़ें स्क्रीन पर \'श्रेणी\' में \'संपादित करें\' बटन से अपनी खुद की मूल श्रेणियां बना सकते हैं।\nअपने पसंदीदा आइकन और रंग चुनें!';

  @override
  String get categoryWork => 'काम';

  @override
  String get categoryPrivate => 'निजी';

  @override
  String get skip => 'रोकें';

  @override
  String get next => 'शुरू करें';

  @override
  String get appPromoOpenError => 'स्टोर पेज नहीं खुल सका।';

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
  String get notificationFinishedTitle => 'सिंपल फोकस टाइमर';

  @override
  String get notificationFinishedToBreakBody => 'चलिए थोड़ा ब्रेक लेते हैं।';

  @override
  String get notificationFinishedToFocusBody =>
      'चलिए अगला फोकस सत्र शुरू करें।';

  @override
  String get appTitle => 'सिंपल फोकस टाइमर';
}

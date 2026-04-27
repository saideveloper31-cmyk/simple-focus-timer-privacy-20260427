// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get menuHowToUse => 'Τρόπος χρήσης';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Προτεινόμενες εφαρμογές';

  @override
  String get cancel => 'Ματαίωση';

  @override
  String get howToUse1Title => '1. Προσθέστε ένα επίτευγμα';

  @override
  String get howToUse1Desc =>
      'Καταγράψτε τι πετύχατε ή τι σας έκανε χαρούμενους χρησιμοποιώντας το κουμπί \'+\' κάτω δεξιά στην επάνω οθόνη.\nΜπορείτε να επιλέξετε τον τίτλο, την ημερομηνία, το σημείωμα, καθώς και μια φωτογραφία και το χρώμα και το σχήμα του τροπαίου.';

  @override
  String get howToUse2Title => '2. Αναδιάταξη τροπαίων';

  @override
  String get howToUse2Desc =>
      'Μπορείτε να μετακινήσετε τα τρόπαια που εμφανίζονται στο ράφι σε οποιαδήποτε θέση «πατώντας παρατεταμένα» και «σύροντάς τα».\nΜπορείτε επίσης να τα ταξινομήσετε όλα ταυτόχρονα από το \'Sort\' στην επάνω δεξιά γωνία της οθόνης.';

  @override
  String get howToUse3Title => '3. Κοινή χρήση στο SNS';

  @override
  String get howToUse3Desc =>
      'Πατήστε ένα διακοσμημένο τρόπαιο για να ανοίξετε την οθόνη λεπτομερειών και να το μοιραστείτε στο 𝕏 (πρώην Twitter), LINE κ.λπ.\nΜπορείτε επίσης να αποθηκεύσετε και να μοιραστείτε ολόκληρο το ράφι ως εικόνα από το εικονίδιο της κάμερας στην επάνω δεξιά γωνία της επάνω οθόνης.';

  @override
  String get howToUse4Title => '4. Προσαρμογή κατηγοριών';

  @override
  String get howToUse4Desc =>
      'Μπορείτε να δημιουργήσετε τις δικές σας πρωτότυπες κατηγορίες από το κουμπί «Επεξεργασία» στην «Κατηγορία» στην οθόνη προσθήκης τροπαίων.\nΕπιλέξτε τα αγαπημένα σας εικονίδια και χρώματα και απολαύστε την οργάνωση!';

  @override
  String get categoryWork => 'Εργασία';

  @override
  String get categoryPrivate => 'Ιδιωτικός';

  @override
  String get skip => 'Παύση';

  @override
  String get next => 'Έναρξη';

  @override
  String get appPromoOpenError =>
      'Δεν ήταν δυνατό το άνοιγμα της σελίδας καταστήματος.';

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
  String get notificationFinishedTitle => 'Απλός Χρονοδιακόπτης Συγκέντρωσης';

  @override
  String get notificationFinishedToBreakBody => 'Ας κάνουμε ένα διάλειμμα.';

  @override
  String get notificationFinishedToFocusBody =>
      'Ας ξεκινήσουμε την επόμενη συνεδρία συγκέντρωσης.';

  @override
  String get appTitle => 'Απλός Χρονοδιακόπτης Συγκέντρωσης';
}

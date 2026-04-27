// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get menuHowToUse => 'Jak stosować';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Polecane aplikacje';

  @override
  String get cancel => 'Anuluj';

  @override
  String get howToUse1Title => '1. Dodaj osiągnięcie';

  @override
  String get howToUse1Desc =>
      'Zapisz, co osiągnąłeś lub co cię uszczęśliwiło, korzystając z przycisku „+” w prawym dolnym rogu górnego ekranu.\nMożesz wybrać tytuł, datę, notatkę, a także zdjęcie oraz kolor i kształt trofeum.';

  @override
  String get howToUse2Title => '2. Zmień układ trofeów';

  @override
  String get howToUse2Desc =>
      'Trofea wystawione na półce możesz przesuwać w dowolne miejsce poprzez „długie naciśnięcie” i „przeciągnięcie”.\nMożesz także posortować je wszystkie na raz, korzystając z opcji „Sortuj” w prawym górnym rogu ekranu.';

  @override
  String get howToUse3Title => '3. Udostępnij na SNS';

  @override
  String get howToUse3Desc =>
      'Kliknij ozdobione trofeum, aby otworzyć ekran szczegółów i udostępnij je na 𝕏 (dawniej Twitterze), LINE itp.\nMożesz także zapisać i udostępnić całą półkę jako obraz za pomocą ikony aparatu w prawym górnym rogu górnego ekranu.';

  @override
  String get howToUse4Title => '4. Dostosuj kategorie';

  @override
  String get howToUse4Desc =>
      'Możesz tworzyć własne, oryginalne kategorie za pomocą przycisku „Edytuj” w „Kategorii” na ekranie dodawania trofeum.\nWybierz swoje ulubione ikony i kolory i ciesz się porządkowaniem!';

  @override
  String get categoryWork => 'Praca';

  @override
  String get categoryPrivate => 'Prywatny';

  @override
  String get skip => 'Wstrzymaj';

  @override
  String get next => 'Start';

  @override
  String get appPromoOpenError => 'Nie mozna otworzyc strony sklepu.';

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
  String get notificationFinishedTitle => 'Prosty timer skupienia';

  @override
  String get notificationFinishedToBreakBody => 'Zróbmy przerwę.';

  @override
  String get notificationFinishedToFocusBody =>
      'Rozpocznijmy kolejną sesję skupienia.';

  @override
  String get appTitle => 'Prosty timer skupienia';
}

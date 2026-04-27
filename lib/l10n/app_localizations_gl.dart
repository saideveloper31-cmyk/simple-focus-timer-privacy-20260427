// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Galician (`gl`).
class AppLocalizationsGl extends AppLocalizations {
  AppLocalizationsGl([String locale = 'gl']) : super(locale);

  @override
  String get menuHowToUse => 'Como usar';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Aplicacións recomendadas';

  @override
  String get cancel => 'Cancelar';

  @override
  String get howToUse1Title => '1. Engade un logro';

  @override
  String get howToUse1Desc =>
      'Grava o que conseguiches ou o que te fixo feliz usando o botón \"+\" na parte inferior dereita da pantalla superior.\nPodes escoller o título, a data, a nota, así como unha foto e a cor e a forma do trofeo.';

  @override
  String get howToUse2Title => '2. Reorganizar os trofeos';

  @override
  String get howToUse2Desc =>
      'Podes mover os trofeos que se amosan na estantería a calquera posición premendo durante moito tempo e arrastrándoos.\nTamén pode ordenalos todos á vez desde \"Ordenar\" na parte superior dereita da pantalla.';

  @override
  String get howToUse3Title => '3. Compartir en SNS';

  @override
  String get howToUse3Desc =>
      'Toca un trofeo decorado para abrir a pantalla de detalles e compárteo en 𝕏 (anteriormente Twitter), LINE, etc.\nTamén podes gardar e compartir todo o andel como imaxe desde a icona da cámara situada na parte superior dereita da pantalla superior.';

  @override
  String get howToUse4Title => '4. Personaliza categorías';

  @override
  String get howToUse4Desc =>
      'Podes crear as túas propias categorías orixinais desde o botón \"Editar\" en \"Categoría\" na pantalla de engadir trofeos.\nEscolle as túas iconas e cores favoritas e disfruta de organizalas!';

  @override
  String get categoryWork => 'Traballo';

  @override
  String get categoryPrivate => 'Privado';

  @override
  String get skip => 'Pausar';

  @override
  String get next => 'Comezar';

  @override
  String get appPromoOpenError => 'Non se puido abrir a páxina da tenda.';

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
  String get notificationFinishedTitle => 'Temporizador de Enfoque Simple';

  @override
  String get notificationFinishedToBreakBody => 'Imos facer unha pausa.';

  @override
  String get notificationFinishedToFocusBody =>
      'Imos comezar a seguinte sesión de enfoque.';

  @override
  String get appTitle => 'Temporizador de Enfoque Simple';
}

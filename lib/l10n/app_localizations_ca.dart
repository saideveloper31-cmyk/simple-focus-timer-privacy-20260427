// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Catalan Valencian (`ca`).
class AppLocalizationsCa extends AppLocalizations {
  AppLocalizationsCa([String locale = 'ca']) : super(locale);

  @override
  String get menuHowToUse => 'Com utilitzar';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Aplicacions recomanades';

  @override
  String get cancel => 'Cancel·la';

  @override
  String get howToUse1Title => '1. Afegeix un assoliment';

  @override
  String get howToUse1Desc =>
      'Enregistreu el que heu aconseguit o el que us va fer feliç amb el botó \"+\" a la part inferior dreta de la pantalla superior.\nPodeu triar el títol, la data, la nota, així com una foto i el color i la forma del trofeu.';

  @override
  String get howToUse2Title => '2. Reordenar trofeus';

  @override
  String get howToUse2Desc =>
      'Podeu moure els trofeus que es mostren a la prestatgeria a qualsevol posició si els \"premeu llargament\" i els \"arrossegueu\".\nTambé podeu ordenar-los tots alhora des de \"Ordenar\" a la part superior dreta de la pantalla.';

  @override
  String get howToUse3Title => '3. Comparteix a SNS';

  @override
  String get howToUse3Desc =>
      'Toqueu un trofeu decorat per obrir la pantalla de detalls i compartir-lo a 𝕏 (abans Twitter), LINE, etc.\nTambé podeu desar i compartir tot el prestatge com a imatge des de la icona de la càmera a la part superior dreta de la pantalla superior.';

  @override
  String get howToUse4Title => '4. Personalitza les categories';

  @override
  String get howToUse4Desc =>
      'Podeu crear les vostres pròpies categories originals des del botó \"Edita\" a \"Categoria\" a la pantalla d\'afegir trofeus.\nTria les teves icones i colors preferits i gaudeix de l\'organització!';

  @override
  String get categoryWork => 'Treballar';

  @override
  String get categoryPrivate => 'Privat';

  @override
  String get skip => 'Pausa';

  @override
  String get next => 'Inicia';

  @override
  String get appPromoOpenError =>
      'No s\'ha pogut obrir la pàgina de la botiga.';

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
  String get notificationFinishedTitle =>
      'Temporitzador de Concentració Simple';

  @override
  String get notificationFinishedToBreakBody => 'Fem una pausa.';

  @override
  String get notificationFinishedToFocusBody =>
      'Comencem la següent sessió de concentració.';

  @override
  String get appTitle => 'Temporitzador de Concentració Simple';
}

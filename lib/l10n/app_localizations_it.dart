// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get menuHowToUse => 'Come usare';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'App consigliate';

  @override
  String get cancel => 'Annulla';

  @override
  String get howToUse1Title => '1. Aggiungi un obiettivo';

  @override
  String get howToUse1Desc =>
      'Registra ciò che hai raggiunto o ciò che ti ha reso felice utilizzando il pulsante \"+\" in basso a destra nella schermata in alto.\nÈ possibile scegliere il titolo, la data, il promemoria, nonché una foto e il colore e la forma del trofeo.';

  @override
  String get howToUse2Title => '2. Riorganizza i trofei';

  @override
  String get howToUse2Desc =>
      'Puoi spostare i trofei visualizzati sullo scaffale in qualsiasi posizione \"premendoli a lungo\" e \"trascinandoli\".\nPuoi anche ordinarli tutti in una volta da \"Ordina\" in alto a destra dello schermo.';

  @override
  String get howToUse3Title => '3. Condividi su SNS';

  @override
  String get howToUse3Desc =>
      'Tocca un trofeo decorato per aprire la schermata dei dettagli e condividerlo su (ex Twitter), LINE, ecc.\nPuoi anche salvare e condividere l\'intero ripiano come immagine dall\'icona della fotocamera in alto a destra dello schermo in alto.';

  @override
  String get howToUse4Title => 'Personalizza le categorie';

  @override
  String get howToUse4Desc =>
      'Puoi creare le tue categorie originali dal pulsante \"Modifica\" in \"Categoria\" nella schermata Aggiungi trofeo.\nScegli le tue icone e i tuoi colori preferiti e divertiti a organizzarti!';

  @override
  String get categoryWork => 'Lavoro';

  @override
  String get categoryPrivate => 'Privata';

  @override
  String get skip => 'Metti in pausa';

  @override
  String get next => 'Avvia';

  @override
  String get appPromoOpenError => 'Impossibile aprire la pagina dello store.';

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
  String get notificationFinishedTitle => 'Timer di Concentrazione Semplice';

  @override
  String get notificationFinishedToBreakBody => 'Facciamo una pausa.';

  @override
  String get notificationFinishedToFocusBody =>
      'Iniziamo la prossima sessione di concentrazione.';

  @override
  String get appTitle => 'Timer di Concentrazione Semplice';
}

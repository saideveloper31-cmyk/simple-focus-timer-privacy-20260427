// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get menuHowToUse => 'Cómo utilizar';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Apps recomendadas';

  @override
  String get cancel => 'Cancelar';

  @override
  String get howToUse1Title => '1. Añadir un logro';

  @override
  String get howToUse1Desc =>
      'Registra lo que has logrado usando el botón \'+\' en la parte inferior derecha.\nPuedes elegir el título, la fecha, una nota, una foto y el color y la forma del trofeo.';

  @override
  String get howToUse2Title => '2. Reorganizar trofeos';

  @override
  String get howToUse2Desc =>
      'Puedes mover los trofeos en el estante manteniendo pulsado y arrastrándolos.\nTambién puedes ordenarlos desde \'Ordenar\' en la parte superior derecha.';

  @override
  String get howToUse3Title => '3. Compartir en redes sociales';

  @override
  String get howToUse3Desc =>
      'Toca un trofeo para abrir la pantalla de detalles y compartirlo en 𝕏, LINE, etc.\nTambién puedes guardar y compartir todo el estante como imagen desde el icono de la cámara.';

  @override
  String get howToUse4Title => '4. Personalizar categorías';

  @override
  String get howToUse4Desc =>
      'Puedes crear tus propias categorías desde el botón \'Editar\' en \'Categoría\' al añadir un trofeo.\n¡Elige tus iconos y colores favoritos y diviértete organizando!';

  @override
  String get categoryWork => 'Trabajo';

  @override
  String get categoryPrivate => 'Privado';

  @override
  String get skip => 'Pausar';

  @override
  String get next => 'Iniciar';

  @override
  String get appPromoOpenError => 'No se pudo abrir la página de la tienda.';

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
  String get notificationFinishedToBreakBody => 'Tomemos un descanso.';

  @override
  String get notificationFinishedToFocusBody =>
      'Comencemos la siguiente sesión de enfoque.';

  @override
  String get appTitle => 'Temporizador de Enfoque Simple';
}

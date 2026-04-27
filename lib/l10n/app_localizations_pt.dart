// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get menuHowToUse => 'Como usar';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Apps Recomendados';

  @override
  String get cancel => 'Cancelar';

  @override
  String get howToUse1Title => '1. Adicionar uma conquista';

  @override
  String get howToUse1Desc =>
      'Registre o que você alcançou ou o que te fez feliz usando o botão \'+\' no canto inferior direito.\nVocê pode escolher o título, data, nota, bem como uma foto e a cor e formato do troféu.';

  @override
  String get howToUse2Title => '2. Reorganizar troféus';

  @override
  String get howToUse2Desc =>
      'Você pode mover troféus na prateleira para qualquer posição \'pressionando\' e \'arrastando\'.\nVocê também pode classificar todos de uma vez em \'Ordenar\' no canto superior direito.';

  @override
  String get howToUse3Title => '3. Compartilhar nas Redes Sociais';

  @override
  String get howToUse3Desc =>
      'Toque em um troféu decorado para abrir a tela de detalhes e compartilhar no 𝕏, LINE, etc.\nVocê também pode salvar e compartilhar toda a prateleira como uma imagem a partir do ícone da câmera.';

  @override
  String get howToUse4Title => '4. Personalizar categorias';

  @override
  String get howToUse4Desc =>
      'Você pode criar suas próprias categorias no botão \'Editar\' em \'Categoria\' na tela de adicionar troféu.\nEscolha seus ícones e cores favoritos e divirta-se organizando!';

  @override
  String get categoryWork => 'Trabalho';

  @override
  String get categoryPrivate => 'Privado';

  @override
  String get skip => 'Pausar';

  @override
  String get next => 'Iniciar';

  @override
  String get appPromoOpenError => 'Não foi possível abrir a página da loja.';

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
  String get notificationFinishedTitle => 'Timer de Foco Simples';

  @override
  String get notificationFinishedToBreakBody => 'Vamos fazer uma pausa.';

  @override
  String get notificationFinishedToFocusBody =>
      'Vamos iniciar a próxima sessão de foco.';

  @override
  String get appTitle => 'Timer de Foco Simples';
}

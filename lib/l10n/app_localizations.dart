import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_af.dart';
import 'app_localizations_ar.dart';
import 'app_localizations_bg.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_ca.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_et.dart';
import 'app_localizations_eu.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_gl.dart';
import 'app_localizations_he.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_kk.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_lt.dart';
import 'app_localizations_lv.dart';
import 'app_localizations_mk.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_sl.dart';
import 'app_localizations_sq.dart';
import 'app_localizations_sr.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tl.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_uz.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('af'),
    Locale('ar'),
    Locale('bg'),
    Locale('bn'),
    Locale('ca'),
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('es'),
    Locale('et'),
    Locale('eu'),
    Locale('fa'),
    Locale('fi'),
    Locale('fr'),
    Locale('gl'),
    Locale('he'),
    Locale('hi'),
    Locale('hr'),
    Locale('hu'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('kk'),
    Locale('ko'),
    Locale('lt'),
    Locale('lv'),
    Locale('mk'),
    Locale('ms'),
    Locale('nb'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('ru'),
    Locale('sk'),
    Locale('sl'),
    Locale('sq'),
    Locale('sr'),
    Locale('sv'),
    Locale('th'),
    Locale('tl'),
    Locale('tr'),
    Locale('uk'),
    Locale('ur'),
    Locale('uz'),
    Locale('vi'),
    Locale('zh'),
    Locale('zh', 'TW'),
  ];

  /// No description provided for @menuHowToUse.
  ///
  /// In en, this message translates to:
  /// **'How to use'**
  String get menuHowToUse;

  /// No description provided for @menuSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get menuSettings;

  /// No description provided for @menuRecommendedApps.
  ///
  /// In en, this message translates to:
  /// **'Recommended Apps'**
  String get menuRecommendedApps;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @howToUse1Title.
  ///
  /// In en, this message translates to:
  /// **'1. Choose a focus mode'**
  String get howToUse1Title;

  /// No description provided for @howToUse1Desc.
  ///
  /// In en, this message translates to:
  /// **'Use the switcher to choose Work (focus) or Private (break).\nThe timer duration is automatically set based on the selected mode.'**
  String get howToUse1Desc;

  /// No description provided for @howToUse2Title.
  ///
  /// In en, this message translates to:
  /// **'2. Start the timer'**
  String get howToUse2Title;

  /// No description provided for @howToUse2Desc.
  ///
  /// In en, this message translates to:
  /// **'Press play to start the countdown.\nUse the progress bar to check the current session status.'**
  String get howToUse2Desc;

  /// No description provided for @howToUse3Title.
  ///
  /// In en, this message translates to:
  /// **'3. Pause and resume'**
  String get howToUse3Title;

  /// No description provided for @howToUse3Desc.
  ///
  /// In en, this message translates to:
  /// **'Pause when you need a quick break, then resume anytime.\nThis keeps your session flexible without losing track.'**
  String get howToUse3Desc;

  /// No description provided for @howToUse4Title.
  ///
  /// In en, this message translates to:
  /// **'4. Reset for the next round'**
  String get howToUse4Title;

  /// No description provided for @howToUse4Desc.
  ///
  /// In en, this message translates to:
  /// **'Use reset to return the selected mode to its default time.\nSwitch modes and repeat focus and break cycles smoothly.'**
  String get howToUse4Desc;

  /// No description provided for @categoryWork.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get categoryWork;

  /// No description provided for @categoryPrivate.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get categoryPrivate;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get next;

  /// No description provided for @appPromoOpenError.
  ///
  /// In en, this message translates to:
  /// **'Could not open the store page.'**
  String get appPromoOpenError;

  /// No description provided for @screenshotCatchcopy.
  ///
  /// In en, this message translates to:
  /// **'集中と休憩を、ひとつのタイマーでシンプルに。'**
  String get screenshotCatchcopy;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsPreset255.
  ///
  /// In en, this message translates to:
  /// **'25 / 5'**
  String get settingsPreset255;

  /// No description provided for @settingsPreset5010.
  ///
  /// In en, this message translates to:
  /// **'50 / 10'**
  String get settingsPreset5010;

  /// No description provided for @settingsPreset153.
  ///
  /// In en, this message translates to:
  /// **'15 / 3'**
  String get settingsPreset153;

  /// No description provided for @settingsFocusMinutes.
  ///
  /// In en, this message translates to:
  /// **'Focus duration: {minutes} min'**
  String settingsFocusMinutes(int minutes);

  /// No description provided for @settingsBreakMinutes.
  ///
  /// In en, this message translates to:
  /// **'Break duration: {minutes} min'**
  String settingsBreakMinutes(int minutes);

  /// No description provided for @settingsEnableNotifications.
  ///
  /// In en, this message translates to:
  /// **'Enable notifications'**
  String get settingsEnableNotifications;

  /// No description provided for @settingsEnableBackground.
  ///
  /// In en, this message translates to:
  /// **'Keep running in background'**
  String get settingsEnableBackground;

  /// No description provided for @settingsEnableAmbientSound.
  ///
  /// In en, this message translates to:
  /// **'Ambient sound'**
  String get settingsEnableAmbientSound;

  /// No description provided for @settingsHourglassAppearance.
  ///
  /// In en, this message translates to:
  /// **'Hourglass appearance'**
  String get settingsHourglassAppearance;

  /// No description provided for @settingsHourglassClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get settingsHourglassClassic;

  /// No description provided for @settingsHourglassModern.
  ///
  /// In en, this message translates to:
  /// **'Modern'**
  String get settingsHourglassModern;

  /// No description provided for @settingsTimerAppearance.
  ///
  /// In en, this message translates to:
  /// **'Timer appearance'**
  String get settingsTimerAppearance;

  /// No description provided for @settingsTimerDigital.
  ///
  /// In en, this message translates to:
  /// **'Digital'**
  String get settingsTimerDigital;

  /// No description provided for @settingsTimerRing.
  ///
  /// In en, this message translates to:
  /// **'Ring'**
  String get settingsTimerRing;

  /// No description provided for @notificationRunningFocusTitle.
  ///
  /// In en, this message translates to:
  /// **'Focus Session'**
  String get notificationRunningFocusTitle;

  /// No description provided for @notificationRunningBreakTitle.
  ///
  /// In en, this message translates to:
  /// **'Break Session'**
  String get notificationRunningBreakTitle;

  /// No description provided for @notificationRunningBody.
  ///
  /// In en, this message translates to:
  /// **'Remaining {time}'**
  String notificationRunningBody(String time);

  /// No description provided for @notificationFinishedTitle.
  ///
  /// In en, this message translates to:
  /// **'Simple Focus Timer'**
  String get notificationFinishedTitle;

  /// No description provided for @notificationFinishedToBreakBody.
  ///
  /// In en, this message translates to:
  /// **'Let\'s take a break.'**
  String get notificationFinishedToBreakBody;

  /// No description provided for @notificationFinishedToFocusBody.
  ///
  /// In en, this message translates to:
  /// **'Let\'s start the next focus session.'**
  String get notificationFinishedToFocusBody;

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Simple Focus Timer'**
  String get appTitle;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'af',
    'ar',
    'bg',
    'bn',
    'ca',
    'cs',
    'da',
    'de',
    'el',
    'en',
    'es',
    'et',
    'eu',
    'fa',
    'fi',
    'fr',
    'gl',
    'he',
    'hi',
    'hr',
    'hu',
    'id',
    'it',
    'ja',
    'kk',
    'ko',
    'lt',
    'lv',
    'mk',
    'ms',
    'nb',
    'nl',
    'pl',
    'pt',
    'ro',
    'ru',
    'sk',
    'sl',
    'sq',
    'sr',
    'sv',
    'th',
    'tl',
    'tr',
    'uk',
    'ur',
    'uz',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'TW':
            return AppLocalizationsZhTw();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'af':
      return AppLocalizationsAf();
    case 'ar':
      return AppLocalizationsAr();
    case 'bg':
      return AppLocalizationsBg();
    case 'bn':
      return AppLocalizationsBn();
    case 'ca':
      return AppLocalizationsCa();
    case 'cs':
      return AppLocalizationsCs();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'et':
      return AppLocalizationsEt();
    case 'eu':
      return AppLocalizationsEu();
    case 'fa':
      return AppLocalizationsFa();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
    case 'gl':
      return AppLocalizationsGl();
    case 'he':
      return AppLocalizationsHe();
    case 'hi':
      return AppLocalizationsHi();
    case 'hr':
      return AppLocalizationsHr();
    case 'hu':
      return AppLocalizationsHu();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'kk':
      return AppLocalizationsKk();
    case 'ko':
      return AppLocalizationsKo();
    case 'lt':
      return AppLocalizationsLt();
    case 'lv':
      return AppLocalizationsLv();
    case 'mk':
      return AppLocalizationsMk();
    case 'ms':
      return AppLocalizationsMs();
    case 'nb':
      return AppLocalizationsNb();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sk':
      return AppLocalizationsSk();
    case 'sl':
      return AppLocalizationsSl();
    case 'sq':
      return AppLocalizationsSq();
    case 'sr':
      return AppLocalizationsSr();
    case 'sv':
      return AppLocalizationsSv();
    case 'th':
      return AppLocalizationsTh();
    case 'tl':
      return AppLocalizationsTl();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'ur':
      return AppLocalizationsUr();
    case 'uz':
      return AppLocalizationsUz();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}

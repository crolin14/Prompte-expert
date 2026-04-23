import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_pt.dart';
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
/// import 'generated/app_localizations.dart';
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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('pt'),
    Locale('zh'),
  ];

  /// No description provided for @app_title.
  ///
  /// In en, this message translates to:
  /// **'Prompt Expert'**
  String get app_title;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Prompt Expert'**
  String get welcome;

  /// No description provided for @select_language.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get select_language;

  /// No description provided for @nav_home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get nav_home;

  /// No description provided for @nav_generate.
  ///
  /// In en, this message translates to:
  /// **'Generate'**
  String get nav_generate;

  /// No description provided for @nav_history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get nav_history;

  /// No description provided for @nav_profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get nav_profile;

  /// No description provided for @nav_settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get nav_settings;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @prompt_generator.
  ///
  /// In en, this message translates to:
  /// **'Generator'**
  String get prompt_generator;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @security.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get security;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @help.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get help;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @privacy_policy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacy_policy;

  /// No description provided for @terms_of_service.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get terms_of_service;

  /// No description provided for @greeting_morning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get greeting_morning;

  /// No description provided for @greeting_evening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get greeting_evening;

  /// No description provided for @home_dashboard_title.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get home_dashboard_title;

  /// No description provided for @home_ready_to_create.
  ///
  /// In en, this message translates to:
  /// **'Ready to create?'**
  String get home_ready_to_create;

  /// No description provided for @home_last_creation.
  ///
  /// In en, this message translates to:
  /// **'LAST CREATION'**
  String get home_last_creation;

  /// No description provided for @home_untitled.
  ///
  /// In en, this message translates to:
  /// **'Untitled'**
  String get home_untitled;

  /// No description provided for @home_open_history.
  ///
  /// In en, this message translates to:
  /// **'OPEN HISTORY'**
  String get home_open_history;

  /// No description provided for @home_first_prompt.
  ///
  /// In en, this message translates to:
  /// **'Ready to forge your first super-prompt?'**
  String get home_first_prompt;

  /// No description provided for @home_new_generation.
  ///
  /// In en, this message translates to:
  /// **'NEW GENERATION'**
  String get home_new_generation;

  /// No description provided for @home_recommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended for you'**
  String get home_recommended;

  /// No description provided for @home_system_performance.
  ///
  /// In en, this message translates to:
  /// **'System Performance'**
  String get home_system_performance;

  /// No description provided for @home_prompt_gallery.
  ///
  /// In en, this message translates to:
  /// **'Prompt Gallery (Legends)'**
  String get home_prompt_gallery;

  /// No description provided for @home_quality_label.
  ///
  /// In en, this message translates to:
  /// **'QUALITY'**
  String get home_quality_label;

  /// No description provided for @home_prompts_label.
  ///
  /// In en, this message translates to:
  /// **'PROMPTS'**
  String get home_prompts_label;

  /// No description provided for @home_offline_banner.
  ///
  /// In en, this message translates to:
  /// **'Offline mode: sync suspended'**
  String get home_offline_banner;

  /// No description provided for @home_coming_soon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon: Direct model import!'**
  String get home_coming_soon;

  /// No description provided for @settings_appearance_section.
  ///
  /// In en, this message translates to:
  /// **'Appearance & Theme'**
  String get settings_appearance_section;

  /// No description provided for @settings_neon_theme.
  ///
  /// In en, this message translates to:
  /// **'Neon Ambiance'**
  String get settings_neon_theme;

  /// No description provided for @settings_language.
  ///
  /// In en, this message translates to:
  /// **'Interface Language'**
  String get settings_language;

  /// No description provided for @settings_pro_section.
  ///
  /// In en, this message translates to:
  /// **'Pro Mode – API Key'**
  String get settings_pro_section;

  /// No description provided for @settings_api_key.
  ///
  /// In en, this message translates to:
  /// **'Custom API Key'**
  String get settings_api_key;

  /// No description provided for @settings_api_key_configured.
  ///
  /// In en, this message translates to:
  /// **'● Configured (Custom)'**
  String get settings_api_key_configured;

  /// No description provided for @settings_api_key_not_configured.
  ///
  /// In en, this message translates to:
  /// **'Not configured (Free)'**
  String get settings_api_key_not_configured;

  /// No description provided for @settings_generation_section.
  ///
  /// In en, this message translates to:
  /// **'Prompt Generation'**
  String get settings_generation_section;

  /// No description provided for @settings_export_format.
  ///
  /// In en, this message translates to:
  /// **'Export Format'**
  String get settings_export_format;

  /// No description provided for @settings_prompt_precision.
  ///
  /// In en, this message translates to:
  /// **'Prompt Precision'**
  String get settings_prompt_precision;

  /// No description provided for @settings_system_section.
  ///
  /// In en, this message translates to:
  /// **'System Preferences'**
  String get settings_system_section;

  /// No description provided for @settings_notifications_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Generation alerts'**
  String get settings_notifications_subtitle;

  /// No description provided for @settings_autosave.
  ///
  /// In en, this message translates to:
  /// **'Auto-save'**
  String get settings_autosave;

  /// No description provided for @settings_autosave_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Local history'**
  String get settings_autosave_subtitle;

  /// No description provided for @settings_data_section.
  ///
  /// In en, this message translates to:
  /// **'Data & Sync'**
  String get settings_data_section;

  /// No description provided for @settings_export_data.
  ///
  /// In en, this message translates to:
  /// **'Export my data'**
  String get settings_export_data;

  /// No description provided for @settings_export_data_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Download a .json file'**
  String get settings_export_data_subtitle;

  /// No description provided for @settings_import_data.
  ///
  /// In en, this message translates to:
  /// **'Import a backup'**
  String get settings_import_data;

  /// No description provided for @settings_import_data_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Restore from .json'**
  String get settings_import_data_subtitle;

  /// No description provided for @settings_support_section.
  ///
  /// In en, this message translates to:
  /// **'Support & Legal'**
  String get settings_support_section;

  /// No description provided for @settings_help_center.
  ///
  /// In en, this message translates to:
  /// **'Help Center'**
  String get settings_help_center;

  /// No description provided for @settings_help_subtitle.
  ///
  /// In en, this message translates to:
  /// **'FAQ and support'**
  String get settings_help_subtitle;

  /// No description provided for @settings_version.
  ///
  /// In en, this message translates to:
  /// **'Version 1.0.0'**
  String get settings_version;

  /// No description provided for @settings_language_changed.
  ///
  /// In en, this message translates to:
  /// **'Language changed'**
  String get settings_language_changed;

  /// No description provided for @history_title.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history_title;

  /// No description provided for @history_saved_count.
  ///
  /// In en, this message translates to:
  /// **'{count} saved creations'**
  String history_saved_count(int count);

  /// No description provided for @history_search_hint.
  ///
  /// In en, this message translates to:
  /// **'Search...'**
  String get history_search_hint;

  /// No description provided for @history_empty_title.
  ///
  /// In en, this message translates to:
  /// **'No prompts yet'**
  String get history_empty_title;

  /// No description provided for @history_empty_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Your generated prompts will appear here.'**
  String get history_empty_subtitle;

  /// No description provided for @history_favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get history_favorites;

  /// No description provided for @history_all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get history_all;

  /// No description provided for @history_delete_confirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this prompt?'**
  String get history_delete_confirm;

  /// No description provided for @history_deleted.
  ///
  /// In en, this message translates to:
  /// **'Prompt deleted'**
  String get history_deleted;

  /// No description provided for @history_offline.
  ///
  /// In en, this message translates to:
  /// **'Offline mode: sync suspended'**
  String get history_offline;

  /// No description provided for @history_clear_all.
  ///
  /// In en, this message translates to:
  /// **'Clear all history?'**
  String get history_clear_all;

  /// No description provided for @history_clear_confirm.
  ///
  /// In en, this message translates to:
  /// **'Delete all'**
  String get history_clear_confirm;

  /// No description provided for @history_copied.
  ///
  /// In en, this message translates to:
  /// **'Copied!'**
  String get history_copied;

  /// No description provided for @history_filter_all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get history_filter_all;

  /// No description provided for @profile_title.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get profile_title;

  /// No description provided for @profile_prompts_generated.
  ///
  /// In en, this message translates to:
  /// **'Prompts Generated'**
  String get profile_prompts_generated;

  /// No description provided for @profile_snippets.
  ///
  /// In en, this message translates to:
  /// **'Snippets'**
  String get profile_snippets;

  /// No description provided for @profile_edit_profile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get profile_edit_profile;

  /// No description provided for @profile_snippets_title.
  ///
  /// In en, this message translates to:
  /// **'My Snippets'**
  String get profile_snippets_title;

  /// No description provided for @profile_snippets_empty.
  ///
  /// In en, this message translates to:
  /// **'No snippets yet'**
  String get profile_snippets_empty;

  /// No description provided for @profile_add_snippet.
  ///
  /// In en, this message translates to:
  /// **'Add a snippet'**
  String get profile_add_snippet;

  /// No description provided for @profile_language_title.
  ///
  /// In en, this message translates to:
  /// **'Interface Language'**
  String get profile_language_title;

  /// No description provided for @profile_logout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get profile_logout;

  /// No description provided for @profile_logout_confirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out?'**
  String get profile_logout_confirm;

  /// No description provided for @profile_level.
  ///
  /// In en, this message translates to:
  /// **'Level {level}'**
  String profile_level(int level);

  /// No description provided for @profile_storage.
  ///
  /// In en, this message translates to:
  /// **'{mb} MB used'**
  String profile_storage(String mb);

  /// No description provided for @generator_title.
  ///
  /// In en, this message translates to:
  /// **'Expert Generator'**
  String get generator_title;

  /// No description provided for @generator_config_tab.
  ///
  /// In en, this message translates to:
  /// **'Configuration'**
  String get generator_config_tab;

  /// No description provided for @generator_result_tab.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get generator_result_tab;

  /// No description provided for @generator_generate_btn.
  ///
  /// In en, this message translates to:
  /// **'Generate Expert Prompt'**
  String get generator_generate_btn;

  /// No description provided for @generator_idea_label.
  ///
  /// In en, this message translates to:
  /// **'Main Idea'**
  String get generator_idea_label;

  /// No description provided for @generator_context_label.
  ///
  /// In en, this message translates to:
  /// **'Context'**
  String get generator_context_label;

  /// No description provided for @generator_audience_label.
  ///
  /// In en, this message translates to:
  /// **'Audience'**
  String get generator_audience_label;

  /// No description provided for @generator_result_title.
  ///
  /// In en, this message translates to:
  /// **'Expert Result'**
  String get generator_result_title;

  /// No description provided for @generator_copy.
  ///
  /// In en, this message translates to:
  /// **'Copy prompt'**
  String get generator_copy;

  /// No description provided for @generator_copied.
  ///
  /// In en, this message translates to:
  /// **'Copied!'**
  String get generator_copied;

  /// No description provided for @generator_no_result.
  ///
  /// In en, this message translates to:
  /// **'No prompt generated yet.'**
  String get generator_no_result;

  /// No description provided for @generator_share.
  ///
  /// In en, this message translates to:
  /// **'Look at this super prompt generated with Prompt Expert App! 🚀'**
  String get generator_share;

  /// No description provided for @dialog_language_changed.
  ///
  /// In en, this message translates to:
  /// **'Language changed'**
  String get dialog_language_changed;

  /// No description provided for @dialog_language_changed_msg.
  ///
  /// In en, this message translates to:
  /// **'The interface is now in {lang}'**
  String dialog_language_changed_msg(String lang);

  /// No description provided for @dialog_key_saved.
  ///
  /// In en, this message translates to:
  /// **'Key saved'**
  String get dialog_key_saved;

  /// No description provided for @dialog_key_saved_msg.
  ///
  /// In en, this message translates to:
  /// **'Your API key has been stored securely.'**
  String get dialog_key_saved_msg;

  /// No description provided for @dialog_key_deleted.
  ///
  /// In en, this message translates to:
  /// **'Key deleted'**
  String get dialog_key_deleted;

  /// No description provided for @dialog_key_deleted_msg.
  ///
  /// In en, this message translates to:
  /// **'Back to the default free key.'**
  String get dialog_key_deleted_msg;

  /// No description provided for @dialog_export_title.
  ///
  /// In en, this message translates to:
  /// **'Export data'**
  String get dialog_export_title;

  /// No description provided for @dialog_export_msg.
  ///
  /// In en, this message translates to:
  /// **'A .json file containing all your prompts and snippets will be generated.'**
  String get dialog_export_msg;

  /// No description provided for @dialog_export_btn.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get dialog_export_btn;

  /// No description provided for @dialog_import_title.
  ///
  /// In en, this message translates to:
  /// **'Import a backup'**
  String get dialog_import_title;

  /// No description provided for @dialog_import_msg.
  ///
  /// In en, this message translates to:
  /// **'Data from the selected file will be added to your current history (no deletion).'**
  String get dialog_import_msg;

  /// No description provided for @dialog_import_btn.
  ///
  /// In en, this message translates to:
  /// **'Choose a file'**
  String get dialog_import_btn;

  /// No description provided for @dialog_export_success.
  ///
  /// In en, this message translates to:
  /// **'Export successful'**
  String get dialog_export_success;

  /// No description provided for @dialog_import_success.
  ///
  /// In en, this message translates to:
  /// **'Import successful'**
  String get dialog_import_success;

  /// No description provided for @dialog_export_error.
  ///
  /// In en, this message translates to:
  /// **'Export error'**
  String get dialog_export_error;

  /// No description provided for @dialog_import_error.
  ///
  /// In en, this message translates to:
  /// **'Import error'**
  String get dialog_import_error;

  /// No description provided for @auth_welcome_back.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get auth_welcome_back;

  /// No description provided for @auth_create_workstation.
  ///
  /// In en, this message translates to:
  /// **'Create your workstation'**
  String get auth_create_workstation;

  /// No description provided for @auth_login_title.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get auth_login_title;

  /// No description provided for @auth_register_title.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get auth_register_title;

  /// No description provided for @auth_google_btn.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get auth_google_btn;

  /// No description provided for @auth_forgot_password.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get auth_forgot_password;

  /// No description provided for @auth_no_account.
  ///
  /// In en, this message translates to:
  /// **'No account?'**
  String get auth_no_account;

  /// No description provided for @auth_already_account.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get auth_already_account;

  /// No description provided for @auth_accept_terms.
  ///
  /// In en, this message translates to:
  /// **'I accept the terms of service'**
  String get auth_accept_terms;

  /// No description provided for @auth_email_invalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid email'**
  String get auth_email_invalid;

  /// No description provided for @auth_password_min.
  ///
  /// In en, this message translates to:
  /// **'6 chars min'**
  String get auth_password_min;

  /// No description provided for @auth_enter_email_reset.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email to reset your password'**
  String get auth_enter_email_reset;

  /// No description provided for @auth_reset_email_sent.
  ///
  /// In en, this message translates to:
  /// **'Reset email sent'**
  String get auth_reset_email_sent;

  /// No description provided for @auth_terms_required.
  ///
  /// In en, this message translates to:
  /// **'Please accept the terms of service'**
  String get auth_terms_required;

  /// No description provided for @common_loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get common_loading;

  /// No description provided for @common_retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get common_retry;

  /// No description provided for @common_close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get common_close;

  /// No description provided for @common_confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get common_confirm;

  /// No description provided for @common_ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get common_ok;

  /// No description provided for @common_search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get common_search;

  /// No description provided for @common_new.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get common_new;

  /// No description provided for @common_send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get common_send;

  /// No description provided for @common_yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get common_yes;

  /// No description provided for @common_no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get common_no;

  /// No description provided for @gen_your_idea.
  ///
  /// In en, this message translates to:
  /// **'YOUR IDEA'**
  String get gen_your_idea;

  /// No description provided for @gen_add_snippet.
  ///
  /// In en, this message translates to:
  /// **'Add a snippet'**
  String get gen_add_snippet;

  /// No description provided for @gen_describe_project.
  ///
  /// In en, this message translates to:
  /// **'Describe your project or dictate your brainstorm...'**
  String get gen_describe_project;

  /// No description provided for @gen_expertise_title.
  ///
  /// In en, this message translates to:
  /// **'JOB EXPERTISE'**
  String get gen_expertise_title;

  /// No description provided for @gen_search_job.
  ///
  /// In en, this message translates to:
  /// **'Search a job...'**
  String get gen_search_job;

  /// No description provided for @gen_context_target.
  ///
  /// In en, this message translates to:
  /// **'CONTEXT & TARGET'**
  String get gen_context_target;

  /// No description provided for @gen_add_snippet_context.
  ///
  /// In en, this message translates to:
  /// **'Add a snippet to context'**
  String get gen_add_snippet_context;

  /// No description provided for @gen_context_hint.
  ///
  /// In en, this message translates to:
  /// **'Project, domain...'**
  String get gen_context_hint;

  /// No description provided for @gen_audience_hint.
  ///
  /// In en, this message translates to:
  /// **'Who is the result for?'**
  String get gen_audience_hint;

  /// No description provided for @gen_constraints_hint.
  ///
  /// In en, this message translates to:
  /// **'Ex: No technical jargon...'**
  String get gen_constraints_hint;

  /// No description provided for @gen_exclusions_hint.
  ///
  /// In en, this message translates to:
  /// **'Ex: Do not mention brands...'**
  String get gen_exclusions_hint;

  /// No description provided for @gen_context_label.
  ///
  /// In en, this message translates to:
  /// **'Context'**
  String get gen_context_label;

  /// No description provided for @gen_audience_label.
  ///
  /// In en, this message translates to:
  /// **'Audience'**
  String get gen_audience_label;

  /// No description provided for @gen_constraints_label.
  ///
  /// In en, this message translates to:
  /// **'Constraints'**
  String get gen_constraints_label;

  /// No description provided for @gen_exclusions_label.
  ///
  /// In en, this message translates to:
  /// **'Exclusions (DO NOT)'**
  String get gen_exclusions_label;

  /// No description provided for @gen_additional_options.
  ///
  /// In en, this message translates to:
  /// **'ADDITIONAL OPTIONS'**
  String get gen_additional_options;

  /// No description provided for @gen_include_examples.
  ///
  /// In en, this message translates to:
  /// **'Include examples'**
  String get gen_include_examples;

  /// No description provided for @gen_include_steps.
  ///
  /// In en, this message translates to:
  /// **'Include steps'**
  String get gen_include_steps;

  /// No description provided for @gen_include_best_practices.
  ///
  /// In en, this message translates to:
  /// **'Include best practices'**
  String get gen_include_best_practices;

  /// No description provided for @gen_output_options.
  ///
  /// In en, this message translates to:
  /// **'OUTPUT OPTIONS'**
  String get gen_output_options;

  /// No description provided for @gen_format_label.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get gen_format_label;

  /// No description provided for @gen_tone_label.
  ///
  /// In en, this message translates to:
  /// **'Tone'**
  String get gen_tone_label;

  /// No description provided for @gen_length_label.
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get gen_length_label;

  /// No description provided for @gen_generate_prompt.
  ///
  /// In en, this message translates to:
  /// **'GENERATE PROMPT'**
  String get gen_generate_prompt;

  /// No description provided for @gen_variants.
  ///
  /// In en, this message translates to:
  /// **'VARIANTS'**
  String get gen_variants;

  /// No description provided for @gen_playground.
  ///
  /// In en, this message translates to:
  /// **'AI PLAYGROUND'**
  String get gen_playground;

  /// No description provided for @gen_share_image.
  ///
  /// In en, this message translates to:
  /// **'SHARE IMAGE'**
  String get gen_share_image;

  /// No description provided for @gen_generate_pdf.
  ///
  /// In en, this message translates to:
  /// **'GENERATE PDF'**
  String get gen_generate_pdf;

  /// No description provided for @gen_complete_idea.
  ///
  /// In en, this message translates to:
  /// **'Complete your idea.'**
  String get gen_complete_idea;

  /// No description provided for @gen_generation_failed.
  ///
  /// In en, this message translates to:
  /// **'Generation failed.'**
  String get gen_generation_failed;

  /// No description provided for @gen_generating_image.
  ///
  /// In en, this message translates to:
  /// **'Generating image...'**
  String get gen_generating_image;

  /// No description provided for @gen_image_error.
  ///
  /// In en, this message translates to:
  /// **'Error capturing image.'**
  String get gen_image_error;

  /// No description provided for @gen_no_prompt_test.
  ///
  /// In en, this message translates to:
  /// **'No prompt to test.'**
  String get gen_no_prompt_test;

  /// No description provided for @gen_ai_vocal_analysis.
  ///
  /// In en, this message translates to:
  /// **'AI vocal analysis...'**
  String get gen_ai_vocal_analysis;

  /// No description provided for @gen_brainstorm_error.
  ///
  /// In en, this message translates to:
  /// **'Brainstorm error.'**
  String get gen_brainstorm_error;

  /// No description provided for @gen_mic_required.
  ///
  /// In en, this message translates to:
  /// **'Mic access required.'**
  String get gen_mic_required;

  /// No description provided for @gen_vocal_unavailable.
  ///
  /// In en, this message translates to:
  /// **'Voice service unavailable.'**
  String get gen_vocal_unavailable;

  /// No description provided for @gen_tag_limit.
  ///
  /// In en, this message translates to:
  /// **'Tag limit of 4 reached'**
  String get gen_tag_limit;

  /// No description provided for @gen_filter_tags.
  ///
  /// In en, this message translates to:
  /// **'Filter tags...'**
  String get gen_filter_tags;

  /// No description provided for @gen_delete_variable.
  ///
  /// In en, this message translates to:
  /// **'Delete variable {name}'**
  String gen_delete_variable(String name);

  /// No description provided for @gen_variable_content.
  ///
  /// In en, this message translates to:
  /// **'Content for {name}...'**
  String gen_variable_content(String name);

  /// No description provided for @gen_smart_variables.
  ///
  /// In en, this message translates to:
  /// **'SMART VARIABLES'**
  String get gen_smart_variables;

  /// No description provided for @gen_snippet_new.
  ///
  /// In en, this message translates to:
  /// **'New snippet'**
  String get gen_snippet_new;

  /// No description provided for @gen_snippet_title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get gen_snippet_title;

  /// No description provided for @gen_snippet_content.
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get gen_snippet_content;

  /// No description provided for @gen_snippet_empty.
  ///
  /// In en, this message translates to:
  /// **'Empty'**
  String get gen_snippet_empty;

  /// No description provided for @gen_generated_with.
  ///
  /// In en, this message translates to:
  /// **'Generated with Prompt Expert App'**
  String get gen_generated_with;

  /// No description provided for @gen_ask_prompt.
  ///
  /// In en, this message translates to:
  /// **'Ask a question about your prompt...'**
  String get gen_ask_prompt;

  /// No description provided for @gen_connection_error.
  ///
  /// In en, this message translates to:
  /// **'Connection error. Please try again.'**
  String get gen_connection_error;

  /// No description provided for @gen_test_prompt_live.
  ///
  /// In en, this message translates to:
  /// **'Test your prompt live'**
  String get gen_test_prompt_live;

  /// No description provided for @gen_system_prompt_info.
  ///
  /// In en, this message translates to:
  /// **'The generated prompt is configured as a strict instruction (System Prompt).'**
  String get gen_system_prompt_info;

  /// No description provided for @profile_library.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get profile_library;

  /// No description provided for @profile_preferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get profile_preferences;

  /// No description provided for @profile_danger_zone.
  ///
  /// In en, this message translates to:
  /// **'Danger Zone'**
  String get profile_danger_zone;

  /// No description provided for @profile_delete_account.
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get profile_delete_account;

  /// No description provided for @profile_delete_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Irreversible action'**
  String get profile_delete_subtitle;

  /// No description provided for @profile_activity_7days.
  ///
  /// In en, this message translates to:
  /// **'ACTIVITY LAST 7 DAYS'**
  String get profile_activity_7days;

  /// No description provided for @profile_expertise_badges.
  ///
  /// In en, this message translates to:
  /// **'EXPERTISE BADGES'**
  String get profile_expertise_badges;

  /// No description provided for @profile_snippets_saved.
  ///
  /// In en, this message translates to:
  /// **'{count} SNIPPETS SAVED'**
  String profile_snippets_saved(int count);

  /// No description provided for @profile_manage.
  ///
  /// In en, this message translates to:
  /// **'MANAGE'**
  String get profile_manage;

  /// No description provided for @profile_my_library.
  ///
  /// In en, this message translates to:
  /// **'MY LIBRARY'**
  String get profile_my_library;

  /// No description provided for @profile_library_empty.
  ///
  /// In en, this message translates to:
  /// **'Library empty'**
  String get profile_library_empty;

  /// No description provided for @profile_library_empty_sub.
  ///
  /// In en, this message translates to:
  /// **'Create reusable snippets to save time during future prompt generation.'**
  String get profile_library_empty_sub;

  /// No description provided for @profile_choose_avatar.
  ///
  /// In en, this message translates to:
  /// **'CHOOSE EXPERT AVATAR'**
  String get profile_choose_avatar;

  /// No description provided for @profile_avatar_updated.
  ///
  /// In en, this message translates to:
  /// **'Avatar updated'**
  String get profile_avatar_updated;

  /// No description provided for @profile_edit_name.
  ///
  /// In en, this message translates to:
  /// **'Edit name'**
  String get profile_edit_name;

  /// No description provided for @profile_new_name.
  ///
  /// In en, this message translates to:
  /// **'New name'**
  String get profile_new_name;

  /// No description provided for @profile_name_updated.
  ///
  /// In en, this message translates to:
  /// **'Name updated'**
  String get profile_name_updated;

  /// No description provided for @profile_notifications_on.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get profile_notifications_on;

  /// No description provided for @profile_notifications_off.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get profile_notifications_off;

  /// No description provided for @profile_language_label.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get profile_language_label;

  /// No description provided for @profile_clear_cache.
  ///
  /// In en, this message translates to:
  /// **'Clear cache'**
  String get profile_clear_cache;

  /// No description provided for @profile_clear_cache_sub.
  ///
  /// In en, this message translates to:
  /// **'Free up space'**
  String get profile_clear_cache_sub;

  /// No description provided for @profile_clear_cache_confirm.
  ///
  /// In en, this message translates to:
  /// **'Clear cache?'**
  String get profile_clear_cache_confirm;

  /// No description provided for @profile_cache_cleared.
  ///
  /// In en, this message translates to:
  /// **'Cache cleared'**
  String get profile_cache_cleared;

  /// No description provided for @profile_logout_question.
  ///
  /// In en, this message translates to:
  /// **'Log out?'**
  String get profile_logout_question;

  /// No description provided for @profile_level_label.
  ///
  /// In en, this message translates to:
  /// **'LEVEL'**
  String get profile_level_label;

  /// No description provided for @profile_cloud_label.
  ///
  /// In en, this message translates to:
  /// **'CLOUD'**
  String get profile_cloud_label;

  /// No description provided for @settings_ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get settings_ok;

  /// No description provided for @settings_language_title.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settings_language_title;

  /// No description provided for @settings_format_title.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get settings_format_title;

  /// No description provided for @settings_precision_title.
  ///
  /// In en, this message translates to:
  /// **'Precision'**
  String get settings_precision_title;

  /// No description provided for @settings_theme_neon.
  ///
  /// In en, this message translates to:
  /// **'Neon Ambiance'**
  String get settings_theme_neon;

  /// No description provided for @settings_api_custom.
  ///
  /// In en, this message translates to:
  /// **'Custom API Key'**
  String get settings_api_custom;

  /// No description provided for @settings_btn_delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get settings_btn_delete;

  /// No description provided for @settings_btn_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get settings_btn_cancel;

  /// No description provided for @settings_btn_save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get settings_btn_save;

  /// No description provided for @settings_export_title.
  ///
  /// In en, this message translates to:
  /// **'Export Data'**
  String get settings_export_title;

  /// No description provided for @settings_btn_export.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get settings_btn_export;

  /// No description provided for @settings_btn_choose_file.
  ///
  /// In en, this message translates to:
  /// **'Choose File'**
  String get settings_btn_choose_file;

  /// No description provided for @gen_pro_workstation.
  ///
  /// In en, this message translates to:
  /// **'PRO WORKSTATION'**
  String get gen_pro_workstation;

  /// No description provided for @gen_analytical_power.
  ///
  /// In en, this message translates to:
  /// **'ANALYTICAL POWER'**
  String get gen_analytical_power;

  /// No description provided for @gen_smart_fields.
  ///
  /// In en, this message translates to:
  /// **'SMART FIELDS'**
  String get gen_smart_fields;

  /// No description provided for @gen_snippets_title.
  ///
  /// In en, this message translates to:
  /// **'SNIPPETS'**
  String get gen_snippets_title;

  /// No description provided for @gen_snippets_empty.
  ///
  /// In en, this message translates to:
  /// **'Empty'**
  String get gen_snippets_empty;

  /// No description provided for @gen_new.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get gen_new;

  /// No description provided for @gen_snippet_title_label.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get gen_snippet_title_label;

  /// No description provided for @gen_snippet_content_label.
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get gen_snippet_content_label;

  /// No description provided for @gen_pdf_report_title.
  ///
  /// In en, this message translates to:
  /// **'Prompt Expert - Report'**
  String get gen_pdf_report_title;

  /// No description provided for @profile_storage_used.
  ///
  /// In en, this message translates to:
  /// **'Space Used'**
  String get profile_storage_used;

  /// No description provided for @profile_error_saving.
  ///
  /// In en, this message translates to:
  /// **'An error occurred during save'**
  String get profile_error_saving;

  /// No description provided for @help_fill_fields.
  ///
  /// In en, this message translates to:
  /// **'Please fill in all fields'**
  String get help_fill_fields;

  /// No description provided for @help_request_sent.
  ///
  /// In en, this message translates to:
  /// **'Request sent successfully!'**
  String get help_request_sent;

  /// No description provided for @diag_title.
  ///
  /// In en, this message translates to:
  /// **'Diagnostic'**
  String get diag_title;

  /// No description provided for @diag_refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get diag_refresh;

  /// No description provided for @diag_reset_onboarding.
  ///
  /// In en, this message translates to:
  /// **'Reset Onboarding'**
  String get diag_reset_onboarding;

  /// No description provided for @help_center_title.
  ///
  /// In en, this message translates to:
  /// **'Help Center'**
  String get help_center_title;

  /// No description provided for @help_search_hint.
  ///
  /// In en, this message translates to:
  /// **'Search in help...'**
  String get help_search_hint;

  /// No description provided for @help_faq_title.
  ///
  /// In en, this message translates to:
  /// **'Frequently Asked Questions'**
  String get help_faq_title;

  /// No description provided for @help_contact_title.
  ///
  /// In en, this message translates to:
  /// **'Contact Form'**
  String get help_contact_title;

  /// No description provided for @help_label_subject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get help_label_subject;

  /// No description provided for @help_hint_subject.
  ///
  /// In en, this message translates to:
  /// **'Briefly describe your request'**
  String get help_hint_subject;

  /// No description provided for @help_label_email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get help_label_email;

  /// No description provided for @help_label_message.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get help_label_message;

  /// No description provided for @help_hint_message.
  ///
  /// In en, this message translates to:
  /// **'Describe your problem or question in detail...'**
  String get help_hint_message;

  /// No description provided for @help_btn_send.
  ///
  /// In en, this message translates to:
  /// **'Send Request'**
  String get help_btn_send;

  /// No description provided for @help_support_email_title.
  ///
  /// In en, this message translates to:
  /// **'Support Email'**
  String get help_support_email_title;

  /// No description provided for @help_response_time.
  ///
  /// In en, this message translates to:
  /// **'Response within 24 business hours'**
  String get help_response_time;

  /// No description provided for @storage_mgmt_title.
  ///
  /// In en, this message translates to:
  /// **'Storage Management'**
  String get storage_mgmt_title;

  /// No description provided for @storage_local_title.
  ///
  /// In en, this message translates to:
  /// **'Local Storage'**
  String get storage_local_title;

  /// No description provided for @storage_local_desc.
  ///
  /// In en, this message translates to:
  /// **'Contains your immediate history and preferences.'**
  String get storage_local_desc;

  /// No description provided for @storage_cache_title.
  ///
  /// In en, this message translates to:
  /// **'Image Cache'**
  String get storage_cache_title;

  /// No description provided for @storage_cache_desc.
  ///
  /// In en, this message translates to:
  /// **'Temporary images and avatars.'**
  String get storage_cache_desc;

  /// No description provided for @storage_btn_clear.
  ///
  /// In en, this message translates to:
  /// **'CLEAR'**
  String get storage_btn_clear;

  /// No description provided for @storage_btn_clear_all.
  ///
  /// In en, this message translates to:
  /// **'CLEAR ALL'**
  String get storage_btn_clear_all;

  /// No description provided for @profile_form_complete_title.
  ///
  /// In en, this message translates to:
  /// **'Complete Profile'**
  String get profile_form_complete_title;

  /// No description provided for @profile_form_edit_title.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get profile_form_edit_title;

  /// No description provided for @profile_form_first_name.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get profile_form_first_name;

  /// No description provided for @profile_form_last_name.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get profile_form_last_name;

  /// No description provided for @profile_form_username.
  ///
  /// In en, this message translates to:
  /// **'Username (@)'**
  String get profile_form_username;

  /// No description provided for @profile_form_username_hint.
  ///
  /// In en, this message translates to:
  /// **'username'**
  String get profile_form_username_hint;

  /// No description provided for @profile_form_username_taken.
  ///
  /// In en, this message translates to:
  /// **'This username is already taken'**
  String get profile_form_username_taken;

  /// No description provided for @profile_form_required.
  ///
  /// In en, this message translates to:
  /// **'Field required'**
  String get profile_form_required;

  /// No description provided for @profile_form_min_chars.
  ///
  /// In en, this message translates to:
  /// **'3 characters minimum'**
  String get profile_form_min_chars;

  /// No description provided for @profile_form_save_btn.
  ///
  /// In en, this message translates to:
  /// **'SAVE'**
  String get profile_form_save_btn;

  /// No description provided for @profile_form_skip_btn.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get profile_form_skip_btn;

  /// No description provided for @profile_form_username_help.
  ///
  /// In en, this message translates to:
  /// **'Only letters, numbers and underscore (_)'**
  String get profile_form_username_help;

  /// No description provided for @profile_form_initial_desc.
  ///
  /// In en, this message translates to:
  /// **'Tell us more about yourself to personalize your experience.'**
  String get profile_form_initial_desc;

  /// No description provided for @profile_form_edit_desc.
  ///
  /// In en, this message translates to:
  /// **'Update your personal information.'**
  String get profile_form_edit_desc;

  /// No description provided for @diag_system_status.
  ///
  /// In en, this message translates to:
  /// **'System Status'**
  String get diag_system_status;

  /// No description provided for @diag_onboarding_reset_msg.
  ///
  /// In en, this message translates to:
  /// **'Onboarding reset'**
  String get diag_onboarding_reset_msg;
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
    'ar',
    'de',
    'en',
    'es',
    'fr',
    'it',
    'pt',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'pt':
      return AppLocalizationsPt();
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

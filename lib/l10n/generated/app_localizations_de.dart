// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get app_title => 'Prompt Expert';

  @override
  String get welcome => 'Willkommen bei Prompt Expert';

  @override
  String get select_language => 'Sprache auswählen';

  @override
  String get nav_home => 'Start';

  @override
  String get nav_generate => 'Generieren';

  @override
  String get nav_history => 'Verlauf';

  @override
  String get nav_profile => 'Profil';

  @override
  String get nav_settings => 'Einstellungen';

  @override
  String get home => 'Start';

  @override
  String get settings => 'Einstellungen';

  @override
  String get profile => 'Profil';

  @override
  String get description => 'Beschreibung';

  @override
  String get login => 'Anmelden';

  @override
  String get register => 'Registrieren';

  @override
  String get email => 'E-Mail';

  @override
  String get password => 'Passwort';

  @override
  String get logout => 'Abmelden';

  @override
  String get prompt_generator => 'Generator';

  @override
  String get history => 'Verlauf';

  @override
  String get save => 'Speichern';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get delete => 'Löschen';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get error => 'Fehler';

  @override
  String get success => 'Erfolg';

  @override
  String get account => 'Konto';

  @override
  String get security => 'Sicherheit';

  @override
  String get notifications => 'Benachrichtigungen';

  @override
  String get appearance => 'Erscheinungsbild';

  @override
  String get help => 'Hilfe';

  @override
  String get about => 'Über uns';

  @override
  String get privacy_policy => 'Datenschutzerklärung';

  @override
  String get terms_of_service => 'Nutzungsbedingungen';

  @override
  String get greeting_morning => 'Guten Morgen';

  @override
  String get greeting_evening => 'Guten Abend';

  @override
  String get home_dashboard_title => 'Dashboard';

  @override
  String get home_ready_to_create => 'Bereit zum Erstellen?';

  @override
  String get home_last_creation => 'LETZTE ERSTELLUNG';

  @override
  String get home_untitled => 'Ohne Titel';

  @override
  String get home_open_history => 'VERLAUF ÖFFNEN';

  @override
  String get home_first_prompt =>
      'Bereit, deinen ersten Super-Prompt zu schmieden?';

  @override
  String get home_new_generation => 'NEUE GENERIERUNG';

  @override
  String get home_recommended => 'Für dich empfohlen';

  @override
  String get home_system_performance => 'Systemleistung';

  @override
  String get home_prompt_gallery => 'Prompt-Galerie (Legenden)';

  @override
  String get home_quality_label => 'QUALITÄT';

  @override
  String get home_prompts_label => 'PROMPTS';

  @override
  String get home_offline_banner =>
      'Offline-Modus: Synchronisierung ausgesetzt';

  @override
  String get home_coming_soon => 'Demnächst: Direkter Modellimport!';

  @override
  String get settings_appearance_section => 'Erscheinungsbild & Thema';

  @override
  String get settings_neon_theme => 'Neon-Ambiente';

  @override
  String get settings_language => 'Interface-Sprache';

  @override
  String get settings_pro_section => 'Pro-Modus – API-Schlüssel';

  @override
  String get settings_api_key => 'Eigener API-Schlüssel';

  @override
  String get settings_api_key_configured => '● Konfiguriert (Eigen)';

  @override
  String get settings_api_key_not_configured =>
      'Nicht konfiguriert (Kostenlos)';

  @override
  String get settings_generation_section => 'Prompt-Generierung';

  @override
  String get settings_export_format => 'Exportformat';

  @override
  String get settings_prompt_precision => 'Prompt-Präzision';

  @override
  String get settings_system_section => 'Systemeinstellungen';

  @override
  String get settings_notifications_subtitle => 'Generierungs-Alarme';

  @override
  String get settings_autosave => 'Autom. Speichern';

  @override
  String get settings_autosave_subtitle => 'Lokaler Verlauf';

  @override
  String get settings_data_section => 'Daten & Sync';

  @override
  String get settings_export_data => 'Meine Daten exportieren';

  @override
  String get settings_export_data_subtitle => 'Eine .json Datei herunterladen';

  @override
  String get settings_import_data => 'Backup importieren';

  @override
  String get settings_import_data_subtitle => 'Aus .json wiederherstellen';

  @override
  String get settings_support_section => 'Support & Rechtliches';

  @override
  String get settings_help_center => 'Hilfe-Center';

  @override
  String get settings_help_subtitle => 'FAQ und Support';

  @override
  String get settings_version => 'Version 1.0.0';

  @override
  String get settings_language_changed => 'Sprache geändert';

  @override
  String get history_title => 'Verlauf';

  @override
  String history_saved_count(int count) {
    return '$count gespeicherte Kreationen';
  }

  @override
  String get history_search_hint => 'Suchen...';

  @override
  String get history_empty_title => 'Noch keine Prompts';

  @override
  String get history_empty_subtitle =>
      'Deine generierten Prompts erscheinen hier.';

  @override
  String get history_favorites => 'Favoriten';

  @override
  String get history_all => 'Alle';

  @override
  String get history_delete_confirm => 'Diesen Prompt löschen?';

  @override
  String get history_deleted => 'Prompt gelöscht';

  @override
  String get history_offline => 'Offline-Modus: Synchronisierung ausgesetzt';

  @override
  String get history_clear_all => 'Gesamten Verlauf löschen?';

  @override
  String get history_clear_confirm => 'Alle löschen';

  @override
  String get history_copied => 'Kopiert!';

  @override
  String get history_filter_all => 'Alle';

  @override
  String get profile_title => 'Mein Profil';

  @override
  String get profile_prompts_generated => 'Generierte Prompts';

  @override
  String get profile_snippets => 'Snippets';

  @override
  String get profile_edit_profile => 'Profil bearbeiten';

  @override
  String get profile_snippets_title => 'Meine Snippets';

  @override
  String get profile_snippets_empty => 'Noch keine Snippets';

  @override
  String get profile_add_snippet => 'Snippet hinzufügen';

  @override
  String get profile_language_title => 'Interface-Sprache';

  @override
  String get profile_logout => 'Abmelden';

  @override
  String get profile_logout_confirm => 'Möchtest du dich wirklich abmelden?';

  @override
  String profile_level(int level) {
    return 'Level $level';
  }

  @override
  String profile_storage(String mb) {
    return '$mb MB verwendet';
  }

  @override
  String get generator_title => 'Experten-Generator';

  @override
  String get generator_config_tab => 'Konfiguration';

  @override
  String get generator_result_tab => 'Ergebnis';

  @override
  String get generator_generate_btn => 'Experten-Prompt generieren';

  @override
  String get generator_idea_label => 'Hauptidee';

  @override
  String get generator_context_label => 'Kontext';

  @override
  String get generator_audience_label => 'Zielgruppe';

  @override
  String get generator_result_title => 'Experten-Ergebnis';

  @override
  String get generator_copy => 'Prompt kopieren';

  @override
  String get generator_copied => 'Kopiert!';

  @override
  String get generator_no_result => 'Noch kein Prompt generiert.';

  @override
  String get generator_share =>
      'Sieh dir diesen Super-Prompt an, der mit der Prompt Expert App generiert wurde! 🚀';

  @override
  String get dialog_language_changed => 'Sprache geändert';

  @override
  String dialog_language_changed_msg(String lang) {
    return 'Das Interface ist jetzt auf $lang';
  }

  @override
  String get dialog_key_saved => 'Schlüssel gespeichert';

  @override
  String get dialog_key_saved_msg =>
      'Dein API-Schlüssel wurde sicher gespeichert.';

  @override
  String get dialog_key_deleted => 'Schlüssel gelöscht';

  @override
  String get dialog_key_deleted_msg => 'Zurück zum Standard-Gratisschlüssel.';

  @override
  String get dialog_export_title => 'Daten exportieren';

  @override
  String get dialog_export_msg =>
      'Eine .json Datei mit all deinen Prompts und Snippets wird generiert.';

  @override
  String get dialog_export_btn => 'Exportieren';

  @override
  String get dialog_import_title => 'Backup importieren';

  @override
  String get dialog_import_msg =>
      'Daten aus der ausgewählten Datei werden deinem aktuellen Verlauf hinzugefügt (keine Löschung).';

  @override
  String get dialog_import_btn => 'Datei auswählen';

  @override
  String get dialog_export_success => 'Export erfolgreich';

  @override
  String get dialog_import_success => 'Import erfolgreich';

  @override
  String get dialog_export_error => 'Exportfehler';

  @override
  String get dialog_import_error => 'Importfehler';

  @override
  String get auth_welcome_back => 'Willkommen zurück';

  @override
  String get auth_create_workstation => 'Erstelle deine Workstation';

  @override
  String get auth_login_title => 'Anmelden';

  @override
  String get auth_register_title => 'Konto erstellen';

  @override
  String get auth_google_btn => 'Mit Google fortfahren';

  @override
  String get auth_forgot_password => 'Passwort vergessen?';

  @override
  String get auth_no_account => 'Kein Konto?';

  @override
  String get auth_already_account => 'Hast du bereits ein Konto?';

  @override
  String get auth_accept_terms => 'Ich akzeptiere die Nutzungsbedingungen';

  @override
  String get auth_email_invalid => 'Ungültige E-Mail';

  @override
  String get auth_password_min => 'Mind. 6 Zeichen';

  @override
  String get auth_enter_email_reset =>
      'Bitte gib deine E-Mail ein, um dein Passwort zurückzusetzen';

  @override
  String get auth_reset_email_sent => 'Reset-E-Mail gesendet';

  @override
  String get auth_terms_required => 'Bitte akzeptiere die Nutzungsbedingungen';

  @override
  String get common_loading => 'Laden...';

  @override
  String get common_retry => 'Wiederholen';

  @override
  String get common_close => 'Schließen';

  @override
  String get common_confirm => 'Bestätigen';

  @override
  String get common_ok => 'OK';

  @override
  String get common_search => 'Suchen';

  @override
  String get common_new => 'Neu';

  @override
  String get common_send => 'Senden';

  @override
  String get common_yes => 'Ja';

  @override
  String get common_no => 'Nein';

  @override
  String get gen_your_idea => 'DEINE IDEE';

  @override
  String get gen_add_snippet => 'Snippet hinzufügen';

  @override
  String get gen_describe_project =>
      'Beschreibe dein Projekt oder diktiere dein Brainstorming...';

  @override
  String get gen_expertise_title => 'FACHEXPERTISE';

  @override
  String get gen_search_job => 'Job suchen...';

  @override
  String get gen_context_target => 'KONTEXT & ZIELGRUPPE';

  @override
  String get gen_add_snippet_context => 'Snippet zum Kontext hinzufügen';

  @override
  String get gen_context_hint => 'Projekt, Bereich...';

  @override
  String get gen_audience_hint => 'Für wen ist das Ergebnis?';

  @override
  String get gen_constraints_hint => 'Bsp: Kein Fachjargon...';

  @override
  String get gen_exclusions_hint => 'Bsp: Keine Marken erwähnen...';

  @override
  String get gen_context_label => 'Kontext';

  @override
  String get gen_audience_label => 'Zielgruppe';

  @override
  String get gen_constraints_label => 'Einschränkungen';

  @override
  String get gen_exclusions_label => 'Ausschlüsse (NICHT TUN)';

  @override
  String get gen_additional_options => 'ZUSÄTZLICHE OPTIONEN';

  @override
  String get gen_include_examples => 'Beispiele einschließen';

  @override
  String get gen_include_steps => 'Schritte einschließen';

  @override
  String get gen_include_best_practices => 'Best Practices einschließen';

  @override
  String get gen_output_options => 'AUSGABEOPTIONEN';

  @override
  String get gen_format_label => 'Format';

  @override
  String get gen_tone_label => 'Tonfall';

  @override
  String get gen_length_label => 'Länge';

  @override
  String get gen_generate_prompt => 'PROMPT GENERIEREN';

  @override
  String get gen_variants => 'VARIANTEN';

  @override
  String get gen_playground => 'KI-SPIELPLATZ';

  @override
  String get gen_share_image => 'BILD TEILEN';

  @override
  String get gen_generate_pdf => 'PDF GENERIEREN';

  @override
  String get gen_complete_idea => 'Vervollständige deine Idee.';

  @override
  String get gen_generation_failed => 'Generierung fehlgeschlagen.';

  @override
  String get gen_generating_image => 'Bild wird generiert...';

  @override
  String get gen_image_error => 'Fehler beim Erfassen des Bildes.';

  @override
  String get gen_no_prompt_test => 'Kein Prompt zum Testen.';

  @override
  String get gen_ai_vocal_analysis => 'KI-Sprachanalyse...';

  @override
  String get gen_brainstorm_error => 'Brainstorming-Fehler.';

  @override
  String get gen_mic_required => 'Mikrofonzugriff erforderlich.';

  @override
  String get gen_vocal_unavailable => 'Sprachdienst nicht verfügbar.';

  @override
  String get gen_tag_limit => 'Limit von 4 Tags erreicht';

  @override
  String get gen_filter_tags => 'Tags filtern...';

  @override
  String gen_delete_variable(String name) {
    return 'Variable $name löschen';
  }

  @override
  String gen_variable_content(String name) {
    return 'Inhalt für $name...';
  }

  @override
  String get gen_smart_variables => 'SMARTE VARIABLEN';

  @override
  String get gen_snippet_new => 'Neues Snippet';

  @override
  String get gen_snippet_title => 'Titel';

  @override
  String get gen_snippet_content => 'Inhalt';

  @override
  String get gen_snippet_empty => 'Leer';

  @override
  String get gen_generated_with => 'Generiert mit Prompt Expert App';

  @override
  String get gen_ask_prompt => 'Stelle eine Frage zu deinem Prompt...';

  @override
  String get gen_connection_error =>
      'Verbindungsfehler. Bitte erneut versuchen.';

  @override
  String get gen_test_prompt_live => 'Teste deinen Prompt live';

  @override
  String get gen_system_prompt_info =>
      'Der generierte Prompt ist als strikte Anweisung konfiguriert (System-Prompt).';

  @override
  String get profile_library => 'Bibliothek';

  @override
  String get profile_preferences => 'Präferenzen';

  @override
  String get profile_danger_zone => 'Gefahrenzone';

  @override
  String get profile_delete_account => 'Mein Konto löschen';

  @override
  String get profile_delete_subtitle => 'Unwiderrufliche Aktion';

  @override
  String get profile_activity_7days => 'AKTIVITÄT LETZTE 7 TAGE';

  @override
  String get profile_expertise_badges => 'EXPERTISE-BADGES';

  @override
  String profile_snippets_saved(int count) {
    return '$count SNIPPETS GESPEICHERT';
  }

  @override
  String get profile_manage => 'VERWALTEN';

  @override
  String get profile_my_library => 'MEINE BIBLIOTHEK';

  @override
  String get profile_library_empty => 'Bibliothek leer';

  @override
  String get profile_library_empty_sub =>
      'Erstelle wiederverwendbare Snippets, um bei zukünftigen Prompts Zeit zu sparen.';

  @override
  String get profile_choose_avatar => 'EXPERTEN-AVATAR WÄHLEN';

  @override
  String get profile_avatar_updated => 'Avatar aktualisiert';

  @override
  String get profile_edit_name => 'Name bearbeiten';

  @override
  String get profile_new_name => 'Neuer Name';

  @override
  String get profile_name_updated => 'Name aktualisiert';

  @override
  String get profile_notifications_on => 'Aktiviert';

  @override
  String get profile_notifications_off => 'Deaktiviert';

  @override
  String get profile_language_label => 'Sprache';

  @override
  String get profile_clear_cache => 'Cache leeren';

  @override
  String get profile_clear_cache_sub => 'Platz freigeben';

  @override
  String get profile_clear_cache_confirm => 'Cache leeren?';

  @override
  String get profile_cache_cleared => 'Cache geleert';

  @override
  String get profile_logout_question => 'Abmelden?';

  @override
  String get profile_level_label => 'LEVEL';

  @override
  String get profile_cloud_label => 'CLOUD';

  @override
  String get settings_ok => 'OK';

  @override
  String get settings_language_title => 'Sprache';

  @override
  String get settings_format_title => 'Format';

  @override
  String get settings_precision_title => 'Präzision';

  @override
  String get settings_theme_neon => 'Neon-Ambiente';

  @override
  String get settings_api_custom => 'Benutzerdefinierter API-Schlüssel';

  @override
  String get settings_btn_delete => 'Löschen';

  @override
  String get settings_btn_cancel => 'Abbrechen';

  @override
  String get settings_btn_save => 'Speichern';

  @override
  String get settings_export_title => 'Daten exportieren';

  @override
  String get settings_btn_export => 'Exportieren';

  @override
  String get settings_btn_choose_file => 'Datei auswählen';

  @override
  String get gen_pro_workstation => 'PRO WORKSTATION';

  @override
  String get gen_analytical_power => 'ANALYTISCHE KRAFT';

  @override
  String get gen_smart_fields => 'SMART FIELDS';

  @override
  String get gen_snippets_title => 'SNIPPETS';

  @override
  String get gen_snippets_empty => 'Leer';

  @override
  String get gen_new => 'Neu';

  @override
  String get gen_snippet_title_label => 'Titel';

  @override
  String get gen_snippet_content_label => 'Inhalt';

  @override
  String get gen_pdf_report_title => 'Prompt Expert - Bericht';

  @override
  String get profile_storage_used => 'Verwendeter Speicherplatz';

  @override
  String get profile_error_saving =>
      'Beim Speichern ist ein Fehler aufgetreten';

  @override
  String get help_fill_fields => 'Bitte füllen Sie alle Felder aus';

  @override
  String get help_request_sent => 'Anfrage erfolgreich gesendet!';

  @override
  String get diag_title => 'Diagnose';

  @override
  String get diag_refresh => 'Aktualisieren';

  @override
  String get diag_reset_onboarding => 'Onboarding zurücksetzen';

  @override
  String get help_center_title => 'Hilfe-Center';

  @override
  String get help_search_hint => 'Suche in der Hilfe...';

  @override
  String get help_faq_title => 'Häufig gestellte Fragen (FAQ)';

  @override
  String get help_contact_title => 'Kontaktformular';

  @override
  String get help_label_subject => 'Betreff';

  @override
  String get help_hint_subject => 'Beschreiben Sie kurz Ihr Anliegen';

  @override
  String get help_label_email => 'E-Mail';

  @override
  String get help_label_message => 'Nachricht';

  @override
  String get help_hint_message =>
      'Beschreiben Sie Ihr Problem oder Ihre Frage im Detail...';

  @override
  String get help_btn_send => 'Anfrage senden';

  @override
  String get help_support_email_title => 'Support E-Mail';

  @override
  String get help_response_time => 'Antwort innerhalb von 24 Geschäftsstunden';

  @override
  String get storage_mgmt_title => 'Speicherverwaltung';

  @override
  String get storage_local_title => 'Lokaler Speicher';

  @override
  String get storage_local_desc =>
      'Enthält Ihren unmittelbaren Verlauf und Ihre Einstellungen.';

  @override
  String get storage_cache_title => 'Bild-Cache';

  @override
  String get storage_cache_desc => 'Temporäre Bilder und Avatare.';

  @override
  String get storage_btn_clear => 'LÖSCHEN';

  @override
  String get storage_btn_clear_all => 'ALLES LÖSCHEN';

  @override
  String get profile_form_complete_title => 'Profil vervollständigen';

  @override
  String get profile_form_edit_title => 'Profil bearbeiten';

  @override
  String get profile_form_first_name => 'Vorname';

  @override
  String get profile_form_last_name => 'Nachname';

  @override
  String get profile_form_username => 'Benutzername (@)';

  @override
  String get profile_form_username_hint => 'benutzername';

  @override
  String get profile_form_username_taken =>
      'Dieser Benutzername ist bereits vergeben';

  @override
  String get profile_form_required => 'Feld erforderlich';

  @override
  String get profile_form_min_chars => 'Mindestens 3 Zeichen';

  @override
  String get profile_form_save_btn => 'SPEICHERN';

  @override
  String get profile_form_skip_btn => 'Vorerst überspringen';

  @override
  String get profile_form_username_help =>
      'Nur Buchstaben, Zahlen und Unterstrich (_)';

  @override
  String get profile_form_initial_desc =>
      'Erzählen Sie uns mehr über sich, um Ihr Erlebnis zu personalisieren.';

  @override
  String get profile_form_edit_desc =>
      'Aktualisieren Sie Ihre persönlichen Daten.';

  @override
  String get diag_system_status => 'Systemstatus';

  @override
  String get diag_onboarding_reset_msg => 'Onboarding zurückgesetzt';
}

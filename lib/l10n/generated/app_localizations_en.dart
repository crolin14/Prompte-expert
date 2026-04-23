// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get app_title => 'Prompt Expert';

  @override
  String get welcome => 'Welcome to Prompt Expert';

  @override
  String get select_language => 'Select Language';

  @override
  String get nav_home => 'Home';

  @override
  String get nav_generate => 'Generate';

  @override
  String get nav_history => 'History';

  @override
  String get nav_profile => 'Profile';

  @override
  String get nav_settings => 'Settings';

  @override
  String get home => 'Home';

  @override
  String get settings => 'Settings';

  @override
  String get profile => 'Profile';

  @override
  String get description => 'Description';

  @override
  String get login => 'Login';

  @override
  String get register => 'Register';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get logout => 'Logout';

  @override
  String get prompt_generator => 'Generator';

  @override
  String get history => 'History';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get error => 'Error';

  @override
  String get success => 'Success';

  @override
  String get account => 'Account';

  @override
  String get security => 'Security';

  @override
  String get notifications => 'Notifications';

  @override
  String get appearance => 'Appearance';

  @override
  String get help => 'Help';

  @override
  String get about => 'About';

  @override
  String get privacy_policy => 'Privacy Policy';

  @override
  String get terms_of_service => 'Terms of Service';

  @override
  String get greeting_morning => 'Good morning';

  @override
  String get greeting_evening => 'Good evening';

  @override
  String get home_dashboard_title => 'Dashboard';

  @override
  String get home_ready_to_create => 'Ready to create?';

  @override
  String get home_last_creation => 'LAST CREATION';

  @override
  String get home_untitled => 'Untitled';

  @override
  String get home_open_history => 'OPEN HISTORY';

  @override
  String get home_first_prompt => 'Ready to forge your first super-prompt?';

  @override
  String get home_new_generation => 'NEW GENERATION';

  @override
  String get home_recommended => 'Recommended for you';

  @override
  String get home_system_performance => 'System Performance';

  @override
  String get home_prompt_gallery => 'Prompt Gallery (Legends)';

  @override
  String get home_quality_label => 'QUALITY';

  @override
  String get home_prompts_label => 'PROMPTS';

  @override
  String get home_offline_banner => 'Offline mode: sync suspended';

  @override
  String get home_coming_soon => 'Coming soon: Direct model import!';

  @override
  String get settings_appearance_section => 'Appearance & Theme';

  @override
  String get settings_neon_theme => 'Neon Ambiance';

  @override
  String get settings_language => 'Interface Language';

  @override
  String get settings_pro_section => 'Pro Mode – API Key';

  @override
  String get settings_api_key => 'Custom API Key';

  @override
  String get settings_api_key_configured => '● Configured (Custom)';

  @override
  String get settings_api_key_not_configured => 'Not configured (Free)';

  @override
  String get settings_generation_section => 'Prompt Generation';

  @override
  String get settings_export_format => 'Export Format';

  @override
  String get settings_prompt_precision => 'Prompt Precision';

  @override
  String get settings_system_section => 'System Preferences';

  @override
  String get settings_notifications_subtitle => 'Generation alerts';

  @override
  String get settings_autosave => 'Auto-save';

  @override
  String get settings_autosave_subtitle => 'Local history';

  @override
  String get settings_data_section => 'Data & Sync';

  @override
  String get settings_export_data => 'Export my data';

  @override
  String get settings_export_data_subtitle => 'Download a .json file';

  @override
  String get settings_import_data => 'Import a backup';

  @override
  String get settings_import_data_subtitle => 'Restore from .json';

  @override
  String get settings_support_section => 'Support & Legal';

  @override
  String get settings_help_center => 'Help Center';

  @override
  String get settings_help_subtitle => 'FAQ and support';

  @override
  String get settings_version => 'Version 1.0.0';

  @override
  String get settings_language_changed => 'Language changed';

  @override
  String get history_title => 'History';

  @override
  String history_saved_count(int count) {
    return '$count saved creations';
  }

  @override
  String get history_search_hint => 'Search...';

  @override
  String get history_empty_title => 'No prompts yet';

  @override
  String get history_empty_subtitle =>
      'Your generated prompts will appear here.';

  @override
  String get history_favorites => 'Favorites';

  @override
  String get history_all => 'All';

  @override
  String get history_delete_confirm => 'Delete this prompt?';

  @override
  String get history_deleted => 'Prompt deleted';

  @override
  String get history_offline => 'Offline mode: sync suspended';

  @override
  String get history_clear_all => 'Clear all history?';

  @override
  String get history_clear_confirm => 'Delete all';

  @override
  String get history_copied => 'Copied!';

  @override
  String get history_filter_all => 'All';

  @override
  String get profile_title => 'My Profile';

  @override
  String get profile_prompts_generated => 'Prompts Generated';

  @override
  String get profile_snippets => 'Snippets';

  @override
  String get profile_edit_profile => 'Edit Profile';

  @override
  String get profile_snippets_title => 'My Snippets';

  @override
  String get profile_snippets_empty => 'No snippets yet';

  @override
  String get profile_add_snippet => 'Add a snippet';

  @override
  String get profile_language_title => 'Interface Language';

  @override
  String get profile_logout => 'Log out';

  @override
  String get profile_logout_confirm => 'Are you sure you want to log out?';

  @override
  String profile_level(int level) {
    return 'Level $level';
  }

  @override
  String profile_storage(String mb) {
    return '$mb MB used';
  }

  @override
  String get generator_title => 'Expert Generator';

  @override
  String get generator_config_tab => 'Configuration';

  @override
  String get generator_result_tab => 'Result';

  @override
  String get generator_generate_btn => 'Generate Expert Prompt';

  @override
  String get generator_idea_label => 'Main Idea';

  @override
  String get generator_context_label => 'Context';

  @override
  String get generator_audience_label => 'Audience';

  @override
  String get generator_result_title => 'Expert Result';

  @override
  String get generator_copy => 'Copy prompt';

  @override
  String get generator_copied => 'Copied!';

  @override
  String get generator_no_result => 'No prompt generated yet.';

  @override
  String get generator_share =>
      'Look at this super prompt generated with Prompt Expert App! 🚀';

  @override
  String get dialog_language_changed => 'Language changed';

  @override
  String dialog_language_changed_msg(String lang) {
    return 'The interface is now in $lang';
  }

  @override
  String get dialog_key_saved => 'Key saved';

  @override
  String get dialog_key_saved_msg => 'Your API key has been stored securely.';

  @override
  String get dialog_key_deleted => 'Key deleted';

  @override
  String get dialog_key_deleted_msg => 'Back to the default free key.';

  @override
  String get dialog_export_title => 'Export data';

  @override
  String get dialog_export_msg =>
      'A .json file containing all your prompts and snippets will be generated.';

  @override
  String get dialog_export_btn => 'Export';

  @override
  String get dialog_import_title => 'Import a backup';

  @override
  String get dialog_import_msg =>
      'Data from the selected file will be added to your current history (no deletion).';

  @override
  String get dialog_import_btn => 'Choose a file';

  @override
  String get dialog_export_success => 'Export successful';

  @override
  String get dialog_import_success => 'Import successful';

  @override
  String get dialog_export_error => 'Export error';

  @override
  String get dialog_import_error => 'Import error';

  @override
  String get auth_welcome_back => 'Welcome back';

  @override
  String get auth_create_workstation => 'Create your workstation';

  @override
  String get auth_login_title => 'Sign In';

  @override
  String get auth_register_title => 'Create Account';

  @override
  String get auth_google_btn => 'Continue with Google';

  @override
  String get auth_forgot_password => 'Forgot password?';

  @override
  String get auth_no_account => 'No account?';

  @override
  String get auth_already_account => 'Already have an account?';

  @override
  String get auth_accept_terms => 'I accept the terms of service';

  @override
  String get auth_email_invalid => 'Invalid email';

  @override
  String get auth_password_min => '6 chars min';

  @override
  String get auth_enter_email_reset =>
      'Please enter your email to reset your password';

  @override
  String get auth_reset_email_sent => 'Reset email sent';

  @override
  String get auth_terms_required => 'Please accept the terms of service';

  @override
  String get common_loading => 'Loading...';

  @override
  String get common_retry => 'Retry';

  @override
  String get common_close => 'Close';

  @override
  String get common_confirm => 'Confirm';

  @override
  String get common_ok => 'OK';

  @override
  String get common_search => 'Search';

  @override
  String get common_new => 'New';

  @override
  String get common_send => 'Send';

  @override
  String get common_yes => 'Yes';

  @override
  String get common_no => 'No';

  @override
  String get gen_your_idea => 'YOUR IDEA';

  @override
  String get gen_add_snippet => 'Add a snippet';

  @override
  String get gen_describe_project =>
      'Describe your project or dictate your brainstorm...';

  @override
  String get gen_expertise_title => 'JOB EXPERTISE';

  @override
  String get gen_search_job => 'Search a job...';

  @override
  String get gen_context_target => 'CONTEXT & TARGET';

  @override
  String get gen_add_snippet_context => 'Add a snippet to context';

  @override
  String get gen_context_hint => 'Project, domain...';

  @override
  String get gen_audience_hint => 'Who is the result for?';

  @override
  String get gen_constraints_hint => 'Ex: No technical jargon...';

  @override
  String get gen_exclusions_hint => 'Ex: Do not mention brands...';

  @override
  String get gen_context_label => 'Context';

  @override
  String get gen_audience_label => 'Audience';

  @override
  String get gen_constraints_label => 'Constraints';

  @override
  String get gen_exclusions_label => 'Exclusions (DO NOT)';

  @override
  String get gen_additional_options => 'ADDITIONAL OPTIONS';

  @override
  String get gen_include_examples => 'Include examples';

  @override
  String get gen_include_steps => 'Include steps';

  @override
  String get gen_include_best_practices => 'Include best practices';

  @override
  String get gen_output_options => 'OUTPUT OPTIONS';

  @override
  String get gen_format_label => 'Format';

  @override
  String get gen_tone_label => 'Tone';

  @override
  String get gen_length_label => 'Length';

  @override
  String get gen_generate_prompt => 'GENERATE PROMPT';

  @override
  String get gen_variants => 'VARIANTS';

  @override
  String get gen_playground => 'AI PLAYGROUND';

  @override
  String get gen_share_image => 'SHARE IMAGE';

  @override
  String get gen_generate_pdf => 'GENERATE PDF';

  @override
  String get gen_complete_idea => 'Complete your idea.';

  @override
  String get gen_generation_failed => 'Generation failed.';

  @override
  String get gen_generating_image => 'Generating image...';

  @override
  String get gen_image_error => 'Error capturing image.';

  @override
  String get gen_no_prompt_test => 'No prompt to test.';

  @override
  String get gen_ai_vocal_analysis => 'AI vocal analysis...';

  @override
  String get gen_brainstorm_error => 'Brainstorm error.';

  @override
  String get gen_mic_required => 'Mic access required.';

  @override
  String get gen_vocal_unavailable => 'Voice service unavailable.';

  @override
  String get gen_tag_limit => 'Tag limit of 4 reached';

  @override
  String get gen_filter_tags => 'Filter tags...';

  @override
  String gen_delete_variable(String name) {
    return 'Delete variable $name';
  }

  @override
  String gen_variable_content(String name) {
    return 'Content for $name...';
  }

  @override
  String get gen_smart_variables => 'SMART VARIABLES';

  @override
  String get gen_snippet_new => 'New snippet';

  @override
  String get gen_snippet_title => 'Title';

  @override
  String get gen_snippet_content => 'Content';

  @override
  String get gen_snippet_empty => 'Empty';

  @override
  String get gen_generated_with => 'Generated with Prompt Expert App';

  @override
  String get gen_ask_prompt => 'Ask a question about your prompt...';

  @override
  String get gen_connection_error => 'Connection error. Please try again.';

  @override
  String get gen_test_prompt_live => 'Test your prompt live';

  @override
  String get gen_system_prompt_info =>
      'The generated prompt is configured as a strict instruction (System Prompt).';

  @override
  String get profile_library => 'Library';

  @override
  String get profile_preferences => 'Preferences';

  @override
  String get profile_danger_zone => 'Danger Zone';

  @override
  String get profile_delete_account => 'Delete my account';

  @override
  String get profile_delete_subtitle => 'Irreversible action';

  @override
  String get profile_activity_7days => 'ACTIVITY LAST 7 DAYS';

  @override
  String get profile_expertise_badges => 'EXPERTISE BADGES';

  @override
  String profile_snippets_saved(int count) {
    return '$count SNIPPETS SAVED';
  }

  @override
  String get profile_manage => 'MANAGE';

  @override
  String get profile_my_library => 'MY LIBRARY';

  @override
  String get profile_library_empty => 'Library empty';

  @override
  String get profile_library_empty_sub =>
      'Create reusable snippets to save time during future prompt generation.';

  @override
  String get profile_choose_avatar => 'CHOOSE EXPERT AVATAR';

  @override
  String get profile_avatar_updated => 'Avatar updated';

  @override
  String get profile_edit_name => 'Edit name';

  @override
  String get profile_new_name => 'New name';

  @override
  String get profile_name_updated => 'Name updated';

  @override
  String get profile_notifications_on => 'Enabled';

  @override
  String get profile_notifications_off => 'Disabled';

  @override
  String get profile_language_label => 'Language';

  @override
  String get profile_clear_cache => 'Clear cache';

  @override
  String get profile_clear_cache_sub => 'Free up space';

  @override
  String get profile_clear_cache_confirm => 'Clear cache?';

  @override
  String get profile_cache_cleared => 'Cache cleared';

  @override
  String get profile_logout_question => 'Log out?';

  @override
  String get profile_level_label => 'LEVEL';

  @override
  String get profile_cloud_label => 'CLOUD';

  @override
  String get settings_ok => 'OK';

  @override
  String get settings_language_title => 'Language';

  @override
  String get settings_format_title => 'Format';

  @override
  String get settings_precision_title => 'Precision';

  @override
  String get settings_theme_neon => 'Neon Ambiance';

  @override
  String get settings_api_custom => 'Custom API Key';

  @override
  String get settings_btn_delete => 'Delete';

  @override
  String get settings_btn_cancel => 'Cancel';

  @override
  String get settings_btn_save => 'Save';

  @override
  String get settings_export_title => 'Export Data';

  @override
  String get settings_btn_export => 'Export';

  @override
  String get settings_btn_choose_file => 'Choose File';

  @override
  String get gen_pro_workstation => 'PRO WORKSTATION';

  @override
  String get gen_analytical_power => 'ANALYTICAL POWER';

  @override
  String get gen_smart_fields => 'SMART FIELDS';

  @override
  String get gen_snippets_title => 'SNIPPETS';

  @override
  String get gen_snippets_empty => 'Empty';

  @override
  String get gen_new => 'New';

  @override
  String get gen_snippet_title_label => 'Title';

  @override
  String get gen_snippet_content_label => 'Content';

  @override
  String get gen_pdf_report_title => 'Prompt Expert - Report';

  @override
  String get profile_storage_used => 'Space Used';

  @override
  String get profile_error_saving => 'An error occurred during save';

  @override
  String get help_fill_fields => 'Please fill in all fields';

  @override
  String get help_request_sent => 'Request sent successfully!';

  @override
  String get diag_title => 'Diagnostic';

  @override
  String get diag_refresh => 'Refresh';

  @override
  String get diag_reset_onboarding => 'Reset Onboarding';

  @override
  String get help_center_title => 'Help Center';

  @override
  String get help_search_hint => 'Search in help...';

  @override
  String get help_faq_title => 'Frequently Asked Questions';

  @override
  String get help_contact_title => 'Contact Form';

  @override
  String get help_label_subject => 'Subject';

  @override
  String get help_hint_subject => 'Briefly describe your request';

  @override
  String get help_label_email => 'Email';

  @override
  String get help_label_message => 'Message';

  @override
  String get help_hint_message =>
      'Describe your problem or question in detail...';

  @override
  String get help_btn_send => 'Send Request';

  @override
  String get help_support_email_title => 'Support Email';

  @override
  String get help_response_time => 'Response within 24 business hours';

  @override
  String get storage_mgmt_title => 'Storage Management';

  @override
  String get storage_local_title => 'Local Storage';

  @override
  String get storage_local_desc =>
      'Contains your immediate history and preferences.';

  @override
  String get storage_cache_title => 'Image Cache';

  @override
  String get storage_cache_desc => 'Temporary images and avatars.';

  @override
  String get storage_btn_clear => 'CLEAR';

  @override
  String get storage_btn_clear_all => 'CLEAR ALL';

  @override
  String get profile_form_complete_title => 'Complete Profile';

  @override
  String get profile_form_edit_title => 'Edit Profile';

  @override
  String get profile_form_first_name => 'First Name';

  @override
  String get profile_form_last_name => 'Last Name';

  @override
  String get profile_form_username => 'Username (@)';

  @override
  String get profile_form_username_hint => 'username';

  @override
  String get profile_form_username_taken => 'This username is already taken';

  @override
  String get profile_form_required => 'Field required';

  @override
  String get profile_form_min_chars => '3 characters minimum';

  @override
  String get profile_form_save_btn => 'SAVE';

  @override
  String get profile_form_skip_btn => 'Skip for now';

  @override
  String get profile_form_username_help =>
      'Only letters, numbers and underscore (_)';

  @override
  String get profile_form_initial_desc =>
      'Tell us more about yourself to personalize your experience.';

  @override
  String get profile_form_edit_desc => 'Update your personal information.';

  @override
  String get diag_system_status => 'System Status';

  @override
  String get diag_onboarding_reset_msg => 'Onboarding reset';
}

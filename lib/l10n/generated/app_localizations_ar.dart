// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get app_title => 'Prompt Expert';

  @override
  String get welcome => 'مرحباً بك في Prompt Expert';

  @override
  String get select_language => 'اختر اللغة';

  @override
  String get nav_home => 'الرئيسية';

  @override
  String get nav_generate => 'إنشاء';

  @override
  String get nav_history => 'السجل';

  @override
  String get nav_profile => 'الملف الشخصي';

  @override
  String get nav_settings => 'الإعدادات';

  @override
  String get home => 'الرئيسية';

  @override
  String get settings => 'الإعدادات';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get description => 'الوصف';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get register => 'إنشاء حساب';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get prompt_generator => 'المولد';

  @override
  String get history => 'السجل';

  @override
  String get save => 'حفظ';

  @override
  String get cancel => 'إلغاء';

  @override
  String get delete => 'حذف';

  @override
  String get edit => 'تعديل';

  @override
  String get error => 'خطأ';

  @override
  String get success => 'نجاح';

  @override
  String get account => 'الحساب';

  @override
  String get security => 'الأمان';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get appearance => 'المظهر';

  @override
  String get help => 'المساعدة';

  @override
  String get about => 'حول';

  @override
  String get privacy_policy => 'سياسة الخصوصية';

  @override
  String get terms_of_service => 'شروط الخدمة';

  @override
  String get greeting_morning => 'صباح الخير';

  @override
  String get greeting_evening => 'مساء الخير';

  @override
  String get home_dashboard_title => 'لوحة القيادة';

  @override
  String get home_ready_to_create => 'جاهز للإنشاء؟';

  @override
  String get home_last_creation => 'آخر إنشاء';

  @override
  String get home_untitled => 'بدون عنوان';

  @override
  String get home_open_history => 'فتح السجل';

  @override
  String get home_first_prompt => 'جاهز لصياغة أول موجه خارق لك؟';

  @override
  String get home_new_generation => 'إنشاء جديد';

  @override
  String get home_recommended => 'موصى به لك';

  @override
  String get home_system_performance => 'أداء النظام';

  @override
  String get home_prompt_gallery => 'معرض الموجهات (الأساطير)';

  @override
  String get home_quality_label => 'الجودة';

  @override
  String get home_prompts_label => 'الموجهات';

  @override
  String get home_offline_banner => 'وضع عدم الاتصال: المزامنة معلقة';

  @override
  String get home_coming_soon => 'قريباً: استيراد النماذج مباشرة!';

  @override
  String get settings_appearance_section => 'المظهر والموضوع';

  @override
  String get settings_neon_theme => 'أجواء النيون';

  @override
  String get settings_language => 'لغة الواجهة';

  @override
  String get settings_pro_section => 'وضع المحترفين – مفتاح API';

  @override
  String get settings_api_key => 'مفتاح API مخصص';

  @override
  String get settings_api_key_configured => '● تم التكوين (مخصص)';

  @override
  String get settings_api_key_not_configured => 'لم يتم التكوين (مجاني)';

  @override
  String get settings_generation_section => 'إنشاء الموجهات';

  @override
  String get settings_export_format => 'تنسيق التصدير';

  @override
  String get settings_prompt_precision => 'دقة الموجه';

  @override
  String get settings_system_section => 'تفضيلات النظام';

  @override
  String get settings_notifications_subtitle => 'تنبيهات الإنشاء';

  @override
  String get settings_autosave => 'حفظ تلقائي';

  @override
  String get settings_autosave_subtitle => 'السجل المحلي';

  @override
  String get settings_data_section => 'البيانات والمزامنة';

  @override
  String get settings_export_data => 'تصدير بياناتي';

  @override
  String get settings_export_data_subtitle => 'تحميل ملف .json';

  @override
  String get settings_import_data => 'استيراد نسخة احتياطية';

  @override
  String get settings_import_data_subtitle => 'استعادة من .json';

  @override
  String get settings_support_section => 'الدعم والقانون';

  @override
  String get settings_help_center => 'مركز المساعدة';

  @override
  String get settings_help_subtitle => 'الأسئلة الشائعة والدعم';

  @override
  String get settings_version => 'الإصدار 1.0.0';

  @override
  String get settings_language_changed => 'تم تغيير اللغة';

  @override
  String get history_title => 'السجل';

  @override
  String history_saved_count(int count) {
    return '$count إبداعات محفوظة';
  }

  @override
  String get history_search_hint => 'بحث...';

  @override
  String get history_empty_title => 'لا توجد موجهات بعد';

  @override
  String get history_empty_subtitle => 'ستظهر الموجهات التي تم إنشاؤها هنا.';

  @override
  String get history_favorites => 'المفضلة';

  @override
  String get history_all => 'الكل';

  @override
  String get history_delete_confirm => 'حذف هذا الموجه؟';

  @override
  String get history_deleted => 'تم حذف الموجه';

  @override
  String get history_offline => 'وضع عدم الاتصال: المزامنة معلقة';

  @override
  String get history_clear_all => 'مسح كل السجل؟';

  @override
  String get history_clear_confirm => 'حذف الكل';

  @override
  String get history_copied => 'تم النسخ!';

  @override
  String get history_filter_all => 'الكل';

  @override
  String get profile_title => 'ملفي الشخصي';

  @override
  String get profile_prompts_generated => 'الموجهات التي تم إنشاؤها';

  @override
  String get profile_snippets => 'القصاصات';

  @override
  String get profile_edit_profile => 'تعديل الملف الشخصي';

  @override
  String get profile_snippets_title => 'قصاصاتي';

  @override
  String get profile_snippets_empty => 'لا توجد قصاصات بعد';

  @override
  String get profile_add_snippet => 'إضافة قصاصة';

  @override
  String get profile_language_title => 'لغة الواجهة';

  @override
  String get profile_logout => 'تسجيل الخروج';

  @override
  String get profile_logout_confirm => 'هل أنت متأكد أنك تريد تسجيل الخروج؟';

  @override
  String profile_level(int level) {
    return 'المستوى $level';
  }

  @override
  String profile_storage(String mb) {
    return 'تم استخدام $mb ميجابايت';
  }

  @override
  String get generator_title => 'المولد الخبير';

  @override
  String get generator_config_tab => 'التكوين';

  @override
  String get generator_result_tab => 'النتيجة';

  @override
  String get generator_generate_btn => 'إنشاء موجه خبير';

  @override
  String get generator_idea_label => 'الفكرة الرئيسية';

  @override
  String get generator_context_label => 'السياق';

  @override
  String get generator_audience_label => 'الجمهور';

  @override
  String get generator_result_title => 'النتيجة الخبيرة';

  @override
  String get generator_copy => 'نسخ الموجه';

  @override
  String get generator_copied => 'تم النسخ!';

  @override
  String get generator_no_result => 'لم يتم إنشاء موجه بعد.';

  @override
  String get generator_share =>
      'انظر إلى هذا الموجه الخارق الذي تم إنشاؤه باستخدام تطبيق Prompt Expert! 🚀';

  @override
  String get dialog_language_changed => 'تم تغيير اللغة';

  @override
  String dialog_language_changed_msg(String lang) {
    return 'الواجهة الآن باللغة $lang';
  }

  @override
  String get dialog_key_saved => 'تم حفظ المفتاح';

  @override
  String get dialog_key_saved_msg => 'تم تخزين مفتاح API الخاص بك بشكل آمن.';

  @override
  String get dialog_key_deleted => 'تم حذف المفتاح';

  @override
  String get dialog_key_deleted_msg => 'العودة إلى المفتاح المجاني الافتراضي.';

  @override
  String get dialog_export_title => 'تصدير البيانات';

  @override
  String get dialog_export_msg =>
      'سيتم إنشاء ملف .json يحتوي على جميع الموجهات والقصاصات الخاصة بك.';

  @override
  String get dialog_export_btn => 'تصدير';

  @override
  String get dialog_import_title => 'استيراد نسخة احتياطية';

  @override
  String get dialog_import_msg =>
      'سيتم إضافة البيانات من الملف المحدد إلى سجلك الحالي (بدون حذف).';

  @override
  String get dialog_import_btn => 'اختر ملفاً';

  @override
  String get dialog_export_success => 'تم التصدير بنجاح';

  @override
  String get dialog_import_success => 'تم الاستيراد بنجاح';

  @override
  String get dialog_export_error => 'خطأ في التصدير';

  @override
  String get dialog_import_error => 'خطأ في الاستيراد';

  @override
  String get auth_welcome_back => 'مرحباً بعودتك';

  @override
  String get auth_create_workstation => 'أنشئ محطة عملك';

  @override
  String get auth_login_title => 'تسجيل الدخول';

  @override
  String get auth_register_title => 'إنشاء حساب';

  @override
  String get auth_google_btn => 'المتابعة باستخدام Google';

  @override
  String get auth_forgot_password => 'هل نسيت كلمة المرور؟';

  @override
  String get auth_no_account => 'ليس لديك حساب؟';

  @override
  String get auth_already_account => 'لديك حساب بالفعل؟';

  @override
  String get auth_accept_terms => 'أنا أقبل شروط الخدمة';

  @override
  String get auth_email_invalid => 'بريد إلكتروني غير صالح';

  @override
  String get auth_password_min => '6 أحرف كحد أدنى';

  @override
  String get auth_enter_email_reset =>
      'يرجى إدخال بريدك الإلكتروني لإعادة تعيين كلمة المرور';

  @override
  String get auth_reset_email_sent => 'تم إرسال بريد إعادة التعيين';

  @override
  String get auth_terms_required => 'يرجى قبول شروط الخدمة';

  @override
  String get common_loading => 'جاري التحميل...';

  @override
  String get common_retry => 'إعادة المحاولة';

  @override
  String get common_close => 'إغلاق';

  @override
  String get common_confirm => 'تأكيد';

  @override
  String get common_ok => 'موافق';

  @override
  String get common_search => 'بحث';

  @override
  String get common_new => 'جديد';

  @override
  String get common_send => 'إرسال';

  @override
  String get common_yes => 'نعم';

  @override
  String get common_no => 'لا';

  @override
  String get gen_your_idea => 'فكرتك';

  @override
  String get gen_add_snippet => 'إضافة قصاصة';

  @override
  String get gen_describe_project => 'صف مشروعك أو أملِ عصفك الذهني...';

  @override
  String get gen_expertise_title => 'خبرة الوظيفة';

  @override
  String get gen_search_job => 'ابحث عن وظيفة...';

  @override
  String get gen_context_target => 'السياق والهدف';

  @override
  String get gen_add_snippet_context => 'إضافة قصاصة إلى السياق';

  @override
  String get gen_context_hint => 'المشروع، المجال...';

  @override
  String get gen_audience_hint => 'لمن هذه النتيجة؟';

  @override
  String get gen_constraints_hint => 'مثال: بدون مصطلحات تقنية...';

  @override
  String get gen_exclusions_hint => 'مثال: لا تذكر العلامات التجارية...';

  @override
  String get gen_context_label => 'السياق';

  @override
  String get gen_audience_label => 'الجمهور';

  @override
  String get gen_constraints_label => 'القيود';

  @override
  String get gen_exclusions_label => 'الاستثناءات (لا تفعل)';

  @override
  String get gen_additional_options => 'خيارات إضافية';

  @override
  String get gen_include_examples => 'تضمين أمثلة';

  @override
  String get gen_include_steps => 'تضمين خطوات';

  @override
  String get gen_include_best_practices => 'تضمين أفضل الممارسات';

  @override
  String get gen_output_options => 'خيارات المخرجات';

  @override
  String get gen_format_label => 'التنسيق';

  @override
  String get gen_tone_label => 'النبرة';

  @override
  String get gen_length_label => 'الطول';

  @override
  String get gen_generate_prompt => 'إنشاء موجه';

  @override
  String get gen_variants => 'المتغيرات';

  @override
  String get gen_playground => 'ملعب الذكاء الاصطناعي';

  @override
  String get gen_share_image => 'مشاركة الصورة';

  @override
  String get gen_generate_pdf => 'إنشاء PDF';

  @override
  String get gen_complete_idea => 'أكمل فكرتك.';

  @override
  String get gen_generation_failed => 'فشل الإنشاء.';

  @override
  String get gen_generating_image => 'جاري إنشاء الصورة...';

  @override
  String get gen_image_error => 'خطأ في التقاط الصورة.';

  @override
  String get gen_no_prompt_test => 'لا يوجد موجه للاختبار.';

  @override
  String get gen_ai_vocal_analysis => 'تحليل صوتي بالذكاء الاصطناعي...';

  @override
  String get gen_brainstorm_error => 'خطأ في العصف الذهني.';

  @override
  String get gen_mic_required => 'مطلوب الوصول إلى الميكروفون.';

  @override
  String get gen_vocal_unavailable => 'خدمة الصوت غير متوفرة.';

  @override
  String get gen_tag_limit => 'تم الوصول إلى الحد الأقصى للوسوم (4)';

  @override
  String get gen_filter_tags => 'تصفية الوسوم...';

  @override
  String gen_delete_variable(String name) {
    return 'حذف المتغير $name';
  }

  @override
  String gen_variable_content(String name) {
    return 'المحتوى لـ $name...';
  }

  @override
  String get gen_smart_variables => 'المتغيرات الذكية';

  @override
  String get gen_snippet_new => 'قصاصة جديدة';

  @override
  String get gen_snippet_title => 'العنوان';

  @override
  String get gen_snippet_content => 'المحتوى';

  @override
  String get gen_snippet_empty => 'فارغ';

  @override
  String get gen_generated_with => 'تم الإنشاء باستخدام تطبيق Prompt Expert';

  @override
  String get gen_ask_prompt => 'اطرح سؤالاً حول الموجه الخاص بك...';

  @override
  String get gen_connection_error => 'خطأ في الاتصال. يرجى المحاولة مرة أخرى.';

  @override
  String get gen_test_prompt_live => 'اختبر الموجه الخاص بك مباشرة';

  @override
  String get gen_system_prompt_info =>
      'تم تكوين الموجه الناتج كتعليمات صارمة (System Prompt).';

  @override
  String get profile_library => 'المكتبة';

  @override
  String get profile_preferences => 'التفضيلات';

  @override
  String get profile_danger_zone => 'منطقة الخطر';

  @override
  String get profile_delete_account => 'حذف حسابي';

  @override
  String get profile_delete_subtitle => 'إجراء غير قابل للإلغاء';

  @override
  String get profile_activity_7days => 'النشاط في آخر 7 أيام';

  @override
  String get profile_expertise_badges => 'شارات الخبرة';

  @override
  String profile_snippets_saved(int count) {
    return '$count قصاصات محفوظة';
  }

  @override
  String get profile_manage => 'إدارة';

  @override
  String get profile_my_library => 'مكتبتي';

  @override
  String get profile_library_empty => 'المكتبة فارغة';

  @override
  String get profile_library_empty_sub =>
      'أنشئ قصاصات قابلة لإعادة الاستخدام لتوفير الوقت أثناء إنشاء الموجهات مستقبلاً.';

  @override
  String get profile_choose_avatar => 'اختر صورة الخبير';

  @override
  String get profile_avatar_updated => 'تم تحديث الصورة';

  @override
  String get profile_edit_name => 'تعديل الاسم';

  @override
  String get profile_new_name => 'اسم جديد';

  @override
  String get profile_name_updated => 'تم تحديث الاسم';

  @override
  String get profile_notifications_on => 'ممكن';

  @override
  String get profile_notifications_off => 'معطل';

  @override
  String get profile_language_label => 'اللغة';

  @override
  String get profile_clear_cache => 'مسح التخزين المؤقت';

  @override
  String get profile_clear_cache_sub => 'تفريغ مساحة';

  @override
  String get profile_clear_cache_confirm => 'مسح التخزين المؤقت؟';

  @override
  String get profile_cache_cleared => 'تم مسح التخزين المؤقت';

  @override
  String get profile_logout_question => 'تسجيل الخروج؟';

  @override
  String get profile_level_label => 'المستوى';

  @override
  String get profile_cloud_label => 'السحابة';

  @override
  String get settings_ok => 'موافق';

  @override
  String get settings_language_title => 'اللغة';

  @override
  String get settings_format_title => 'التنسيق';

  @override
  String get settings_precision_title => 'الدقة';

  @override
  String get settings_theme_neon => 'أجواء نيون';

  @override
  String get settings_api_custom => 'مفتاح API مخصص';

  @override
  String get settings_btn_delete => 'حذف';

  @override
  String get settings_btn_cancel => 'إلغاء';

  @override
  String get settings_btn_save => 'حفظ';

  @override
  String get settings_export_title => 'تصدير البيانات';

  @override
  String get settings_btn_export => 'تصدير';

  @override
  String get settings_btn_choose_file => 'اختر ملفاً';

  @override
  String get gen_pro_workstation => 'محطة عمل المحترفين';

  @override
  String get gen_analytical_power => 'القوة التحليلية';

  @override
  String get gen_smart_fields => 'حقول ذكية';

  @override
  String get gen_snippets_title => 'قصاصات';

  @override
  String get gen_snippets_empty => 'فارغ';

  @override
  String get gen_new => 'جديد';

  @override
  String get gen_snippet_title_label => 'العنوان';

  @override
  String get gen_snippet_content_label => 'المحتوى';

  @override
  String get gen_pdf_report_title => 'Prompt Expert - تقرير';

  @override
  String get profile_storage_used => 'المساحة المستخدمة';

  @override
  String get profile_error_saving => 'حدث خطأ أثناء الحفظ';

  @override
  String get help_fill_fields => 'يرجى ملء جميع الحقول';

  @override
  String get help_request_sent => 'تم إرسال الطلب بنجاح!';

  @override
  String get diag_title => 'تشخيص';

  @override
  String get diag_refresh => 'تحديث';

  @override
  String get diag_reset_onboarding => 'إعادة ضبط الإعداد الأولي';

  @override
  String get help_center_title => 'مركز المساعدة';

  @override
  String get help_search_hint => 'البحث في المساعدة...';

  @override
  String get help_faq_title => 'الأسئلة الشائعة';

  @override
  String get help_contact_title => 'نموذج الاتصال';

  @override
  String get help_label_subject => 'الموضوع';

  @override
  String get help_hint_subject => 'صف طلبك باختصار';

  @override
  String get help_label_email => 'البريد الإلكتروني';

  @override
  String get help_label_message => 'الرسالة';

  @override
  String get help_hint_message => 'صف مشكلتك أو سؤالك بالتفصيل...';

  @override
  String get help_btn_send => 'إرسال الطلب';

  @override
  String get help_support_email_title => 'بريد الدعم';

  @override
  String get help_response_time => 'الرد خلال 24 ساعة عمل';

  @override
  String get storage_mgmt_title => 'إدارة التخزين';

  @override
  String get storage_local_title => 'التخزين المحلي';

  @override
  String get storage_local_desc => 'يحتوي على سجلك المباشر وتفضيلاتك.';

  @override
  String get storage_cache_title => 'ذاكرة التخزين المؤقت للصور';

  @override
  String get storage_cache_desc => 'الصور الرمزية والصور المؤقتة.';

  @override
  String get storage_btn_clear => 'مسح';

  @override
  String get storage_btn_clear_all => 'مسح الكل';

  @override
  String get profile_form_complete_title => 'إكمال الملف الشخصي';

  @override
  String get profile_form_edit_title => 'تعديل الملف الشخصي';

  @override
  String get profile_form_first_name => 'الاسم الأول';

  @override
  String get profile_form_last_name => 'اسم العائلة';

  @override
  String get profile_form_username => 'اسم المستخدم (@)';

  @override
  String get profile_form_username_hint => 'اسم المستخدم';

  @override
  String get profile_form_username_taken => 'اسم المستخدم هذا مأخوذ بالفعل';

  @override
  String get profile_form_required => 'الحقل مطلوب';

  @override
  String get profile_form_min_chars => '3 أحرف كحد أدنى';

  @override
  String get profile_form_save_btn => 'حفظ';

  @override
  String get profile_form_skip_btn => 'تخطي الآن';

  @override
  String get profile_form_username_help => 'فقط أحرف، أرقام وشرطة سفلية (_)';

  @override
  String get profile_form_initial_desc =>
      'أخبرنا المزيد عن نفسك لتخصيص تجربتك.';

  @override
  String get profile_form_edit_desc => 'تحديث معلوماتك الشخصية.';

  @override
  String get diag_system_status => 'حالة النظام';

  @override
  String get diag_onboarding_reset_msg => 'تم إعادة ضبط التهيئة';
}

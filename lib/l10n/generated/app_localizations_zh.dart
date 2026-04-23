// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get app_title => 'Prompt Expert';

  @override
  String get welcome => '欢迎来到 Prompt Expert';

  @override
  String get select_language => '选择语言';

  @override
  String get nav_home => '首页';

  @override
  String get nav_generate => '生成';

  @override
  String get nav_history => '历史';

  @override
  String get nav_profile => '个人资料';

  @override
  String get nav_settings => '设置';

  @override
  String get home => '首页';

  @override
  String get settings => '设置';

  @override
  String get profile => '个人资料';

  @override
  String get description => '描述';

  @override
  String get login => '登录';

  @override
  String get register => '注册';

  @override
  String get email => '电子邮件';

  @override
  String get password => '密码';

  @override
  String get logout => '注销';

  @override
  String get prompt_generator => '生成器';

  @override
  String get history => '历史';

  @override
  String get save => '保存';

  @override
  String get cancel => '取消';

  @override
  String get delete => '删除';

  @override
  String get edit => '编辑';

  @override
  String get error => '错误';

  @override
  String get success => '成功';

  @override
  String get account => '账户';

  @override
  String get security => '安全';

  @override
  String get notifications => '通知';

  @override
  String get appearance => '外观';

  @override
  String get help => '帮助';

  @override
  String get about => '关于';

  @override
  String get privacy_policy => '隐私政策';

  @override
  String get terms_of_service => '服务条款';

  @override
  String get greeting_morning => '早上好';

  @override
  String get greeting_evening => '晚上好';

  @override
  String get home_dashboard_title => '仪表盘';

  @override
  String get home_ready_to_create => '准备好创建了吗？';

  @override
  String get home_last_creation => '最近一次创建';

  @override
  String get home_untitled => '无标题';

  @override
  String get home_open_history => '打开历史';

  @override
  String get home_first_prompt => '准备好打造你的第一个超级提示语了吗？';

  @override
  String get home_new_generation => '新生成';

  @override
  String get home_recommended => '为你推荐';

  @override
  String get home_system_performance => '系统性能';

  @override
  String get home_prompt_gallery => '提示语画廊 (传奇)';

  @override
  String get home_quality_label => '质量';

  @override
  String get home_prompts_label => '提示语';

  @override
  String get home_offline_banner => '离线模式：同步已暂停';

  @override
  String get home_coming_soon => '即将推出：直接导入模型！';

  @override
  String get settings_appearance_section => '外观与主题';

  @override
  String get settings_neon_theme => '霓虹氛围';

  @override
  String get settings_language => '界面语言';

  @override
  String get settings_pro_section => '专业模式 – API 密钥';

  @override
  String get settings_api_key => '自定义 API 密钥';

  @override
  String get settings_api_key_configured => '● 已配置 (自定义)';

  @override
  String get settings_api_key_not_configured => '未配置 (免费)';

  @override
  String get settings_generation_section => '提示语生成';

  @override
  String get settings_export_format => '导出格式';

  @override
  String get settings_prompt_precision => '提示语精度';

  @override
  String get settings_system_section => '系统首选项';

  @override
  String get settings_notifications_subtitle => '生成警报';

  @override
  String get settings_autosave => '自动保存';

  @override
  String get settings_autosave_subtitle => '本地历史';

  @override
  String get settings_data_section => '数据与同步';

  @override
  String get settings_export_data => '导出我的数据';

  @override
  String get settings_export_data_subtitle => '下载 .json 文件';

  @override
  String get settings_import_data => '导入备份';

  @override
  String get settings_import_data_subtitle => '从 .json 恢复';

  @override
  String get settings_support_section => '支持与法律';

  @override
  String get settings_help_center => '帮助中心';

  @override
  String get settings_help_subtitle => '常见问题与支持';

  @override
  String get settings_version => '版本 1.0.0';

  @override
  String get settings_language_changed => '语言已更改';

  @override
  String get history_title => '历史';

  @override
  String history_saved_count(int count) {
    return '$count 个已保存的创作';
  }

  @override
  String get history_search_hint => '搜索...';

  @override
  String get history_empty_title => '尚无提示语';

  @override
  String get history_empty_subtitle => '你生成的提示语将显示在这里。';

  @override
  String get history_favorites => '收藏';

  @override
  String get history_all => '全部';

  @override
  String get history_delete_confirm => '删除此提示语？';

  @override
  String get history_deleted => '提示语已删除';

  @override
  String get history_offline => '离线模式：同步已暂停';

  @override
  String get history_clear_all => '清除所有历史记录？';

  @override
  String get history_clear_confirm => '全部删除';

  @override
  String get history_copied => '已复制！';

  @override
  String get history_filter_all => '全部';

  @override
  String get profile_title => '我的资料';

  @override
  String get profile_prompts_generated => '生成的提示语';

  @override
  String get profile_snippets => '代码片段';

  @override
  String get profile_edit_profile => '编辑资料';

  @override
  String get profile_snippets_title => '我的代码片段';

  @override
  String get profile_snippets_empty => '尚无代码片段';

  @override
  String get profile_add_snippet => '添加代码片段';

  @override
  String get profile_language_title => '界面语言';

  @override
  String get profile_logout => '退出登录';

  @override
  String get profile_logout_confirm => '你确定要退出登录吗？';

  @override
  String profile_level(int level) {
    return '等级 $level';
  }

  @override
  String profile_storage(String mb) {
    return '已使用 $mb MB';
  }

  @override
  String get generator_title => '专家生成器';

  @override
  String get generator_config_tab => '配置';

  @override
  String get generator_result_tab => '结果';

  @override
  String get generator_generate_btn => '生成专家提示语';

  @override
  String get generator_idea_label => '核心理念';

  @override
  String get generator_context_label => '上下文';

  @override
  String get generator_audience_label => '受众';

  @override
  String get generator_result_title => '专家结果';

  @override
  String get generator_copy => '复制提示语';

  @override
  String get generator_copied => '已复制！';

  @override
  String get generator_no_result => '尚未生成提示语。';

  @override
  String get generator_share => '看看这个用 Prompt Expert App 生成的超级提示语！ 🚀';

  @override
  String get dialog_language_changed => '语言已更改';

  @override
  String dialog_language_changed_msg(String lang) {
    return '界面现在显示为 $lang';
  }

  @override
  String get dialog_key_saved => '密钥已保存';

  @override
  String get dialog_key_saved_msg => '你的 API 密钥已安全存储。';

  @override
  String get dialog_key_deleted => '密钥已删除';

  @override
  String get dialog_key_deleted_msg => '已恢复到默认的免费密钥。';

  @override
  String get dialog_export_title => '导出数据';

  @override
  String get dialog_export_msg => '将生成一个包含你所有提示语和代码片段的 .json 文件。';

  @override
  String get dialog_export_btn => '导出';

  @override
  String get dialog_import_title => '导入备份';

  @override
  String get dialog_import_msg => '所选文件中的数据将添加到你的当前历史记录中（不会删除现有数据）。';

  @override
  String get dialog_import_btn => '选择文件';

  @override
  String get dialog_export_success => '导出成功';

  @override
  String get dialog_import_success => '导入成功';

  @override
  String get dialog_export_error => '导出错误';

  @override
  String get dialog_import_error => '导入错误';

  @override
  String get auth_welcome_back => '欢迎回来';

  @override
  String get auth_create_workstation => '创建你的工作站';

  @override
  String get auth_login_title => '登录';

  @override
  String get auth_register_title => '创建账户';

  @override
  String get auth_google_btn => '使用 Google 继续';

  @override
  String get auth_forgot_password => '忘记密码？';

  @override
  String get auth_no_account => '没有账户？';

  @override
  String get auth_already_account => '已有账户？';

  @override
  String get auth_accept_terms => '我接受服务条款';

  @override
  String get auth_email_invalid => '电子邮件无效';

  @override
  String get auth_password_min => '最少 6 个字符';

  @override
  String get auth_enter_email_reset => '请输入你的电子邮件以重置密码';

  @override
  String get auth_reset_email_sent => '重置邮件已发送';

  @override
  String get auth_terms_required => '请接受服务条款';

  @override
  String get common_loading => '加载中...';

  @override
  String get common_retry => '重试';

  @override
  String get common_close => '关闭';

  @override
  String get common_confirm => '确认';

  @override
  String get common_ok => '确定';

  @override
  String get common_search => '搜索';

  @override
  String get common_new => '新建';

  @override
  String get common_send => '发送';

  @override
  String get common_yes => '是';

  @override
  String get common_no => '否';

  @override
  String get gen_your_idea => '你的想法';

  @override
  String get gen_add_snippet => '添加代码片段';

  @override
  String get gen_describe_project => '描述你的项目或口述你的头脑风暴...';

  @override
  String get gen_expertise_title => '职业背景';

  @override
  String get gen_search_job => '搜索职业...';

  @override
  String get gen_context_target => '背景与目标';

  @override
  String get gen_add_snippet_context => '将代码片段添加到背景';

  @override
  String get gen_context_hint => '项目、领域...';

  @override
  String get gen_audience_hint => '结果是给谁看的？';

  @override
  String get gen_constraints_hint => '例如：不要使用技术术语...';

  @override
  String get gen_exclusions_hint => '例如：不要提及特定品牌...';

  @override
  String get gen_context_label => '背景';

  @override
  String get gen_audience_label => '受众';

  @override
  String get gen_constraints_label => '约束条件';

  @override
  String get gen_exclusions_label => '排除项 (不要做)';

  @override
  String get gen_additional_options => '其他选项';

  @override
  String get gen_include_examples => '包含示例';

  @override
  String get gen_include_steps => '包含步骤';

  @override
  String get gen_include_best_practices => '包含最佳实践';

  @override
  String get gen_output_options => '输出选项';

  @override
  String get gen_format_label => '格式';

  @override
  String get gen_tone_label => '语气';

  @override
  String get gen_length_label => '长度';

  @override
  String get gen_generate_prompt => '生成提示语';

  @override
  String get gen_variants => '变体';

  @override
  String get gen_playground => 'AI 游乐场';

  @override
  String get gen_share_image => '分享图片';

  @override
  String get gen_generate_pdf => '生成 PDF';

  @override
  String get gen_complete_idea => '完善你的想法。';

  @override
  String get gen_generation_failed => '生成失败。';

  @override
  String get gen_generating_image => '正在生成图片...';

  @override
  String get gen_image_error => '图片捕捉错误。';

  @override
  String get gen_no_prompt_test => '没有可测试的提示语。';

  @override
  String get gen_ai_vocal_analysis => 'AI 语音分析...';

  @override
  String get gen_brainstorm_error => '头脑风暴错误。';

  @override
  String get gen_mic_required => '需要麦克风权限。';

  @override
  String get gen_vocal_unavailable => '语音服务不可用。';

  @override
  String get gen_tag_limit => '已达到 4 个标签的限制';

  @override
  String get gen_filter_tags => '筛选标签...';

  @override
  String gen_delete_variable(String name) {
    return '删除变量 $name';
  }

  @override
  String gen_variable_content(String name) {
    return '$name 的内容...';
  }

  @override
  String get gen_smart_variables => '智能变量';

  @override
  String get gen_snippet_new => '新代码片段';

  @override
  String get gen_snippet_title => '标题';

  @override
  String get gen_snippet_content => '内容';

  @override
  String get gen_snippet_empty => '空';

  @override
  String get gen_generated_with => '由 Prompt Expert App 生成';

  @override
  String get gen_ask_prompt => '针对你的提示语提问...';

  @override
  String get gen_connection_error => '连接错误，请重试。';

  @override
  String get gen_test_prompt_live => '实时测试你的提示语';

  @override
  String get gen_system_prompt_info => '生成的提示语已配置为严格指令 (System Prompt)。';

  @override
  String get profile_library => '库';

  @override
  String get profile_preferences => '首选项';

  @override
  String get profile_danger_zone => '危险区域';

  @override
  String get profile_delete_account => '删除我的账户';

  @override
  String get profile_delete_subtitle => '不可逆的操作';

  @override
  String get profile_activity_7days => '最近 7 天的活动';

  @override
  String get profile_expertise_badges => '专业徽章';

  @override
  String profile_snippets_saved(int count) {
    return '已保存 $count 个代码片段';
  }

  @override
  String get profile_manage => '管理';

  @override
  String get profile_my_library => '我的库';

  @override
  String get profile_library_empty => '库为空';

  @override
  String get profile_library_empty_sub => '创建可重用的代码片段，以便在未来生成提示语时节省时间。';

  @override
  String get profile_choose_avatar => '选择专家头像';

  @override
  String get profile_avatar_updated => '头像已更新';

  @override
  String get profile_edit_name => '编辑名称';

  @override
  String get profile_new_name => '新名称';

  @override
  String get profile_name_updated => '名称已更新';

  @override
  String get profile_notifications_on => '已启用';

  @override
  String get profile_notifications_off => '已禁用';

  @override
  String get profile_language_label => '语言';

  @override
  String get profile_clear_cache => '清除缓存';

  @override
  String get profile_clear_cache_sub => '释放空间';

  @override
  String get profile_clear_cache_confirm => '清除缓存？';

  @override
  String get profile_cache_cleared => '缓存已清除';

  @override
  String get profile_logout_question => '退出登录？';

  @override
  String get profile_level_label => '等级';

  @override
  String get profile_cloud_label => '云端';

  @override
  String get settings_ok => '确定';

  @override
  String get settings_language_title => '语言';

  @override
  String get settings_format_title => '格式';

  @override
  String get settings_precision_title => '精度';

  @override
  String get settings_theme_neon => '霓虹氛围';

  @override
  String get settings_api_custom => '自定义 API 密钥';

  @override
  String get settings_btn_delete => '删除';

  @override
  String get settings_btn_cancel => '取消';

  @override
  String get settings_btn_save => '保存';

  @override
  String get settings_export_title => '导出数据';

  @override
  String get settings_btn_export => '导出';

  @override
  String get settings_btn_choose_file => '选择文件';

  @override
  String get gen_pro_workstation => '专业工作站';

  @override
  String get gen_analytical_power => '分析力';

  @override
  String get gen_smart_fields => '智能字段';

  @override
  String get gen_snippets_title => '代码段';

  @override
  String get gen_snippets_empty => '空';

  @override
  String get gen_new => '新建';

  @override
  String get gen_snippet_title_label => '标题';

  @override
  String get gen_snippet_content_label => '内容';

  @override
  String get gen_pdf_report_title => 'Prompt Expert - 报告';

  @override
  String get profile_storage_used => '已用空间';

  @override
  String get profile_error_saving => '保存时出错';

  @override
  String get help_fill_fields => '请填写所有字段';

  @override
  String get help_request_sent => '请求已成功发送！';

  @override
  String get diag_title => '诊断';

  @override
  String get diag_refresh => '刷新';

  @override
  String get diag_reset_onboarding => '重置引导';

  @override
  String get help_center_title => '帮助中心';

  @override
  String get help_search_hint => '在帮助中搜索...';

  @override
  String get help_faq_title => '常见问题';

  @override
  String get help_contact_title => '联系表单';

  @override
  String get help_label_subject => '主题';

  @override
  String get help_hint_subject => '简要描述您的需求';

  @override
  String get help_label_email => '电子邮件';

  @override
  String get help_label_message => '信息';

  @override
  String get help_hint_message => '详细描述您的问题或疑问...';

  @override
  String get help_btn_send => '发送请求';

  @override
  String get help_support_email_title => '客服邮箱';

  @override
  String get help_response_time => '24个工作小时内回复';

  @override
  String get storage_mgmt_title => '存储管理';

  @override
  String get storage_local_title => '本地存储';

  @override
  String get storage_local_desc => '包含您的即时历史记录和偏好。';

  @override
  String get storage_cache_title => '图片缓存';

  @override
  String get storage_cache_desc => '临时图片和头像。';

  @override
  String get storage_btn_clear => '清除';

  @override
  String get storage_btn_clear_all => '全部清除';

  @override
  String get profile_form_complete_title => '完成个人资料';

  @override
  String get profile_form_edit_title => '编辑个人资料';

  @override
  String get profile_form_first_name => '名字';

  @override
  String get profile_form_last_name => '姓氏';

  @override
  String get profile_form_username => '用户名 (@)';

  @override
  String get profile_form_username_hint => '用户名';

  @override
  String get profile_form_username_taken => '该用户名已被占用';

  @override
  String get profile_form_required => '必填字段';

  @override
  String get profile_form_min_chars => '至少 3 个字符';

  @override
  String get profile_form_save_btn => '保存';

  @override
  String get profile_form_skip_btn => '暂时跳过';

  @override
  String get profile_form_username_help => '仅限字母、数字和下划线 (_)';

  @override
  String get profile_form_initial_desc => '告诉我们更多关于您的信息，以个性化您的体验。';

  @override
  String get profile_form_edit_desc => '更新您的个人信息。';

  @override
  String get diag_system_status => '系统状态';

  @override
  String get diag_onboarding_reset_msg => '引导页重置';
}

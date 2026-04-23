// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get app_title => 'Prompt Expert';

  @override
  String get welcome => 'Bienvenido a Prompt Expert';

  @override
  String get select_language => 'Seleccionar idioma';

  @override
  String get nav_home => 'Inicio';

  @override
  String get nav_generate => 'Generar';

  @override
  String get nav_history => 'Historial';

  @override
  String get nav_profile => 'Perfil';

  @override
  String get nav_settings => 'Ajustes';

  @override
  String get home => 'Inicio';

  @override
  String get settings => 'Ajustes';

  @override
  String get profile => 'Perfil';

  @override
  String get description => 'Descripción';

  @override
  String get login => 'Iniciar sesión';

  @override
  String get register => 'Registrarse';

  @override
  String get email => 'Correo electrónico';

  @override
  String get password => 'Contraseña';

  @override
  String get logout => 'Cerrar sesión';

  @override
  String get prompt_generator => 'Generador';

  @override
  String get history => 'Historial';

  @override
  String get save => 'Guardar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Eliminar';

  @override
  String get edit => 'Editar';

  @override
  String get error => 'Error';

  @override
  String get success => 'Éxito';

  @override
  String get account => 'Cuenta';

  @override
  String get security => 'Seguridad';

  @override
  String get notifications => 'Notificaciones';

  @override
  String get appearance => 'Apariencia';

  @override
  String get help => 'Ayuda';

  @override
  String get about => 'Acerca de';

  @override
  String get privacy_policy => 'Política de privacidad';

  @override
  String get terms_of_service => 'Términos de servicio';

  @override
  String get greeting_morning => 'Buenos días';

  @override
  String get greeting_evening => 'Buenas noches';

  @override
  String get home_dashboard_title => 'Panel de control';

  @override
  String get home_ready_to_create => '¿Listo para crear?';

  @override
  String get home_last_creation => 'ÚLTIMA CREACIÓN';

  @override
  String get home_untitled => 'Sin título';

  @override
  String get home_open_history => 'ABRIR HISTORIAL';

  @override
  String get home_first_prompt => '¿Listo para forjar tu primer super-prompt?';

  @override
  String get home_new_generation => 'NUEVA GENERACIÓN';

  @override
  String get home_recommended => 'Recomendado para ti';

  @override
  String get home_system_performance => 'Rendimiento del sistema';

  @override
  String get home_prompt_gallery => 'Galería de Prompts (Leyendas)';

  @override
  String get home_quality_label => 'CALIDAD';

  @override
  String get home_prompts_label => 'PROMPTS';

  @override
  String get home_offline_banner => 'Modo offline: sincronización suspendida';

  @override
  String get home_coming_soon =>
      'Próximamente: ¡Importación directa de modelos!';

  @override
  String get settings_appearance_section => 'Apariencia y Tema';

  @override
  String get settings_neon_theme => 'Ambiente Neón';

  @override
  String get settings_language => 'Idioma de la interfaz';

  @override
  String get settings_pro_section => 'Modo Pro – Clave API';

  @override
  String get settings_api_key => 'Clave API personalizada';

  @override
  String get settings_api_key_configured => '● Configurada (Personalizada)';

  @override
  String get settings_api_key_not_configured => 'No configurada (Gratis)';

  @override
  String get settings_generation_section => 'Generación de Prompts';

  @override
  String get settings_export_format => 'Formato de exportación';

  @override
  String get settings_prompt_precision => 'Precisión del Prompt';

  @override
  String get settings_system_section => 'Preferencias del sistema';

  @override
  String get settings_notifications_subtitle => 'Alertas de generación';

  @override
  String get settings_autosave => 'Autoguardado';

  @override
  String get settings_autosave_subtitle => 'Historial local';

  @override
  String get settings_data_section => 'Datos y Sincronización';

  @override
  String get settings_export_data => 'Exportar mis datos';

  @override
  String get settings_export_data_subtitle => 'Descargar un archivo .json';

  @override
  String get settings_import_data => 'Importar una copia de seguridad';

  @override
  String get settings_import_data_subtitle => 'Restaurar desde .json';

  @override
  String get settings_support_section => 'Soporte y Legal';

  @override
  String get settings_help_center => 'Centro de ayuda';

  @override
  String get settings_help_subtitle => 'FAQ y soporte';

  @override
  String get settings_version => 'Versión 1.0.0';

  @override
  String get settings_language_changed => 'Idioma cambiado';

  @override
  String get history_title => 'Historial';

  @override
  String history_saved_count(int count) {
    return '$count creaciones guardadas';
  }

  @override
  String get history_search_hint => 'Buscar...';

  @override
  String get history_empty_title => 'Aún no hay prompts';

  @override
  String get history_empty_subtitle => 'Tus prompts generados aparecerán aquí.';

  @override
  String get history_favorites => 'Favoritos';

  @override
  String get history_all => 'Todos';

  @override
  String get history_delete_confirm => '¿Eliminar este prompt?';

  @override
  String get history_deleted => 'Prompt eliminado';

  @override
  String get history_offline => 'Modo offline: sincronización suspendida';

  @override
  String get history_clear_all => '¿Borrar todo el historial?';

  @override
  String get history_clear_confirm => 'Eliminar todo';

  @override
  String get history_copied => '¡Copiado!';

  @override
  String get history_filter_all => 'Todos';

  @override
  String get profile_title => 'Mi Perfil';

  @override
  String get profile_prompts_generated => 'Prompts Generados';

  @override
  String get profile_snippets => 'Snippets';

  @override
  String get profile_edit_profile => 'Editar Perfil';

  @override
  String get profile_snippets_title => 'Mis Snippets';

  @override
  String get profile_snippets_empty => 'Aún no hay snippets';

  @override
  String get profile_add_snippet => 'Añadir un snippet';

  @override
  String get profile_language_title => 'Idioma de la interfaz';

  @override
  String get profile_logout => 'Cerrar sesión';

  @override
  String get profile_logout_confirm =>
      '¿Estás seguro de que quieres cerrar sesión?';

  @override
  String profile_level(int level) {
    return 'Nivel $level';
  }

  @override
  String profile_storage(String mb) {
    return '$mb MB usados';
  }

  @override
  String get generator_title => 'Generador Experto';

  @override
  String get generator_config_tab => 'Configuración';

  @override
  String get generator_result_tab => 'Resultado';

  @override
  String get generator_generate_btn => 'Generar Prompt Experto';

  @override
  String get generator_idea_label => 'Idea Principal';

  @override
  String get generator_context_label => 'Contexto';

  @override
  String get generator_audience_label => 'Audiencia';

  @override
  String get generator_result_title => 'Resultado Experto';

  @override
  String get generator_copy => 'Copiar prompt';

  @override
  String get generator_copied => '¡Copiado!';

  @override
  String get generator_no_result => 'Aún no se ha generado ningún prompt.';

  @override
  String get generator_share =>
      '¡Mira este super prompt generado con la app Prompt Expert! 🚀';

  @override
  String get dialog_language_changed => 'Idioma cambiado';

  @override
  String dialog_language_changed_msg(String lang) {
    return 'La interfaz ahora está en $lang';
  }

  @override
  String get dialog_key_saved => 'Clave guardada';

  @override
  String get dialog_key_saved_msg =>
      'Tu clave API ha sido guardada de forma segura.';

  @override
  String get dialog_key_deleted => 'Clave eliminada';

  @override
  String get dialog_key_deleted_msg =>
      'Volviendo a la clave gratuita por defecto.';

  @override
  String get dialog_export_title => 'Exportar datos';

  @override
  String get dialog_export_msg =>
      'Se generará un archivo .json con todos tus prompts y snippets.';

  @override
  String get dialog_export_btn => 'Exportar';

  @override
  String get dialog_import_title => 'Importar una copia de seguridad';

  @override
  String get dialog_import_msg =>
      'Los datos del archivo seleccionado se añadirán a tu historial actual (sin eliminaciones).';

  @override
  String get dialog_import_btn => 'Elegir un archivo';

  @override
  String get dialog_export_success => 'Exportación exitosa';

  @override
  String get dialog_import_success => 'Importación exitosa';

  @override
  String get dialog_export_error => 'Error de exportación';

  @override
  String get dialog_import_error => 'Error de importación';

  @override
  String get auth_welcome_back => 'Bienvenido de nuevo';

  @override
  String get auth_create_workstation => 'Crea tu estación de trabajo';

  @override
  String get auth_login_title => 'Iniciar sesión';

  @override
  String get auth_register_title => 'Crear cuenta';

  @override
  String get auth_google_btn => 'Continuar con Google';

  @override
  String get auth_forgot_password => '¿Olvidaste tu contraseña?';

  @override
  String get auth_no_account => '¿No tienes cuenta?';

  @override
  String get auth_already_account => '¿Ya tienes una cuenta?';

  @override
  String get auth_accept_terms => 'Acepto los términos de servicio';

  @override
  String get auth_email_invalid => 'Correo inválido';

  @override
  String get auth_password_min => 'Mín. 6 caracteres';

  @override
  String get auth_enter_email_reset =>
      'Introduce tu correo para restablecer tu contraseña';

  @override
  String get auth_reset_email_sent => 'Correo de restablecimiento enviado';

  @override
  String get auth_terms_required =>
      'Por favor, acepta los términos de servicio';

  @override
  String get common_loading => 'Cargando...';

  @override
  String get common_retry => 'Reintentar';

  @override
  String get common_close => 'Cerrar';

  @override
  String get common_confirm => 'Confirmar';

  @override
  String get common_ok => 'Aceptar';

  @override
  String get common_search => 'Buscar';

  @override
  String get common_new => 'Nuevo';

  @override
  String get common_send => 'Enviar';

  @override
  String get common_yes => 'Sí';

  @override
  String get common_no => 'No';

  @override
  String get gen_your_idea => 'TU IDEA';

  @override
  String get gen_add_snippet => 'Añadir un snippet';

  @override
  String get gen_describe_project =>
      'Describe tu proyecto o dicta tu lluvia de ideas...';

  @override
  String get gen_expertise_title => 'EXPERTO EN EL TRABAJO';

  @override
  String get gen_search_job => 'Buscar un trabajo...';

  @override
  String get gen_context_target => 'CONTEXTO Y OBJETIVO';

  @override
  String get gen_add_snippet_context => 'Añadir snippet al contexto';

  @override
  String get gen_context_hint => 'Proyecto, dominio...';

  @override
  String get gen_audience_hint => '¿Para quién es el resultado?';

  @override
  String get gen_constraints_hint => 'Ej: Sin tecnicismos...';

  @override
  String get gen_exclusions_hint => 'Ej: No mencionar marcas...';

  @override
  String get gen_context_label => 'Contexto';

  @override
  String get gen_audience_label => 'Audiencia';

  @override
  String get gen_constraints_label => 'Restricciones';

  @override
  String get gen_exclusions_label => 'Exclusiones (NO HACER)';

  @override
  String get gen_additional_options => 'OPCIONES ADICIONALES';

  @override
  String get gen_include_examples => 'Incluir ejemplos';

  @override
  String get gen_include_steps => 'Incluir pasos';

  @override
  String get gen_include_best_practices => 'Incluir mejores prácticas';

  @override
  String get gen_output_options => 'OPCIONES DE SALIDA';

  @override
  String get gen_format_label => 'Formato';

  @override
  String get gen_tone_label => 'Tono';

  @override
  String get gen_length_label => 'Longitud';

  @override
  String get gen_generate_prompt => 'GENERAR PROMPT';

  @override
  String get gen_variants => 'VARIANTES';

  @override
  String get gen_playground => 'AI PLAYGROUND';

  @override
  String get gen_share_image => 'COMPARTIR IMAGEN';

  @override
  String get gen_generate_pdf => 'GENERAR PDF';

  @override
  String get gen_complete_idea => 'Completa tu idea.';

  @override
  String get gen_generation_failed => 'Error en la generación.';

  @override
  String get gen_generating_image => 'Generando imagen...';

  @override
  String get gen_image_error => 'Error al capturar la imagen.';

  @override
  String get gen_no_prompt_test => 'No hay prompt para probar.';

  @override
  String get gen_ai_vocal_analysis => 'Análisis vocal por IA...';

  @override
  String get gen_brainstorm_error => 'Error en la lluvia de ideas.';

  @override
  String get gen_mic_required => 'Acceso al micro requerido.';

  @override
  String get gen_vocal_unavailable => 'Servicio de voz no disponible.';

  @override
  String get gen_tag_limit => 'Límite de 4 etiquetas alcanzado';

  @override
  String get gen_filter_tags => 'Filtrar etiquetas...';

  @override
  String gen_delete_variable(String name) {
    return 'Eliminar variable $name';
  }

  @override
  String gen_variable_content(String name) {
    return 'Contenido para $name...';
  }

  @override
  String get gen_smart_variables => 'VARIABLES INTELIGENTES';

  @override
  String get gen_snippet_new => 'Nuevo snippet';

  @override
  String get gen_snippet_title => 'Título';

  @override
  String get gen_snippet_content => 'Contenido';

  @override
  String get gen_snippet_empty => 'Vacío';

  @override
  String get gen_generated_with => 'Generado con la app Prompt Expert';

  @override
  String get gen_ask_prompt => 'Haz una pregunta sobre tu prompt...';

  @override
  String get gen_connection_error => 'Error de conexión. Inténtalo de nuevo.';

  @override
  String get gen_test_prompt_live => 'Prueba tu prompt en vivo';

  @override
  String get gen_system_prompt_info =>
      'El prompt generado está configurado como una instrucción estricta (System Prompt).';

  @override
  String get profile_library => 'Biblioteca';

  @override
  String get profile_preferences => 'Preferencias';

  @override
  String get profile_danger_zone => 'Zona de peligro';

  @override
  String get profile_delete_account => 'Eliminar mi cuenta';

  @override
  String get profile_delete_subtitle => 'Acción irreversible';

  @override
  String get profile_activity_7days => 'ACTIVIDAD ÚLTIMOS 7 DÍAS';

  @override
  String get profile_expertise_badges => 'INSIGNIAS DE EXPERTO';

  @override
  String profile_snippets_saved(int count) {
    return '$count SNIPPETS GUARDADOS';
  }

  @override
  String get profile_manage => 'GESTIONAR';

  @override
  String get profile_my_library => 'MI BIBLIOTECA';

  @override
  String get profile_library_empty => 'Biblioteca vacía';

  @override
  String get profile_library_empty_sub =>
      'Crea snippets reutilizables para ahorrar tiempo en futuras generaciones de prompts.';

  @override
  String get profile_choose_avatar => 'ELEGIR AVATAR EXPERTO';

  @override
  String get profile_avatar_updated => 'Avatar actualizado';

  @override
  String get profile_edit_name => 'Editar nombre';

  @override
  String get profile_new_name => 'Nuevo nombre';

  @override
  String get profile_name_updated => 'Nombre actualizado';

  @override
  String get profile_notifications_on => 'Activado';

  @override
  String get profile_notifications_off => 'Desactivado';

  @override
  String get profile_language_label => 'Idioma';

  @override
  String get profile_clear_cache => 'Limpiar caché';

  @override
  String get profile_clear_cache_sub => 'Liberar espacio';

  @override
  String get profile_clear_cache_confirm => '¿Limpiar caché?';

  @override
  String get profile_cache_cleared => 'Caché limpiada';

  @override
  String get profile_logout_question => '¿Cerrar sesión?';

  @override
  String get profile_level_label => 'NIVEL';

  @override
  String get profile_cloud_label => 'CLOUD';

  @override
  String get settings_ok => 'Aceptar';

  @override
  String get settings_language_title => 'Idioma';

  @override
  String get settings_format_title => 'Formato';

  @override
  String get settings_precision_title => 'Precisión';

  @override
  String get settings_theme_neon => 'Ambiente Neón';

  @override
  String get settings_api_custom => 'Clave de API personalizada';

  @override
  String get settings_btn_delete => 'Eliminar';

  @override
  String get settings_btn_cancel => 'Cancelar';

  @override
  String get settings_btn_save => 'Guardar';

  @override
  String get settings_export_title => 'Exportar datos';

  @override
  String get settings_btn_export => 'Exportar';

  @override
  String get settings_btn_choose_file => 'Elegir archivo';

  @override
  String get gen_pro_workstation => 'ESTACIÓN DE TRABAJO PRO';

  @override
  String get gen_analytical_power => 'POTENCIA ANALÍTICA';

  @override
  String get gen_smart_fields => 'CAMPOS INTELIGENTES';

  @override
  String get gen_snippets_title => 'SNIPPETS';

  @override
  String get gen_snippets_empty => 'Vacío';

  @override
  String get gen_new => 'Nuevo';

  @override
  String get gen_snippet_title_label => 'Título';

  @override
  String get gen_snippet_content_label => 'Contenido';

  @override
  String get gen_pdf_report_title => 'Prompt Expert - Informe';

  @override
  String get profile_storage_used => 'Espacio utilizado';

  @override
  String get profile_error_saving => 'Ocurrió un error al guardar';

  @override
  String get help_fill_fields => 'Por favor complete todos los campos';

  @override
  String get help_request_sent => '¡Solicitud enviada con éxito!';

  @override
  String get diag_title => 'Diagnóstico';

  @override
  String get diag_refresh => 'Refrescar';

  @override
  String get diag_reset_onboarding => 'Reiniciar Onboarding';

  @override
  String get help_center_title => 'Centro de ayuda';

  @override
  String get help_search_hint => 'Buscar en la ayuda...';

  @override
  String get help_faq_title => 'Preguntas frecuentes';

  @override
  String get help_contact_title => 'Formulario de contacto';

  @override
  String get help_label_subject => 'Asunto';

  @override
  String get help_hint_subject => 'Describa brevemente su solicitud';

  @override
  String get help_label_email => 'Correo electrónico';

  @override
  String get help_label_message => 'Mensaje';

  @override
  String get help_hint_message =>
      'Describa su problema o pregunta en detalle...';

  @override
  String get help_btn_send => 'Enviar solicitud';

  @override
  String get help_support_email_title => 'Correo electrónico de soporte';

  @override
  String get help_response_time => 'Respuesta en 24 horas hábiles';

  @override
  String get storage_mgmt_title => 'Gestión de Almacenamiento';

  @override
  String get storage_local_title => 'Almacenamiento Local';

  @override
  String get storage_local_desc =>
      'Contiene su historial inmediato y preferencias.';

  @override
  String get storage_cache_title => 'Caché de Imágenes';

  @override
  String get storage_cache_desc => 'Imágenes temporales y avatares.';

  @override
  String get storage_btn_clear => 'BORRAR';

  @override
  String get storage_btn_clear_all => 'BORRAR TODO';

  @override
  String get profile_form_complete_title => 'Completar Perfil';

  @override
  String get profile_form_edit_title => 'Editar Perfil';

  @override
  String get profile_form_first_name => 'Nombre';

  @override
  String get profile_form_last_name => 'Apellido';

  @override
  String get profile_form_username => 'Nombre de usuario (@)';

  @override
  String get profile_form_username_hint => 'nombredeusuario';

  @override
  String get profile_form_username_taken =>
      'Este nombre de usuario ya está en uso';

  @override
  String get profile_form_required => 'Campo obligatorio';

  @override
  String get profile_form_min_chars => 'Mínimo 3 caracteres';

  @override
  String get profile_form_save_btn => 'GUARDAR';

  @override
  String get profile_form_skip_btn => 'Omitir por ahora';

  @override
  String get profile_form_username_help =>
      'Solo letras, números y guion bajo (_)';

  @override
  String get profile_form_initial_desc =>
      'Cuéntanos más sobre ti para personalizar tu experiencia.';

  @override
  String get profile_form_edit_desc => 'Actualiza tu información personal.';

  @override
  String get diag_system_status => 'Estado del sistema';

  @override
  String get diag_onboarding_reset_msg => 'Onboarding restablecido';
}

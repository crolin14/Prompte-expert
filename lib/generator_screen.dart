import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import 'glass_widgets.dart';
import 'locale/app_locale.dart';
import 'providers/locale_provider.dart';
import 'services/super_prompt_service.dart';
import 'widgets/animated_job_grid_new.dart';
import 'widgets/config_result_header.dart';
import 'widgets/quick_tag_widget.dart';
import 'widgets/tooltip_widget.dart';

class GeneratorScreen extends StatefulWidget {
  const GeneratorScreen({super.key});

  @override
  State<GeneratorScreen> createState() => _GeneratorScreenState();
}

class _GeneratorScreenState extends State<GeneratorScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  final ScrollController _scrollController = ScrollController();
  int _currentTab = 0; // 0 = Configuration, 1 = Résultat
  String? _lastGeneratedPrompt;

  // --- ÉTAT GLOBAL ---
  String _selectedJobKey = 'job_dev';

  // --- VARIABLES MÉTIERS (Clés internes) ---
  String _devTaskKey = 'opt_dev_arch';
  String _devSeniorityKey = 'opt_senior';

  String _desStyleKey = 'opt_des_flat';
  String _desSupportKey = 'opt_des_id';
  String _desMoodKey = 'opt_des_pro';
  String _desDetailKey = 'opt_des_photo';

  String _vidRhythmKey = 'opt_vid_dyn';
  String _vidFormatKey = 'opt_vid_yt';
  String _vidSoftKey = 'opt_vid_prem';

  String _scrObjKey = 'opt_scr_narr';
  String _scrFormatKey = 'opt_scr_short';
  String _scrToneKey = 'opt_scr_conv';
  String _scrStructKey = 'opt_scr_hook';

  String _cmPlatformKey = 'opt_cm_inst';
  String _cmGoalKey = 'opt_cm_eng';
  String _cmTypeKey = 'opt_cm_cal';
  String _cmToneKey = 'opt_cm_corp';

  void _resetJobSpecificVariables() {
    switch (_selectedJobKey) {
      case 'job_dev':
        _devTaskKey = 'opt_dev_arch';
        _devSeniorityKey = 'opt_senior';
        break;
      case 'job_designer':
        _desStyleKey = 'opt_des_flat';
        _desSupportKey = 'opt_des_id';
        _desMoodKey = 'opt_des_pro';
        _desDetailKey = 'opt_des_photo';
        break;
      case 'job_video':
        _vidRhythmKey = 'opt_vid_dyn';
        _vidFormatKey = 'opt_vid_yt';
        _vidSoftKey = 'opt_vid_prem';
        break;
      case 'job_script':
        _scrObjKey = 'opt_scr_narr';
        _scrFormatKey = 'opt_scr_short';
        _scrToneKey = 'opt_scr_conv';
        _scrStructKey = 'opt_scr_hook';
        break;
      case 'job_cm':
        _cmPlatformKey = 'opt_cm_inst';
        _cmGoalKey = 'opt_cm_eng';
        _cmTypeKey = 'opt_cm_cal';
        _cmToneKey = 'opt_cm_corp';
        break;
    }
  }

  // --- CONTRÔLEURS TEXTE ---
  final TextEditingController _ideaController = TextEditingController();
  final TextEditingController _stackController = TextEditingController();
  final TextEditingController _typoController = TextEditingController();
  final TextEditingController _rushController = TextEditingController();
  final TextEditingController _colorController = TextEditingController();
  final TextEditingController _vfxController = TextEditingController();

  @override
  void dispose() {
    _ideaController.dispose();
    _stackController.dispose();
    _typoController.dispose();
    _rushController.dispose();
    _colorController.dispose();
    _vfxController.dispose();
    super.dispose();
  }

  String _generateMasterPrompt() {
    final String idea = _ideaController.text.trim();
    final localeProvider = Provider.of<LocaleProvider>(context, listen: false);
    final lang = localeProvider.currentLocale.languageCode;

    // Extraire les données de configuration selon le métier
    final configData = SuperPromptService.extractConfigData(
      selectedJobKey: _selectedJobKey,
      jobSpecificData: _getJobSpecificData(),
    );

    // Générer le super-prompt
    return SuperPromptService.generateSuperPrompt(
      selectedJobKey: _selectedJobKey,
      userIdea: idea,
      configData: configData,
      formatSelection: 'Markdown avec blocs de code',
      language: lang,
    );
  }

  Map<String, dynamic> _getJobSpecificData() {
    switch (_selectedJobKey) {
      case 'job_dev':
        return {
          'task': AppLocale.tr(context, _devTaskKey),
          'seniority': AppLocale.tr(context, _devSeniorityKey),
          'stack': _stackController.text,
        };
      case 'job_designer':
        return {
          'style': AppLocale.tr(context, _desStyleKey),
          'support': AppLocale.tr(context, _desSupportKey),
          'mood': AppLocale.tr(context, _desMoodKey),
          'details': AppLocale.tr(context, _desDetailKey),
          'typo': _typoController.text,
        };
      case 'job_video':
        return {
          'rhythm': AppLocale.tr(context, _vidRhythmKey),
          'format': AppLocale.tr(context, _vidFormatKey),
          'software': AppLocale.tr(context, _vidSoftKey),
          'rush': _rushController.text,
          'color': _colorController.text,
          'vfx': _vfxController.text,
        };
      case 'job_script':
        return {
          'objective': AppLocale.tr(context, _scrObjKey),
          'script_format': AppLocale.tr(context, _scrFormatKey),
          'tone': AppLocale.tr(context, _scrToneKey),
          'structure': AppLocale.tr(context, _scrStructKey),
        };
      case 'job_cm':
        return {
          'platform': AppLocale.tr(context, _cmPlatformKey),
          'cm_objective': AppLocale.tr(context, _cmGoalKey),
          'content_type': AppLocale.tr(context, _cmTypeKey),
          'cm_tone': AppLocale.tr(context, _cmToneKey),
        };
      default:
        return {};
    }
  }

  void _handleGeneration() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      final prompt = _generateMasterPrompt();
      await Future.delayed(const Duration(seconds: 1));
      if (mounted) {
        setState(() {
          _isLoading = false;
          _lastGeneratedPrompt = prompt;
          _currentTab = 1; // Switch to Result tab
        });
        _showResultSheet(prompt);
      }
    }
  }

  void _showResultSheet(String prompt) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => GlassCard(
        borderRadius: 32,
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              AppLocale.tr(context, 'meta_prompt_title'),
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.4,
              ),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.26),
                borderRadius: BorderRadius.circular(16),
              ),
              child: SingleChildScrollView(
                child: Text(
                  prompt,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.7),
                    fontSize: 13,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            _ShinyButton(
              text: AppLocale.tr(context, 'copy_prompt'),
              onPressed: () {
                Clipboard.setData(ClipboardData(text: prompt));
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(AppLocale.tr(context, 'copied_msg'))),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassBackground(
        enableParallax: true,
        scrollController: _scrollController,
        child: CustomScrollView(
          controller: _scrollController,
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverAppBar(
              expandedHeight: 100,
              backgroundColor: Colors.transparent,
              elevation: 0,
              flexibleSpace: FlexibleSpaceBar(
                title: Text(
                  AppLocale.tr(context, 'generate'),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Column(
                children: [
                  // 🎨 HEADER HARMONISÉ (Configuration/Résultat)
                  ConfigResultHeader(
                    title: AppLocale.tr(context, 'configuration'),
                    subtitle: _currentTab == 0
                        ? AppLocale.tr(context, 'config_subtitle')
                        : AppLocale.tr(context, 'result_subtitle'),
                    onTap: () => setState(() => _currentTab = 1 - _currentTab),
                  ),
                  // 🎨 ESPACE POUR LE CONTENU (header supprimé)
                  const SizedBox(height: 16),

                  // CONTENU BASÉ SUR L'ONGLET
                  if (_currentTab == 0) ...[
                    // TAB 1: CONFIGURATION
                    _buildConfigurationContent(),
                  ] else ...[
                    // TAB 2: RÉSULTAT
                    _buildResultContent(),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConfigurationContent() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 120),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitleWithTooltip(
              AppLocale.tr(context, 'expertise'),
              'expertise',
            ),
            AnimatedJobGrid(
              selectedJobKey: _selectedJobKey,
              onJobSelected: (jobKey) {
                setState(() {
                  _selectedJobKey = jobKey;
                  // Réinitialiser les variables spécifiques au métier
                  _resetJobSpecificVariables();
                  _formKey.currentState?.reset();
                  _formKey.currentState?.validate();
                });
              },
            ),
            JobHelpTooltip(jobKey: _selectedJobKey),
            const SizedBox(height: 30),
            _buildSectionTitleWithTooltip(
              AppLocale.tr(context, 'config_base'),
              'config_base',
            ),
            GlassCard(
              padding: const EdgeInsets.all(20),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: KeyedSubtree(
                  key: ValueKey(_selectedJobKey),
                  child: _buildDynamicForm(),
                ),
              ),
            ),
            const SizedBox(height: 30),
            _buildSectionTitleWithTooltip(
              AppLocale.tr(context, 'raw_idea'),
              'raw_idea',
            ),
            GlassCard(
              padding: const EdgeInsets.all(8),
              child: _buildMainInput(),
            ),
            const SizedBox(height: 40),
            _buildSubmitButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildResultContent() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: Column(
          children: [
            const SizedBox(height: 40),
            Icon(Icons.auto_awesome, size: 80, color: Color(0xFFFF6B5B)),
            const SizedBox(height: 20),
            Text(
              'Prompt Généré !',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Votre super-prompt est prêt.\nConsultez le dialog pour copier.',
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
            ),
            const SizedBox(height: 20),
            if (_lastGeneratedPrompt != null)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.blue.shade200.withValues(alpha: 0.3),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Métadonnées du Prompt',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildMetadataRow('Métier', _getJobDisplayName()),
                    _buildMetadataRow('Statut', 'Généré avec succès'),
                  ],
                ),
              ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  String _getJobDisplayName() {
    switch (_selectedJobKey) {
      case 'job_dev':
        return 'Développeur';
      case 'job_designer':
        return 'Graphiste';
      case 'job_video':
        return 'Monteur Vidéo';
      case 'job_script':
        return 'Scriptwriter';
      case 'job_cm':
        return 'Community Manager';
      default:
        return 'Inconnu';
    }
  }

  Widget _buildMetadataRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: Colors.grey[400]),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: Color(0xFFFF6B5B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitleWithTooltip(String title, String tooltipKey) {
    return SectionTitleWithTooltip(
      title: title,
      tooltipKey: tooltipKey,
      showHelpText: true,
    );
  }

  Widget _buildDynamicForm() {
    switch (_selectedJobKey) {
      case 'job_dev':
        return Column(
          children: [
            _buildDropdown(
              AppLocale.tr(context, 'task_label'),
              [
                'opt_dev_need',
                'opt_dev_arch',
                'opt_dev_spec',
                'opt_dev_front',
                'opt_dev_back',
                'opt_dev_integ',
                'opt_dev_debug',
                'opt_dev_test',
                'opt_dev_refac',
                'opt_dev_prod',
                'opt_dev_maint',
                'opt_dev_doc',
              ],
              _devTaskKey,
              (v) => setState(() => _devTaskKey = v!),
            ),
            _buildDropdown(
              AppLocale.tr(context, 'seniority_label'),
              ['opt_junior', 'opt_senior'],
              _devSeniorityKey,
              (v) => setState(() => _devSeniorityKey = v!),
            ),
            _buildTextField(
              AppLocale.tr(context, 'stack_label'),
              "Flutter, Python, Firebase...",
              _stackController,
            ),
          ],
        );
      case 'job_designer':
        return Column(
          children: [
            _buildDropdown(
              AppLocale.tr(context, 'style_label'),
              [
                'opt_des_flat',
                'opt_des_brut',
                'opt_des_bau',
                'opt_des_cyber',
                'opt_des_vintage',
                'opt_des_luxury',
                'opt_des_premium',
              ],
              _desStyleKey,
              (v) => setState(() => _desStyleKey = v!),
            ),
            _buildDropdown(
              AppLocale.tr(context, 'support_label'),
              ['opt_des_id', 'opt_des_dig', 'opt_des_print'],
              _desSupportKey,
              (v) => setState(() => _desSupportKey = v!),
            ),
            _buildDropdown(
              AppLocale.tr(context, 'mood_label'),
              ['opt_des_pro', 'opt_des_friend', 'opt_des_dyn', 'opt_des_dark'],
              _desMoodKey,
              (v) => setState(() => _desMoodKey = v!),
            ),
            _buildDropdown(
              AppLocale.tr(context, 'details_label'),
              ['opt_des_schem', 'opt_des_photo', 'opt_des_comp'],
              _desDetailKey,
              (v) => setState(() => _desDetailKey = v!),
            ),
            _buildTextField(
              AppLocale.tr(context, 'typo_label'),
              "Montserrat, Roboto...",
              _typoController,
            ),
          ],
        );
      case 'job_video':
        return Column(
          children: [
            _buildDropdown(
              AppLocale.tr(context, 'rhythm_label'),
              ['opt_vid_slow', 'opt_vid_dyn', 'opt_vid_narr', 'opt_vid_asmr'],
              _vidRhythmKey,
              (v) => setState(() => _vidRhythmKey = v!),
            ),
            _buildDropdown(
              AppLocale.tr(context, 'format_label'),
              ['opt_vid_short', 'opt_vid_yt', 'opt_vid_cine', 'opt_vid_sq'],
              _vidFormatKey,
              (v) => setState(() => _vidFormatKey = v!),
            ),
            _buildDropdown(
              AppLocale.tr(context, 'software_label'),
              ['opt_vid_prem', 'opt_vid_dav', 'opt_vid_fcp', 'opt_vid_cap'],
              _vidSoftKey,
              (v) => setState(() => _vidSoftKey = v!),
            ),
            _buildTextField(
              AppLocale.tr(context, 'rush_label'),
              "Vlog, Sport, Interview...",
              _rushController,
            ),
            _buildTextField(
              AppLocale.tr(context, 'color_label'),
              "Cinematic, Teal & Orange...",
              _colorController,
            ),
            _buildTextField(
              AppLocale.tr(context, 'vfx_label'),
              "Overlay, Transition, Titres...",
              _vfxController,
            ),
          ],
        );
      case 'job_script':
        return Column(
          children: [
            _buildDropdown(
              AppLocale.tr(context, 'objective_label'),
              ['opt_scr_narr', 'opt_scr_copy', 'opt_scr_fun', 'opt_scr_corp'],
              _scrObjKey,
              (v) => setState(() => _scrObjKey = v!),
            ),
            _buildDropdown(
              AppLocale.tr(context, 'script_format_label'),
              ['opt_scr_short', 'opt_scr_long', 'opt_scr_pod', 'opt_scr_fic'],
              _scrFormatKey,
              (v) => setState(() => _scrFormatKey = v!),
            ),
            _buildDropdown(
              AppLocale.tr(context, 'tone_label'),
              [
                'opt_scr_conv',
                'opt_scr_formal',
                'opt_scr_punchy',
                'opt_scr_emo',
              ],
              _scrToneKey,
              (v) => setState(() => _scrToneKey = v!),
            ),
            _buildDropdown(
              AppLocale.tr(context, 'structure_label'),
              ['opt_scr_aida', 'opt_scr_hero', 'opt_scr_hook'],
              _scrStructKey,
              (v) => setState(() => _scrStructKey = v!),
            ),
          ],
        );
      case 'job_cm':
        return Column(
          children: [
            _buildDropdown(
              AppLocale.tr(context, 'platform_label'),
              [
                'opt_cm_inst',
                'opt_cm_link',
                'opt_cm_tik',
                'opt_cm_x',
                'opt_cm_fb',
              ],
              _cmPlatformKey,
              (v) => setState(() => _cmPlatformKey = v!),
            ),
            _buildDropdown(
              AppLocale.tr(context, 'cm_objective_label'),
              [
                'opt_cm_eng',
                'opt_cm_conv',
                'opt_cm_aware',
                'opt_cm_crisis',
                'opt_cm_serv',
              ],
              _cmGoalKey,
              (v) => setState(() => _cmGoalKey = v!),
            ),
            _buildDropdown(
              AppLocale.tr(context, 'content_type_label'),
              ['opt_cm_cal', 'opt_cm_cap', 'opt_cm_reply', 'opt_cm_story'],
              _cmTypeKey,
              (v) => setState(() => _cmTypeKey = v!),
            ),
            _buildDropdown(
              AppLocale.tr(context, 'cm_tone_label'),
              ['opt_cm_emp', 'opt_cm_corp', 'opt_cm_humor', 'opt_cm_expert'],
              _cmToneKey,
              (v) => setState(() => _cmToneKey = v!),
            ),
          ],
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildDropdown(
    String label,
    List<String> items,
    String current,
    ValueChanged<String?> onChanged,
  ) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white38, fontSize: 12),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.black12,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white10),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: current,
              isExpanded: true,
              dropdownColor: const Color(0xFF1A1A2E),
              items: items
                  .map(
                    (e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        AppLocale.tr(context, e),
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.white70,
                        ),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    ),
  );

  Widget _buildTextField(
    String label,
    String hint,
    TextEditingController controller,
  ) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white38, fontSize: 12),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          style: const TextStyle(fontSize: 14, color: Colors.white),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.white12),
            filled: true,
            fillColor: Colors.black12,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Colors.white10),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Colors.white10),
            ),
          ),
        ),
      ],
    ),
  );

  Widget _buildMainInput() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Stack(
        children: [
          TextFormField(
            controller: _ideaController,
            maxLines: 5,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: '',
              hintStyle: const TextStyle(color: Colors.white24),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.all(16),
            ),
          ),
          Positioned(
            top: 16,
            left: 16,
            child: AnimatedPlaceholder(
              jobKey: _selectedJobKey,
              controller: _ideaController,
            ),
          ),
        ],
      ),
      const SizedBox(height: 16),
      QuickTagsGrid(jobKey: _selectedJobKey, ideaController: _ideaController),
    ],
  );

  Widget _buildSubmitButton() => _ShinyButton(
    text: AppLocale.tr(context, 'gen_btn'),
    onPressed: _isLoading ? () {} : _handleGeneration,
  );
}

class _ShinyButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  const _ShinyButton({required this.text, required this.onPressed});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.indigoAccent.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 65),
          backgroundColor: Colors.indigoAccent,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 0,
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const FaIcon(FontAwesomeIcons.wandMagicSparkles, size: 20),
            const SizedBox(width: 15),
            Text(
              text,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

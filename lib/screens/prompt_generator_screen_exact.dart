import 'package:flutter/material.dart';
import '../l10n/generated/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';

import '../models/prompt_metadata.dart';
import '../services/open_router_service.dart';
import '../services/auth_service_interface.dart';
import '../theme/glass_theme.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/app_background.dart';
import '../widgets/custom_popup.dart';
import '../services/generation_manager.dart';
import '../providers/snippet_provider.dart';

// Import des nouveaux composants extraits
import '../widgets/generator/expertise_selector.dart';
import '../widgets/generator/model_selection_section.dart';
import '../widgets/generator/quick_tags_section.dart';
import '../widgets/generator/idea_section.dart';
import '../widgets/generator/advanced_options_section.dart';
import '../widgets/generator/additional_options_section.dart';
import '../widgets/generator/output_options_section.dart';
import '../widgets/generator/result_section.dart';

class PromptGeneratorScreenExact extends StatefulWidget {
  const PromptGeneratorScreenExact({super.key});

  @override
  State<PromptGeneratorScreenExact> createState() => _PromptGeneratorScreenExactState();
}

class _PromptGeneratorScreenExactState extends State<PromptGeneratorScreenExact> {
  // --- STATE ---
  Expertise? _selectedExpertise;
  final List<String> _selectedTags = [];
  final TextEditingController _ideaController = TextEditingController();
  final TextEditingController _contextController = TextEditingController();
  final TextEditingController _audienceController = TextEditingController();
  final TextEditingController _constraintsController = TextEditingController();
  final TextEditingController _exclusionsController = TextEditingController();
  final TextEditingController _resultController = TextEditingController();
  final FocusNode _ideaFocusNode = FocusNode();

  final stt.SpeechToText _speechToText = stt.SpeechToText();
  bool _isListening = false;
  bool _speechEnabled = false;

  List<String> _dynamicVariables = [];
  final Map<String, TextEditingController> _dynamicControllers = {};

  bool _isConfigurationTab = true;
  bool _isGenerating = false;
  List<Map<String, String>> _variants = [];
  String? _testResult;
  bool _isTesting = false;

  final TextEditingController _tagSearchController = TextEditingController();
  String _tagSearchQuery = '';

  final TextEditingController _expertiseSearchController = TextEditingController();
  String _expertiseSearchQuery = '';

  String _targetModel = OpenRouterService.modelGLM;
  bool _thinkStepByStep = true;
  bool _includeExamples = false;
  bool _includeSteps = false;
  bool _includeBestPractices = false;

  String _selectedFormat = 'Markdown';
  String _selectedTone = 'Professionnel';
  String _selectedLength = 'Moyen';

  final List<String> _tones = const ['Professionnel', 'Pédagogique', 'Concis', 'Direct', 'Rigoureux'];
  final List<String> _lengths = const ['Court', 'Moyen', 'Long'];

  // --- INITIALIZATION ---

  @override
  void initState() {
    super.initState();
    _ideaController.addListener(_onInputChanged);
    _contextController.addListener(_onInputChanged);
    _audienceController.addListener(_onInputChanged);
    _constraintsController.addListener(_onInputChanged);
    _initSpeech();
  }

  void _initSpeech() async {
    try {
      _speechEnabled = await _speechToText.initialize(
        onError: (val) => debugPrint('Speech Error: $val'),
        onStatus: (val) => debugPrint('Speech Status: $val'),
      );
    } catch (e) {
      _speechEnabled = false;
    }
    if (mounted) setState(() {});
  }

  void _onInputChanged() {
    _extractDynamicVariables();
    if (mounted) setState(() {});
  }

  void _extractDynamicVariables() {
    final matches = RegExp(r'\{\{([^}:]+)(?::([^}]+))?\}\}').allMatches(_ideaController.text);
    final vars = matches.map((m) => m.group(1)!).toSet().toList();
    if (vars.length != _dynamicVariables.length || !vars.every((v) => _dynamicVariables.contains(v))) {
      setState(() {
        _dynamicVariables = vars;
        for (var v in vars) {
          _dynamicControllers.putIfAbsent(v, () => TextEditingController()..addListener(_onInputChanged));
        }
      });
    }
  }

  double _calculatePromptPower() {
    double score = 0.0;
    if (_selectedExpertise != null) score += 0.15;
    
    final ideaText = _ideaController.text.trim().toLowerCase();
    if (ideaText.length > 10) score += 0.10;
    if (ideaText.length > 50) score += 0.10;
    
    final motorKeywords = ['car', 'parce que', 'afin de', 'spécifiquement', 'objectif', 'contrainte', 'précisément', 'notamment', 'résultat', 'exigence'];
    int keywordCount = 0;
    for (var word in motorKeywords) {
      if (ideaText.contains(word)) {
        keywordCount++;
      }
    }
    score += (keywordCount * 0.03).clamp(0.0, 0.15);

    if (ideaText.contains(RegExp(r'\?|\.|!'))) score += 0.05;
    if (_contextController.text.trim().length > 10) score += 0.10;
    if (_audienceController.text.trim().length > 5) score += 0.08;
    if (_constraintsController.text.trim().length > 5) score += 0.07;
    
    if (_includeExamples) score += 0.05;
    if (_includeSteps) score += 0.05;
    if (_includeBestPractices) score += 0.05;
    
    score += (_selectedTags.length * 0.025).clamp(0.0, 0.10);
    if (_dynamicVariables.isNotEmpty) score += 0.10;
    
    return score.clamp(0.0, 1.0);
  }

  @override
  void dispose() {
    _ideaController.dispose();
    _contextController.dispose();
    _audienceController.dispose();
    _constraintsController.dispose();
    _exclusionsController.dispose();
    _tagSearchController.dispose();
    _expertiseSearchController.dispose();
    _resultController.dispose();
    _ideaFocusNode.dispose();
    for (var controller in _dynamicControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  // --- LOGIC METHODS ---

  void _showErrorMessage(String msg, {bool isInfo = false}) { 
    if (!mounted) return;
    Navigator.of(context).push(PageRouteBuilder(pageBuilder: (context, a1, a2) => CustomPopup(message: msg, backgroundColor: isInfo ? AppColors.secondary : AppColors.danger, icon: isInfo ? Icons.info_outline : Icons.error_outline), transitionDuration: Duration.zero, opaque: false));
  }

  Future<void> _handleGenerate() async {
    if (_selectedExpertise == null || _ideaController.text.isEmpty) { 
      _showErrorMessage('Complétez votre idée.'); 
      return; 
    }
    
    final uid = context.read<IAuthService>().currentUser?.uid ?? 'anonymous';
    setState(() { _isGenerating = true; _isConfigurationTab = false; });
    
    try {
      final skeleton = _generatePromptPreview();

      // Utilisation de la nouvelle méthode Cloud pour éviter les déconnexions
      final fullPrompt = await GenerationManager().startCloudBackgroundGeneration(
        skeleton: skeleton,
        initialModel: _targetModel,
        uid: uid,
        idea: _ideaController.text,
        expertiseName: _selectedExpertise!.name,
        tags: _selectedTags
      );      if (mounted) {
        setState(() { _resultController.text = fullPrompt; _isGenerating = false; });
      }
    } catch (e) {
      if (mounted) {
        setState(() { _isGenerating = false; _isConfigurationTab = true; });
        final String errorMsg = e.toString().contains('Clé API OpenRouter manquante') 
            ? 'Clé API manquante. Allez dans Paramètres.' 
            : 'Échec de génération : ${e.toString().replaceAll('Exception:', '')}';
        _showErrorMessage(errorMsg);
      }
    }  }

  // --- BRAINSTORM VOCAL ---

  void _startListening() async {
    final status = await Permission.microphone.request();
    if (status.isDenied) { 
      _showErrorMessage('Accès micro requis.'); 
      return; 
    }
    if (!_speechEnabled) { 
      _showErrorMessage('Service vocal indisponible.'); 
      _initSpeech(); 
      return; 
    }
    await _speechToText.listen(
      onResult: (res) => res.finalResult ? _processBrainstorm(res.recognizedWords) : null, 
      listenOptions: stt.SpeechListenOptions(cancelOnError: true, partialResults: true)
    );
    if (mounted) setState(() => _isListening = true);
  }

  Future<void> _processBrainstorm(String words) async {
    _showErrorMessage('Analyse IA du vocal...', isInfo: true);
    try {
      final clean = await OpenRouterService().generatePrompt('Nettoie et structure cette idée : "$words"', _targetModel);
      if (mounted) {
        setState(() { 
          _ideaController.text = _ideaController.text.isEmpty ? clean : '${_ideaController.text}\n$clean'; 
        });
      }
    } catch (e) { 
      _showErrorMessage('Erreur brainstorm.'); 
    }
  }

  // --- BUILD ---

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              _buildTabNavigation(),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.all(20),
                  child: _isConfigurationTab ? _buildConfigTab() : _buildResultTab(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildConfigTab() {
    return Column(
      children: [
        _buildScoreIndicator(),
        const SizedBox(height: 24),
        ExpertiseSelector(
          selectedExpertise: _selectedExpertise, searchQuery: _expertiseSearchQuery, searchController: _expertiseSearchController,
          onExpertiseSelected: (e) => setState(() { _selectedExpertise = e; _selectedTags.clear(); }),
          onSearchChanged: (v) => setState(() => _expertiseSearchQuery = v),
        ),
        const SizedBox(height: 24),
        ModelSelectionSection(
          targetModel: _targetModel, thinkStepByStep: _thinkStepByStep,
          onModelSelected: (m) => setState(() => _targetModel = m),
          onThinkChanged: (v) => setState(() => _thinkStepByStep = v),
        ),
        const SizedBox(height: 24),
        QuickTagsSection(
          selectedExpertise: _selectedExpertise, selectedTags: _selectedTags, tagSearchQuery: _tagSearchQuery, tagSearchController: _tagSearchController,
          onTagToggled: (id) => setState(() => _selectedTags.contains(id) ? _selectedTags.remove(id) : _selectedTags.add(id)),
          onSearchChanged: (v) => setState(() => _tagSearchQuery = v),
          onError: _showErrorMessage,
        ),
        const SizedBox(height: 24),
        IdeaSection(
          ideaController: _ideaController, ideaFocusNode: _ideaFocusNode, speechEnabled: _speechEnabled, isListening: _isListening,
          onMicPressed: _isListening ? () => _speechToText.stop().then((_) { if (mounted) setState(() => _isListening = false); }) : _startListening,
          onVariableAction: _insertVariableVisually,
          onShowSnippets: () => _showSnippetManager(_ideaController),
        ),
        if (_dynamicVariables.isNotEmpty) ...[const SizedBox(height: 24), _buildSmartFields()],
        const SizedBox(height: 24),
        AdvancedOptionsSection(
          contextController: _contextController, audienceController: _audienceController, constraintsController: _constraintsController, exclusionsController: _exclusionsController,
          onShowSnippets: () => _showSnippetManager(_contextController),
        ),
        const SizedBox(height: 24),
        AdditionalOptionsSection(
          includeExamples: _includeExamples, includeSteps: _includeSteps, includeBestPractices: _includeBestPractices,
          onExamplesChanged: (v) => setState(() => _includeExamples = v),
          onStepsChanged: (v) => setState(() => _includeSteps = v),
          onBestPracticesChanged: (v) => setState(() => _includeBestPractices = v),
        ),
        const SizedBox(height: 24),
        OutputOptionsSection(
          selectedFormat: _selectedFormat, selectedTone: _selectedTone, selectedLength: _selectedLength, tones: _tones, lengths: _lengths,
          onFormatChanged: (v) => setState(() => _selectedFormat = v),
          onToneChanged: (v) => setState(() => _selectedTone = v),
          onLengthChanged: (v) => setState(() => _selectedLength = v),
        ),
        const SizedBox(height: 40),
        _buildGenerateButton(),
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildResultTab() {
    return ResultSection(
      isGenerating: _isGenerating, 
      isTesting: _isTesting, 
      variants: _variants, 
      testResult: _testResult, 
      resultController: _resultController,
      onGenerateVariants: _handleGenerateVariants, 
      onTestPrompt: _handleTestPrompt, 
      onGeneratePdf: _generatePdfReport,
      onShareImage: _handleShareImage,
      onVariantSelected: (c) => setState(() => _resultController.text = c),
      onCloseTestResult: () => setState(() => _testResult = null),
    );
  }

  // --- SUB-WIDGETS ---

  Widget _buildHeader() {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          IconButton(icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary), onPressed: () => context.go('/main')),
          const SizedBox(width: 16),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Prompt Expert', style: AppTextStyles.h2),
            Text(l10n.gen_pro_workstation, style: AppTextStyles.caption),
          ]),
        ],
      ),
    );
  }

  Widget _buildTabNavigation() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Container(
        height: 48, decoration: GlassTheme.glassDecoration(opacity: 0.05, borderRadius: 12),
        child: Row(children: [
          _tabItem('Configuration', Icons.settings_outlined, _isConfigurationTab, () => setState(() => _isConfigurationTab = true)),
          _tabItem('Résultat', Icons.code_rounded, !_isConfigurationTab, () => setState(() => _isConfigurationTab = false)),
        ]),
      ),
    );
  }

  Widget _tabItem(String label, IconData icon, bool active, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(color: active ? AppColors.secondary : Colors.transparent, borderRadius: BorderRadius.circular(10)),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(icon, size: 16, color: active ? Colors.black : AppColors.textSecondary),
            const SizedBox(width: 8),
            Text(label, style: AppTextStyles.bodySmall.copyWith(color: active ? Colors.black : AppColors.textSecondary, fontWeight: active ? FontWeight.w900 : FontWeight.w400)),
          ]),
        ),
      ),
    );
  }

  Widget _buildScoreIndicator() {
    final l10n = AppLocalizations.of(context);
    final score = _calculatePromptPower();
    final color = score < 0.4 ? AppColors.danger : score < 0.7 ? AppColors.warning : AppColors.primary;
    return Container(
      decoration: GlassTheme.glassDecoration(opacity: 0.04), padding: const EdgeInsets.all(20),
      child: Column(children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(l10n.gen_analytical_power, style: AppTextStyles.sectionTitle),
          Text('${(score * 100).toInt()}%', style: AppTextStyles.code.copyWith(fontSize: 14, color: color)),
        ]),
        const SizedBox(height: 12),
        ClipRRect(borderRadius: BorderRadius.circular(4), child: LinearProgressIndicator(value: score, minHeight: 6, backgroundColor: Colors.white10, color: color)),
      ]),
    );
  }

  Widget _buildGenerateButton() {
    return GlassTheme.buildAnimatedButton(text: 'GÉNÉRER LE PROMPT', icon: Icons.auto_awesome, onTap: _handleGenerate)
      .animate(onPlay: (c) => c.repeat(reverse: true)).scale(begin: const Offset(1, 1), end: const Offset(1.02, 1.02), duration: 1.seconds);
  }

  // --- LOGIC HELPERS ---

  void _insertVariableVisually(String type) async {
    if (type == 'IMAGE' || type == 'FILE') {
      try {
        final res = await FilePicker.pickFiles(
          allowMultiple: true, 
          type: type == 'IMAGE' ? FileType.image : FileType.any
        );
        if (res != null) {
          for (var f in res.files) {
            final tag = '{{${f.name.replaceAll(' ', '_')}:${type == 'IMAGE' ? 'IMAGE' : 'DOC'}}}';
            if (mounted) {
              setState(() {
                _ideaController.text = '${_ideaController.text} $tag ';
              });
            }
          }
        }
      } catch (e) {
        _showErrorMessage('Impossible d\'ouvrir le sélecteur.');
      }
      return;
    }
    final tag = '{{${type == 'CODE' ? 'mon_code' : 'ma_liste'}:$type}}';
    final sel = _ideaController.selection;
    _ideaController.text = _ideaController.text.replaceRange(sel.start != -1 ? sel.start : _ideaController.text.length, sel.end != -1 ? sel.end : _ideaController.text.length, tag);
  }

  Widget _buildSmartFields() {
    final l10n = AppLocalizations.of(context);
    return Container(
      width: double.infinity, decoration: GlassTheme.glassDecoration(opacity: 0.04), padding: const EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [Icon(Icons.data_object_rounded, color: AppColors.primary, size: 18), const SizedBox(width: 10), Text(l10n.gen_smart_fields, style: AppTextStyles.sectionTitle)]),
        const SizedBox(height: 20),
        ..._dynamicVariables.map((v) => _buildSmartInputField(v, _dynamicControllers[v]!)),
      ]),
    );
  }

  Widget _buildSmartInputField(String name, TextEditingController ctrl) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text(name.toUpperCase(), style: AppTextStyles.body.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 11)),
          const Spacer(),
          IconButton(icon: Icon(Icons.cancel_rounded, size: 18, color: AppColors.danger), padding: EdgeInsets.zero, constraints: const BoxConstraints(), onPressed: () {
            _ideaController.text = _ideaController.text.replaceAll(RegExp(r'\{\{' + name + r'(?::[^}]+)?\}\}'), '').trim();
            _extractDynamicVariables();
          }),
        ]),
        const SizedBox(height: 8),
        TextField(controller: ctrl, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textPrimary), decoration: InputDecoration(hintText: 'Contenu pour $name...', hintStyle: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted), filled: true, fillColor: Colors.black26, border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none))),
      ]),
    );
  }

  void _showSnippetManager(TextEditingController controller) {
    final l10n = AppLocalizations.of(context);
    showModalBottomSheet(
      context: context, backgroundColor: Colors.transparent, isScrollControlled: true,
      builder: (ctx) => Consumer<SnippetProvider>(builder: (ctx, p, child) => Container(
        height: MediaQuery.of(context).size.height * 0.7, decoration: GlassTheme.glassDecoration(opacity: 0.15, borderRadius: 20), padding: const EdgeInsets.all(24),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(l10n.gen_snippets_title, style: AppTextStyles.h2),
            IconButton(icon: Icon(Icons.add, color: AppColors.primary), onPressed: () => _showAddSnippet(controller)),
          ]),
          const SizedBox(height: 20),
          Expanded(child: p.snippets.isEmpty ? Center(child: Text(l10n.gen_snippets_empty, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted))) : ListView.builder(itemCount: p.snippets.length, itemBuilder: (ctx, i) => ListTile(
            title: Text(p.snippets[i].title, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.bold)),
            onTap: () { controller.text = controller.text.isEmpty ? p.snippets[i].content : '${controller.text}\n${p.snippets[i].content}'; Navigator.pop(ctx); },
          ))),
        ]),
      )),
    );
  }

  void _showAddSnippet(TextEditingController ctrl) {
    final tC = TextEditingController(); final cC = TextEditingController(text: ctrl.text);
    showDialog(context: context, builder: (ctx) => AlertDialog(backgroundColor: AppColors.surface, title: Text('Nouveau', style: AppTextStyles.body.copyWith(fontWeight: FontWeight.bold)), content: Column(mainAxisSize: MainAxisSize.min, children: [TextField(controller: tC, style: AppTextStyles.body, decoration: InputDecoration(labelText: 'Titre', labelStyle: AppTextStyles.bodySmall.copyWith(color: AppColors.primary))), TextField(controller: cC, maxLines: 3, style: AppTextStyles.body, decoration: InputDecoration(labelText: 'Contenu', labelStyle: AppTextStyles.bodySmall.copyWith(color: AppColors.primary)))]), actions: [ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary), onPressed: () { if (tC.text.isNotEmpty) { context.read<SnippetProvider>().addSnippet(tC.text, cC.text); Navigator.pop(ctx); } }, child: Text('OK', style: AppTextStyles.bodySmall.copyWith(color: Colors.black, fontWeight: FontWeight.bold)))]));
  }

  String _generatePromptPreview() {
    if (_selectedExpertise == null) {
      return '';
    }
    final bool isVisual = _selectedExpertise!.isVisual;
    String p = '==== SYSTEM INSTRUCTIONS START ====\n';
    if (isVisual) {
      p += 'Tu es un Ingénieur en Prompt Visuel expert.\nMISSION : Générer uniquement le prompt technique final.\n';
    } else {
      p += 'Agis en tant que ${_selectedExpertise!.displayName} expert.\nFramework : ${_selectedExpertise!.framework}.\n';
    }
    p += 'Ton : $_selectedTone. Format : $_selectedFormat. Longueur : $_selectedLength.\n';
    if (_selectedTags.isNotEmpty) {
      final tags = ExpertiseTags.getTagsForExpertise(_selectedExpertise!).where((t) => _selectedTags.contains(t.id));
      p += '\n### DIRECTIVES D\'EXPERTISE :\n';
      for (var t in tags) {
        p += '- ${t.title} : ${t.description}\n';
      }
    }
    if (_thinkStepByStep) {
      p += 'Analyse étape par étape.\n';
    }
    if (_includeExamples) {
      p += 'Donne des exemples.\n';
    }
    if (_includeSteps) {
      p += 'Détaille les étapes.\n';
    }
    if (_includeBestPractices) {
      p += 'Meilleures pratiques.\n';
    }
    p += '\n### AUTO-CRITIQUE :\nRelis et corrige pour une précision maximale.\n==== SYSTEM INSTRUCTIONS END ====\n\n';
    p += '### MISSION D\'ENRICHISSEMENT :\nSi l\'entrée est courte, déduis le contexte et les objectifs de haute qualité.\n\n==== USER DATA START ====\n### TÂCHE\n${_ideaController.text}\n\n';
    if (_contextController.text.isNotEmpty) {
      p += '### CONTEXTE\n${_contextController.text}\n';
    }
    if (_dynamicVariables.isNotEmpty) {
      p += '\n### VARIABLES\n';
      for (var v in _dynamicVariables) {
        final content = _dynamicControllers[v]?.text ?? '';
        if (content.isNotEmpty) {
          p += '--- $v ---\n$content\n';
        }
      }
    }
    p += '==== USER DATA END ====';
    return p.trim();
  }

  Future<void> _handleGenerateVariants() async {
    final skeleton = _generatePromptPreview();
    setState(() { _isGenerating = true; _isConfigurationTab = false; });
    try {
      final res = await GenerationManager().generateVariants(skeleton: skeleton, models: [OpenRouterService.modelGLM, OpenRouterService.modelNemotronSuper, OpenRouterService.modelGemma4], uid: 'anon');
      if (mounted) {
        setState(() { 
          _variants = res; 
          _isGenerating = false; 
          if (res.isNotEmpty) {
            _resultController.text = res.first['content']!;
          }
        });
      }
    } catch (e) { 
      if (mounted) {
        setState(() { _isGenerating = false; }); 
      }
    }
  }

  Future<void> _handleTestPrompt() async {
    if (_resultController.text.isEmpty) {
      return;
    }
    final promptText = _resultController.text;
    final model = _targetModel;
    
    setState(() { _isTesting = true; _testResult = null; });
    try {
      final res = await GenerationManager().testPromptDirect(promptText, model);
      if (mounted) {
        setState(() { _testResult = res; _isTesting = false; });
      }
    } catch (e) {
      if (mounted) {
        setState(() { _isTesting = false; }); 
        _showErrorMessage('Erreur test.'); 
      }
    }
  }

  Future<void> _generatePdfReport() async {
    final resultText = _resultController.text;
    final pdf = pw.Document();
    
    // Utilisation d'une police Unicode pour éviter les erreurs de caractères (‑, •, etc.)
    final font = await PdfGoogleFonts.notoSansRegular();
    
    pdf.addPage(
      pw.Page(
        build: (pw.Context ctx) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text('Prompt Expert - Rapport', style: pw.TextStyle(font: font, fontSize: 20, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 20),
            pw.Text(resultText, style: pw.TextStyle(font: font, fontSize: 12)),
          ],
        ),
      ),
    );
    await Printing.layoutPdf(onLayout: (f) async => pdf.save());
  }

  void _handleShareImage() async {
    if (_resultController.text.isEmpty) return;
    await SharePlus.instance.share(
      ShareParams(
        text: _resultController.text,
        subject: 'Mon Prompt Expert',
      ),
    );
  }
}

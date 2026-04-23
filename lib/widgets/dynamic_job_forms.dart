import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../glass_widgets.dart';
import '../locale/app_locale.dart';
import '../models/job_models.dart';
import '../theme/glass_theme.dart';

/// Widget principal pour les formulaires dynamiques selon le métier
class DynamicJobForm extends StatefulWidget {
  final String jobType;
  final Function(Map<String, dynamic>) onFormChanged;
  final Map<String, dynamic>? initialData;

  const DynamicJobForm({
    super.key,
    required this.jobType,
    required this.onFormChanged,
    this.initialData,
  });

  @override
  State<DynamicJobForm> createState() => _DynamicJobFormState();
}

class _DynamicJobFormState extends State<DynamicJobForm>
    with TickerProviderStateMixin {
  late AnimationController _formController;
  Map<String, dynamic> formData = {};

  @override
  void initState() {
    super.initState();
    _formController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    if (widget.initialData != null) {
      formData = Map.from(widget.initialData!);
    }

    _formController.forward();
  }

  @override
  void dispose() {
    _formController.dispose();
    super.dispose();
  }

  void _updateField(String key, dynamic value) {
    setState(() {
      formData[key] = value;
    });
    widget.onFormChanged(formData);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _formController,
      builder: (context, child) {
        return SlideTransition(
          position: Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
              .animate(
                CurvedAnimation(
                  parent: _formController,
                  curve: Curves.easeOutCubic,
                ),
              ),
          child: FadeTransition(
            opacity: _formController,
            child: _buildFormContent(),
          ),
        );
      },
    );
  }

  Widget _buildFormContent() {
    switch (widget.jobType) {
      case 'developer':
        return DeveloperForm(onDataChange: _updateField, initialData: formData);
      case 'designer':
        return DesignerForm(onDataChange: _updateField, initialData: formData);
      case 'video':
        return VideoEditorForm(
          onDataChange: _updateField,
          initialData: formData,
        );
      case 'script':
        return ScriptwriterForm(
          onDataChange: _updateField,
          initialData: formData,
        );
      case 'cm':
        return CommunityManagerForm(
          onDataChange: _updateField,
          initialData: formData,
        );
      default:
        return const SizedBox.shrink();
    }
  }
}

/// Formulaire pour Développeur
class DeveloperForm extends StatefulWidget {
  final Function(String, dynamic) onDataChange;
  final Map<String, dynamic> initialData;

  const DeveloperForm({
    super.key,
    required this.onDataChange,
    required this.initialData,
  });

  @override
  State<DeveloperForm> createState() => _DeveloperFormState();
}

class _DeveloperFormState extends State<DeveloperForm> {
  List<String> selectedTasks = [];
  String selectedSeniority = 'junior';

  @override
  void initState() {
    super.initState();
    selectedTasks = List<String>.from(widget.initialData['tasks'] ?? []);
    selectedSeniority = widget.initialData['seniority'] ?? 'junior';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(AppLocale.tr(context, 'form_task_section')),
        const SizedBox(height: 16),
        _buildTaskChips(),
        const SizedBox(height: 24),
        _buildSectionTitle(AppLocale.tr(context, 'form_seniority_section')),
        const SizedBox(height: 16),
        _buildSenioritySelector(),
      ],
    ).animate().fadeIn(delay: 200.ms);
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title.toUpperCase(),
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
        color: const Color(0xFF93C5FD),
        fontSize: 12,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildTaskChips() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: DeveloperConfig.availableTasks.map((task) {
        final isSelected = selectedTasks.contains(task);
        return FilterChip(
          label: Text(
            task,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.white70,
              fontSize: 12,
            ),
          ),
          selected: isSelected,
          onSelected: (selected) {
            setState(() {
              if (selected) {
                selectedTasks.add(task);
              } else {
                selectedTasks.remove(task);
              }
            });
            widget.onDataChange('tasks', selectedTasks);
          },
          backgroundColor: GlassTheme.cardColor,
          selectedColor: GlassTheme.primaryAccent,
          checkmarkColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(
              color: isSelected ? GlassTheme.primaryAccent : Colors.white24,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSenioritySelector() {
    return Column(
      children: DeveloperConfig.seniorityLevels.map((level) {
        final isSelected = selectedSeniority == level;
        return GlassCard(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          borderRadius: 12,
          isSelected: isSelected,
          enableHover: true,
          onTap: () {
            setState(() {
              selectedSeniority = level;
            });
            widget.onDataChange('seniority', level);
          },
          child: Row(
            children: [
              Icon(
                isSelected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                color: isSelected ? GlassTheme.primaryAccent : Colors.white60,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  level,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.white70,
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

/// Formulaire pour Graphiste
class DesignerForm extends StatefulWidget {
  final Function(String, dynamic) onDataChange;
  final Map<String, dynamic> initialData;

  const DesignerForm({
    super.key,
    required this.onDataChange,
    required this.initialData,
  });

  @override
  State<DesignerForm> createState() => _DesignerFormState();
}

class _DesignerFormState extends State<DesignerForm> {
  String selectedStyle = 'flat';
  String selectedSupport = 'identity';
  String typography = '';
  String selectedMood = 'professional';

  @override
  void initState() {
    super.initState();
    selectedStyle = widget.initialData['style'] ?? 'flat';
    selectedSupport = widget.initialData['support'] ?? 'identity';
    typography = widget.initialData['typography'] ?? '';
    selectedMood = widget.initialData['mood'] ?? 'professional';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(AppLocale.tr(context, 'form_style_section')),
        const SizedBox(height: 16),
        _buildStyleSelector(),
        const SizedBox(height: 24),
        _buildSectionTitle(AppLocale.tr(context, 'form_support_section')),
        const SizedBox(height: 16),
        _buildSupportSelector(),
        const SizedBox(height: 24),
        _buildSectionTitle(AppLocale.tr(context, 'form_typography_section')),
        const SizedBox(height: 16),
        _buildTypographyField(),
        const SizedBox(height: 24),
        _buildSectionTitle(AppLocale.tr(context, 'form_mood_section')),
        const SizedBox(height: 16),
        _buildMoodSelector(),
      ],
    ).animate().fadeIn(delay: 200.ms);
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title.toUpperCase(),
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
        color: const Color(0xFF93C5FD),
        fontSize: 12,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildStyleSelector() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: DesignerConfig.availableOptions['styles']!.map((style) {
        final isSelected = selectedStyle == style;
        return FilterChip(
          label: Text(
            style,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.white70,
              fontSize: 12,
            ),
          ),
          selected: isSelected,
          onSelected: (selected) {
            if (selected) {
              setState(() {
                selectedStyle = style;
              });
              widget.onDataChange('style', style);
            }
          },
          backgroundColor: GlassTheme.cardColor,
          selectedColor: GlassTheme.primaryAccent,
          checkmarkColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(
              color: isSelected ? GlassTheme.primaryAccent : Colors.white24,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSupportSelector() {
    return Column(
      children: DesignerConfig.availableOptions['supports']!.map((support) {
        final isSelected = selectedSupport == support;
        return GlassCard(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          borderRadius: 12,
          isSelected: isSelected,
          enableHover: true,
          onTap: () {
            setState(() {
              selectedSupport = support;
            });
            widget.onDataChange('support', support);
          },
          child: Row(
            children: [
              Icon(
                isSelected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                color: isSelected ? GlassTheme.primaryAccent : Colors.white60,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  support,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.white70,
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTypographyField() {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      borderRadius: 12,
      child: TextField(
        controller: TextEditingController(text: typography),
        onChanged: (value) {
          typography = value;
          widget.onDataChange('typography', value);
        },
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: AppLocale.tr(context, 'form_typography_hint'),
          hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.5)),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildMoodSelector() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: DesignerConfig.availableOptions['moods']!.map((mood) {
        final isSelected = selectedMood == mood;
        return FilterChip(
          label: Text(
            mood,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.white70,
              fontSize: 12,
            ),
          ),
          selected: isSelected,
          onSelected: (selected) {
            if (selected) {
              setState(() {
                selectedMood = mood;
              });
              widget.onDataChange('mood', mood);
            }
          },
          backgroundColor: GlassTheme.cardColor,
          selectedColor: GlassTheme.primaryAccent,
          checkmarkColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(
              color: isSelected ? GlassTheme.primaryAccent : Colors.white24,
            ),
          ),
        );
      }).toList(),
    );
  }
}

/// Formulaire pour Monteur Vidéo (similaire aux autres)
class VideoEditorForm extends StatefulWidget {
  final Function(String, dynamic) onDataChange;
  final Map<String, dynamic> initialData;

  const VideoEditorForm({
    super.key,
    required this.onDataChange,
    required this.initialData,
  });

  @override
  State<VideoEditorForm> createState() => _VideoEditorFormState();
}

class _VideoEditorFormState extends State<VideoEditorForm> {
  String selectedRhythm = 'dynamic';
  String selectedFormat = 'youtube';
  String selectedSoftware = 'premiere';
  String vfx = '';

  @override
  void initState() {
    super.initState();
    selectedRhythm = widget.initialData['rhythm'] ?? 'dynamic';
    selectedFormat = widget.initialData['format'] ?? 'youtube';
    selectedSoftware = widget.initialData['software'] ?? 'premiere';
    vfx = widget.initialData['vfx'] ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(AppLocale.tr(context, 'form_rhythm_section')),
        const SizedBox(height: 16),
        _buildRhythmSelector(),
        const SizedBox(height: 24),
        _buildSectionTitle(AppLocale.tr(context, 'form_format_section')),
        const SizedBox(height: 16),
        _buildFormatSelector(),
        const SizedBox(height: 24),
        _buildSectionTitle(AppLocale.tr(context, 'form_software_section')),
        const SizedBox(height: 16),
        _buildSoftwareSelector(),
        const SizedBox(height: 24),
        _buildSectionTitle(
          AppLocale.tr(context, 'form_special_effects_section'),
        ),
        const SizedBox(height: 16),
        _buildVFXField(),
      ],
    ).animate().fadeIn(delay: 200.ms);
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title.toUpperCase(),
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
        color: const Color(0xFF93C5FD),
        fontSize: 12,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildRhythmSelector() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: VideoEditorConfig.availableOptions['rhythms']!.map((rhythm) {
        final isSelected = selectedRhythm == rhythm;
        return FilterChip(
          label: Text(
            rhythm,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.white70,
              fontSize: 12,
            ),
          ),
          selected: isSelected,
          onSelected: (selected) {
            if (selected) {
              setState(() {
                selectedRhythm = rhythm;
              });
              widget.onDataChange('rhythm', rhythm);
            }
          },
          backgroundColor: GlassTheme.cardColor,
          selectedColor: GlassTheme.primaryAccent,
          checkmarkColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(
              color: isSelected ? GlassTheme.primaryAccent : Colors.white24,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildFormatSelector() {
    return Column(
      children: VideoEditorConfig.availableOptions['formats']!.map((format) {
        final isSelected = selectedFormat == format;
        return GlassCard(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          borderRadius: 12,
          isSelected: isSelected,
          enableHover: true,
          onTap: () {
            setState(() {
              selectedFormat = format;
            });
            widget.onDataChange('format', format);
          },
          child: Row(
            children: [
              Icon(
                isSelected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                color: isSelected ? GlassTheme.primaryAccent : Colors.white60,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  format,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.white70,
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSoftwareSelector() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: VideoEditorConfig.availableOptions['software']!.map((software) {
        final isSelected = selectedSoftware == software;
        return FilterChip(
          label: Text(
            software,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.white70,
              fontSize: 12,
            ),
          ),
          selected: isSelected,
          onSelected: (selected) {
            if (selected) {
              setState(() {
                selectedSoftware = software;
              });
              widget.onDataChange('software', software);
            }
          },
          backgroundColor: GlassTheme.cardColor,
          selectedColor: GlassTheme.primaryAccent,
          checkmarkColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(
              color: isSelected ? GlassTheme.primaryAccent : Colors.white24,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildVFXField() {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      borderRadius: 12,
      child: TextField(
        controller: TextEditingController(text: vfx),
        onChanged: (value) {
          vfx = value;
          widget.onDataChange('vfx', value);
        },
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: AppLocale.tr(context, 'form_vfx_hint'),
          hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.5)),
          border: InputBorder.none,
        ),
      ),
    );
  }
}

/// Formulaire pour Scriptwriter
class ScriptwriterForm extends StatefulWidget {
  final Function(String, dynamic) onDataChange;
  final Map<String, dynamic> initialData;

  const ScriptwriterForm({
    super.key,
    required this.onDataChange,
    required this.initialData,
  });

  @override
  State<ScriptwriterForm> createState() => _ScriptwriterFormState();
}

class _ScriptwriterFormState extends State<ScriptwriterForm> {
  String selectedObjective = 'narrative';
  String selectedTone = 'conversational';
  String selectedStructure = 'aida';

  @override
  void initState() {
    super.initState();
    selectedObjective = widget.initialData['objective'] ?? 'narrative';
    selectedTone = widget.initialData['tone'] ?? 'conversational';
    selectedStructure = widget.initialData['structure'] ?? 'aida';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(AppLocale.tr(context, 'form_objective_section')),
        const SizedBox(height: 16),
        _buildObjectiveSelector(),
        const SizedBox(height: 24),
        _buildSectionTitle(AppLocale.tr(context, 'form_tone_section')),
        const SizedBox(height: 16),
        _buildToneSelector(),
        const SizedBox(height: 24),
        _buildSectionTitle(AppLocale.tr(context, 'form_structure_section')),
        const SizedBox(height: 16),
        _buildStructureSelector(),
      ],
    ).animate().fadeIn(delay: 200.ms);
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title.toUpperCase(),
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
        color: const Color(0xFF93C5FD),
        fontSize: 12,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildObjectiveSelector() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: ScriptwriterConfig.availableOptions['objectives']!.map((
        objective,
      ) {
        final isSelected = selectedObjective == objective;
        return FilterChip(
          label: Text(
            objective,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.white70,
              fontSize: 12,
            ),
          ),
          selected: isSelected,
          onSelected: (selected) {
            if (selected) {
              setState(() {
                selectedObjective = objective;
              });
              widget.onDataChange('objective', objective);
            }
          },
          backgroundColor: GlassTheme.cardColor,
          selectedColor: GlassTheme.primaryAccent,
          checkmarkColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(
              color: isSelected ? GlassTheme.primaryAccent : Colors.white24,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildToneSelector() {
    return Column(
      children: ScriptwriterConfig.availableOptions['tones']!.map((tone) {
        final isSelected = selectedTone == tone;
        return GlassCard(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          borderRadius: 12,
          isSelected: isSelected,
          enableHover: true,
          onTap: () {
            setState(() {
              selectedTone = tone;
            });
            widget.onDataChange('tone', tone);
          },
          child: Row(
            children: [
              Icon(
                isSelected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                color: isSelected ? GlassTheme.primaryAccent : Colors.white60,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  tone,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.white70,
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildStructureSelector() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: ScriptwriterConfig.availableOptions['structures']!.map((
        structure,
      ) {
        final isSelected = selectedStructure == structure;
        return FilterChip(
          label: Text(
            structure,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.white70,
              fontSize: 12,
            ),
          ),
          selected: isSelected,
          onSelected: (selected) {
            if (selected) {
              setState(() {
                selectedStructure = structure;
              });
              widget.onDataChange('structure', structure);
            }
          },
          backgroundColor: GlassTheme.cardColor,
          selectedColor: GlassTheme.primaryAccent,
          checkmarkColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(
              color: isSelected ? GlassTheme.primaryAccent : Colors.white24,
            ),
          ),
        );
      }).toList(),
    );
  }
}

/// Formulaire pour Community Manager
class CommunityManagerForm extends StatefulWidget {
  final Function(String, dynamic) onDataChange;
  final Map<String, dynamic> initialData;

  const CommunityManagerForm({
    super.key,
    required this.onDataChange,
    required this.initialData,
  });

  @override
  State<CommunityManagerForm> createState() => _CommunityManagerFormState();
}

class _CommunityManagerFormState extends State<CommunityManagerForm> {
  String selectedPlatform = 'instagram';
  String selectedObjective = 'engagement';
  String selectedContentType = 'caption';

  @override
  void initState() {
    super.initState();
    selectedPlatform = widget.initialData['platform'] ?? 'instagram';
    selectedObjective = widget.initialData['objective'] ?? 'engagement';
    selectedContentType = widget.initialData['contentType'] ?? 'caption';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(AppLocale.tr(context, 'form_platform_section')),
        const SizedBox(height: 16),
        _buildPlatformSelector(),
        const SizedBox(height: 24),
        _buildSectionTitle(AppLocale.tr(context, 'form_objective_section')),
        const SizedBox(height: 16),
        _buildObjectiveSelector(),
        const SizedBox(height: 24),
        _buildSectionTitle(AppLocale.tr(context, 'form_content_type_section')),
        const SizedBox(height: 16),
        _buildContentTypeSelector(),
      ],
    ).animate().fadeIn(delay: 200.ms);
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title.toUpperCase(),
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
        color: const Color(0xFF93C5FD),
        fontSize: 12,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildPlatformSelector() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: CommunityManagerConfig.availableOptions['platforms']!.map((
        platform,
      ) {
        final isSelected = selectedPlatform == platform;
        return FilterChip(
          label: Text(
            platform,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.white70,
              fontSize: 12,
            ),
          ),
          selected: isSelected,
          onSelected: (selected) {
            if (selected) {
              setState(() {
                selectedPlatform = platform;
              });
              widget.onDataChange('platform', platform);
            }
          },
          backgroundColor: GlassTheme.cardColor,
          selectedColor: GlassTheme.primaryAccent,
          checkmarkColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(
              color: isSelected ? GlassTheme.primaryAccent : Colors.white24,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildObjectiveSelector() {
    return Column(
      children: CommunityManagerConfig.availableOptions['objectives']!.map((
        objective,
      ) {
        final isSelected = selectedObjective == objective;
        return GlassCard(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          borderRadius: 12,
          isSelected: isSelected,
          enableHover: true,
          onTap: () {
            setState(() {
              selectedObjective = objective;
            });
            widget.onDataChange('objective', objective);
          },
          child: Row(
            children: [
              Icon(
                isSelected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                color: isSelected ? GlassTheme.primaryAccent : Colors.white60,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  objective,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.white70,
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildContentTypeSelector() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: CommunityManagerConfig.availableOptions['contentTypes']!.map((
        contentType,
      ) {
        final isSelected = selectedContentType == contentType;
        return FilterChip(
          label: Text(
            contentType,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.white70,
              fontSize: 12,
            ),
          ),
          selected: isSelected,
          onSelected: (selected) {
            if (selected) {
              setState(() {
                selectedContentType = contentType;
              });
              widget.onDataChange('contentType', contentType);
            }
          },
          backgroundColor: GlassTheme.cardColor,
          selectedColor: GlassTheme.primaryAccent,
          checkmarkColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(
              color: isSelected ? GlassTheme.primaryAccent : Colors.white24,
            ),
          ),
        );
      }).toList(),
    );
  }
}

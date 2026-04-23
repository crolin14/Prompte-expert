import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../models/prompt_metadata.dart';
import '../services/auth_service_interface.dart';
import '../theme/glass_theme.dart';
import '../widgets/app_background.dart';


/// Écran d'onboarding moderne avec 5 slides et Quick Tags complets
class ModernOnboardingScreen extends StatefulWidget {
  const ModernOnboardingScreen({super.key});

  @override
  State<ModernOnboardingScreen> createState() => _ModernOnboardingScreenState();
}

class _ModernOnboardingScreenState extends State<ModernOnboardingScreen>
    with TickerProviderStateMixin {
  late PageController _pageController;
  late AnimationController _indicatorController;

  int _currentPage = 0;
  Expertise? _selectedExpertise;
  List<QuickTag> _previewTags = [];

  List<OnboardingPage> _getPages(BuildContext context) => [
    OnboardingPage(
      title: 'Prompt Expert',
      subtitle: 'Le Pont Intelligent',
      icon: Icons.auto_awesome,
      color: GlassTheme.primaryAccent,
      description:
          'Comblez le "Prompt Gap" en transformant vos intentions en instructions structurées de haut niveau.',
    ),
    OnboardingPage(
      title: 'Station de Travail',
      subtitle: 'Écosystème Professionnel',
      icon: Icons.computer,
      color: GlassTheme.secondaryAccent,
      description:
          'Une station de travail dédiée au Prompt Engineering avec 10 expertises métier et 60 tags spécialisés.',
      features: [
        '💻 Développeur',
        '⚖️ Juriste',
        '📊 Analyste de Données',
        '🎨 Graphiste',
        '🚀 Entrepreneur',
      ],
    ),
    OnboardingPage(
      title: 'Essayez maintenant',
      subtitle: 'Sélectionnez votre domaine',
      icon: Icons.touch_app,
      color: const Color(0xFF10B981),
      description:
          'Choisissez votre domaine et découvrez les Quick Tags disponibles pour optimiser vos prompts.',
      isInteractive: true,
    ),
    OnboardingPage(
      title: 'Instructions spéciales',
      subtitle: 'Quick Tags par métier',
      icon: Icons.local_offer,
      color: const Color(0xFFF59E0B),
      description:
          'Chaque expertise dispose de 6 Quick Tags : des instructions prédéfinies pour des prompts optimisés.',
      hasTagButtons: true,
    ),
    OnboardingPage(
      title: 'Prêt à démarrer',
      subtitle: 'Commencez à créer vos prompts',
      icon: Icons.rocket_launch,
      color: const Color(0xFFEF4444),
      description:
          'Vous avez tout ce qu\'il faut pour commencer. Transformez vos idées en prompts professionnels dès maintenant.',
      isFinal: true,
    ),
  ];

  @override
  void initState() {
    super.initState();

    _pageController = PageController();
    _indicatorController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _indicatorController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _getPages(context).length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _completeOnboarding();
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _onPageChanged(int page) {
    if (mounted) {
      setState(() {
        _currentPage = page;
      });
      _indicatorController.forward(from: 0);
    }
  }

  void _selectExpertise(Expertise expertise) {
    setState(() {
      _selectedExpertise = expertise;
      _previewTags = ExpertiseTags.getTagsForExpertise(expertise);
    });
  }

  void _completeOnboarding() async {
    try {
      final authService = context.read<IAuthService>();
      await authService.completeOnboarding();

      if (mounted) {
        if (authService.isLoggedIn) {
          context.go('/main');
        } else {
          context.go('/auth');
        }
      }
    } catch (e) {
      debugPrint('[Onboarding] ERREUR: $e');
      if (mounted) {
        context.go('/auth');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: _onPageChanged,
                  itemCount: _getPages(context).length,
                  itemBuilder: (context, index) {
                    return _buildPage(_getPages(context)[index]);
                  },
                ),
              ),
              _buildPageIndicators(),
              _buildNavigationButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  'assets/logo.jpg',
                  width: 32,
                  height: 32,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'Prompt Expert',
                style: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          TextButton(
            onPressed: _completeOnboarding,
            child: Text(
              'Passer',
              style: GoogleFonts.inter(color: Colors.white70, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPage(OnboardingPage page) {
    final bool isFirstPage = _currentPage == 0;
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [page.color, page.color.withValues(alpha: 0.7)],
                ),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: page.color.withValues(alpha: 0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: isFirstPage 
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: Image.asset('assets/logo.jpg', fit: BoxFit.cover),
                  )
                : Icon(page.icon, size: 60, color: Colors.white),
            ),
            const SizedBox(height: 32),
            Text(
              page.title,
              style: GoogleFonts.inter(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              page.subtitle,
              style: GoogleFonts.inter(
                fontSize: 18,
                color: Colors.white70,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Text(
              page.description,
              style: GoogleFonts.inter(fontSize: 16, color: Colors.white60),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            if (page.features.isNotEmpty) _buildFeaturesList(page.features),
            if (page.isInteractive) _buildInteractiveExpertiseSelector(),
            if (page.hasTagButtons) _buildTagButtons(),
            if (page.isFinal) _buildFinalContent(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturesList(List<String> features) {
    return Column(
      children: features
          .map(
            (feature) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text(
                feature,
                style: GoogleFonts.inter(fontSize: 14, color: Colors.white70),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildInteractiveExpertiseSelector() {
    return Column(
      children: [
        Text(
          'Sélectionnez votre domaine :',
          style: GoogleFonts.inter(
            fontSize: 16,
            color: Colors.white.withValues(alpha: 0.8),
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: WrapAlignment.center,
          children: Expertise.values.map((expertise) {
            final isSelected = _selectedExpertise == expertise;
            return GestureDetector(
              onTap: () => _selectExpertise(expertise),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  gradient: isSelected
                      ? LinearGradient(
                          colors: [
                            _getExpertiseColor(expertise),
                            _getExpertiseColor(
                              expertise,
                            ).withValues(alpha: 0.7),
                          ],
                        )
                      : null,
                  color: isSelected
                      ? null
                      : Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(
                    color: isSelected
                        ? _getExpertiseColor(expertise)
                        : Colors.white.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(expertise.emoji, style: const TextStyle(fontSize: 20)),
                    const SizedBox(width: 8),
                    Text(
                      expertise.displayName,
                      style: GoogleFonts.inter(
                        color: isSelected ? Colors.white : Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
        if (_previewTags.isNotEmpty) ...[
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
            ),
            child: Column(
              children: [
                Text(
                  'Quick Tags disponibles :',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: Colors.white70,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                ..._previewTags
                    .take(2)
                    .map(
                      (tag) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: tag.color,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                tag.title,
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: Colors.white60,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildTagButtons() {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      alignment: WrapAlignment.center,
      children: Expertise.values
          .map(
            (expertise) => GestureDetector(
              onTap: () {},
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      _getExpertiseColor(expertise).withValues(alpha: 0.8),
                      _getExpertiseColor(expertise).withValues(alpha: 0.6),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(expertise.emoji, style: const TextStyle(fontSize: 24)),
                    const SizedBox(width: 12),
                    Text(
                      expertise.displayName,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildFinalContent() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
      ),
      child: Column(
        children: [
          const Icon(Icons.check_circle, color: Colors.green, size: 48),
          const SizedBox(height: 16),
          Text(
            'Vous êtes prêt !',
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Color _getExpertiseColor(Expertise expertise) {
    switch (expertise) {
      case Expertise.developer:
        return const Color(0xFF2563EB);
      case Expertise.graphicDesigner:
        return const Color(0xFFDC2626);
      case Expertise.videoEditor:
        return const Color(0xFF7C3AED);
      case Expertise.scriptwriter:
        return const Color(0xFF059669);
      case Expertise.communityManager:
        return const Color(0xFFEA580C);
      case Expertise.student:
        return const Color(0xFF3B82F6);
      case Expertise.entrepreneur:
        return const Color(0xFFEC4899);
      case Expertise.dataAnalyst:
        return const Color(0xFF10B981);
      case Expertise.chef:
        return const Color(0xFFF97316);
      case Expertise.legal:
        return const Color(0xFF64748B);
      case Expertise.aiVideoProducer:
        return const Color(0xFFA855F7);
    }
  }

  Widget _buildNavigationButtons() {
    return Padding(
      padding: const EdgeInsets.all(40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (_currentPage > 0)
            IconButton(
              onPressed: _previousPage,
              icon: const Icon(Icons.arrow_back, color: Colors.white70),
            )
          else
            const SizedBox(width: 48),
          ElevatedButton(
            onPressed: _nextPage,
            style: ElevatedButton.styleFrom(
              backgroundColor: _getPages(context)[_currentPage].color,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: Text(
              _currentPage == _getPages(context).length - 1 ? 'Terminer' : 'Suivant',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageIndicators() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        _getPages(context).length,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: _currentPage == index ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: _currentPage == index ? Colors.white : Colors.white30,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }
}

class OnboardingPage {
  final String title, subtitle, description;
  final IconData icon;
  final Color color;
  final List<String> features;
  final bool isInteractive, hasTagButtons, isFinal;

  OnboardingPage({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.icon,
    required this.color,
    this.features = const [],
    this.isInteractive = false,
    this.hasTagButtons = false,
    this.isFinal = false,
  });
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../theme/glass_theme.dart';
import '../../widgets/glass_button.dart';
import '../../l10n/generated/app_localizations.dart';

class HelpCenterPage extends StatefulWidget {
  const HelpCenterPage({super.key});

  @override
  State<HelpCenterPage> createState() => _HelpCenterPageState();
}

class _HelpCenterPageState extends State<HelpCenterPage> {
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  final List<FAQItem> _faqs = [
    FAQItem(
      question: 'Comment générer un prompt ?',
      answer:
          '1. Allez dans le générateur de prompts\n2. Sélectionnez votre domaine d\'expertise\n3. Décrivez votre idée dans le champ texte\n4. Choisissez les options de format et de longueur\n5. Cliquez sur "Générer" pour obtenir votre prompt optimisé',
      category: 'Génération',
    ),
    FAQItem(
      question: 'Qu\'est-ce qu\'un bon prompt ?',
      answer:
          'Un bon prompt est :\n- Clair et spécifique\n- Bien structuré\n- Adapté au type de contenu voulu\n- Inclut le contexte nécessaire\n- Précise sur le format de sortie souhaité',
      category: 'Génération',
    ),
    FAQItem(
      question: 'Comment utiliser l\'historique ?',
      answer:
          '1. Cliquez sur l\'onglet "Historique"\n2. Parcourez vos prompts précédents\n3. Utilisez les filtres par domaine ou date\n4. Copiez, régénérez ou supprimez vos prompts\n5. Marquez vos favoris pour y accéder rapidement',
      category: 'Historique',
    ),
    FAQItem(
      question: 'Comment gérer mon profil ?',
      answer:
          '1. Allez dans "Profil"\n2. Modifiez vos informations personnelles\n3. Ajoutez une photo de profil\n4. Configurez vos préférences\n5. Gérez la sécurité de votre compte',
      category: 'Profil',
    ),
    FAQItem(
      question: 'Problèmes de connexion ?',
      answer:
          'Si vous ne pouvez pas vous connecter :\n1. Vérifiez votre email et mot de passe\n2. Essayez de réinitialiser votre mot de passe\n3. Vérifiez votre connexion internet\n4. Contactez le support si le problème persiste',
      category: 'Connexion',
    ),
    FAQItem(
      question: 'Quelles sont les limites et quotas ?',
      answer:
          'Les limites varient selon votre abonnement :\n- Gratuit : 10 prompts par jour\n- Premium : 100 prompts par jour\n- Pro : Illimité\nConsultez votre profil pour voir votre quota actuel',
      category: 'Limites',
    ),
  ];

  List<FAQItem> _filteredFAQs = [];
  final Set<int> _expandedItems = {};

  @override
  void initState() {
    super.initState();
    _filteredFAQs = _faqs;
    _searchController.addListener(_filterFAQs);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _subjectController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _filterFAQs() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredFAQs = _faqs;
      } else {
        _filteredFAQs = _faqs.where((faq) {
          return faq.question.toLowerCase().contains(query) ||
              faq.answer.toLowerCase().contains(query) ||
              faq.category.toLowerCase().contains(query);
        }).toList();
      }
    });
  }

  void _toggleExpanded(int index) {
    setState(() {
      if (_expandedItems.contains(index)) {
        _expandedItems.remove(index);
      } else {
        _expandedItems.add(index);
      }
    });
  }

  void _sendSupportRequest() {
    final l10n = AppLocalizations.of(context);
    if (_subjectController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _messageController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.help_fill_fields),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // TODO: Implement actual support request sending
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.help_request_sent),
        backgroundColor: Colors.green,
      ),
    );

    // Clear form
    _subjectController.clear();
    _emailController.clear();
    _messageController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: GlassTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.pop(),
        ),
        title: Row(
          children: [
            Icon(
              Icons.help_center,
              color: GlassTheme.primaryAccent,
              size: 24,
            ),
            const SizedBox(width: 12),
            Text(
              l10n.help_center_title,
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            Container(
              decoration: BoxDecoration(
                color: GlassColors.getAdaptiveSurfaceColor(context),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: GlassTheme.primaryAccent.withValues(alpha: 0.3),
                ),
              ),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: l10n.help_search_hint,
                  prefixIcon: const Icon(Icons.search, color: Colors.white70),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.all(16),
                  hintStyle: const TextStyle(color: Colors.white70),
                ),
                style: const TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(height: 24),

            // FAQ Section
            Text(
              l10n.help_faq_title,
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),

            ...List.generate(_filteredFAQs.length, (index) {
              final faq = _filteredFAQs[index];
              final isExpanded = _expandedItems.contains(index);

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: GlassColors.getAdaptiveSurfaceColor(context),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: GlassTheme.primaryAccent.withValues(alpha: 0.2),
                  ),
                ),
                child: Column(
                  children: [
                    ListTile(
                      title: Text(
                        faq.question,
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      subtitle: Text(
                        faq.category,
                        style: GoogleFonts.inter(
                          color: GlassTheme.primaryAccent,
                          fontSize: 12,
                        ),
                      ),
                      trailing: Icon(
                        isExpanded ? Icons.expand_less : Icons.expand_more,
                        color: Colors.white70,
                      ),
                      onTap: () => _toggleExpanded(index),
                    ),
                    if (isExpanded)
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.2),
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(12),
                            bottomRight: Radius.circular(12),
                          ),
                        ),
                        child: Text(
                          faq.answer,
                          style: GoogleFonts.inter(
                            color: Colors.white70,
                            fontSize: 14,
                            height: 1.5,
                          ),
                        ),
                      ),
                  ],
                ),
              );
            }),

            const SizedBox(height: 32),

            // Contact Form Section
            Text(
              l10n.help_contact_title,
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: GlassColors.getAdaptiveSurfaceColor(context),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: GlassTheme.primaryAccent.withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                children: [
                  _buildTextField(
                    controller: _subjectController,
                    label: l10n.help_label_subject,
                    hint: l10n.help_hint_subject,
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _emailController,
                    label: l10n.help_label_email,
                    hint: 'votre.email@example.com',
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _messageController,
                    label: l10n.help_label_message,
                    hint: l10n.help_hint_message,
                    maxLines: 5,
                  ),
                  const SizedBox(height: 20),
                  GlassButton(
                    text: l10n.help_btn_send,
                    onPressed: _sendSupportRequest,
                    backgroundColor: GlassTheme.primaryAccent,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Contact Info
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: GlassColors.getAdaptiveSurfaceColor(context),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: GlassTheme.secondaryAccent.withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.email,
                        color: GlassTheme.secondaryAccent,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        l10n.help_support_email_title,
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'support@prompt-expert.app',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.help_response_time,
                    style: GoogleFonts.inter(
                      color: GlassTheme.secondaryAccent,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    int maxLines = 1,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.2)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.2)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: GlassTheme.primaryAccent,
                width: 2,
              ),
            ),
            hintStyle: const TextStyle(color: Colors.white54),
            contentPadding: const EdgeInsets.all(12),
          ),
          style: const TextStyle(color: Colors.white),
        ),
      ],
    );
  }
}

class FAQItem {
  final String question;
  final String answer;
  final String category;

  FAQItem({
    required this.question,
    required this.answer,
    required this.category,
  });
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../services/auth_service_interface.dart';
import '../../services/profile_service.dart';
import '../../models/user_model.dart';
import '../../theme/glass_theme.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_background.dart';
import '../../widgets/glass_button.dart';
import '../../utils/responsive.dart';
import '../../core/services/log_service.dart';
import '../../l10n/generated/app_localizations.dart';

class ProfileFormScreen extends StatefulWidget {
  final bool isInitialSetup;
  const ProfileFormScreen({super.key, this.isInitialSetup = false});

  @override
  State<ProfileFormScreen> createState() => _ProfileFormScreenState();
}

class _ProfileFormScreenState extends State<ProfileFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _usernameController = TextEditingController();
  
  bool _isLoading = false;
  bool _isCheckingUsername = false;
  String? _usernameError;
  UserModel? _existingUser;

  @override
  void initState() {
    super.initState();
    _loadExistingProfile();
  }

  Future<void> _loadExistingProfile() async {
    final uid = context.read<IAuthService>().currentUser?.uid;
    if (uid != null) {
      setState(() => _isLoading = true);
      final profile = await ProfileService().getUserProfile(uid);
      if (profile != null) {
        setState(() {
          _existingUser = profile;
          _firstNameController.text = profile.firstName ?? '';
          _lastNameController.text = profile.lastName ?? '';
          _usernameController.text = profile.username ?? '';
        });
      }
      setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _usernameController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    final l10n = AppLocalizations.of(context);
    if (!_formKey.currentState!.validate()) return;
    
    setState(() => _isLoading = true);
    final user = context.read<IAuthService>().currentUser;
    
    if (user != null) {
      try {
        // Vérification username unique (si changé)
        if (_usernameController.text != _existingUser?.username) {
          setState(() => _isCheckingUsername = true);
          bool taken = await ProfileService().isUsernameTaken(_usernameController.text, excludeUid: user.uid);
          setState(() => _isCheckingUsername = false);
          
          if (taken) {
            setState(() => _usernameError = l10n.profile_form_username_taken);
            setState(() => _isLoading = false);
            return;
          }
        }

        final updatedUser = (_existingUser ?? UserModel(
          uid: user.uid,
          email: user.email ?? '',
          preferredLanguage: 'fr',
          createdAt: Timestamp.now(),
        )).copyWith(
          firstName: _firstNameController.text.trim(),
          lastName: _lastNameController.text.trim(),
          username: _usernameController.text.trim(),
          displayName: '${_firstNameController.text.trim()} ${_lastNameController.text.trim()}',
        );

        await ProfileService().saveUserProfile(updatedUser);
        
        if (mounted) {
          if (widget.isInitialSetup) {
            context.go('/main');
          } else {
            context.pop();
          }
        }
      } catch (e) {
        LogService.error('Erreur lors de la sauvegarde du profil', error: e);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.profile_error_saving)),
          );
        }
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final l10n = AppLocalizations.of(context);
    
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(r.pagePaddingH),
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: r.authFormWidth),
                child: Container(
                  padding: r.cardPadding,
                  decoration: GlassTheme.glassDecoration(opacity: 0.1),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildHeader(l10n, r),
                        SizedBox(height: r.sectionSpacing),
                        _buildTextField(
                          controller: _firstNameController,
                          label: l10n.profile_form_first_name,
                          icon: Icons.person_outline,
                          validator: (v) => v!.isEmpty ? l10n.profile_form_required : null,
                        ),
                        const SizedBox(height: 20),
                        _buildTextField(
                          controller: _lastNameController,
                          label: l10n.profile_form_last_name,
                          icon: Icons.person_outline,
                          validator: (v) => v!.isEmpty ? l10n.profile_form_required : null,
                        ),
                        const SizedBox(height: 20),
                        _buildUsernameField(r, l10n),
                        const SizedBox(height: 32),
                        GlassButton(
                          text: _isLoading ? l10n.common_loading.toUpperCase() : l10n.profile_form_save_btn,
                          onPressed: _isLoading ? null : _submitForm,
                          isLoading: _isLoading,
                        ),
                        if (widget.isInitialSetup) ...[
                          const SizedBox(height: 16),
                          TextButton(
                            onPressed: () => context.go('/main'),
                            child: Text(
                              l10n.profile_form_skip_btn,
                              style: TextStyle(color: Colors.white.withValues(alpha: 0.5)),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(AppLocalizations l10n, Responsive r) {
    return Column(
      children: [
        Icon(Icons.account_circle_outlined, size: 64, color: AppColors.primary),
        const SizedBox(height: 16),
        Text(
          widget.isInitialSetup ? l10n.profile_form_complete_title : l10n.profile_form_edit_title,
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            fontSize: r.h2Size,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          widget.isInitialSetup 
              ? l10n.profile_form_initial_desc
              : l10n.profile_form_edit_desc,
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(color: Colors.white60, fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            label.toUpperCase(),
            style: AppTextStyles.sectionTitle.copyWith(fontSize: 11),
          ),
        ),
        TextFormField(
          controller: controller,
          validator: validator,
          style: const TextStyle(color: Colors.white),
          decoration: GlassTheme.inputDecoration(
            hintText: label,
            prefixIcon: Icon(icon, color: AppColors.primary, size: 20),
          ),
        ),
      ],
    );
  }

  Widget _buildUsernameField(Responsive r, AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            l10n.profile_form_username.toUpperCase(),
            style: AppTextStyles.sectionTitle.copyWith(fontSize: 11),
          ),
        ),
        TextFormField(
          controller: _usernameController,
          onChanged: (v) {
            if (_usernameError != null) setState(() => _usernameError = null);
          },
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9_]')),
          ],
          validator: (v) {
            if (v == null || v.isEmpty) return l10n.profile_form_required;
            if (v.length < 3) return l10n.profile_form_min_chars;
            return _usernameError;
          },
          style: const TextStyle(color: Colors.white),
          decoration: GlassTheme.inputDecoration(
            hintText: l10n.profile_form_username_hint,
            prefixIcon: Icon(Icons.alternate_email, color: AppColors.primary, size: 20),
            suffixIcon: _isCheckingUsername 
                ? const SizedBox(width: 20, height: 20, child: Padding(padding: EdgeInsets.all(12), child: CircularProgressIndicator(strokeWidth: 2)))
                : null,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.profile_form_username_help,
          style: TextStyle(color: Colors.white.withValues(alpha: 0.3), fontSize: 10),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../services/auth_service_interface.dart';
import '../theme/glass_theme.dart';
import '../widgets/glass_button.dart';
import '../widgets/app_background.dart';
import '../utils/responsive.dart';
import '../l10n/generated/app_localizations.dart';

class ModernAuthScreen extends StatefulWidget {
  const ModernAuthScreen({super.key});

  @override
  State<ModernAuthScreen> createState() => _ModernAuthScreenState();
}

class _ModernAuthScreenState extends State<ModernAuthScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _appearanceController;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool _isLogin = true;
  bool _isLoading = false;
  bool _showPassword = false;
  bool _acceptTerms = false;

  @override
  void initState() {
    super.initState();
    _appearanceController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    _appearanceController.forward();
  }

  @override
  void dispose() {
    _appearanceController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _usernameController.dispose();
    super.dispose();
  }

  Future<void> _handleAuth() async {
    if (!_formKey.currentState!.validate()) return;

    // Si on est en mode inscription, vérifier les conditions et les mots de passe
    if (!_isLogin) {
      if (!_acceptTerms) {
        _showError(AppLocalizations.of(context).auth_terms_required);
        return;
      }
      if (_passwordController.text != _confirmPasswordController.text) {
        _showError("Les mots de passe ne correspondent pas");
        return;
      }
    }

    setState(() => _isLoading = true);

    try {
      final authService = context.read<IAuthService>();
      bool success;

      if (_isLogin) {
        success = await authService.loginWithEmail(
          _emailController.text.trim(),
          _passwordController.text,
        );
      } else {
        success = await authService.registerWithEmail(
          _emailController.text.trim(),
          _passwordController.text,
          firstName: _firstNameController.text.trim(),
          lastName: _lastNameController.text.trim(),
          username: _usernameController.text.trim().toLowerCase(),
        );
      }

      if (success && mounted) {
        context.go('/main');
      } else if (mounted) {
        _showError(context.read<IAuthService>().errorMessage ?? 'Erreur inconnue');
      }
    } catch (e) {
      if (mounted) {
        _showError('Erreur : ${e.toString()}');
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _handleForgotPassword() async {
    final email = _emailController.text.trim();
    if (email.isEmpty) {
      _showError(AppLocalizations.of(context).auth_enter_email_reset);
      return;
    }

    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        title: Text(AppLocalizations.of(context).auth_forgot_password, style: const TextStyle(color: Colors.white)),
        content: Text(
          '${AppLocalizations.of(context).common_send} $email ?',
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(false),
            child: Text(AppLocalizations.of(context).cancel, style: const TextStyle(color: Colors.white54)),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(true),
            child: Text(AppLocalizations.of(context).common_send, style: const TextStyle(color: GlassColors.primary)),
          ),
        ],
      ),
    );

    if (!mounted || confirm != true) return;

    setState(() => _isLoading = true);
    try {
      await context.read<IAuthService>().sendPasswordResetEmail(email);
      if (mounted) {
        _showSuccess(AppLocalizations.of(context).auth_reset_email_sent);
      }
    } catch (e) {
      if (mounted) {
        _showError('Échec de l\'envoi de l\'email : $e');
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _handleGoogleSignIn() async {
    setState(() => _isLoading = true);
    try {
      final success = await context.read<IAuthService>().signInWithGoogle();
      if (success && mounted) {
        context.go('/main');
      } else if (mounted) {
        _showError(context.read<IAuthService>().errorMessage ?? 'Connexion Google annulée');
      }
    } catch (e) {
      if (mounted) _showError('Erreur Google Sign-In : $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _handleFacebookSignIn() async {
    setState(() => _isLoading = true);
    try {
      final success = await context.read<IAuthService>().signInWithFacebook();
      if (success && mounted) {
        context.go('/main');
      } else if (mounted) {
        _showError(context.read<IAuthService>().errorMessage ?? 'Connexion Facebook annulée');
      }
    } catch (e) {
      if (mounted) _showError('Erreur Facebook Sign-In : $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.redAccent),
    );
  }

  void _showSuccess(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: const Color(0xFF10B981)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    return Scaffold(
      body: AppBackground(
        child: Stack(
          children: [
            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(r.pagePaddingH),
                  child: FadeTransition(
                    opacity: _appearanceController,
                    child: Center(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: r.authFormWidth),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildHeader(r),
                            SizedBox(height: r.isMobile ? 40 : 48),
                            _buildAuthCard(r),
                            SizedBox(height: r.isMobile ? 24 : 32),
                            _buildThirdPartyAuth(),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            if (_isLoading) _buildLoadingOverlay(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(Responsive r) {
    final logoSize = r.isMobile ? 80.0 : 100.0;
    return Column(
      children: [
        Container(
          width: logoSize,
          height: logoSize,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(r.cardRadius),
            boxShadow: [
              BoxShadow(
                color: GlassColors.primary.withValues(alpha: 0.3),
                blurRadius: 20,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(r.cardRadius),
            child: Image.asset('assets/logo.jpg', fit: BoxFit.cover),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Prompt Expert',
          style: GoogleFonts.inter(
            fontSize: r.h1Size,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: -1,
          ),
        ),
        Text(
          _isLogin ? AppLocalizations.of(context).auth_welcome_back : AppLocalizations.of(context).auth_create_workstation,
          style: GoogleFonts.inter(color: Colors.white60, fontSize: r.bodySize),
        ),
      ],
    );
  }

  Widget _buildAuthCard(Responsive r) {
    return Container(
      padding: r.cardPadding,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(r.cardRadius),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            _buildTabSelector(),
            SizedBox(height: r.sectionSpacing * 0.8),
            if (!_isLogin) ...[
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _firstNameController,
                      label: "Prénom",
                      icon: Icons.person_outline,
                      validator: (v) => v!.isEmpty ? "Requis" : null,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTextField(
                      controller: _lastNameController,
                      label: "Nom",
                      icon: Icons.person_outline,
                      validator: (v) => v!.isEmpty ? "Requis" : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _buildTextField(
                controller: _usernameController,
                label: "Nom d'utilisateur (@)",
                icon: Icons.alternate_email,
                validator: (v) {
                  if (v!.isEmpty) return "Requis";
                  if (v.length < 3) return "3 caractères min";
                  return null;
                },
              ),
              const SizedBox(height: 20),
            ],
            _buildTextField(
              controller: _emailController,
              label: AppLocalizations.of(context).email,
              icon: Icons.alternate_email_rounded,
              keyboardType: TextInputType.emailAddress,
              validator: (v) => v!.contains('@') ? null : AppLocalizations.of(context).auth_email_invalid,
            ),
            const SizedBox(height: 20),
            _buildTextField(
              controller: _passwordController,
              label: AppLocalizations.of(context).password,
              icon: Icons.lock_outline_rounded,
              isPassword: true,
              showPassword: _showPassword,
              onToggleVisibility: () => setState(() => _showPassword = !_showPassword),
              validator: (v) => v!.length < 6 ? AppLocalizations.of(context).auth_password_min : null,
            ),
            if (!_isLogin) ...[
              const SizedBox(height: 20),
              _buildTextField(
                controller: _confirmPasswordController,
                label: "Confirmer le mot de passe",
                icon: Icons.lock_reset_rounded,
                isPassword: true,
                showPassword: _showPassword,
                onToggleVisibility: () => setState(() => _showPassword = !_showPassword),
                validator: (v) => v != _passwordController.text ? "Ne correspond pas" : null,
              ),
            ],
            if (_isLogin)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: _handleForgotPassword,
                  child: Text(
                    AppLocalizations.of(context).auth_forgot_password,
                    style: const TextStyle(color: Colors.white38, fontSize: 13),
                  ),
                ),
              ),
            if (!_isLogin) ...[
              const SizedBox(height: 20),
              _buildTermsCheckbox(),
            ],
            const SizedBox(height: 32),
            GlassButton(
              text: _isLogin ? AppLocalizations.of(context).login.toUpperCase() : AppLocalizations.of(context).register.toUpperCase(),
              onPressed: _handleAuth,
              isLoading: _isLoading,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabSelector() {
    final l10n = AppLocalizations.of(context);
    return Row(
      children: [
        _tabItem(l10n.auth_login_title, _isLogin, () => setState(() => _isLogin = true)),
        _tabItem(l10n.auth_register_title, !_isLogin, () => setState(() => _isLogin = false)),
      ],
    );
  }

  Widget _tabItem(String title, bool active, VoidCallback onTap) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: [
            Text(
              title,
              style: GoogleFonts.inter(
                color: active ? GlassColors.secondary : GlassColors.textMain.withValues(alpha: 0.4),
                fontWeight: active ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            const SizedBox(height: 8),
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: 2,
              width: active ? 40 : 0,
              color: GlassColors.primary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isPassword = false,
    bool showPassword = false,
    VoidCallback? onToggleVisibility,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: GlassColors.secondary.withValues(alpha: 0.5),
            ),
          ),
        ),
        TextFormField(
          controller: controller,
          obscureText: isPassword && !showPassword,
          keyboardType: keyboardType,
          validator: validator,
          style: const TextStyle(color: Colors.white), // Texte en blanc
          decoration: InputDecoration(
            hintText: label,
            hintStyle: const TextStyle(color: Colors.white24),
            prefixIcon: Icon(icon, color: GlassColors.primary, size: 20),
            suffixIcon: isPassword
                ? IconButton(
                    icon: Icon(
                      showPassword ? Icons.visibility_off : Icons.visibility,
                      color: Colors.white38,
                      size: 20,
                    ),
                    onPressed: onToggleVisibility,
                  )
                : null,
            filled: true,
            fillColor: Colors.white.withValues(alpha: 0.05), // Fond très subtil
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.05)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: GlassColors.primary, width: 1.5),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          ),
        ),
      ],
    );
  }

  Widget _buildTermsCheckbox() {
    final l10n = AppLocalizations.of(context);
    return Row(
      children: [
        Checkbox(
          value: _acceptTerms,
          activeColor: GlassColors.primary,
          onChanged: (v) => setState(() => _acceptTerms = v!),
        ),
        Expanded(
          child: Text(
            l10n.auth_accept_terms,
            style: GoogleFonts.inter(color: GlassColors.textMain.withValues(alpha: 0.6), fontSize: 12),
          ),
        ),
      ],
    );
  }

  Widget _buildThirdPartyAuth() {
    return Column(
      children: [
        Row(
          children: [
            const Expanded(child: Divider(color: Colors.black12)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'OU CONTINUER AVEC',
                style: GoogleFonts.inter(fontSize: 10, color: Colors.black26, fontWeight: FontWeight.bold),
              ),
            ),
            const Expanded(child: Divider(color: Colors.black12)),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildSocialButton(
              onTap: _handleGoogleSignIn,
              icon: FontAwesomeIcons.google,
              label: 'Google',
              color: Colors.redAccent,
            ),
            const SizedBox(width: 16),
            _buildSocialButton(
              onTap: _handleFacebookSignIn,
              icon: FontAwesomeIcons.facebook,
              label: 'Facebook',
              color: const Color(0xFF1877F2),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialButton({
    required VoidCallback onTap,
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.black12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            FaIcon(icon, color: color, size: 18),
            const SizedBox(width: 10),
            Text(
              label,
              style: GoogleFonts.inter(
                fontWeight: FontWeight.bold,
                color: Colors.black87,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingOverlay() {
    return Container(
      color: Colors.white.withValues(alpha: 0.8),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: GlassColors.primary.withValues(alpha: 0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.asset('assets/logo.jpg', fit: BoxFit.cover),
              ),
            ).animate(onPlay: (c) => c.repeat(reverse: true))
             .scale(begin: const Offset(1, 1), end: const Offset(1.05, 1.05), duration: 1000.ms),
            const SizedBox(height: 32),
            const CircularProgressIndicator(color: GlassColors.primary, strokeWidth: 3),
          ],
        ),
      ),
    );
  }
}

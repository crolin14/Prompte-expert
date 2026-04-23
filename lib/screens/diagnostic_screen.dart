import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/auth_service_consolidated.dart';
import '../widgets/custom_popup.dart';
import '../l10n/generated/app_localizations.dart';

class DiagnosticScreen extends StatefulWidget {
  const DiagnosticScreen({super.key});

  @override
  State<DiagnosticScreen> createState() => _DiagnosticScreenState();
}

class _DiagnosticScreenState extends State<DiagnosticScreen> {
  Map<String, dynamic> _diagnosticData = {};
  bool _isLoading = false;

  AuthServiceConsolidated get authService =>
      Provider.of<AuthServiceConsolidated>(context, listen: false);

  @override
  void initState() {
    super.initState();
    _runDiagnostics();
  }

  Future<void> _runDiagnostics() async {
    setState(() => _isLoading = true);

    final prefs = await SharedPreferences.getInstance();

    setState(() {
      _diagnosticData = {
        'onboarding_viewed (prefs)': prefs.getBool('onboarding_viewed'),
        'hasViewedOnboarding': authService.hasViewedOnboarding,
        'isLoggedIn': authService.isLoggedIn,
        'isLoading': authService.isLoading,
        'Firebase currentUser':
            FirebaseAuth.instance.currentUser?.email ?? 'null',
        'Firebase uid': FirebaseAuth.instance.currentUser?.uid ?? 'null',
      };
      _isLoading = false;
    });
  }

  Future<void> _resetOnboarding() async {
    final l10n = AppLocalizations.of(context);
    await authService.resetOnboarding();
    await _runDiagnostics();

    if (mounted) {
      Navigator.of(context).push(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => CustomPopup(
            message: l10n.diag_onboarding_reset_msg,
            backgroundColor: Colors.green,
            icon: Icons.check_circle,
            duration: const Duration(seconds: 2),
          ),
          transitionDuration: Duration.zero,
          reverseTransitionDuration: Duration.zero,
          opaque: false,
          barrierDismissible: false,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F23),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1A2E),
        title: Text(l10n.diag_title, style: const TextStyle(color: Colors.white)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.go('/main'),
        ),
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFFFF6B5B)),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  l10n.diag_system_status,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),

                // Données de diagnostic
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A2E),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFF2A2A3E)),
                  ),
                  child: Column(
                    children: _diagnosticData.entries.map((entry) {
                      final isOk =
                          entry.value != null &&
                          entry.value.toString() != 'null' &&
                          entry.value.toString() != 'false';
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              isOk ? Icons.check_circle : Icons.cancel,
                              color: isOk ? Colors.green : Colors.red,
                              size: 16,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                '${entry.key}:',
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            Text(
                              entry.value?.toString() ?? 'null',
                              style: TextStyle(
                                color: isOk
                                    ? Colors.greenAccent
                                    : Colors.redAccent,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 24),

                // Actions
                ElevatedButton.icon(
                  onPressed: _runDiagnostics,
                  icon: const Icon(Icons.refresh),
                  label: Text(l10n.diag_refresh),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4A90E2),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                ElevatedButton.icon(
                  onPressed: _resetOnboarding,
                  icon: const Icon(Icons.restart_alt),
                  label: Text(l10n.diag_reset_onboarding),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

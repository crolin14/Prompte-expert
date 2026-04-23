import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/snippet_provider.dart';
import '../../theme/glass_theme.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../l10n/generated/app_localizations.dart';

/// Gestionnaire de snippets réutilisables sous forme de bottom sheet.
class SnippetManagerSheet {
  /// Ouvre le gestionnaire de snippets pour [targetController].
  static void show(BuildContext context, TextEditingController targetController) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => Consumer<SnippetProvider>(
        builder: (ctx, provider, child) {
          final l10n = AppLocalizations.of(ctx);
          return Container(
            height: MediaQuery.of(context).size.height * 0.7,
            decoration: GlassTheme.glassDecoration(opacity: 0.15, borderRadius: 20),
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('SNIPPETS', style: AppTextStyles.h2),
                    IconButton(
                      icon: Icon(Icons.add, color: AppColors.primary),
                      tooltip: l10n.gen_add_snippet,
                      onPressed: () => _showAddSnippetDialog(context, targetController),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: provider.snippets.isEmpty
                      ? Center(
                          child: Text(
                            l10n.gen_snippet_empty,
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.textMuted,
                            ),
                          ),
                        )
                      : ListView.builder(
                          itemCount: provider.snippets.length,
                          itemBuilder: (ctx, i) => ListTile(
                            title: Text(
                              provider.snippets[i].title,
                              style: AppTextStyles.body.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            onTap: () {
                              targetController.text = targetController.text.isEmpty
                                  ? provider.snippets[i].content
                                  : '${targetController.text}\n${provider.snippets[i].content}';
                              Navigator.pop(ctx);
                            },
                          ),
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  /// Dialog d'ajout d'un nouveau snippet.
  static void _showAddSnippetDialog(
    BuildContext context,
    TextEditingController sourceController,
  ) {
    final titleCtrl = TextEditingController();
    final contentCtrl = TextEditingController(text: sourceController.text);
    final l10n = AppLocalizations.of(context);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text(
          l10n.gen_snippet_new,
          style: AppTextStyles.body.copyWith(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtrl,
              style: AppTextStyles.body,
              decoration: InputDecoration(
                labelText: l10n.gen_snippet_title,
                labelStyle: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: contentCtrl,
              maxLines: 3,
              style: AppTextStyles.body,
              decoration: InputDecoration(
                labelText: l10n.gen_snippet_content,
                labelStyle: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            onPressed: () {
              if (titleCtrl.text.isNotEmpty) {
                context.read<SnippetProvider>().addSnippet(
                      titleCtrl.text,
                      contentCtrl.text,
                    );
                Navigator.pop(ctx);
              }
            },
            child: Text(
              l10n.common_ok,
              style: AppTextStyles.bodySmall.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

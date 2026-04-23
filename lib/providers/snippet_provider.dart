import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/snippet_model.dart';
import 'package:uuid/uuid.dart';

class SnippetProvider extends ChangeNotifier {
  List<Snippet> _snippets = [];
  bool _isLoading = true;

  List<Snippet> get snippets => _snippets;
  bool get isLoading => _isLoading;

  SnippetProvider() {
    _loadSnippets();
  }

  Future<void> _loadSnippets() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? snippetsJson = prefs.getString('user_snippets');
      if (snippetsJson != null) {
        final List<dynamic> decoded = json.decode(snippetsJson);
        _snippets = decoded.map((item) => Snippet.fromMap(item)).toList();
      }
    } catch (e) {
      debugPrint('Error loading snippets: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addSnippet(String title, String content) async {
    final newSnippet = Snippet(
      id: const Uuid().v4(),
      title: title,
      content: content,
    );
    _snippets.add(newSnippet);
    await _saveSnippets();
    notifyListeners();
  }

  Future<void> removeSnippet(String id) async {
    _snippets.removeWhere((s) => s.id == id);
    await _saveSnippets();
    notifyListeners();
  }

  Future<void> _saveSnippets() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String encoded = json.encode(_snippets.map((s) => s.toMap()).toList());
      await prefs.setString('user_snippets', encoded);
    } catch (e) {
      debugPrint('Error saving snippets: $e');
    }
  }
}

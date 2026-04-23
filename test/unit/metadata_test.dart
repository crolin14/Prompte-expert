import 'package:flutter_test/flutter_test.dart';
import 'package:prompt_expert/models/prompt_metadata.dart';

void main() {
  group('Expertise & Tags Unit Tests', () {
    test('Chaque expertise doit avoir exactement 6 tags', () {
      for (var expertise in Expertise.values) {
        final tags = ExpertiseTags.getTagsForExpertise(expertise);
        expect(tags.length, 6, reason: 'L\'expertise ${expertise.displayName} n\'a pas 6 tags.');
      }
    });

    test('Le total des tags doit être de 60', () {
      final allTags = ExpertiseTags.getAllTags();
      expect(allTags.length, 60);
    });

    test('La récupération d\'un tag par ID doit fonctionner', () {
      const targetId = 'dev_fix_bug';
      final tag = ExpertiseTags.getTagById(targetId);
      expect(tag, isNotNull);
      expect(tag!.title, 'Fixer Bug');
      expect(tag.expertise, Expertise.developer);
    });

    test('Un tag inconnu doit retourner null', () {
      final tag = ExpertiseTags.getTagById('non_existent_id');
      expect(tag, isNull);
    });
  });
}

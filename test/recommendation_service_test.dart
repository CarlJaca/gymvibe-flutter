import 'package:flutter_test/flutter_test.dart';
import 'package:gymvibe/services/recommendation_service.dart';

void main() {
  group('RecommendationService.jaccardSimilarity', () {
    test('identical sets = 1.0', () {
      expect(RecommendationService.jaccardSimilarity({'a', 'b'}, {'a', 'b'}), 1.0);
    });
    test('disjoint sets = 0.0', () {
      expect(RecommendationService.jaccardSimilarity({'a'}, {'b'}), 0.0);
    });
    test('partial overlap', () {
      // intersection 1, union 3 => 1/3
      expect(RecommendationService.jaccardSimilarity({'a', 'b'}, {'b', 'c'}), closeTo(1 / 3, 1e-9));
    });
    test('both empty = 0.0 (no division by zero)', () {
      expect(RecommendationService.jaccardSimilarity({}, {}), 0.0);
    });
    test('one empty = 0.0', () {
      expect(RecommendationService.jaccardSimilarity({'a'}, {}), 0.0);
    });
  });

  group('normalizePreferences', () {
    test('lowercases and trims', () {
      expect(RecommendationService.normalizePreferences(['  Strength Training  ', 'CARDIO']), {'strength training', 'cardio'});
    });
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kontaproverb/models/proverb.dart';
import 'package:kontaproverb/providers/proverb_provider.dart';

void main() {
  group('ProverbProvider Logic Tests', () {
    test('filteredProverbsProvider correctly filters by category', () {
      final container = ProviderContainer(
        overrides: [
          proverbsProvider.overrideWith((ref) => [
                const Proverb(id: 1, konta: 'P1', category: 'life'),
                const Proverb(id: 2, konta: 'P2', category: 'work'),
              ]),
        ],
      );

      // Set category to 'life'
      container.read(selectedCategoryProvider.notifier).state = 'life';

      final filtered = container.read(filteredProverbsProvider).asData!.value;

      expect(filtered.length, 1);
      expect(filtered.first.id, 1);
    });

    test('filteredProverbsProvider correctly filters by search query', () {
      final container = ProviderContainer(
        overrides: [
          proverbsProvider.overrideWith((ref) => [
                const Proverb(id: 1, konta: 'Apple', category: 'all'),
                const Proverb(id: 2, konta: 'Banana', category: 'all'),
              ]),
        ],
      );

      container.read(searchQueryProvider.notifier).state = 'ban';

      final filtered = container.read(filteredProverbsProvider).asData!.value;

      expect(filtered.length, 1);
      expect(filtered.first.id, 2);
    });

    test('proverbOfTheDayProvider returns deterministic proverb based on date',
        () {
      final container = ProviderContainer(
        overrides: [
          proverbsProvider.overrideWith((ref) => [
                const Proverb(id: 1, konta: 'P1'),
                const Proverb(id: 2, konta: 'P2'),
                const Proverb(id: 3, konta: 'P3'),
              ]),
        ],
      );

      final proverb = container.read(proverbOfTheDayProvider).asData!.value;

      // The logic uses dayOfYear % pool.length
      final now = DateTime.now();
      final dayOfYear = now.difference(DateTime(now.year, 1, 1)).inDays + 1;
      final expectedIndex = dayOfYear % 3;

      expect(proverb.id, expectedIndex + 1);
    });
  });
}

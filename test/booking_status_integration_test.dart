import 'package:flutter_test/flutter_test.dart';
import 'package:gymvibe/models/booking_model.dart';

void main() {
  group('BookingStatus transitions (full matrix)', () {
    test('pending -> accepted/rejected/cancelled only', () {
      expect(BookingStatus.canTransition(BookingStatus.pending, BookingStatus.accepted), isTrue);
      expect(BookingStatus.canTransition(BookingStatus.pending, BookingStatus.rejected), isTrue);
      expect(BookingStatus.canTransition(BookingStatus.pending, BookingStatus.cancelled), isTrue);
      expect(BookingStatus.canTransition(BookingStatus.pending, BookingStatus.completed), isFalse);
      expect(BookingStatus.canTransition(BookingStatus.pending, BookingStatus.inProgress), isFalse);
    });
    test('terminal states cannot transition to other states', () {
      for (final t in [BookingStatus.rejected, BookingStatus.cancelled, BookingStatus.completed]) {
        for (final to in BookingStatus.all) {
          if (to == t) continue;
          expect(BookingStatus.canTransition(t, to), isFalse, reason: '$t -> $to');
        }
      }
    });
    test('unknown status cannot transition', () {
      expect(BookingStatus.canTransition('Foo', BookingStatus.accepted), isFalse);
    });
  });
}

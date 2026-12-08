import 'package:flutter_test/flutter_test.dart';
import 'package:gymvibe/models/booking_model.dart';

void main() {
  group('BookingModel consumption', () {
    test('default isConsumed false', () {
      final b = BookingModel(
        id: '1',
        userId: 'u',
        gymId: 'g',
        gymName: 'Gym',
        bookingDate: '2025-01-01',
        timeSlotStart: '06:00',
        timeSlotEnd: '07:00',
      );
      expect(b.isConsumed, isFalse);
      expect(b.consumedAt, isNull);
    });
    test('copyWith sets consumed', () {
      final b = BookingModel(
        id: '1',
        userId: 'u',
        gymId: 'g',
        gymName: 'Gym',
        bookingDate: '2025-01-01',
        timeSlotStart: '06:00',
        timeSlotEnd: '07:00',
      );
      final now = DateTime(2025, 1, 2);
      final c = b.copyWith(isConsumed: true, consumedAt: now);
      expect(c.isConsumed, isTrue);
      expect(c.consumedAt, now);
    });
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:gymvibe/models/booking_model.dart';

void main() {
  group('BookingStatus', () {
    test('valid transitions', () {
      expect(BookingStatus.canTransition(BookingStatus.pending, BookingStatus.accepted), isTrue);
      expect(BookingStatus.canTransition(BookingStatus.accepted, BookingStatus.confirmed), isTrue);
      expect(BookingStatus.canTransition(BookingStatus.confirmed, BookingStatus.completed), isTrue);
    });
    test('invalid transitions', () {
      expect(BookingStatus.canTransition(BookingStatus.completed, BookingStatus.pending), isFalse);
      expect(BookingStatus.canTransition(BookingStatus.cancelled, BookingStatus.confirmed), isFalse);
      expect(BookingStatus.canTransition(BookingStatus.rejected, BookingStatus.accepted), isFalse);
    });
    test('same status allowed', () {
      expect(BookingStatus.canTransition(BookingStatus.pending, BookingStatus.pending), isTrue);
    });
  });
}

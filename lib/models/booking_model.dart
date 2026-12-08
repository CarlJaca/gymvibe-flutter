import 'package:cloud_firestore/cloud_firestore.dart';

/// Canonical booking lifecycle statuses.
class BookingStatus {
  static const pending = 'Pending';
  static const accepted = 'Accepted';
  static const rejected = 'Rejected';
  static const cancelled = 'Cancelled';
  static const confirmed = 'Confirmed';
  static const inProgress = 'In Progress';
  static const completed = 'Completed';

  static const all = <String>{
    pending,
    accepted,
    rejected,
    cancelled,
    confirmed,
    inProgress,
    completed,
  };

  static bool canTransition(String from, String to) {
    if (from == to) return true;
    switch (from) {
      case pending:
        return to == accepted || to == rejected || to == cancelled;
      case accepted:
        return to == confirmed || to == cancelled || to == rejected;
      case confirmed:
        return to == inProgress || to == cancelled || to == completed;
      case inProgress:
        return to == completed || to == cancelled;
      case rejected:
      case cancelled:
      case completed:
        return false;
      default:
        return false;
    }
  }
}

class BookingModel {
  final String id;
  final String userId;
  final String gymId;
  final String gymName;
  final String gymImageUrl;
  final String bookingDate;
  final String timeSlotStart;
  final String timeSlotEnd;
  final String status;
  final String price;
  final String refNo;
  final DateTime? createdAt;
  final String paymentProofUrl;
  final String paymentStatus;
  final bool isConsumed;
  final DateTime? consumedAt;

  const BookingModel({
    required this.id,
    required this.userId,
    required this.gymId,
    required this.gymName,
    this.gymImageUrl = '',
    required this.bookingDate,
    required this.timeSlotStart,
    required this.timeSlotEnd,
    this.status = 'Confirmed',
    this.price = '',
    this.refNo = '',
    this.createdAt,
    this.paymentProofUrl = '',
    this.paymentStatus = 'Pending',
    this.isConsumed = false,
    this.consumedAt,
  });

  String get timeSlotDisplay {
    return '${_formatTime(timeSlotStart)} – ${_formatTime(timeSlotEnd)}';
  }

  static String _formatTime(String time24) {
    final parts = time24.split(':');
    if (parts.length != 2) return time24;
    int hour = int.tryParse(parts[0]) ?? 0;
    final min = parts[1];
    final period = hour >= 12 ? 'PM' : 'AM';
    if (hour == 0) hour = 12;
    if (hour > 12) hour -= 12;
    return '$hour:$min $period';
  }

  static String generateRefNo(String bookingDate, int counter) {
    final datePart = bookingDate.replaceAll('-', '').substring(2);
    return 'GVB-$datePart-${counter.toString().padLeft(4, '0')}';
  }

  BookingModel copyWith({
    String? id,
    String? userId,
    String? gymId,
    String? gymName,
    String? gymImageUrl,
    String? bookingDate,
    String? timeSlotStart,
    String? timeSlotEnd,
    String? status,
    String? price,
    String? refNo,
    DateTime? createdAt,
    String? paymentProofUrl,
    String? paymentStatus,
    bool? isConsumed,
    DateTime? consumedAt,
  }) {
    return BookingModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      gymId: gymId ?? this.gymId,
      gymName: gymName ?? this.gymName,
      gymImageUrl: gymImageUrl ?? this.gymImageUrl,
      bookingDate: bookingDate ?? this.bookingDate,
      timeSlotStart: timeSlotStart ?? this.timeSlotStart,
      timeSlotEnd: timeSlotEnd ?? this.timeSlotEnd,
      status: status ?? this.status,
      price: price ?? this.price,
      refNo: refNo ?? this.refNo,
      createdAt: createdAt ?? this.createdAt,
      paymentProofUrl: paymentProofUrl ?? this.paymentProofUrl,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      isConsumed: isConsumed ?? this.isConsumed,
      consumedAt: consumedAt ?? this.consumedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'gymId': gymId,
      'gymName': gymName,
      'gymImageUrl': gymImageUrl,
      'bookingDate': bookingDate,
      'timeSlotStart': timeSlotStart,
      'timeSlotEnd': timeSlotEnd,
      'status': status,
      'price': price,
      'refNo': refNo,
      'createdAt': FieldValue.serverTimestamp(),
      'paymentProofUrl': paymentProofUrl,
      'paymentStatus': paymentStatus,
      'isConsumed': isConsumed,
      'consumedAt': consumedAt != null ? Timestamp.fromDate(consumedAt!) : null,
    };
  }

  factory BookingModel.fromJson(Map<String, dynamic> json, String documentId) {
    return BookingModel(
      id: documentId,
      userId: json['userId'] ?? '',
      gymId: json['gymId'] ?? '',
      gymName: json['gymName'] ?? '',
      gymImageUrl: json['gymImageUrl'] ?? '',
      bookingDate: json['bookingDate'] ?? '',
      timeSlotStart: json['timeSlotStart'] ?? '',
      timeSlotEnd: json['timeSlotEnd'] ?? '',
      status: json['status'] ?? 'Confirmed',
      price: json['price'] ?? '',
      refNo: json['refNo'] ?? '',
      createdAt: json['createdAt'] != null
          ? (json['createdAt'] is Timestamp
              ? (json['createdAt'] as Timestamp).toDate()
              : DateTime.tryParse(json['createdAt'].toString()))
          : null,
      paymentProofUrl: json['paymentProofUrl'] ?? '',
      paymentStatus: json['paymentStatus'] ?? 'Pending',
      isConsumed: json['isConsumed'] == true,
      consumedAt: json['consumedAt'] != null
          ? (json['consumedAt'] is Timestamp
              ? (json['consumedAt'] as Timestamp).toDate()
              : DateTime.tryParse(json['consumedAt'].toString()))
          : null,
    );
  }
}

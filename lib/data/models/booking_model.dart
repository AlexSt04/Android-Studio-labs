import '../../domain/entities/booking.dart';

class BookingRequestModel extends BookingRequest {
  const BookingRequestModel({required super.hourId, required super.dateId});

  /// obiect -> JSON, trimis in corpul cererii POST
  Map<String, dynamic> toJson() => {
        'title': 'Appointment',
        'hourId': hourId,
        'dateId': dateId,
        'userId': 1,
      };
}

class BookingConfirmationModel extends BookingConfirmation {
  const BookingConfirmationModel({required super.id});

  /// JSON primit de la server -> obiect
  factory BookingConfirmationModel.fromJson(Map<String, dynamic> json) =>
      BookingConfirmationModel(id: json['id'].toString());
}

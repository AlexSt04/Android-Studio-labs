/// Ce trimitem catre server.
class BookingRequest {
  final String hourId;
  final String dateId;

  const BookingRequest({required this.hourId, required this.dateId});
}

/// Ce primim inapoi de la server.
class BookingConfirmation {
  final String id;

  const BookingConfirmation({required this.id});
}

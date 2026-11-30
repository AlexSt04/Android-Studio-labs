class Slot {
  final String id;
  final String label;
  final bool selected;

  const Slot({required this.id, required this.label, required this.selected});
}

String? _initialId(List<Slot> slots) {
  if (slots.isEmpty) return null;
  return slots.firstWhere((s) => s.selected, orElse: () => slots.first).id;
}

class AppointmentDetails {
  final String title;
  final String doctorName;
  final String clinic;
  final String doctorAvatarUrl;
  final bool hasMessage;
  final bool hasCall;
  final bool hasVideo;
  final String paymentLabel;
  final String paymentFormatted;
  final String detailsTitle;
  final String description;
  final String hoursTitle;
  final List<Slot> hours;
  final String dateTitle;
  final List<Slot> dates;
  final String bookLabel;
  final bool bookEnabled;

  const AppointmentDetails({
    required this.title,
    required this.doctorName,
    required this.clinic,
    required this.doctorAvatarUrl,
    required this.hasMessage,
    required this.hasCall,
    required this.hasVideo,
    required this.paymentLabel,
    required this.paymentFormatted,
    required this.detailsTitle,
    required this.description,
    required this.hoursTitle,
    required this.hours,
    required this.dateTitle,
    required this.dates,
    required this.bookLabel,
    required this.bookEnabled,
  });

  String? get initialHourId => _initialId(hours);
  String? get initialDateId => _initialId(dates);
}

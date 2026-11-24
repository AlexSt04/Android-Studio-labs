class Slot {
  final String id;
  final String label;
  final bool selected;

  const Slot({required this.id, required this.label, required this.selected});

  factory Slot.fromJson(Map<String, dynamic> json) => Slot(
        id: json['id'] as String,
        label: json['label'] as String,
        selected: json['selected'] as bool? ?? false,
      );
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

  factory AppointmentDetails.fromJson(Map<String, dynamic> json) {
    final doctor = json['doctor'] as Map<String, dynamic>;
    final actions = doctor['actions'] as Map<String, dynamic>;
    final payment = json['payment'] as Map<String, dynamic>;
    final details = json['details'] as Map<String, dynamic>;
    final hours = json['workingHours'] as Map<String, dynamic>;
    final dates = json['date'] as Map<String, dynamic>;
    final book = (json['actions'] as Map<String, dynamic>)['bookAppointment']
        as Map<String, dynamic>;

    List<Slot> slots(Map<String, dynamic> m) => (m['slots'] as List)
        .map((e) => Slot.fromJson(e as Map<String, dynamic>))
        .toList();

    return AppointmentDetails(
      title: json['title'] as String,
      doctorName: doctor['name'] as String,
      clinic: doctor['clinic'] as String,
      doctorAvatarUrl: doctor['avatarUrl'] as String,
      hasMessage: actions['message'] as bool? ?? false,
      hasCall: actions['call'] as bool? ?? false,
      hasVideo: actions['videoCall'] as bool? ?? false,
      paymentLabel: payment['label'] as String,
      paymentFormatted: payment['formatted'] as String,
      detailsTitle: details['title'] as String,
      description: details['description'] as String,
      hoursTitle: hours['title'] as String,
      hours: slots(hours),
      dateTitle: dates['title'] as String,
      dates: slots(dates),
      bookLabel: book['label'] as String,
      bookEnabled: book['enabled'] as bool? ?? true,
    );
  }
}

import '../../domain/entities/appointment_details.dart';

class SlotModel extends Slot {
  const SlotModel({
    required super.id,
    required super.label,
    required super.selected,
  });

  factory SlotModel.fromJson(Map<String, dynamic> json) => SlotModel(
        id: json['id'] as String,
        label: json['label'] as String,
        selected: json['selected'] as bool? ?? false,
      );
}

class AppointmentDetailsModel extends AppointmentDetails {
  const AppointmentDetailsModel({
    required super.title,
    required super.doctorName,
    required super.clinic,
    required super.doctorAvatarUrl,
    required super.hasMessage,
    required super.hasCall,
    required super.hasVideo,
    required super.paymentLabel,
    required super.paymentFormatted,
    required super.detailsTitle,
    required super.description,
    required super.hoursTitle,
    required super.hours,
    required super.dateTitle,
    required super.dates,
    required super.bookLabel,
    required super.bookEnabled,
  });

  factory AppointmentDetailsModel.fromJson(Map<String, dynamic> json) {
    final doctor = json['doctor'] as Map<String, dynamic>;
    final actions = doctor['actions'] as Map<String, dynamic>;
    final payment = json['payment'] as Map<String, dynamic>;
    final details = json['details'] as Map<String, dynamic>;
    final hours = json['workingHours'] as Map<String, dynamic>;
    final dates = json['date'] as Map<String, dynamic>;
    final book = (json['actions'] as Map<String, dynamic>)['bookAppointment']
        as Map<String, dynamic>;

    List<SlotModel> slots(Map<String, dynamic> m) => (m['slots'] as List)
        .map((e) => SlotModel.fromJson(e as Map<String, dynamic>))
        .toList();

    return AppointmentDetailsModel(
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

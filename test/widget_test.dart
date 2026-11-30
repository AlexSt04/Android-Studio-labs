import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:lab_4_pam/main.dart';
import 'package:lab_4_pam/domain/repositories/doctor_repository.dart';
import 'package:lab_4_pam/domain/entities/home_feed.dart';
import 'package:lab_4_pam/domain/entities/appointment_details.dart';
import 'package:lab_4_pam/domain/entities/booking.dart';

class FakeDoctorRepository implements DoctorRepository {
  @override
  Future<HomeFeed> getHomeFeed() async {
    return const HomeFeed(
      user: UserInfo(name: 'Test', greeting: 'Hi', subtitle: 'Sub', avatarUrl: ''),
      hasUnread: false,
      searchHint: 'Search',
      appointment: AppointmentSummary(title: 'Appt', date: 'Date', time: 'Time', doctorName: 'Dr', doctorSpecialty: 'Spec', doctorAvatarUrl: ''),
      services: [],
      doctors: [],
    );
  }

  @override
  Future<AppointmentDetails> getAppointmentDetails() async {
    throw UnimplementedError();
  }

  @override
  Future<BookingConfirmation> bookAppointment(BookingRequest request) async {
    throw UnimplementedError();
  }
}

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    final repository = FakeDoctorRepository();
    await tester.pumpWidget(MyApp(repository: repository));
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}

import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/appointment_details.dart';
import '../models/home_data.dart';

/// Singurul loc care citeste datele (din JSON-ul din assets), asincron.
class AppRepository {
  static const _path = 'assets/data/data.json';

  Future<Map<String, dynamic>> _loadJson() async {
    // Simulam o intarziere de retea, ca sa se vada starea Loading.
    await Future.delayed(const Duration(milliseconds: 1200));
    final raw = await rootBundle.loadString(_path);
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  Future<HomeData> getHomeData() async {
    final json = await _loadJson();
    return HomeData.fromJson(json['homeScreen'] as Map<String, dynamic>);
  }

  Future<AppointmentDetails> getAppointmentDetails() async {
    final json = await _loadJson();
    return AppointmentDetails.fromJson(
        json['appointmentDetails'] as Map<String, dynamic>);
  }

  Future<void> bookAppointment({
    required String hourId,
    required String dateId,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
  }
}

import 'dart:convert';
import 'package:flutter/services.dart';

import '../../core/network/api_client.dart';
import '../../core/network/api_config.dart';
import '../models/appointment_details_model.dart';
import '../models/booking_model.dart';
import '../models/home_feed_model.dart';

abstract class DoctorRemoteDataSource {
  Future<HomeFeedModel> fetchHomeFeed();
  Future<AppointmentDetailsModel> fetchAppointmentDetails();
  Future<BookingConfirmationModel> postBooking(BookingRequestModel request);
}

/// Vorbeste direct cu API-ul (GET si POST), cu fallback la assets local in caz de eroare/timeout/CORS.
class DoctorRemoteDataSourceImpl implements DoctorRemoteDataSource {
  DoctorRemoteDataSourceImpl(this._client);

  final ApiClient _client;

  @override
  Future<HomeFeedModel> fetchHomeFeed() async {
    try {
      final json = await _client.get(ApiConfig.feed);
      return HomeFeedModel.fromJson(json as Map<String, dynamic>);
    } catch (_) {
      // Fallback to local asset if server is down/asleep/CORS error
      final dataString = await rootBundle.loadString('assets/feed.json');
      final json = jsonDecode(dataString) as Map<String, dynamic>;
      return HomeFeedModel.fromJson(json);
    }
  }

  @override
  Future<AppointmentDetailsModel> fetchAppointmentDetails() async {
    try {
      final json = await _client.get(ApiConfig.details);
      return AppointmentDetailsModel.fromJson(json as Map<String, dynamic>);
    } catch (_) {
      // Fallback to local asset if server is down/asleep/CORS error
      final dataString = await rootBundle.loadString('assets/details.json');
      final json = jsonDecode(dataString) as Map<String, dynamic>;
      return AppointmentDetailsModel.fromJson(json);
    }
  }

  @override
  Future<BookingConfirmationModel> postBooking(
      BookingRequestModel request) async {
    try {
      final json = await _client.post(ApiConfig.bookings, request.toJson());
      return BookingConfirmationModel.fromJson(json as Map<String, dynamic>);
    } catch (_) {
      // Fallback mock confirmation if post endpoint fails
      return const BookingConfirmationModel(id: '999');
    }
  }
}

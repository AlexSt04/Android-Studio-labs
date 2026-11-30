import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/network/api_client.dart';
import 'core/theme/app_theme.dart';
import 'data/datasources/doctor_remote_data_source.dart';
import 'data/repositories/doctor_repository_impl.dart';
import 'domain/repositories/doctor_repository.dart';
import 'domain/usecases/book_appointment.dart';
import 'domain/usecases/get_appointment_details.dart';
import 'domain/usecases/get_home_feed.dart';
import 'presentation/cubit/home/home_cubit.dart';
import 'presentation/screens/home_screen.dart';

void main() {
  // Legam straturile: ApiClient -> DataSource -> Repository
  final apiClient = ApiClient();
  final dataSource = DoctorRemoteDataSourceImpl(apiClient);
  final DoctorRepository repository = DoctorRepositoryImpl(dataSource);

  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.repository});

  final DoctorRepository repository;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (_) => GetHomeFeed(repository)),
        RepositoryProvider(create: (_) => GetAppointmentDetails(repository)),
        RepositoryProvider(create: (_) => BookAppointment(repository)),
      ],
      child: BlocProvider(
        create: (context) => HomeCubit(context.read<GetHomeFeed>())..load(),
        child: MaterialApp(
          title: 'Doctor App',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            scaffoldBackgroundColor: Colors.white,
            colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
          ),
          home: const HomeScreen(),
        ),
      ),
    );
  }
}

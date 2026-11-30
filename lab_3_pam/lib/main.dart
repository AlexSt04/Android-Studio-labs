import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/app_theme.dart';
import 'cubit/home/home_cubit.dart';
import 'data/repositories/app_repository.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (_) => AppRepository(),
      child: BlocProvider(
        create: (context) => HomeCubit(context.read<AppRepository>())..load(),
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

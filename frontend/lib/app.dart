import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'features/appointments/appointments_screen.dart';
import 'features/auth/forgot_password_screen.dart';
import 'features/auth/login_screen.dart';
import 'features/auth/register_screen.dart';
import 'features/dashboard/booking_screen.dart';
import 'features/dashboard/doctor_details_screen.dart';
import 'features/dashboard/home_screen.dart';
import 'features/dashboard/splash_screen.dart';
import 'core/theme.dart';

class ClinicAppointmentApp extends StatelessWidget {
  const ClinicAppointmentApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
        GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
        GoRoute(path: '/register', builder: (context, state) => const RegisterScreen()),
        GoRoute(path: '/forgot-password', builder: (context, state) => const ForgotPasswordScreen()),
        GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
        GoRoute(path: '/doctor/:id', builder: (context, state) => DoctorDetailsScreen(doctorId: state.pathParameters['id']!)),
        GoRoute(path: '/book/:id', builder: (context, state) => BookingScreen(doctorId: state.pathParameters['id']!)),
        GoRoute(path: '/appointments', builder: (context, state) => const AppointmentsScreen()),
      ],
    );

    return MaterialApp.router(
      title: 'Clinic Appointment Booking',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}

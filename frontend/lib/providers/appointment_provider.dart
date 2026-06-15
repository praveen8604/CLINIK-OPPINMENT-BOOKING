import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/appointment.dart';
import '../data/repositories/appointment_repository.dart';
import '../providers/auth_provider.dart';

final appointmentProvider = StateNotifierProvider<AppointmentNotifier, AppointmentState>(
  (ref) => AppointmentNotifier(ref),
);

class AppointmentState {
  final bool isLoading;
  final List<Appointment> appointments;
  final String? error;
  final String? successMessage;

  AppointmentState({this.isLoading = false, this.appointments = const [], this.error, this.successMessage});

  AppointmentState copyWith({bool? isLoading, List<Appointment>? appointments, String? error, String? successMessage}) {
    return AppointmentState(
      isLoading: isLoading ?? this.isLoading,
      appointments: appointments ?? this.appointments,
      error: error,
      successMessage: successMessage,
    );
  }
}

class AppointmentNotifier extends StateNotifier<AppointmentState> {
  final Ref ref;

  AppointmentNotifier(this.ref) : super(AppointmentState());

  Future<void> fetchAppointments() async {
    state = state.copyWith(isLoading: true, error: null, successMessage: null);
    try {
      final token = ref.read(authProvider).token;
      final repository = AppointmentRepository(token: token);
      final appointments = await repository.getUserAppointments();
      state = state.copyWith(isLoading: false, appointments: appointments);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> bookAppointment(Map<String, dynamic> payload) async {
    state = state.copyWith(isLoading: true, error: null, successMessage: null);
    try {
      final token = ref.read(authProvider).token;
      final repository = AppointmentRepository(token: token);
      await repository.createAppointment(payload);
      state = state.copyWith(isLoading: false, successMessage: 'Appointment booked successfully');
      fetchAppointments();
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> cancelAppointment(String id) async {
    state = state.copyWith(isLoading: true, error: null, successMessage: null);
    try {
      final token = ref.read(authProvider).token;
      final repository = AppointmentRepository(token: token);
      await repository.deleteAppointment(id);
      state = state.copyWith(isLoading: false, successMessage: 'Appointment cancelled successfully');
      fetchAppointments();
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> rescheduleAppointment(String id, Map<String, dynamic> payload) async {
    state = state.copyWith(isLoading: true, error: null, successMessage: null);
    try {
      final token = ref.read(authProvider).token;
      final repository = AppointmentRepository(token: token);
      await repository.updateAppointment(id, payload);
      state = state.copyWith(isLoading: false, successMessage: 'Appointment rescheduled successfully');
      fetchAppointments();
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

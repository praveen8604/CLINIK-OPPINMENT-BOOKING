import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/doctor.dart';
import '../data/repositories/doctor_repository.dart';
import '../providers/auth_provider.dart';

final doctorListProvider = StateNotifierProvider<DoctorListNotifier, DoctorListState>(
  (ref) => DoctorListNotifier(ref),
);

class DoctorListState {
  final bool isLoading;
  final List<Doctor> doctors;
  final String? error;

  DoctorListState({this.isLoading = false, this.doctors = const [], this.error});

  DoctorListState copyWith({bool? isLoading, List<Doctor>? doctors, String? error}) {
    return DoctorListState(
      isLoading: isLoading ?? this.isLoading,
      doctors: doctors ?? this.doctors,
      error: error,
    );
  }
}

class DoctorListNotifier extends StateNotifier<DoctorListState> {
  final Ref ref;

  DoctorListNotifier(this.ref) : super(DoctorListState()) {
    fetchDoctors();
  }

  Future<void> fetchDoctors({String? specialization}) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final token = ref.read(authProvider).token;
      final repository = DoctorRepository(token: token);
      final doctors = await repository.getDoctors(specialization: specialization);
      state = state.copyWith(isLoading: false, doctors: doctors);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> searchDoctors(String term) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final token = ref.read(authProvider).token;
      final repository = DoctorRepository(token: token);
      final doctors = await repository.searchDoctors(term);
      state = state.copyWith(isLoading: false, doctors: doctors);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

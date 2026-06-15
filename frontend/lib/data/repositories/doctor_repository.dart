import '../models/doctor.dart';
import 'api_client.dart';

class DoctorRepository {
  final ApiClient client;
  DoctorRepository({String? token}) : client = ApiClient(token: token);

  Future<List<Doctor>> getDoctors({String? specialization}) async {
    final query = specialization != null ? '?specialization=${Uri.encodeQueryComponent(specialization)}' : '';
    final response = await client.get('/api/doctors$query');
    return List<Map<String, dynamic>>.from(response).map(Doctor.fromJson).toList();
  }

  Future<Doctor> getDoctor(String id) async {
    final response = await client.get('/api/doctors/$id');
    return Doctor.fromJson(response);
  }

  Future<List<Doctor>> searchDoctors(String query) async {
    final response = await client.get('/api/doctors/search?q=$query');
    return List<Map<String, dynamic>>.from(response).map(Doctor.fromJson).toList();
  }
}

import '../models/appointment.dart';
import 'api_client.dart';

class AppointmentRepository {
  final ApiClient client;
  AppointmentRepository({String? token}) : client = ApiClient(token: token);

  Future<Map<String, dynamic>> createAppointment(Map<String, dynamic> payload) async {
    return await client.post('/api/appointments', payload);
  }

  Future<List<Appointment>> getUserAppointments() async {
    final response = await client.get('/api/appointments/user');
    return List<Map<String, dynamic>>.from(response).map(Appointment.fromJson).toList();
  }

  Future<Map<String, dynamic>> updateAppointment(String id, Map<String, dynamic> payload) async {
    return await client.put('/api/appointments/$id', payload);
  }

  Future<Map<String, dynamic>> deleteAppointment(String id) async {
    return await client.delete('/api/appointments/$id');
  }
}

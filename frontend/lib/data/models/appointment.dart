class Appointment {
  final String id;
  final String doctorName;
  final String appointmentDate;
  final String appointmentTime;
  final String status;
  final String patientName;
  final String phone;
  final String email;
  final int age;
  final String gender;
  final String reason;

  Appointment({
    required this.id,
    required this.doctorName,
    required this.appointmentDate,
    required this.appointmentTime,
    required this.status,
    required this.patientName,
    required this.phone,
    required this.email,
    required this.age,
    required this.gender,
    required this.reason,
  });

  factory Appointment.fromJson(Map<String, dynamic> json) {
    final doctor = json['doctorId'] ?? {};
    return Appointment(
      id: json['_id'] as String,
      doctorName: doctor['name'] as String? ?? 'Unknown',
      appointmentDate: json['appointmentDate'] as String,
      appointmentTime: json['appointmentTime'] as String,
      status: json['status'] as String,
      patientName: json['patientName'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String? ?? '',
      age: json['age'] as int,
      gender: json['gender'] as String,
      reason: json['reason'] as String? ?? '',
    );
  }
}

import 'package:flutter/material.dart';
import '../data/models/appointment.dart';

class AppointmentTile extends StatelessWidget {
  final Appointment appointment;
  final VoidCallback onCancel;
  final VoidCallback onReschedule;

  const AppointmentTile({super.key, required this.appointment, required this.onCancel, required this.onReschedule});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(appointment.doctorName, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                Chip(label: Text(appointment.status.toUpperCase())),
              ],
            ),
            const SizedBox(height: 8),
            Text('Date: ${appointment.appointmentDate} • ${appointment.appointmentTime}'),
            Text('Patient: ${appointment.patientName} • ${appointment.age} yrs • ${appointment.gender}'),
            Text('Phone: ${appointment.phone}'),
            if (appointment.reason.isNotEmpty) Text('Reason: ${appointment.reason}'),
            const SizedBox(height: 12),
            Row(
              children: [
                TextButton(onPressed: onReschedule, child: const Text('Reschedule')),
                const SizedBox(width: 8),
                TextButton(onPressed: onCancel, child: const Text('Cancel'), style: TextButton.styleFrom(foregroundColor: Colors.red)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

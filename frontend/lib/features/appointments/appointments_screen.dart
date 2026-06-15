import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/utils.dart';
import '../../providers/appointment_provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/appointment_tile.dart';

class AppointmentsScreen extends ConsumerStatefulWidget {
  const AppointmentsScreen({super.key});

  @override
  ConsumerState<AppointmentsScreen> createState() => _AppointmentsScreenState();
}

class _AppointmentsScreenState extends ConsumerState<AppointmentsScreen> {
  @override
  void initState() {
    super.initState();
    ref.read(appointmentProvider.notifier).fetchAppointments();
  }

  Future<void> _showRescheduleDialog(String id) async {
    final dateController = TextEditingController();
    final timeController = TextEditingController();
    final result = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Reschedule Appointment'),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            TextField(controller: dateController, decoration: const InputDecoration(labelText: 'New Date (YYYY-MM-DD)')),
            const SizedBox(height: 12),
            TextField(controller: timeController, decoration: const InputDecoration(labelText: 'New Time (e.g. 10:30 AM)')),
          ]),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
            ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('Save')),
          ],
        );
      },
    );

    if (result == true) {
      final payload = {
        'appointmentDate': dateController.text.trim(),
        'appointmentTime': timeController.text.trim(),
      };
      await ref.read(appointmentProvider.notifier).rescheduleAppointment(id, payload);
      final state = ref.read(appointmentProvider);
      if (state.error != null) {
        showToast(context, state.error!);
      } else {
        showToast(context, state.successMessage ?? 'Appointment rescheduled');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final appointmentState = ref.watch(appointmentProvider);

    if (authState.token == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => context.go('/login'));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('My Appointments')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: appointmentState.isLoading
            ? const Center(child: CircularProgressIndicator())
            : appointmentState.error != null
                ? Center(child: Text('Error: ${appointmentState.error}'))
                : appointmentState.appointments.isEmpty
                    ? const Center(child: Text('You have no appointments yet.'))
                    : ListView.builder(
                        itemCount: appointmentState.appointments.length,
                        itemBuilder: (context, index) {
                          final appointment = appointmentState.appointments[index];
                          return AppointmentTile(
                            appointment: appointment,
                            onCancel: () async {
                              await ref.read(appointmentProvider.notifier).cancelAppointment(appointment.id);
                              final state = ref.read(appointmentProvider);
                              if (state.error != null) {
                                showToast(context, state.error!);
                              } else {
                                showToast(context, state.successMessage ?? 'Appointment cancelled');
                              }
                            },
                            onReschedule: () => _showRescheduleDialog(appointment.id),
                          );
                        },
                      ),
      ),
    );
  }
}

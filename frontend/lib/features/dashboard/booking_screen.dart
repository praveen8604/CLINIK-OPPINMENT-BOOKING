import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/utils.dart';
import '../../data/models/doctor.dart';
import '../../data/repositories/doctor_repository.dart';
import '../../providers/appointment_provider.dart';
import '../../providers/auth_provider.dart';

class BookingScreen extends ConsumerStatefulWidget {
  final String doctorId;
  const BookingScreen({super.key, required this.doctorId});

  @override
  ConsumerState<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends ConsumerState<BookingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _ageController = TextEditingController();
  final _reasonController = TextEditingController();
  String _gender = 'Male';
  String? _selectedSlot;
  DateTime? _selectedDate;
  Future<Doctor>? _doctorFuture;

  @override
  void initState() {
    super.initState();
    _doctorFuture = _loadDoctor();
  }

  Future<Doctor> _loadDoctor() async {
    final authState = ref.read(authProvider);
    return DoctorRepository(token: authState.token).getDoctor(widget.doctorId);
  }

  void _submit(Doctor doctor) {
    if (_formKey.currentState?.validate() != true || _selectedDate == null || _selectedSlot == null) {
      showToast(context, 'Please complete the form and select date/time');
      return;
    }

    final payload = {
      'doctorId': doctor.id,
      'appointmentDate': _selectedDate!.toIso8601String().split('T')[0],
      'appointmentTime': _selectedSlot,
      'patientName': _nameController.text.trim(),
      'phone': _phoneController.text.trim(),
      'email': _emailController.text.trim(),
      'age': int.tryParse(_ageController.text.trim()) ?? 0,
      'gender': _gender,
      'reason': _reasonController.text.trim(),
    };

    ref.read(appointmentProvider.notifier).bookAppointment(payload).then((_) {
      showToast(context, 'Appointment confirmed');
      context.go('/appointments');
    });
  }

  @override
  Widget build(BuildContext context) {
    final appState = ref.watch(appointmentProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Book Appointment')),
      body: FutureBuilder<Doctor>(
        future: _doctorFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final doctor = snapshot.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Dr. ${doctor.name}', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text('${doctor.specialization} • ${doctor.experience} yrs experience'),
              const SizedBox(height: 16),
              Form(
                key: _formKey,
                child: Column(children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(labelText: 'Full Name'),
                    validator: (value) => (value?.trim().isNotEmpty ?? false) ? null : 'Name is required',
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _phoneController,
                    decoration: const InputDecoration(labelText: 'Phone Number'),
                    keyboardType: TextInputType.phone,
                    validator: (value) => (value?.trim().isNotEmpty ?? false) ? null : 'Phone is required',
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _emailController,
                    decoration: const InputDecoration(labelText: 'Email'),
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) => value?.contains('@') == true ? null : 'Enter a valid email',
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _ageController,
                    decoration: const InputDecoration(labelText: 'Age'),
                    keyboardType: TextInputType.number,
                    validator: (value) => int.tryParse(value ?? '') != null ? null : 'Enter a valid age',
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: _gender,
                    items: const [
                      DropdownMenuItem(value: 'Male', child: Text('Male')),
                      DropdownMenuItem(value: 'Female', child: Text('Female')),
                      DropdownMenuItem(value: 'Other', child: Text('Other')),
                    ],
                    onChanged: (value) => setState(() => _gender = value ?? 'Male'),
                    decoration: const InputDecoration(labelText: 'Gender'),
                  ),
                  const SizedBox(height: 16),
                  InputDecorator(
                    decoration: const InputDecoration(labelText: 'Appointment Date'),
                    child: Row(children: [
                      Expanded(child: Text(_selectedDate == null ? 'Choose a date' : _selectedDate!.toLocal().toString().split(' ')[0])),
                      TextButton(
                        onPressed: () async {
                          final date = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now().add(const Duration(days: 1)),
                            firstDate: DateTime.now(),
                            lastDate: DateTime.now().add(const Duration(days: 60)),
                          );
                          if (date != null) {
                            setState(() => _selectedDate = date);
                          }
                        },
                        child: const Text('Select'),
                      )
                    ]),
                  ),
                  const SizedBox(height: 16),
                  if (doctor.availableSlots.isNotEmpty)
                    Wrap(
                      spacing: 8,
                      children: doctor.availableSlots.map((slot) {
                        final selected = slot == _selectedSlot;
                        return ChoiceChip(
                          label: Text(slot),
                          selected: selected,
                          onSelected: (_) => setState(() => _selectedSlot = slot),
                        );
                      }).toList(),
                    ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _reasonController,
                    decoration: const InputDecoration(labelText: 'Reason for Visit'),
                    maxLines: 3,
                    validator: (value) => (value?.trim().isNotEmpty ?? false) ? null : 'Reason is required',
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: appState.isLoading ? null : () => _submit(doctor),
                      child: appState.isLoading ? const CircularProgressIndicator() : const Text('Confirm Appointment'),
                    ),
                  ),
                ]),
              ),
            ]),
          );
        },
      ),
    );
  }
}

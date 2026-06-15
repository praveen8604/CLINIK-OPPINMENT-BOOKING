const appointmentRepository = require('../repositories/appointmentRepository');
const doctorRepository = require('../repositories/doctorRepository');

const createAppointment = async ({ userId, doctorId, appointmentDate, appointmentTime, patientName, phone, email, age, gender, reason }) => {
  const doctor = await doctorRepository.getDoctorById(doctorId);
  if (!doctor) {
    const error = new Error('Doctor not found for appointment');
    error.status = 404;
    throw error;
  }

  return appointmentRepository.createAppointment({
    userId,
    doctorId,
    appointmentDate,
    appointmentTime,
    patientName,
    phone,
    email,
    age,
    gender,
    reason,
  });
};

const listAppointmentsByUser = async (userId) => appointmentRepository.getAppointmentsByUser(userId);

const updateAppointment = async (id, userId, updateData) => {
  const appointment = await appointmentRepository.getAppointmentById(id);
  if (!appointment || appointment.userId.toString() !== userId.toString()) {
    const error = new Error('Appointment not found or access denied');
    error.status = 404;
    throw error;
  }

  return appointmentRepository.updateAppointment(id, updateData);
};

const deleteAppointment = async (id, userId) => {
  const appointment = await appointmentRepository.getAppointmentById(id);
  if (!appointment || appointment.userId.toString() !== userId.toString()) {
    const error = new Error('Appointment not found or access denied');
    error.status = 404;
    throw error;
  }
  await appointmentRepository.deleteAppointment(id);
  return appointment;
};

module.exports = {
  createAppointment,
  listAppointmentsByUser,
  updateAppointment,
  deleteAppointment,
};

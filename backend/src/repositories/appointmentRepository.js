const Appointment = require('../models/Appointment');

const createAppointment = async (data) => Appointment.create(data);
const getAppointmentsByUser = async (userId) =>
  Appointment.find({ userId }).populate('doctorId', 'name specialization fee rating image');
const getAppointmentById = async (id) => Appointment.findById(id);
const updateAppointment = async (id, data) => Appointment.findByIdAndUpdate(id, data, { new: true });
const deleteAppointment = async (id) => Appointment.findByIdAndDelete(id);

module.exports = {
  createAppointment,
  getAppointmentsByUser,
  getAppointmentById,
  updateAppointment,
  deleteAppointment,
};

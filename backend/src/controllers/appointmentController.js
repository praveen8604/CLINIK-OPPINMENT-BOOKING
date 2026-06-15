const { validationResult } = require('express-validator');
const appointmentService = require('../services/appointmentService');

const createAppointment = async (req, res, next) => {
  try {
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
      return res.status(422).json({ success: false, errors: errors.array() });
    }

    const appointment = await appointmentService.createAppointment({
      userId: req.user._id,
      doctorId: req.body.doctorId,
      appointmentDate: req.body.appointmentDate,
      appointmentTime: req.body.appointmentTime,
      patientName: req.body.patientName,
      phone: req.body.phone,
      email: req.body.email,
      age: req.body.age,
      gender: req.body.gender,
      reason: req.body.reason,
    });

    res.status(201).json({ success: true, data: appointment });
  } catch (error) {
    next(error);
  }
};

const getUserAppointments = async (req, res, next) => {
  try {
    const appointments = await appointmentService.listAppointmentsByUser(req.user._id);
    res.json({ success: true, data: appointments });
  } catch (error) {
    next(error);
  }
};

const updateAppointment = async (req, res, next) => {
  try {
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
      return res.status(422).json({ success: false, errors: errors.array() });
    }

    const appointment = await appointmentService.updateAppointment(req.params.id, req.user._id, req.body);
    res.json({ success: true, data: appointment });
  } catch (error) {
    next(error);
  }
};

const deleteAppointment = async (req, res, next) => {
  try {
    const appointment = await appointmentService.deleteAppointment(req.params.id, req.user._id);
    res.json({ success: true, data: appointment });
  } catch (error) {
    next(error);
  }
};

module.exports = {
  createAppointment,
  getUserAppointments,
  updateAppointment,
  deleteAppointment,
};

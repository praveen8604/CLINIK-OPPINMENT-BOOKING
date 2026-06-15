const express = require('express');
const { body } = require('express-validator');
const {
  createAppointment,
  getUserAppointments,
  updateAppointment,
  deleteAppointment,
} = require('../controllers/appointmentController');
const { protect } = require('../middleware/authMiddleware');

const router = express.Router();

router.use(protect);

router.post(
  '/',
  [
    body('doctorId').notEmpty().withMessage('Doctor selection is required'),
    body('appointmentDate').notEmpty().withMessage('Appointment date is required'),
    body('appointmentTime').notEmpty().withMessage('Appointment time is required'),
    body('patientName').trim().notEmpty().withMessage('Patient name is required'),
    body('phone').trim().notEmpty().withMessage('Phone number is required'),
    body('age').isInt({ min: 0 }).withMessage('Valid age is required'),
    body('gender').isIn(['Male', 'Female', 'Other']).withMessage('Valid gender is required'),
    body('reason').trim().notEmpty().withMessage('Reason for visit is required'),
  ],
  createAppointment
);
router.get('/user', getUserAppointments);
router.put(
  '/:id',
  [
    body('appointmentDate').optional().notEmpty().withMessage('Appointment date cannot be empty'),
    body('appointmentTime').optional().notEmpty().withMessage('Appointment time cannot be empty'),
    body('status').optional().isIn(['pending', 'confirmed', 'completed', 'cancelled']).withMessage('Invalid status'),
  ],
  updateAppointment
);
router.delete('/:id', deleteAppointment);

module.exports = router;

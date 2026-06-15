const doctorService = require('../services/doctorService');

const getDoctors = async (req, res, next) => {
  try {
    const doctors = await doctorService.listDoctors(req.query.specialization);
    res.json({ success: true, data: doctors });
  } catch (error) {
    next(error);
  }
};

const getDoctorById = async (req, res, next) => {
  try {
    const doctor = await doctorService.getDoctor(req.params.id);
    res.json({ success: true, data: doctor });
  } catch (error) {
    next(error);
  }
};

const searchDoctors = async (req, res, next) => {
  try {
    const searchTerm = req.query.q || '';
    const doctors = await doctorService.searchDoctors(searchTerm);
    res.json({ success: true, data: doctors });
  } catch (error) {
    next(error);
  }
};

module.exports = {
  getDoctors,
  getDoctorById,
  searchDoctors,
};

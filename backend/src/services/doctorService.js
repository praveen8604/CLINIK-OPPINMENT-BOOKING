const doctorRepository = require('../repositories/doctorRepository');

const listDoctors = async (specialization) => {
  const filter = {};
  if (specialization) {
    filter.specialization = specialization;
  }
  return doctorRepository.getAllDoctors(filter);
};

const getDoctor = async (id) => {
  const doctor = await doctorRepository.getDoctorById(id);
  if (!doctor) {
    const error = new Error('Doctor not found');
    error.status = 404;
    throw error;
  }
  return doctor;
};

const searchDoctors = async (searchTerm) => {
  if (!searchTerm) {
    return doctorRepository.getAllDoctors();
  }
  return doctorRepository.searchDoctors(searchTerm);
};

module.exports = {
  listDoctors,
  getDoctor,
  searchDoctors,
};

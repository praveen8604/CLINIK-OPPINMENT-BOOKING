const Doctor = require('../models/Doctor');

const getAllDoctors = async (filter = {}) => Doctor.find(filter).sort({ rating: -1 });
const getDoctorById = async (id) => Doctor.findById(id);
const searchDoctors = async (term) => {
  const regex = new RegExp(term, 'i');
  return Doctor.find({
    $or: [
      { name: regex },
      { specialization: regex },
      { qualification: regex },
    ],
  }).sort({ rating: -1 });
};

module.exports = {
  getAllDoctors,
  getDoctorById,
  searchDoctors,
};

const mongoose = require('mongoose');

const doctorSchema = new mongoose.Schema(
  {
    name: { type: String, required: true, trim: true },
    specialization: { type: String, required: true, trim: true },
    qualification: { type: String, required: true, trim: true },
    experience: { type: Number, required: true, min: 0 },
    fee: { type: Number, required: true, min: 0 },
    rating: { type: Number, required: true, min: 0, max: 5, default: 4.5 },
    image: { type: String, trim: true },
    availableSlots: [{ type: String }],
    about: { type: String, trim: true },
  },
  { timestamps: true }
);

module.exports = mongoose.model('Doctor', doctorSchema);

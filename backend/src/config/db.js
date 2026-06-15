const mongoose = require('mongoose');
const Doctor = require('../models/Doctor');

const seedDoctors = async () => {
  try {
    const count = await Doctor.countDocuments();
    if (count > 0) {
      return;
    }

    const doctors = [
      {
        name: 'Dr. Aarav Sharma',
        specialization: 'General Physician',
        qualification: 'MBBS, MD',
        experience: 10,
        fee: 400,
        rating: 4.8,
        image: 'https://images.unsplash.com/photo-1580281657521-eda6f8e1d4f5',
        availableSlots: ['09:00 AM', '10:30 AM', '01:00 PM', '03:00 PM'],
        about: 'Experienced general physician providing preventive care, chronic disease management, and wellness consultations.',
      },
      {
        name: 'Dr. Mira Patel',
        specialization: 'Dentist',
        qualification: 'BDS, MDS',
        experience: 8,
        fee: 550,
        rating: 4.7,
        image: 'https://images.unsplash.com/photo-1505751172876-fa1923c5c528',
        availableSlots: ['10:00 AM', '11:30 AM', '02:00 PM', '04:00 PM'],
        about: 'Specialist in restorative dentistry, pediatric dental care, and smile makeovers.',
      },
      {
        name: 'Dr. Reyansh Mehta',
        specialization: 'Cardiologist',
        qualification: 'MBBS, DM',
        experience: 12,
        fee: 700,
        rating: 4.9,
        image: 'https://images.unsplash.com/photo-1516762689617-6e191a7c2808',
        availableSlots: ['09:30 AM', '11:00 AM', '01:30 PM', '03:30 PM'],
        about: 'Cardiology expert offering heart health screenings, hypertension management, and preventive heart care.',
      },
      {
        name: 'Dr. Anjali Rao',
        specialization: 'Dermatologist',
        qualification: 'MBBS, DDV',
        experience: 9,
        fee: 480,
        rating: 4.7,
        image: 'https://images.unsplash.com/photo-1550831107-1553da8c8464',
        availableSlots: ['09:15 AM', '10:45 AM', '01:15 PM', '03:15 PM'],
        about: 'Dermatologist specializing in skin allergy treatment, acne management, and cosmetic dermatology.',
      },
      {
        name: 'Dr. Priya Kapoor',
        specialization: 'Pediatrician',
        qualification: 'MBBS, MD Pediatrics',
        experience: 11,
        fee: 520,
        rating: 4.8,
        image: 'https://images.unsplash.com/photo-1526256262350-7da7584cf5eb',
        availableSlots: ['10:00 AM', '11:00 AM', '02:30 PM', '04:30 PM'],
        about: 'Caring pediatrician focusing on child wellness, immunizations, and early development guidance.',
      },
    ];

    await Doctor.insertMany(doctors);
    console.log('Seeded default doctor data');
  } catch (error) {
    console.error('Error seeding doctors:', error.message);
  }
};

const connectDatabase = async () => {
  const uri = process.env.MONGO_URI;

  if (!uri) {
    console.warn('⚠️  MONGO_URI is not defined. Running in mock mode.');
    return;
  }

  try {
    await mongoose.connect(uri, {
      useNewUrlParser: true,
      useUnifiedTopology: true,
    });

    console.log('✅ Connected to MongoDB Atlas');
    await seedDoctors();
  } catch (error) {
    console.error('❌ MongoDB connection error:', error.message);
    console.warn('⚠️  Running without database. Use mock data only.');
  }
};

module.exports = connectDatabase;

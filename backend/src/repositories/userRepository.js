const User = require('../models/User');

const findByEmail = async (email) => User.findOne({ email });
const findById = async (id) => User.findById(id);
const createUser = async (data) => User.create(data);

module.exports = {
  findByEmail,
  findById,
  createUser,
};

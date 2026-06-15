const { validationResult } = require('express-validator');
const authService = require('../services/authService');

const register = async (req, res, next) => {
  try {
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
      return res.status(422).json({ success: false, errors: errors.array() });
    }

    const user = await authService.registerUser(req.body);
    const token = authService.generateToken(user);

    res.status(201).json({ success: true, data: { user: { id: user._id, name: user.name, email: user.email }, token } });
  } catch (error) {
    next(error);
  }
};

const login = async (req, res, next) => {
  try {
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
      return res.status(422).json({ success: false, errors: errors.array() });
    }

    const user = await authService.validateUser(req.body);
    const token = authService.generateToken(user);

    res.json({ success: true, data: { user: { id: user._id, name: user.name, email: user.email }, token } });
  } catch (error) {
    next(error);
  }
};

module.exports = {
  register,
  login,
};

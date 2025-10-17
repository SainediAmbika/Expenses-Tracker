const router = require('express').Router();
const UserController = require('../controllers/user_controller');

// Route to handle user signup
router.post('/signup', UserController.signup);

module.exports = router;
const UserService = require('../services/user_services');

// Controller to handle user signup
exports.signup = async (req, res, next) => {
    try {
        const { username, email, password } = req.body;
        const signupres = await UserService.signUpUser(username, email, password);
        res.status(201).json({ status: true, success: "SignUp Successfully" });
    } catch (err) {
        next(err);
    }
};
const db = require('../configure/database');
const mongoose = require('mongoose');
const bcrypt = require('bcrypt');

const {Schema} = mongoose;

const userSchema = new Schema({
   name: {
        type: String,
        required: true,
        unique: true
    },
    email: {
        type: String,
        required: true,
        unique: true
    },
    password: {
        type: String,
        required: true
    }
});

// Hash the password before saving the user
userSchema.pre('save', async function () {
    try {
        var user = this;
        const salt = await bcrypt.genSalt(6);
        const hashedPassword = await bcrypt.hash(user.password, salt);
        user.password = hashedPassword;
    } catch (err) {
        throw err;
    }

})
// Method to compare password
userSchema.methods.comparePassword = async function (userPassword) {
    try {
       const isMatch = await bcrypt.compare(userPassword, this.password);
       return isMatch;
    } catch (err) {
        throw err;
    }
}

// Create above schema in the DB as a model
const UserModel = db.model('User', userSchema);

module.exports = UserModel;
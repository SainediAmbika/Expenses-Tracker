const UserModel = require('../models/user_model');

// Service to create a new user
class UserService {
    static async signUpUser(username,email,password){
        try{
            const newUser = new UserModel({username,email,password});
            return await newUser.save();
        }

        catch(err){
            throw err;
        }   
    }

 }
 
 module.exports = UserService;
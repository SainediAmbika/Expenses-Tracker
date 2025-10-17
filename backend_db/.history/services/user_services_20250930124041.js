const UserModel = require('../models/user_model');

// Service to create a new user
class UserService {
    static async signUpUser(email,password){
        try{
            const newUser = new UserModel({email,password});
            return await newUser.save();
        }

        catch(err){
            throw err;
        }   
    }

 }
 
 module.exports = UserService;
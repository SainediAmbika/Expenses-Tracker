const UserModel = require('../models/user_model');

// Service to create a new user
class UserService {
    static async signUpUser(name,email,password){
        try{
            const newUser = new UserModel({name,email,password});
            return await newUser.save();
        }

        catch(err){
            throw err;
        }   
    }

 }
 
 module.exports = UserService;
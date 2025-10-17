const mongoose = require('mongoose');
//There should be no space in 'Expenses Tracker' in the below line BECAUSE it is the name of the DB
const connection = mongoose.createConnection('mongodb://127.0.0.1:27017/ExpensesTracker').on('open', () => {
     console.log('MongoDB connected');
}).on('error',() => {
    console.log('MongoDB connection error');
});

module.exports = connection;
const app = require('./app');
const db = require('../backend_db/configure/database');
const UserModel = require('./models/user_model');
const port =3001;


app.listen(port, () => {
    console.log(`Server is running on port ${port}`);
});

app.get('/',(req,res)=>{
    res.send('This is Expense Tracker Application Backend...!');
});
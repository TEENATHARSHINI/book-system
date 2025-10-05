const mongoose = require('mongoose');
require('dotenv').config();

const testConnection = async () => {
  try {
    console.log('Testing MongoDB connection...');
    console.log('MongoDB URI:', process.env.MONGODB_URI || 'mongodb://localhost:27017/bookrecommendation');
    
    await mongoose.connect(process.env.MONGODB_URI || 'mongodb://localhost:27017/bookrecommendation', {
      useNewUrlParser: true,
      useUnifiedTopology: true,
    });
    
    console.log('✅ MongoDB connected successfully!');
    console.log('Database:', mongoose.connection.name);
    
    await mongoose.connection.close();
    console.log('Connection closed.');
    process.exit(0);
  } catch (error) {
    console.error('❌ MongoDB connection failed:');
    console.error('Error:', error.message);
    console.error('\nPlease make sure MongoDB is installed and running.');
    console.error('You can start MongoDB with: mongod');
    process.exit(1);
  }
};

testConnection();
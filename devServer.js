const express = require('express');
const mongoose = require('mongoose');
const cors = require('cors');
const path = require('path');
require('dotenv').config();

const app = express();

// Middleware
app.use(cors());
app.use(express.json());

// Mock authentication middleware for development
app.use((req, res, next) => {
  // Set a mock user ID for all requests
  req.userId = 'dev-user-id';
  next();
});

// MongoDB connection
mongoose.connect(process.env.MONGODB_URI || 'mongodb://localhost:27017/bookrecommendation', {
  useNewUrlParser: true,
  useUnifiedTopology: true,
});

const db = mongoose.connection;
db.on('error', console.error.bind(console, 'MongoDB connection error:'));
db.once('open', () => {
  console.log('Connected to MongoDB');
});

// Routes - Load routes but skip their auth middleware
const bookRoutes = require('./routes/books');
const userRoutes = require('./routes/users');
const recommendationRoutes = require('./routes/recommendations');
const adminRoutes = require('./routes/admin');

app.use('/api/books', bookRoutes);
app.use('/api/users', userRoutes);
app.use('/api/recommendations', recommendationRoutes);
app.use('/api/admin', adminRoutes);

// Serve static files from React app
app.use(express.static(path.join(__dirname, 'client/build')));

// For any other routes, serve the React app
app.get('*', (req, res) => {
  res.sendFile(path.join(__dirname, 'client/build', 'index.html'));
});

const PORT = process.env.PORT || 5001; // Using a different port to avoid conflicts
app.listen(PORT, () => {
  console.log(`Development server running on port ${PORT}`);
  console.log('Authentication is disabled in development mode');
});

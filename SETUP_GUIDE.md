# Book Recommendation System - Setup Guide

## Prerequisites

Before running this project, make sure you have the following installed:

1. **Node.js** (v14 or higher) - [Download here](https://nodejs.org/)
2. **MongoDB** (v4.4 or higher) - [Download here](https://www.mongodb.com/try/download/community)
3. **npm** (comes with Node.js)

## Installation Steps

### 1. Install MongoDB

#### Windows:
1. Download MongoDB Community Server from [MongoDB Download Center](https://www.mongodb.com/try/download/community)
2. Run the installer and follow the installation wizard
3. Choose "Complete" installation
4. Install MongoDB as a Windows Service (recommended)
5. MongoDB Compass (GUI) is optional but helpful

#### Verify MongoDB Installation:
```powershell
mongod --version
```

### 2. Start MongoDB

#### Windows (if installed as a service):
MongoDB should start automatically. To check:
```powershell
Get-Service -Name MongoDB
```

#### Windows (manual start):
```powershell
mongod
```

### 3. Install Project Dependencies

#### Backend Dependencies:
```powershell
cd f:\Book-recommendation-main
npm install
```

#### Frontend Dependencies:
```powershell
cd f:\Book-recommendation-main\client
npm install
```

### 4. Configure Environment Variables

The `.env` file is already configured with default values:
```
MONGODB_URI=mongodb://localhost:27017/bookrecommendation
JWT_SECRET=your_jwt_secret_key_here
NODE_ENV=development
PORT=5000
```

**Important:** For production, change `JWT_SECRET` to a secure random string!

### 5. Test MongoDB Connection

```powershell
cd f:\Book-recommendation-main
node testConnection.js
```

If successful, you should see: ✅ MongoDB connected successfully!

### 6. Seed Initial Data (Optional)

To add sample books to the database:
```powershell
node seedData.js
```

## Running the Application

### Option 1: Run Both Frontend and Backend Together (Recommended)
```powershell
cd f:\Book-recommendation-main
npm run dev
```

This will start:
- Backend server on http://localhost:5000
- Frontend React app on http://localhost:3000

### Option 2: Run Separately

#### Terminal 1 - Backend:
```powershell
cd f:\Book-recommendation-main
npm start
```

#### Terminal 2 - Frontend:
```powershell
cd f:\Book-recommendation-main\client
npm start
```

## Using the Application

### 1. Register a New Account
1. Open http://localhost:3000 in your browser
2. Click "Register" in the navigation bar
3. Fill in the registration form:
   - Username (minimum 3 characters)
   - Email address
   - Password (minimum 6 characters)
   - Confirm password
   - Select your favorite genres (optional)
4. Click "Create Account"
5. You'll be automatically logged in and redirected to the home page

### 2. Login to Existing Account
1. Click "Login" in the navigation bar
2. Enter your email and password
3. Click "Sign In"
4. You'll be redirected to the home page

### 3. Features Available After Login
- **Browse Books**: View all available books
- **Recommendations**: Get personalized book recommendations based on your preferences
- **Profile**: View and edit your profile
- **Reading List**: Manage your reading list
- **Favorites**: Save your favorite books
- **Reports**: View your reading statistics

## Default Admin Account

An admin account is automatically created for the email: `teena@example.com`

To create an admin user:
1. Register with email: `teena@example.com`
2. The system will automatically assign admin role

## Troubleshooting

### MongoDB Connection Issues

**Error: "MongoNetworkError: connect ECONNREFUSED"**
- MongoDB is not running. Start MongoDB service or run `mongod`

**Error: "MongoServerError: Authentication failed"**
- Check your MongoDB URI in `.env` file
- Ensure MongoDB is configured correctly

### Port Already in Use

**Backend (Port 5000):**
```powershell
# Find process using port 5000
netstat -ano | findstr :5000
# Kill the process (replace PID with actual process ID)
taskkill /PID <PID> /F
```

**Frontend (Port 3000):**
```powershell
# Find process using port 3000
netstat -ano | findstr :3000
# Kill the process
taskkill /PID <PID> /F
```

### Clear Browser Cache
If you experience login issues:
1. Open browser DevTools (F12)
2. Go to Application/Storage tab
3. Clear Local Storage
4. Refresh the page

### Reset Database
To start fresh:
```powershell
# Connect to MongoDB
mongosh
# Switch to database
use bookrecommendation
# Drop database
db.dropDatabase()
# Exit
exit
```

## Project Structure

```
Book-recommendation-main/
├── client/                 # React frontend
│   ├── src/
│   │   ├── components/    # Reusable components
│   │   ├── contexts/      # React contexts (Auth)
│   │   ├── pages/         # Page components
│   │   └── App.js         # Main app component
│   └── package.json
├── models/                # MongoDB models
│   ├── User.js
│   └── Book.js
├── routes/                # Express routes
│   ├── auth.js           # Authentication routes
│   ├── books.js          # Book routes
│   ├── users.js          # User routes
│   └── recommendations.js
├── middleware/            # Express middleware
│   └── auth.js           # JWT authentication
├── .env                  # Environment variables
├── server.js             # Express server
└── package.json          # Backend dependencies
```

## API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `GET /api/auth/me` - Get current user (requires auth)

### Books
- `GET /api/books` - Get all books
- `GET /api/books/:id` - Get book by ID
- `POST /api/books` - Create book (requires auth)
- `PUT /api/books/:id` - Update book (requires auth)
- `DELETE /api/books/:id` - Delete book (requires auth)

### Users
- `GET /api/users/profile` - Get user profile (requires auth)
- `PUT /api/users/profile` - Update user profile (requires auth)
- `POST /api/users/favorites/:bookId` - Add to favorites (requires auth)
- `DELETE /api/users/favorites/:bookId` - Remove from favorites (requires auth)

### Recommendations
- `GET /api/recommendations` - Get personalized recommendations (requires auth)

## Technologies Used

### Frontend
- React 19.1.1
- React Router DOM 6.30.1
- Axios 1.11.0
- Styled Components 6.1.19
- Framer Motion 12.23.22
- React Icons 5.5.0
- React Toastify (for notifications)

### Backend
- Node.js
- Express 4.21.2
- MongoDB with Mongoose 7.8.7
- JWT for authentication
- bcryptjs for password hashing

## Support

If you encounter any issues:
1. Check this guide's Troubleshooting section
2. Ensure all prerequisites are installed
3. Verify MongoDB is running
4. Check console logs for error messages

## License

MIT
# 📚 Book Recommendation System

A full-stack MERN (MongoDB, Express, React, Node.js) application for discovering and managing your favorite books with personalized recommendations.

![Status](https://img.shields.io/badge/status-active-success.svg)
![License](https://img.shields.io/badge/license-MIT-blue.svg)

---

## ✨ Features

- 🔐 **User Authentication** - Secure sign-up and login with JWT
- 📖 **Book Browsing** - Explore a vast collection of books
- 🎯 **Personalized Recommendations** - Get book suggestions based on your preferences
- ❤️ **Favorites & Reading Lists** - Save and organize books you love
- 📊 **Reading Statistics** - Track your reading progress
- 👤 **User Profiles** - Manage your account and preferences
- 🎨 **Beautiful UI** - Modern, responsive design with smooth animations

---

## 🚀 Quick Start

### Prerequisites
- Node.js (v14+)
- MongoDB (v4.4+)
- npm

### Installation

1. **Clone or navigate to the project:**
```powershell
cd f:\Book-recommendation-main
```

2. **Ensure MongoDB is running:**
```powershell
# Check if MongoDB service is running
Get-Service -Name MongoDB

# Start if not running
Start-Service MongoDB
```

3. **Start the application:**
```powershell
# Option 1: Using startup script (Recommended)
.\start.ps1

# Option 2: Using npm
npm run dev
```

4. **Open your browser:**
Navigate to http://localhost:3000

5. **Create your account:**
- Click "Register"
- Fill in your details
- Start exploring!

---

## 📖 Documentation

- **[QUICK_START.md](QUICK_START.md)** - Get up and running in 3 steps
- **[SETUP_GUIDE.md](SETUP_GUIDE.md)** - Detailed installation and configuration
- **[STARTUP_CHECKLIST.md](STARTUP_CHECKLIST.md)** - Pre-flight checklist
- **[FIXES_APPLIED.md](FIXES_APPLIED.md)** - Recent fixes and improvements

---

## 🛠️ Tech Stack

### Frontend
- **React 19** - UI library
- **React Router** - Navigation
- **Styled Components** - Styling
- **Framer Motion** - Animations
- **Axios** - HTTP client
- **React Toastify** - Notifications

### Backend
- **Node.js** - Runtime
- **Express** - Web framework
- **MongoDB** - Database
- **Mongoose** - ODM
- **JWT** - Authentication
- **bcryptjs** - Password hashing

---

## 📁 Project Structure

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
│   ├── auth.js           # Authentication
│   ├── books.js          # Books CRUD
│   ├── users.js          # User management
│   └── recommendations.js
├── middleware/            # Express middleware
│   └── auth.js           # JWT verification
├── .env                  # Environment variables
├── server.js             # Express server
├── start.ps1             # Startup script
└── package.json          # Backend dependencies
```

---

## 🔑 Environment Variables

The `.env` file contains:

```env
MONGODB_URI=mongodb://localhost:27017/bookrecommendation
JWT_SECRET=your_jwt_secret_key_here
NODE_ENV=development
PORT=5000
```

⚠️ **Important:** Change `JWT_SECRET` to a secure random string in production!

---

## 🎯 Usage

### Register a New Account
1. Click "Register" in the navigation bar
2. Enter username, email, and password
3. Select your favorite genres (optional)
4. Click "Create Account"

### Login
1. Click "Login" in the navigation bar
2. Enter your email and password
3. Click "Sign In"

### Browse Books
- Navigate to "Browse Books"
- View book details
- Add to favorites or reading list

### Get Recommendations
- Go to "Recommendations"
- View personalized book suggestions
- Based on your favorite genres and reading history

### Manage Profile
- Click "Profile" to view your account
- Update your preferences
- View your reading statistics

---

## 🧪 Testing

### Test MongoDB Connection
```powershell
node testConnection.js
```

### Create Test User
```powershell
node createTestUser.js
```

**Test Credentials:**
- Email: test@example.com
- Password: password123

---

## 🐛 Troubleshooting

### MongoDB Connection Issues
```powershell
# Check MongoDB status
Get-Service -Name MongoDB

# Start MongoDB
Start-Service MongoDB

# Test connection
node testConnection.js
```

### Port Already in Use
```powershell
# Find process using port
netstat -ano | findstr :5000

# Kill process (replace <PID>)
taskkill /PID <PID> /F
```

### Login Not Working
1. Clear browser cache (Ctrl + Shift + Delete)
2. Clear Local Storage (F12 → Application → Local Storage)
3. Try registering a new account
4. Check browser console for errors

### Dependencies Issues
```powershell
# Reinstall backend dependencies
npm install

# Reinstall frontend dependencies
cd client
npm install
```

---

## 📊 API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `GET /api/auth/me` - Get current user (protected)

### Books
- `GET /api/books` - Get all books
- `GET /api/books/:id` - Get book by ID
- `POST /api/books` - Create book (protected)
- `PUT /api/books/:id` - Update book (protected)
- `DELETE /api/books/:id` - Delete book (protected)

### Users
- `GET /api/users/profile` - Get user profile (protected)
- `PUT /api/users/profile` - Update profile (protected)
- `POST /api/users/favorites/:bookId` - Add to favorites (protected)
- `DELETE /api/users/favorites/:bookId` - Remove from favorites (protected)

### Recommendations
- `GET /api/recommendations` - Get personalized recommendations (protected)

---

## 🎨 Screenshots

### Home Page
Beautiful landing page with book quotes and genre exploration

### Login/Register
Modern authentication forms with validation and smooth animations

### Book Browsing
Grid layout with book cards showing covers, titles, and ratings

### Recommendations
Personalized book suggestions based on your preferences

---

## 🤝 Contributing

Contributions are welcome! Feel free to:
- Report bugs
- Suggest features
- Submit pull requests

---

## 📝 License

This project is licensed under the MIT License.

---

## 👥 Admin Access

To create an admin account, register with:
- Email: `teena@example.com`
- The system will automatically assign admin role

---

## 🆘 Support

Need help? Check these resources:

1. **[QUICK_START.md](QUICK_START.md)** - Quick reference
2. **[SETUP_GUIDE.md](SETUP_GUIDE.md)** - Detailed guide
3. **[STARTUP_CHECKLIST.md](STARTUP_CHECKLIST.md)** - Troubleshooting
4. **[FIXES_APPLIED.md](FIXES_APPLIED.md)** - Recent changes

---

## ✅ What's Working

- ✅ User registration with validation
- ✅ User login with JWT authentication
- ✅ Password hashing and security
- ✅ Protected routes and middleware
- ✅ Toast notifications for user feedback
- ✅ Responsive design
- ✅ Book browsing and management
- ✅ Personalized recommendations
- ✅ User profiles and preferences
- ✅ Reading lists and favorites
- ✅ Admin panel

---

## 🎉 Ready to Go!

Your Book Recommendation System is fully set up and ready to use. Simply run:

```powershell
.\start.ps1
```

Then open http://localhost:3000 and start exploring!

**Happy Reading! 📖✨**

---

Made with ❤️ using MERN Stack
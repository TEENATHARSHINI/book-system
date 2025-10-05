# Quick Start Guide

## 🚀 Get Started in 3 Steps

### Step 1: Ensure MongoDB is Running

Check if MongoDB service is running:
```powershell
Get-Service -Name MongoDB
```

If not running, start it:
```powershell
Start-Service MongoDB
```

Or start manually:
```powershell
mongod
```

### Step 2: Start the Application

Run the startup script:
```powershell
cd f:\Book-recommendation-main
.\start.ps1
```

Or manually:
```powershell
npm run dev
```

### Step 3: Open Your Browser

Navigate to: **http://localhost:3000**

## 📝 Create Your Account

1. Click **"Register"** in the top navigation
2. Fill in your details:
   - Username (min 3 characters)
   - Email address
   - Password (min 6 characters)
   - Confirm password
   - Select favorite genres (optional)
3. Click **"Create Account"**
4. You're in! 🎉

## 🔐 Login to Existing Account

1. Click **"Login"** in the top navigation
2. Enter your email and password
3. Click **"Sign In"**

## ✨ What You Can Do

After logging in, you can:

- 📚 **Browse Books** - Explore our book collection
- 🎯 **Get Recommendations** - Personalized book suggestions
- ❤️ **Save Favorites** - Keep track of books you love
- 📖 **Reading List** - Manage books you want to read
- 📊 **View Reports** - See your reading statistics
- 👤 **Edit Profile** - Update your preferences

## 🛠️ Troubleshooting

### Can't connect to MongoDB?
```powershell
# Test connection
node testConnection.js
```

### Port already in use?
```powershell
# Kill process on port 5000 (backend)
netstat -ano | findstr :5000
taskkill /PID <PID> /F

# Kill process on port 3000 (frontend)
netstat -ano | findstr :3000
taskkill /PID <PID> /F
```

### Login not working?
1. Clear browser cache and local storage (F12 → Application → Local Storage)
2. Try registering a new account
3. Check browser console for errors (F12)

## 📚 Need More Help?

See the full **SETUP_GUIDE.md** for detailed instructions.

## 🎯 Test Credentials

You can create any account you want! For admin access, register with:
- Email: `teena@example.com`
- Password: (your choice)

---

**Happy Reading! 📖✨**
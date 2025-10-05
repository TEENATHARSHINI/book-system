# 🚀 Startup Checklist

Use this checklist to ensure everything is set up correctly before running the application.

## ✅ Pre-Flight Checklist

### 1. MongoDB Status
- [ ] MongoDB is installed
- [ ] MongoDB service is running
- [ ] Connection test passes

**Test Command:**
```powershell
node testConnection.js
```

**Expected Output:**
```
✅ MongoDB connected successfully!
```

---

### 2. Dependencies Installed
- [ ] Backend dependencies installed
- [ ] Frontend dependencies installed

**Test Commands:**
```powershell
# Backend
cd f:\Book-recommendation-main
npm list --depth=0

# Frontend
cd f:\Book-recommendation-main\client
npm list --depth=0
```

---

### 3. Environment Configuration
- [ ] `.env` file exists in root directory
- [ ] `MONGODB_URI` is set
- [ ] `JWT_SECRET` is set
- [ ] `PORT` is set (default: 5000)

**Check Command:**
```powershell
Get-Content .env
```

**Expected Content:**
```
MONGODB_URI=mongodb://localhost:27017/bookrecommendation
JWT_SECRET=your_jwt_secret_key_here
NODE_ENV=development
PORT=5000
```

---

### 4. Ports Available
- [ ] Port 5000 is free (backend)
- [ ] Port 3000 is free (frontend)

**Check Commands:**
```powershell
# Check port 5000
netstat -ano | findstr :5000

# Check port 3000
netstat -ano | findstr :3000
```

**If ports are in use, kill the processes:**
```powershell
# Replace <PID> with actual process ID
taskkill /PID <PID> /F
```

---

## 🎯 Ready to Launch!

If all checks pass, start the application:

### Option 1: Using Startup Script (Recommended)
```powershell
.\start.ps1
```

### Option 2: Using npm
```powershell
npm run dev
```

### Option 3: Manual Start (Two Terminals)

**Terminal 1 - Backend:**
```powershell
cd f:\Book-recommendation-main
npm start
```

**Terminal 2 - Frontend:**
```powershell
cd f:\Book-recommendation-main\client
npm start
```

---

## 🌐 Access the Application

Once started, open your browser and navigate to:

**Frontend:** http://localhost:3000
**Backend API:** http://localhost:5000

---

## 🧪 Test the Application

### 1. Create Test User (Optional)
```powershell
node createTestUser.js
```

**Test Credentials:**
- Email: `test@example.com`
- Password: `password123`

### 2. Register New Account
1. Go to http://localhost:3000
2. Click "Register"
3. Fill in the form
4. Submit

### 3. Login
1. Click "Login"
2. Enter credentials
3. Submit

---

## 🐛 Common Issues & Solutions

### Issue: MongoDB Connection Failed
**Solution:**
```powershell
# Check if MongoDB service is running
Get-Service -Name MongoDB

# Start MongoDB service
Start-Service MongoDB

# Or start manually
mongod
```

### Issue: Port Already in Use
**Solution:**
```powershell
# Find and kill the process
netstat -ano | findstr :5000
taskkill /PID <PID> /F
```

### Issue: Dependencies Missing
**Solution:**
```powershell
# Reinstall backend dependencies
cd f:\Book-recommendation-main
npm install

# Reinstall frontend dependencies
cd f:\Book-recommendation-main\client
npm install
```

### Issue: Login Not Working
**Solution:**
1. Clear browser cache (Ctrl + Shift + Delete)
2. Clear Local Storage (F12 → Application → Local Storage → Clear)
3. Try registering a new account
4. Check browser console for errors (F12)

### Issue: "Cannot find module" Error
**Solution:**
```powershell
# Delete node_modules and reinstall
Remove-Item -Recurse -Force node_modules
npm install

# For frontend
cd client
Remove-Item -Recurse -Force node_modules
npm install
```

---

## 📊 Health Check Endpoints

Once the backend is running, you can test these endpoints:

### Server Health
```
GET http://localhost:5000/api/books
```

### Authentication Test
```
POST http://localhost:5000/api/auth/login
Content-Type: application/json

{
  "email": "test@example.com",
  "password": "password123"
}
```

---

## 🎉 Success Indicators

You'll know everything is working when:

1. ✅ No errors in terminal
2. ✅ Backend shows: "Server running on port 5000"
3. ✅ Backend shows: "Connected to MongoDB"
4. ✅ Frontend opens automatically in browser
5. ✅ You can see the BookVerse homepage
6. ✅ You can register and login successfully

---

## 📞 Need Help?

If you're still having issues:

1. Check the **SETUP_GUIDE.md** for detailed instructions
2. Review the **Troubleshooting** section
3. Check console logs for specific error messages
4. Ensure all prerequisites are installed correctly

---

**Happy Coding! 🚀📚**
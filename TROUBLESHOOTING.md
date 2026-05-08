# 🔧 SafeHer AI - Troubleshooting Guide

## 🚨 Problem: Blank White Page

### Quick Diagnosis
Press **F12** in your browser → Go to **Console** tab → Look for red errors

---

## ✅ Solution Steps (In Order)

### Step 1: Run Diagnostic
Double-click: **`diagnose.cmd`**

This will check:
- ✓ Node.js installed
- ✓ npm available
- ✓ Dependencies installed
- ✓ Environment files exist

---

### Step 2: Install Dependencies (If Missing)
Double-click: **`install-all.cmd`**

Or manually:
```cmd
cd "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\backend"
npm install

cd "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\frontend"
npm install
```

---

### Step 3: Start the App
Double-click: **`START-APP.cmd`**

This will:
1. Start backend server (port 5000)
2. Start frontend server (port 5173)
3. Open browser automatically

---

## 🐛 Common Issues & Fixes

### Issue 1: "npm.ps1 cannot be loaded"
**Cause:** PowerShell execution policy blocking npm

**Fix:** Use Command Prompt (cmd) instead of PowerShell
- All `.cmd` files use Command Prompt automatically
- OR run in PowerShell: `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned -Force`

---

### Issue 2: Blank page with no errors
**Cause:** Frontend dev server not running

**Fix:**
1. Check if `start-frontend.cmd` window is open
2. Look for "Local: http://localhost:5173" in the window
3. If not running, double-click `start-frontend.cmd`

---

### Issue 3: "Cannot GET /"
**Cause:** Wrong port or server crashed

**Fix:**
1. Close all terminal windows
2. Run `START-APP.cmd` again
3. Wait for "ready in X ms" message
4. Refresh browser

---

### Issue 4: Page loads but shows errors
**Cause:** Backend not running or MongoDB not connected

**Fix:**
1. Check `start-backend.cmd` window for errors
2. Look for "Backend running on port 5000"
3. Look for "MongoDB connected"
4. If MongoDB error, install MongoDB or use Atlas

---

### Issue 5: "Module not found" errors
**Cause:** Dependencies not installed

**Fix:**
```cmd
cd "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\frontend"
npm install
```

---

### Issue 6: Port already in use
**Error:** `EADDRINUSE: address already in use :::5000`

**Fix:**
```cmd
# Find process using port 5000
netstat -ano | findstr :5000

# Kill the process (replace PID with actual number)
taskkill /PID <PID> /F

# Or change port in backend/.env
PORT=5001
```

---

### Issue 7: Tailwind styles not loading
**Symptoms:** Page shows content but no colors/styling

**Fix:**
1. Stop frontend server (Ctrl+C)
2. Delete `node_modules` and `package-lock.json`
3. Run `npm install` again
4. Run `npm run dev`

---

### Issue 8: MongoDB connection failed
**Error:** `MongoDB connection error`

**Fix Option 1 - Local MongoDB:**
```cmd
# Install MongoDB Community Server
# Download: https://www.mongodb.com/try/download/community

# Start MongoDB
mongod
```

**Fix Option 2 - MongoDB Atlas (Cloud):**
1. Create free account: https://www.mongodb.com/cloud/atlas
2. Create cluster
3. Get connection string
4. Update `backend/.env`:
```env
MONGO_URI=mongodb+srv://username:password@cluster.mongodb.net/safeher
```

---

## 📋 Checklist Before Running

- [ ] Node.js installed (v16+)
- [ ] npm available
- [ ] Backend dependencies installed
- [ ] Frontend dependencies installed
- [ ] Backend `.env` file exists
- [ ] Frontend `.env` file exists
- [ ] MongoDB running (local or Atlas)
- [ ] Ports 5000 and 5173 available

---

## 🔍 Manual Verification

### Check if servers are running:
```cmd
# Check backend
curl http://localhost:5000/api/health

# Check frontend
curl http://localhost:5173
```

### Check browser console:
1. Open http://localhost:5173
2. Press F12
3. Go to Console tab
4. Look for errors (red text)
5. Go to Network tab
6. Refresh page
7. Check if files are loading (200 status)

---

## 🆘 Still Not Working?

### Collect Debug Info:
1. Screenshot of browser console (F12)
2. Screenshot of backend terminal
3. Screenshot of frontend terminal
4. Content of `backend/.env`
5. Content of `frontend/.env`

### Check these files exist:
- `backend/node_modules/` folder
- `frontend/node_modules/` folder
- `backend/.env`
- `frontend/.env`

### Try Clean Install:
```cmd
# Backend
cd "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\backend"
rmdir /s /q node_modules
del package-lock.json
npm install

# Frontend
cd "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\frontend"
rmdir /s /q node_modules
del package-lock.json
npm install
```

---

## 📞 Quick Reference

| File | Purpose |
|------|---------|
| `diagnose.cmd` | Check system requirements |
| `install-all.cmd` | Install all dependencies |
| `START-APP.cmd` | Launch everything at once |
| `start-backend.cmd` | Start backend only |
| `start-frontend.cmd` | Start frontend only |
| `test.html` | Test if browser works |

---

## ✨ Expected Behavior

When working correctly:

1. **Backend terminal shows:**
   ```
   Backend running on port 5000
   MongoDB connected: 127.0.0.1
   ```

2. **Frontend terminal shows:**
   ```
   VITE v5.4.1  ready in 500 ms
   ➜  Local:   http://localhost:5173/
   ```

3. **Browser shows:**
   - Dark themed homepage
   - "SafeHer AI" title
   - "Get Started" and "View Demo" buttons
   - Gradient purple/violet colors

---

**Last Updated:** May 7, 2026

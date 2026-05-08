# SafeHer AI - Setup & Debug Guide

## ✅ Issues Fixed

### 1. **Backend Configuration**
- ✅ Fixed CORS to allow frontend on port 5173
- ✅ Generated secure JWT_SECRET and EVIDENCE_KEY
- ✅ Set MongoDB to use local instance (127.0.0.1:27017)

### 2. **Frontend Configuration**
- ✅ Created `.env` file with API endpoints
- ✅ Removed unused AI_BASE variable from api.js

### 3. **Environment Files**
- ✅ Backend `.env` configured with secure secrets
- ✅ Frontend `.env` configured with correct API URLs

---

## 🚀 How to Run

### Prerequisites
1. **Node.js** (v16+) - for backend and frontend
2. **Python** (v3.8+) - for AI service
3. **MongoDB** - local or cloud instance

### Step 1: Install Dependencies

**Backend:**
```cmd
cd "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\backend"
npm install
```

**Frontend:**
```cmd
cd "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\frontend"
npm install
```

**AI Service:**
```cmd
cd "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\ai-service"
pip install -r requirements.txt
```

### Step 2: Start MongoDB
Make sure MongoDB is running locally on port 27017, or update `backend/.env` with your MongoDB connection string.

**Local MongoDB:**
```cmd
mongod
```

### Step 3: Start All Services

Open **3 separate Command Prompt (cmd)** windows:

**Terminal 1 - Backend:**
```cmd
cd "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\backend"
npm run dev
```

**Terminal 2 - Frontend:**
```cmd
cd "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\frontend"
npm run dev
```

**Terminal 3 - AI Service:**
```cmd
cd "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\ai-service"
uvicorn main:app --reload --port 8001
```

### Step 4: Access the App
Open your browser and go to: **http://localhost:5173**

---

## 🔧 Configuration Details

### Backend (.env)
```env
MONGO_URI=mongodb://127.0.0.1:27017/safeher
JWT_SECRET=fc9096c85dba174ae72dc788170aa33aaa6ee67fa167c9468f06514102cca4ef
EVIDENCE_KEY=60857ff762392a1ea77b754e4b4005bd94b165b8b247954cb9af86d088c77c6a
FRONTEND_URL=http://localhost:5173
```

### Frontend (.env)
```env
VITE_API_BASE=http://localhost:5000/api
VITE_AI_BASE=http://localhost:8001
```

---

## 🐛 Common Issues & Solutions

### Issue: PowerShell Script Execution Error
**Error:** `npm.ps1 cannot be loaded because running scripts is disabled`

**Solution:** Use Command Prompt (cmd) instead of PowerShell, OR run:
```powershell
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned -Force
```

### Issue: Blank Page in Browser
**Causes:**
1. Frontend dev server not running
2. Missing `.env` file (now fixed)
3. JavaScript errors in console

**Solution:**
- Press F12 in browser → Check Console tab for errors
- Ensure all 3 services are running
- Clear browser cache and refresh

### Issue: MongoDB Connection Failed
**Error:** `MongoDB connection error`

**Solutions:**
1. Install MongoDB locally: https://www.mongodb.com/try/download/community
2. Start MongoDB service: `mongod`
3. OR use MongoDB Atlas (cloud) and update `MONGO_URI` in `backend/.env`

### Issue: Port Already in Use
**Error:** `EADDRINUSE: address already in use`

**Solution:**
- Backend (5000): Change `PORT` in `backend/.env`
- Frontend (5173): Vite will auto-increment to 5174
- AI Service (8001): Use `--port 8002` flag

---

## 📁 Project Structure

```
AI Women Safety Web App/
├── backend/           # Node.js/Express API
│   ├── config/       # Database configuration
│   ├── middleware/   # Auth & validation
│   ├── models/       # MongoDB schemas
│   ├── routes/       # API endpoints
│   ├── utils/        # Helpers (encryption, notifications)
│   └── server.js     # Entry point
├── frontend/         # React/Vite UI
│   ├── src/
│   │   ├── components/  # Reusable components
│   │   ├── pages/       # Route pages
│   │   └── utils/       # API client
│   └── index.html
└── ai-service/       # FastAPI AI service
    ├── main.py       # Sentiment analysis endpoint
    └── requirements.txt
```

---

## 🔐 Security Notes

1. **JWT_SECRET** and **EVIDENCE_KEY** are now randomly generated
2. For production, use environment variables, not `.env` files
3. Never commit `.env` files to Git (already in `.gitignore`)
4. Use HTTPS in production
5. Enable MongoDB authentication in production

---

## 📝 API Endpoints

### Backend (http://localhost:5000/api)
- `POST /auth/register` - User registration
- `POST /auth/login` - User login
- `GET /contacts` - List emergency contacts
- `POST /emergency/sos` - Trigger SOS alert
- `GET /location/history` - Location history
- `POST /evidence` - Upload evidence
- `POST /ai/chat` - AI chatbot
- `GET /alerts` - Alert notifications

### AI Service (http://localhost:8001)
- `POST /predict` - Sentiment analysis & danger detection

---

## ✨ Features

- 🚨 **SOS Emergency Button** - One-tap alert to contacts
- 📍 **Live Location Sharing** - Real-time GPS tracking
- 🤖 **AI Chatbot** - Sentiment analysis & safety suggestions
- 👥 **Emergency Contacts** - Manage trusted contacts
- 🗺️ **Safe Zones** - Mark safe/unsafe areas
- 🔒 **Evidence Vault** - Encrypted file storage
- 🔔 **Alert Notifications** - Email & SMS alerts
- 📊 **Dashboard** - Safety analytics

---

## 🛠️ Tech Stack

- **Frontend:** React, Vite, TailwindCSS, Framer Motion, Leaflet
- **Backend:** Node.js, Express, MongoDB, JWT, bcrypt
- **AI Service:** FastAPI, Python, NLTK, scikit-learn
- **Database:** MongoDB
- **Authentication:** JWT tokens

---

## 📞 Support

If you encounter issues:
1. Check the console logs in all 3 terminals
2. Check browser DevTools Console (F12)
3. Verify all dependencies are installed
4. Ensure MongoDB is running
5. Check that all ports are available (5000, 5173, 8001)

---

**Last Updated:** May 7, 2026
**Status:** ✅ All critical issues resolved

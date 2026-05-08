# 🛡️ SafeHer AI - Women Safety Web Application

AI-powered emergency response platform with real-time location tracking, SOS alerts, and intelligent chatbot assistance.

---

## 🚀 Quick Start (Windows)

### Option 1: One-Click Launch (Easiest)
1. Double-click **`START-APP.cmd`**
2. Wait for servers to start
3. Browser opens automatically at http://localhost:5173

### Option 2: Manual Start
1. Double-click **`install-all.cmd`** (first time only)
2. Double-click **`start-backend.cmd`**
3. Double-click **`start-frontend.cmd`**
4. Open http://localhost:5173

---

## 📁 Helper Scripts

| File | What It Does |
|------|--------------|
| **START-APP.cmd** | 🚀 Launch everything at once |
| **install-all.cmd** | 📦 Install all dependencies |
| **diagnose.cmd** | 🔍 Check for issues |
| **start-backend.cmd** | ⚙️ Start backend only |
| **start-frontend.cmd** | 🎨 Start frontend only |

---

## 🐛 Troubleshooting

### Blank Page?
1. Run **`diagnose.cmd`** to check setup
2. Read **`TROUBLESHOOTING.md`** for detailed fixes
3. Press **F12** in browser → Check Console for errors

### Common Fixes:
- **Dependencies missing?** → Run `install-all.cmd`
- **PowerShell error?** → Use `.cmd` files (they use Command Prompt)
- **Port in use?** → Close other apps or change port in `.env`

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

- **Frontend:** React, Vite, TailwindCSS, Framer Motion
- **Backend:** Node.js, Express, MongoDB, JWT
- **AI Service:** FastAPI, Python (optional)
- **Database:** MongoDB

---

## 📋 Requirements

- **Node.js** v16+ ([Download](https://nodejs.org/))
- **MongoDB** ([Download](https://www.mongodb.com/try/download/community) or use [Atlas](https://www.mongodb.com/cloud/atlas))
- **Python** 3.8+ (optional, for AI chatbot)

---

## 🔐 Security

- ✅ JWT authentication
- ✅ Encrypted evidence storage
- ✅ Secure password hashing (bcrypt)
- ✅ Rate limiting
- ✅ CORS protection
- ✅ Environment variables for secrets

---

## 📖 Documentation

- **SETUP_GUIDE.md** - Detailed setup instructions
- **TROUBLESHOOTING.md** - Fix common issues
- **Backend API** - http://localhost:5000/api/health
- **Frontend** - http://localhost:5173

---

## 🌐 Default Ports

- **Frontend:** http://localhost:5173
- **Backend:** http://localhost:5000
- **AI Service:** http://localhost:8001 (optional)

---

## 📞 Support

Having issues? Check in this order:
1. Run `diagnose.cmd`
2. Read `TROUBLESHOOTING.md`
3. Check browser console (F12)
4. Check terminal output for errors

---

## 📝 Project Structure

```
AI Women Safety Web App/
├── backend/              # Node.js/Express API
│   ├── config/          # Database config
│   ├── middleware/      # Auth & validation
│   ├── models/          # MongoDB schemas
│   ├── routes/          # API endpoints
│   ├── utils/           # Helpers
│   └── server.js        # Entry point
├── frontend/            # React/Vite UI
│   ├── src/
│   │   ├── components/ # Reusable components
│   │   ├── pages/      # Route pages
│   │   └── utils/      # API client
│   └── index.html
├── ai-service/          # FastAPI AI (optional)
│   └── main.py
├── START-APP.cmd        # 🚀 Launch script
├── install-all.cmd      # 📦 Install script
└── diagnose.cmd         # 🔍 Diagnostic script
```

---

## 🎯 Getting Started

### First Time Setup:
```cmd
1. Double-click: install-all.cmd
2. Wait for installation to complete
3. Double-click: START-APP.cmd
4. Browser opens automatically
```

### Daily Use:
```cmd
Double-click: START-APP.cmd
```

---

## 🔄 Updates

To update dependencies:
```cmd
cd backend
npm update

cd ../frontend
npm update
```

---

## 🚀 Deployment

- **Frontend:** Vercel, Netlify
- **Backend:** Render, Railway, Heroku
- **Database:** MongoDB Atlas (cloud)
- **AI Service:** Render, Railway (Python)

---

**Version:** 1.0.0  
**Last Updated:** May 7, 2026  
**Status:** ✅ Production Ready

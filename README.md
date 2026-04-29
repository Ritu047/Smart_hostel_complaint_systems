# 🏠 Smart Hostel Complaint System

A full-stack hostel complaint management system with **Node.js + Express** backend and **HTML/CSS/JS** frontend.

---

## 📁 Project Structure

```
xyz/
├── Backend/
│   ├── config/
│   │   └── db.js              # JSON file database (lowdb)
│   ├── controllers/
│   │   ├── authController.js  # Student & Admin login/register
│   │   └── complaintController.js
│   ├── models/                # (reference only, using lowdb)
│   ├── routes/
│   │   ├── auth.js            # POST /api/auth/...
│   │   └── complaints.js      # CRUD /api/complaints/...
│   ├── db.json                # Auto-created data store
│   ├── server.js              # Express entry point
│   ├── .env                   # Config (PORT=5000)
│   └── package.json
├── Frontend/
│   ├── index.html             # Home / Landing page
│   ├── login.html             # Student login
│   ├── register.html          # Student registration
│   ├── dashboard.html         # Student dashboard
│   ├── complaint.html         # Submit complaint
│   ├── status.html            # View my complaints
│   └── admin/
│       ├── admin_login.html   # Warden login
│       └── admin_dashboard.html # View & update all complaints
├── package.json               # Root scripts (concurrently)
└── START_PROJECT.bat          # ✅ One-click starter
```

---

## 🚀 How to Run

### Option 1: Double-click (Easiest)
Double-click **`START_PROJECT.bat`** — opens both servers and browser automatically.

### Option 2: Manual (Two terminals)

**Terminal 1 — Backend:**
```bash
cd Backend
node server.js
```

**Terminal 2 — Frontend:**
```bash
npx http-server Frontend -p 3000 -c-1 --cors
```

Then open: **http://localhost:3000**

### Option 3: Single npm command (from root folder)
```bash
npm start
```

---

## 🔐 Default Login Credentials

| Role    | Username / ID | Password  |
|---------|--------------|-----------|
| Student | `S001`       | `1234`    |
| Admin   | `warden`     | `admin123`|

---

## 🌐 API Endpoints

| Method | Route                              | Description              |
|--------|------------------------------------|--------------------------|
| POST   | `/api/auth/student/login`          | Student login            |
| POST   | `/api/auth/student/register`       | Student registration     |
| POST   | `/api/auth/admin/login`            | Admin/Warden login       |
| POST   | `/api/complaints`                  | Submit a complaint       |
| GET    | `/api/complaints/my/:studentId`    | Get student's complaints |
| GET    | `/api/complaints/all`              | Get all complaints       |
| PUT    | `/api/complaints/:id`              | Update complaint status  |

---

## 📌 Notes
- **No MongoDB required** — data is stored in `Backend/db.json` automatically.
- **CORS enabled** — frontend and backend run on different ports and communicate freely.
- Data persists between restarts in `db.json`.

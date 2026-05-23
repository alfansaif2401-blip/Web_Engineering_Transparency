# DevPulse Hub

> **Centralized Project & Public Transparency Hub** — Full-stack dashboard with dual-faceted interface, glassmorphism UI, 3D micro-interactions, and real-time engineering transparency.

---

## 🚀 Quick Start (Auto)

### Prasyarat (Prerequisites)
- **Node.js v18+** — Download: https://nodejs.org
- **npm v9+** — Sudah termasuk dalam Node.js

### Cara Menjalankan

**Windows:**
```
Klik dua kali pada file: start.bat
```

**Mac / Linux:**
```bash
chmod +x start.sh
./start.sh
```

**Manual:**
```bash
npm run install:all
npm start
```

Setelah berhasil, buka browser ke:
- 🌐 **Frontend**: http://localhost:5173
- 🔧 **Backend API**: http://localhost:5000

---

## 🔑 Demo Credentials

| Role         | Email                        | Password   | Akses                              |
|--------------|------------------------------|------------|------------------------------------|
| Super Admin  | superadmin@devpulse.io       | super123   | Semua fitur + User Management       |
| Admin        | admin@devpulse.io            | admin123   | Asset & Report CRUD                 |
| Viewer       | viewer@devpulse.io           | viewer123  | Hanya membaca (read-only)           |

---

## 📂 Struktur Proyek

```
devpulse/
├── backend/                  # Express.js API Server
│   ├── src/
│   │   ├── index.js          # Entry point
│   │   ├── database.js       # SQLite schema + seed data
│   │   ├── middleware/
│   │   │   └── auth.js       # JWT middleware
│   │   └── routes/
│   │       ├── auth.js       # Login, me
│   │       ├── assets.js     # Asset CRUD
│   │       ├── reports.js    # Report CRUD
│   │       └── admin.js      # Stats, user management
│   ├── .env                  # Environment variables
│   └── package.json
│
├── frontend/                 # React + Vite + Tailwind
│   ├── src/
│   │   ├── components/
│   │   │   ├── layout/       # AdminLayout, PublicLayout, BottomNav
│   │   │   ├── three/        # FloatingCube (Three.js)
│   │   │   └── ui/           # GlassCard, StatusBadge, Modal
│   │   ├── pages/
│   │   │   ├── public/       # Landing, LiveStatus
│   │   │   └── admin/        # Login, Overview, Assets, Reports, AdminPanel
│   │   ├── store/            # Zustand auth store
│   │   ├── lib/              # Axios API client
│   │   └── types/            # TypeScript types
│   └── package.json
│
├── start.sh                  # Auto-start script (Mac/Linux)
├── start.bat                 # Auto-start script (Windows)
└── README.md
```

---

## 🎨 Fitur Utama

### Public Portal (Tanpa Login)
- **Landing Page** — 3D floating cube (Three.js), Project Vitality metrics, real-time stats
- **Live Status** — Animated timeline laporan publik (Pending → In Progress → Resolved)
- **Anonymous Report** — Submit laporan anonim langsung dari halaman publik

### Admin Dashboard (Login Required)
- **Overview** — System health chart, asset stats, live event log
- **Assets** — CRUD penuh: daftar, tambah, edit, hapus aset (soft-delete)
- **Reports** — Kelola semua laporan: update status, publish ke publik, patch version
- **Admin Panel** (Superadmin only) — Manajemen user & role

### Technical Features
- ✅ **CRUD Lengkap** — Assets & Reports dengan validasi real-time
- ✅ **Soft Delete** — Data tidak benar-benar dihapus, tersimpan di audit log
- ✅ **Role-Based Access** — 3 level: superadmin / admin / viewer
- ✅ **JWT Authentication** — Token-based auth, disimpan di localStorage
- ✅ **SQLite Database** — File `devpulse.db` otomatis terbuat saat pertama run
- ✅ **3D Cube Animation** — Three.js wireframe cube dengan mouse tracking
- ✅ **Glassmorphism UI** — backdrop-filter blur, neon glow, dark theme
- ✅ **3D Card Tilt** — Parallax effect pada hover kartu
- ✅ **Framer Motion** — Smooth page transitions & micro-interactions

---

## 🔌 API Endpoints

### Public (No Auth)
```
GET  /api/public/stats          → Statistik publik
GET  /api/reports/public        → Laporan yang dipublikasikan
POST /api/reports               → Submit laporan anonim
```

### Auth
```
POST /api/auth/login            → Login
GET  /api/auth/me               → Info user aktif
```

### Assets (Admin+)
```
GET    /api/assets              → List semua aset
POST   /api/assets              → Buat aset baru
PUT    /api/assets/:id          → Update aset
DELETE /api/assets/:id          → Soft-delete aset
```

### Reports (Admin+)
```
GET    /api/reports             → List semua laporan
PUT    /api/reports/:id         → Update laporan/status
DELETE /api/reports/:id         → Soft-delete laporan
```

### Admin (Superadmin only)
```
GET    /api/admin/stats         → Dashboard stats
GET    /api/admin/users         → List users
POST   /api/admin/users         → Buat user baru
PUT    /api/admin/users/:id     → Update user
DELETE /api/admin/users/:id     → Hapus user
GET    /api/admin/logs          → Event logs
```

---

## 🗄️ Database

SQLite file tersimpan di `backend/devpulse.db`. Database otomatis dibuat dan di-seed saat pertama kali backend dijalankan.

### Hapus & Reset Database
```bash
rm backend/devpulse.db
# Jalankan ulang backend untuk reset
```

---

## 🛠️ Troubleshooting

**Port sudah digunakan:**
```bash
# Ganti port di backend/.env
PORT=5001

# Update proxy di frontend/vite.config.ts
target: 'http://localhost:5001'
```

**Error `better-sqlite3` saat install:**
```bash
# Pastikan Node.js versi 18+
node --version

# Jika masih error, coba:
cd backend
npm install --build-from-source
```

**Error CORS:**
Pastikan backend berjalan di port 5000 dan frontend di 5173. Keduanya harus aktif bersamaan.

# 🚗 BookCars - Local Development Setup

This is a customized setup of BookCars with enhanced developer experience and automation tools.

## 📦 What's Added

### 🤖 AI Development Tools
- **`.github/copilot-instructions.md`** - Comprehensive guide for GitHub Copilot on project patterns
- **`.cursorrules`** - Complete AI agent workflow system prompt
- **`memory-bank/`** - Persistent project documentation
  - `project-overview.md` - High-level project description
  - `architecture.md` - Technical architecture details
  - `requirements.md` - Functional & non-functional requirements
  - `log.md` - Development progress log
  - `questions.md` - Open questions and blockers

### ⚡ Automation
- **`start.ps1`** - PowerShell script to:
  - Kill processes on conflicting ports (4002, 3001, 3002)
  - Launch Backend, Admin, and Frontend in separate windows
  - Automatically open browser to http://localhost:3002

### 🔧 Environment Fixes
- Fixed `VITE_BC_CURRENCY` in `admin/.env` (was causing dotenv-expand error)
- Configured local MongoDB connection (127.0.0.1:27018)
- Set up Windows-compatible CDN paths

## 🚀 Quick Start

### Prerequisites
- Docker Desktop (for MongoDB)
- Node.js 18+
- PowerShell (Windows)

### 1️⃣ Start Docker Services
```powershell
docker compose -f docker-compose.dev.yml up -d mongo mongo-express
```

### 2️⃣ Run Everything
```powershell
.\start.ps1
```

This will:
- Clean up any previous processes
- Start Backend API (port 4002)
- Start Admin Panel (port 3001)
- Start Frontend (port 3002)
- Open browser automatically

## 🔐 Default Credentials

### Admin Panel (http://localhost:3001)
- **Email**: `admin@bookcars.ma`
- **Password**: `B00kC4r5`

### Frontend (http://localhost:3002)
- **Email**: `jdoe@bookcars.ma`
- **Password**: `B00kC4r5`

### Mongo Express (http://localhost:8081)
- No authentication required in development

## 📂 Project Structure

```
bookcars/
├── backend/          # Node.js + Express + MongoDB API
├── frontend/         # React (Vite) customer-facing app
├── admin/            # React (Vite) admin panel
├── mobile/           # React Native Expo app
├── packages/         # Shared TypeScript libraries
├── memory-bank/      # AI context & documentation
├── start.ps1         # Startup automation script
└── docker-compose.dev.yml
```

## 🛠️ Development Ports

| Service | Port | URL |
|---------|------|-----|
| Backend API | 4002 | http://localhost:4002 |
| Admin Panel | 3001 | http://localhost:3001 |
| Frontend | 3002 | http://localhost:3002 |
| MongoDB | 27018 | mongodb://127.0.0.1:27018 |
| Mongo Express | 8081 | http://localhost:8081 |

## 📝 Key Changes from Original

1. **Environment Configuration**
   - Fixed currency symbol causing dotenv errors
   - Configured local paths for Windows development
   - Set up development secrets

2. **Documentation**
   - Added comprehensive AI instructions
   - Created memory bank for context persistence
   - Documented architecture and requirements

3. **Developer Experience**
   - Automated startup script
   - Port conflict resolution
   - Browser auto-open

## 🔗 Original Repository

This is a fork/customization of [aelassas/bookcars](https://github.com/aelassas/bookcars)

## 📖 Documentation

- [Original Wiki](https://github.com/aelassas/bookcars/wiki)
- [Installation Guide](https://github.com/aelassas/bookcars/wiki/Installing-(Self%E2%80%90hosted))
- [Docker Setup](https://github.com/aelassas/bookcars/wiki/Installing-(Docker))

## 🤝 Contributing

This setup is optimized for local development. For contributions to the original project, see [BookCars Contributing Guide](https://github.com/aelassas/bookcars/blob/main/.github/CONTRIBUTING.md).

## 📄 License

BookCars is [MIT licensed](https://github.com/aelassas/bookcars/blob/main/LICENSE).

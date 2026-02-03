# Deployment Guide - Old City Apartment

## ✅ Pre-Deploy Checklist

### 1. Backend Deployment (Choose one)

#### Opțiune A: Railway (Recomandat - Free tier)
```bash
# 1. Creează cont pe railway.app
# 2. Instalează CLI: npm install -g @railway/cli
# 3. Din folderul backend:
railway login
railway init
railway up

# Set environment variables in Railway dashboard:
# - AIRBNB_ICAL_URL=https://www.airbnb.com.ro/calendar/ical/...
# - FRONTEND_URL=https://your-frontend.vercel.app
# - NODE_ENV=production
```

#### Opțiune B: Render (Free tier)
1. Creează cont pe render.com
2. New Web Service → Connect GitHub repo
3. Root Directory: `backend`
4. Build Command: `npm install`
5. Start Command: `npm start`
6. Add Environment Variables

#### Opțiune C: VPS (DigitalOcean, AWS, etc.)
```bash
# Pe server:
git clone <your-repo>
cd backend
npm install
npm run build

# PM2 pentru a rula 24/7:
npm install -g pm2
pm2 start src/server.js --name "oldcity-api"
pm2 startup
pm2 save
```

### 2. MongoDB (Gratuit)
1. Creează cont pe mongodb.com
2. Create Cluster (M0 - Free)
3. Database Access → Create User
4. Network Access → Allow from anywhere (0.0.0.0/0)
5. Copy connection string:
```
MONGODB_URI=mongodb+srv://user:password@cluster.mongodb.net/oldcity-bookings
```

### 3. Frontend Deployment

#### Vercel (Recomandat - Free)
```bash
# Din folderul app:
npm install -g vercel
vercel

# Set environment variable:
# VITE_API_URL=https://your-backend-url.com
```

#### Sau manual:
```bash
cd app
npm run build
# Upload folderul `dist` pe orice static hosting
```

### 4. Environment Variables

#### Backend (.env)
```env
PORT=3001
NODE_ENV=production
FRONTEND_URL=https://your-frontend.vercel.app
MONGODB_URI=mongodb+srv://...
AIRBNB_ICAL_URL=https://www.airbnb.com.ro/calendar/ical/797495932160291399.ics?t=...

# Optional - Email:
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=oldcityapartment.bucharest@gmail.com
SMTP_PASS=your-app-password
FROM_EMAIL=oldcityapartment.bucharest@gmail.com
```

#### Frontend (.env)
```env
VITE_API_URL=https://your-backend-url.com
```

### 5. Domeniu Custom (Opțional)

#### Backend API: api.oldcity.ro
- Add Custom Domain în Railway/Render
- Configure DNS A record → server IP

#### Frontend: www.oldcity.ro
- Add Custom Domain în Vercel
- Configure DNS CNAME → cname.vercel-dns.com

---

## 🔧 Verificări Post-Deploy

### Testează API-ul:
```bash
# Health check
curl https://your-backend.com/api/health

# Calendar sync status
curl https://your-backend.com/api/calendar/blocked-dates

# Trigger manual sync (pentru test)
curl -X POST https://your-backend.com/api/calendar/sync
```

### Verifică Calendar Sync:
1. Fă o rezervare pe Airbnb
2. Așteaptă până la următorul sync (max 2 ore)
3. Verifică dacă data apare blocată pe site

---

## 📊 Monitoring (Gratuit)

### UptimeRobot
- Creează cont pe uptimerobot.com
- Add Monitor → HTTPS
- URL: https://your-backend.com/api/health
- Interval: 5 minutes
- Primești email dacă serverul pică

### LogRocket (pentru frontend errors)
```bash
npm install logrocket
# Adaugă în App.tsx
```

---

## 💰 Costuri Estimate (Lunar)

| Serviciu | Cost |
|----------|------|
| Railway (Backend) | $0 (free tier) |
| MongoDB Atlas | $0 (free tier) |
| Vercel (Frontend) | $0 (free tier) |
| Domeniu .ro | ~50 RON/an |
| **TOTAL** | **~4 RON/lună** |

---

## 🆘 Troubleshooting

### Calendar nu se sincronizează?
1. Verifică `AIRBNB_ICAL_URL` în environment variables
2. Check logs: `railway logs` sau `pm2 logs`
3. Testează manual: `curl -X POST /api/calendar/sync`

### CORS errors?
1. Verifică `FRONTEND_URL` include protocolul (https://)
2. Asigură-te că nu e trailing slash

### Frontend nu se conectează la backend?
1. Verifică `VITE_API_URL` în Vercel dashboard
2. Asigură-te că backend e pornit

---

## 📞 Need Help?

Dacă ai probleme, trimite-mi:
1. URL backend (api)
2. URL frontend
3. Eroare exactă (screenshot sau text)

# Deploy Test - Old City Apartment

## ⚡ Deploy Rapid (5 minute)

### PASUL 1: Backend pe Railway

1. **Crează cont**: https://railway.app (conectează cu GitHub)

2. **New Project** → **Deploy from GitHub repo**
   - Selectează repo-ul tău
   - Railway detectează automat folderul `backend/`

3. **Add Environment Variables** (în Railway dashboard):
```
NODE_ENV=production
PORT=3001
FRONTEND_URL=https://oldcity-frontend.vercel.app
AIRBNB_ICAL_URL=https://www.airbnb.com.ro/calendar/ical/797495932160291399.ics?t=97acf00cb25d406094f17a7565571be6
```

4. **Deploy!** Railway face tot automat.

5. **Copiază URL-ul backend** (ex: `https://oldcity-api.up.railway.app`)

---

### PASUL 2: Frontend pe Vercel

1. **Crează cont**: https://vercel.com (conectează cu GitHub)

2. **Add New Project** → Import GitHub repo

3. **Configure**:
   - Framework Preset: Vite
   - Root Directory: `app`
   - Build Command: `npm run build`
   - Output Directory: `dist`

4. **Environment Variables**:
```
VITE_API_URL=https://oldcity-api.up.railway.app  # URL de la Railway
```

5. **Deploy!**

---

### PASUL 3: Testează

1. **Verifică backend**:
```
https://oldcity-api.up.railway.app/api/health
```
Ar trebui să returneze:
```json
{"status":"ok","service":"Old City Booking API"}
```

2. **Verifică calendar sync**:
```
https://oldcity-api.up.railway.app/api/calendar/blocked-dates
```

3. **Deschide frontend**:
```
https://oldcity-frontend.vercel.app
```

---

## 🔧 Dacă ai erori

### "Cannot find module"
```bash
# În Railway dashboard, redeploy:
Settings → Deploy → Redeploy
```

### CORS errors
Verifică că `FRONTEND_URL` în Railway include `https://` fără `/` la final.

### Calendar nu sync-uieste
```bash
# Trigger manual sync
curl -X POST https://oldcity-api.up.railway.app/api/calendar/sync
```

---

## ✅ Verificări finale

- [ ] Site-ul se încarcă
- [ ] Calendarul arată datele
- [ ] Poți selecta date
- [ ] Formularul de booking merge
- [ ] Prețul se calculează corect

Gata! Ai un site live în 5 minute! 🎉

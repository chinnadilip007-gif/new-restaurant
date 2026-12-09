# DineFlow RMS — White-Label Restaurant Management System

A complete, customizable, ready-to-deploy Restaurant Management System with:
- **Customer QR Menu & Table Ordering** (`/?table=T1` auto-detection, cart, kitchen notes, Card/UPI/Cash payment)
- **Live Order Status Tracker** (real-time SSE updates: Pending → Preparing → Ready → Served → Completed)
- **Kitchen Display System (KDS)** (color-coded tickets, timers, one-tap status progression)
- **Waiters Dashboard** (live Call Waiter / Request Bill alerts, table floor map, cash collection)
- **Owner Dashboard** (Paid Revenue, Expenditures Ledger, **Net Profit & Margin**, Top Dishes, Table QR Code Generator)
- **White-Label Customizer** (rebrand restaurant name, logo, colors, currency, tax, service charge, Wi-Fi, and staff PINs live)

## Quick Start (Local Demo & Production)
```bash
npm install
npm run build
npm start
```
Open `http://localhost:3000` (or `http://localhost:3000/?table=T1` to simulate scanning Table 1's QR code).

## Customizing for a New Restaurant Client
1. **Option A (Live UI):** Open **Owner & Profits → White-Label Setup**, edit the restaurant name, colors, currency, tax %, and click **Save & Apply Branding Live**.
2. **Option B (Config File):** Edit `config/restaurant.config.json` before deploying.

## Deploying
- **Docker / Render / Railway / Fly.io:** Uses the included `Dockerfile` (builds frontend & runs `npm start` on port `3000`).
- **VPS / Node Host:** Run `npm install && npm run build && npm start` behind Nginx/Caddy or PM2.

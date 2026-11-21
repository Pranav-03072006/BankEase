# BankEase 🏦

BankEase is a modern web application providing 24/7 doorstep banking services, ATM requests, customer grievance tracking, and a job portal for retired army personnel.

---

## 🚀 Features

* **Doorstep Banking:** Request deposits and cash withdrawals directly at your doorstep with security personnel.
* **Client Authentication & Dashboard:** User registration, login with persistent session & cookies, and account management.
* **Complaints & Feedback:** Submit feedback and file complaints with real-time status tracking.
* **Job Portal:** Dedicated recruitment portal for retired armed forces personnel.
* **Admin / Staff Dashboard:** View all clients, deposit/withdrawal requests, complaints, and job applications.
* **Dual Database Architecture:**
  - **Zero-Config Cloud Previews:** In-memory pre-populated data store works out-of-the-box on Vercel without configuring a remote database.
  - **Live MySQL Integration:** Connects automatically to external MySQL (e.g. Railway, TiDB, Aiven, PlanetScale) whenever environment variables are provided.

---

## ⚡ Deploying on Vercel

BankEase is fully pre-configured for **Vercel Serverless Functions** with `vercel.json` and `.vercelignore`.

### Option A: Deploy via Vercel CLI (Fastest)

Run the following command in your terminal:

```bash
npx vercel --prod
```

Follow the prompts in your browser/terminal to log in and confirm deployment settings. Your application will be live in seconds!

### Option B: Deploy via GitHub (Continuous Deployment)

1. Commit and push this repository to GitHub:
   ```bash
   git add .
   git commit -m "Convert BankEase to Node.js for Vercel deployment"
   git push origin main
   ```
2. Go to **[vercel.com/new](https://vercel.com/new)** and import your `BankEase` repository.
3. Keep default settings and click **Deploy**.

#### (Optional) Connect a Live MySQL Database on Vercel
In your Vercel Project Dashboard under **Settings → Environment Variables**, add:
- `MYSQLHOST`: Your database host (e.g. `mysql.railway.internal` or Aiven host)
- `MYSQLPORT`: Database port (default `3306`)
- `MYSQLUSER`: Database user
- `MYSQLPASSWORD`: Database password
- `MYSQLDATABASE`: Database name

*(If these variables are omitted, BankEase seamlessly runs in zero-config preview mode with demo accounts and data).*

---

## 💻 Local Development

1. **Install dependencies:**
   ```bash
   npm install
   ```

2. **Start the server:**
   ```bash
   npm start
   ```

3. **Open in browser:**
   ```
   http://localhost:3000
   ```

### Default Credentials
- **Client Login:** `client1` / `password123`
- **Admin Login:** `admin` / `admin123`

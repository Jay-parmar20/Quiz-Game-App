# 🚀 Deploy to Netlify (Permanent Free Hosting)

## Method 1: Drag & Drop (Easiest!)

1. Go to: **https://app.netlify.com/drop**
2. **Drag your entire project folder** onto the page
3. **Wait 10 seconds** - Netlify uploads and hosts it!
4. **Copy the URL** (e.g., `https://random-name-123.netlify.app`)
5. **On your phone**, visit: `YOUR-URL/quiz_standalone.html`

**Done!** Now it works from anywhere, forever (for free)!

---

## Method 2: Using Netlify CLI (Advanced)

1. **Install Netlify CLI:**
   ```powershell
   npm install -g netlify-cli
   ```

2. **Login:**
   ```powershell
   netlify login
   ```

3. **Deploy:**
   ```powershell
   cd "Jay Project - Copy"
   netlify deploy --prod
   ```

---

## Method 3: Connect to GitHub

1. Push your code to GitHub
2. Go to Netlify → Add new site → Import from GitHub
3. Select your repo
4. Deploy!

**Benefits:**
- ✅ Free HTTPS
- ✅ Custom domain support
- ✅ Automatic deployments
- ✅ Works from anywhere
- ✅ No server needed!


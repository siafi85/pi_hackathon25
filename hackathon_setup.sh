#!/bin/bash
# Script Termux Hackathon Phase 9 - Pi Hackathon 25

echo "🚀 بدء تجهيز مشروع Hackathon..."

# 1️⃣ تثبيت الأدوات الأساسية
pkg update -y && pkg upgrade -y
pkg install git nodejs curl wget nano -y
npm install -g netlify-cli vercel

# 2️⃣ إنشاء مجلد المشروع
mkdir -p ~/pi_hackathon25/public
cd ~/pi_hackathon25

# 3️⃣ إنشاء index.html جاهز
cat > public/index.html <<EOL
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Pi Hackathon 25 - Phase 9</title>
  <style>
    body { font-family: Arial, sans-serif; background-color: #f0f0f0; text-align: center; padding: 50px; }
    h1 { color: #673ab7; }
    p { color: #333; font-size: 18px; }
    a { color: #2196f3; text-decoration: none; font-weight: bold; }
    a:hover { text-decoration: underline; }
  </style>
</head>
<body>
  <h1>مرحبا في مشروع المرحلة 9 - Pi Hackathon 25</h1>
  <p>هذا مجرد نموذج أولي للعرض السريع.</p>
  <p>يمكنك تعديل المحتوى لتوضيح فكرتك.</p>
  <a href="https://pi.network" target="_blank">زيارة Pi Network</a>
</body>
</html>
EOL

# 4️⃣ إنشاء Node.js backend بسيط
npm init -y
npm install express
cat > server.js <<EOL
const express = require('express');
const app = express();
const PORT = process.env.PORT || 3000;
app.use(express.static('public'));
app.get('/api', (req, res) => {
  res.json({ message: 'مرحبا في مشروع المرحلة 9 - Pi Hackathon 25' });
});
app.listen(PORT, () => {
  console.log(\`Server running on http://localhost:\${PORT}\`);
});
EOL

# 5️⃣ GitHub (اختياري)
echo "🔹 هل تريد ربط المشروع بـ GitHub؟ (y/n)"
read github
if [ "$github" = "y" ]; then
  git init
  git add .
  git commit -m "Initial commit Hackathon Phase 9"
  echo "🔹 أدخل رابط Repository على GitHub:"
  read repo
  git remote add origin $repo
  git branch -M main
  git push -u origin main
fi

# 6️⃣ نشر frontend على Netlify
cd public
echo "🚀 نشر frontend على Netlify..."
netlify deploy --prod --dir=.

# 7️⃣ نشر backend كامل على Vercel
cd ..
echo "🚀 نشر backend على Vercel..."
vercel --prod

echo "✅ كلشي جاهز للمرحلة 9! رابط الموقع وbackend متوفرين."


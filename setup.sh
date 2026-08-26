#!/data/data/com.termux/files/usr/bin/bash

clear

echo "╔══════════════════════════════════════════╗"
echo "║          ⚡ DELHOUM.AB SETUP             ║"
echo "║              v1.0                        ║"
echo "╚══════════════════════════════════════════╝"
echo

# التأكد من Git
if ! command -v git >/dev/null 2>&1; then
    echo "📦 Git غير مثبت."
    echo "🔧 جاري تثبيت Git..."
    pkg update -y
    pkg install git -y
fi

echo
echo "✅ Git جاهز."
echo

# بيانات Git
git config --global user.name "delhoum.ab"
git config --global user.email "delhoumabdelwafi@gmail.com"

# الدخول إلى المشروع
cd "$HOME/delhoum-ab" || exit 1

# تهيئة Git
if [ ! -d ".git" ]; then
    echo "📁 إنشاء Git Repository..."
    git init
fi

# الفرع الرئيسي
git branch -M main

# إضافة الملفات
echo "📦 تجهيز ملفات المشروع..."
git add .

# Commit
if git diff --cached --quiet; then
    echo "ℹ️ لا توجد تغييرات جديدة."
else
    git commit -m "Update DELHOUM.AB Tool"
fi

# رابط GitHub
echo
echo "🌐 رابط مستودع GitHub:"
read -r -p "الصق الرابط هنا ➜ " REPO_URL

if [ -z "$REPO_URL" ]; then
    echo "❌ لم يتم إدخال رابط."
    exit 1
fi

# إزالة origin القديم إن وجد
git remote remove origin 2>/dev/null

# إضافة المستودع
git remote add origin "$REPO_URL"

echo
echo "🔗 تم ربط المشروع بـ GitHub."
echo

# رفع المشروع
echo "🚀 جاري رفع DELHOUM.AB إلى GitHub..."
echo

git push -u origin main

STATUS=$?

echo

if [ "$STATUS" -eq 0 ]; then
    echo "╔══════════════════════════════════════════╗"
    echo "║          ✅ تم النشر بنجاح!              ║"
    echo "╚══════════════════════════════════════════╝"
    echo
    echo "🚀 DELHOUM.AB أصبح على GitHub."
else
    echo "╔══════════════════════════════════════════╗"
    echo "║          ❌ فشل تسجيل الدخول             ║"
    echo "╚══════════════════════════════════════════╝"
    echo
    echo "إذا ظهر Invalid username or token:"
    echo "استخدم GitHub Personal Access Token بدل كلمة السر."
fi

echo

#!/data/data/com.termux/files/usr/bin/bash

clear
echo "⚡ DELHOUM.AB INSTALLER"
echo "========================"

echo "📦 تثبيت الأداة..."

mkdir -p "$HOME/bin"

cp DELHOUM-AB.sh "$HOME/bin/delhoum.ab"
chmod +x "$HOME/bin/delhoum.ab"

echo
echo "✅ تم تثبيت DELHOUM.AB"
echo
echo "🚀 التشغيل:"
echo "delhoum.ab"

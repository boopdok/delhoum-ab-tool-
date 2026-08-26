#!/data/data/com.termux/files/usr/bin/bash

RED='\033[1;31m'
CYAN='\033[1;36m'
PURPLE='\033[1;35m'
GREEN='\033[1;32m'
WHITE='\033[1;37m'
YELLOW='\033[1;33m'
RESET='\033[0m'

while true; do
    clear

    echo -e "${RED}"
    echo "╔══════════════════════════════════════════╗"
    echo "║                                          ║"
    echo "║          ⚡ DELHOUM.AB ⚡                ║"
    echo "║                                          ║"
    echo "║          🚀 GAME PERFORMANCE             ║"
    echo "║                TOOL v1.0                 ║"
    echo "║                                          ║"
    echo "╚══════════════════════════════════════════╝"
    echo -e "${RESET}"

    echo -e "${PURPLE}👨‍💻 Developer: ${WHITE}delhoum.ab${RESET}"
    echo
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
    echo
    echo -e "${GREEN}1${RESET} 🎮 فحص جاهزية الجهاز"
    echo -e "${GREEN}2${RESET} 🧠 فحص RAM"
    echo -e "${GREEN}3${RESET} 💾 فحص التخزين"
    echo -e "${GREEN}4${RESET} 📡 فحص Ping"
    echo -e "${GREEN}5${RESET} 📊 فحص كامل"
    echo -e "${GREEN}0${RESET} ❌ خروج"
    echo
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
    echo

    read -r -p "اختار رقم ➜ " choice

    case "$choice" in

        1)
            clear
            echo -e "${YELLOW}🎮 فحص جاهزية الجهاز...${RESET}"
            sleep 1
            echo
            echo "🧠 RAM:"
            free -h
            echo
            echo "💾 التخزين:"
            df -h "$HOME"
            echo
            echo -e "${GREEN}✅ اكتمل الفحص.${RESET}"
            ;;

        2)
            clear
            echo -e "${CYAN}🧠 معلومات RAM${RESET}"
            echo
            free -h
            ;;

        3)
            clear
            echo -e "${CYAN}💾 معلومات التخزين${RESET}"
            echo
            df -h "$HOME"
            ;;

        4)
            clear
            echo -e "${CYAN}📡 اختبار الاتصال...${RESET}"
            echo
            ping -c 4 1.1.1.1
            ;;

        5)
            clear
            echo -e "${YELLOW}📊 DELHOUM.AB FULL SCAN${RESET}"
            echo
            echo "🧠 RAM:"
            free -h

            echo
            echo "💾 Storage:"
            df -h "$HOME"

            echo
            echo "⚙️ CPU Cores:"
            nproc 2>/dev/null || echo "غير متاح"

            echo
            echo "📡 Ping:"
            ping -c 2 1.1.1.1 2>/dev/null || echo "تعذر الاختبار"

            echo
            echo -e "${GREEN}✅ اكتمل الفحص.${RESET}"
            ;;

        0)
            clear
            echo -e "${RED}👋 DELHOUM.AB${RESET}"
            echo "شكراً لاستعمال الأداة."
            exit 0
            ;;

        "")
            echo
            echo -e "${YELLOW}⚠️ لم تختر أي خيار.${RESET}"
            ;;

        *)
            echo
            echo -e "${RED}❌ الخيار غير صحيح.${RESET}"
            ;;

    esac

    echo
    read -r -p "اضغط Enter للعودة للقائمة..."
done

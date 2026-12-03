#!/data/data/com.termux/files/usr/bin/bash
set -Eeuo pipefail
G='\033[1;32m'
R='\033[1;31m'
Y='\033[1;33m'
N='\033[0m'
ok()   { printf "${G}[+] %s${N}\n" "$*"; }
warn() { printf "${Y}[!] %s${N}\n" "$*"; }
die()  { printf "${R}[-] %s${N}\n" "$*" >&2; exit 1; }
[ -n "${PREFIX:-}" ] || die "افتح Termux وشغّل السكربت من داخله"
command -v curl >/dev/null 2>&1 || die "curl غير موجود. نفّذ: pkg install curl"
URL="https://raw.githubusercontent.com/soul85501-maker/github-workflowos-/main/setup_termux_fix_embedded.sh"
TMP="$HOME/.elf_setup_download.sh"
ok "جاري تنزيل مثبت ELF..."
curl -fL --retry 3 --connect-timeout 20 "$URL" -o "$TMP" \
  || die "فشل التحميل. تأكد أن ملف setup_termux_fix_embedded.sh مرفوع في جذر مستودع GitHub وعلى فرع main."
[ -s "$TMP" ] || die "الملف الذي تم تنزيله فارغ"
head -n 1 "$TMP" | grep -qE '^#!/.*(bash|sh)' \
  || die "الملف المحمّل لا يبدو سكربت Shell صالحاً"
chmod 700 "$TMP"
ok "اكتمل التنزيل. تشغيل المثبّت..."
exec bash "$TMP"

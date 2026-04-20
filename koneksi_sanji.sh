#!/bin/bash

# Konfigurasi - Bisa diubah sesuai kebutuhan
HOSTNAME="ssh-ct.adhinath.my.id"
LOCAL_PORT="3307"
REMOTE_DB_PORT="3306"
USER_SERVER="adhinath"

echo "-------------------------------------------------------"
echo "  🚀 CLOUDFLARE ZERO TRUST - DB TUNNEL OVER SSH"
echo "-------------------------------------------------------"

# Cek apakah cloudflared sudah terinstal
if ! command -v cloudflared &> /dev/null
then
    echo "❌ Error: 'cloudflared' tidak ditemukan di sistem ini."
    echo "Saran: Install dulu dengan 'sudo apt install cloudflared'"
    exit
fi

echo "✅ Cloudflared ditemukan."
echo "🔗 Mengarahkan port $LOCAL_PORT ke database server ($REMOTE_DB_PORT)..."
echo "💡 Gunakan 127.0.0.1:$LOCAL_PORT di DBeaver/Database Client."
echo "-------------------------------------------------------"
echo "🔑 Masukkan password SSH jika diminta..."

# Eksekusi tunneling
ssh -o ProxyCommand="cloudflared access ssh --hostname $HOSTNAME" \
    -L $LOCAL_PORT:127.0.0.1:$REMOTE_DB_PORT \
    $USER_SERVER@$HOSTNAME

# Pesan saat koneksi ditutup
echo ""
echo "🛑 Terowongan ditutup."

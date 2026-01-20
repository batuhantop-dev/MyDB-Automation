#!/bin/bash
# .env dosyasini yukle
export $(cat .env | xargs)

echo "--- DB CONFIG MANAGER ---"
read -p "Yeni max_connections degeri girin (orn: 100): " NEW_VAL

# Yapilandirma dosyasini guncelle
# Ubuntu/MariaDB varsayilan yolu:
CONFIG_FILE="/etc/mysql/mariadb.conf.d/50-server.cnf"

if [ -f "$CONFIG_FILE" ]; then
    sudo sed -i "s/.*max_connections.*/max_connections = $NEW_VAL/" "$CONFIG_FILE"
    echo "[OK] max_connections = $NEW_VAL olarak guncellendi."
    echo "Servis yeniden baslatiliyor..."
    sudo systemctl restart mariadb
else
    echo "[HATA] Yapilandirma dosyasi bulunamadi!"
fi

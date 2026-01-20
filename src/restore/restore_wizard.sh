#!/bin/bash

# .env yükle
export $(cat .env | xargs)

echo "--- VERITABANI GERI YUKLEME SIHIRBAZI ---"
echo "Mevcut Yedekler Listeleniyor:"
echo "----------------------------------------"

# Yedekleri listele ve numaralandır
ls -1 $BACKUP_DIR/*.sql.gz | nl

echo "----------------------------------------"
read -p "Yuklemek istediginiz yedegin numarasini girin: " SELECTION

# Seçilen dosyanın yolunu bul
SELECTED_FILE=$(ls -1 $BACKUP_DIR/*.sql.gz | sed -n "${SELECTION}p")

if [ -f "$SELECTED_FILE" ]; then
    echo "Secilen dosya: $SELECTED_FILE"
    echo "Veritabani geri yukleniyor, lutfen bekleyin..."
    
    # Zipli dosyayı aç ve veritabanına bas (Pipeline)
    gunzip < "$SELECTED_FILE" | mysql -u "$DB_USER" -p"$DB_PASS" "$DB_NAME"
    
    if [ $? -eq 0 ]; then
        echo "ISLEM BASARILI! Veriler geri yuklendi."
    else
        echo "HATA: Geri yukleme basarisiz oldu."
    fi
else
    echo "Hata: Gecersiz secim!"
fi

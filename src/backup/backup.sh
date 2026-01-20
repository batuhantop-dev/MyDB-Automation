#!/bin/bash

# .env dosyasındaki değişkenleri sisteme yükle
if [ -f .env ]; then
    export $(cat .env | xargs)
else
    echo "Hata: .env dosyasi bulunamadi!"
    exit 1
fi

# Zaman damgası oluştur (Örn: 20260120_1845)
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
FILENAME="$BACKUP_DIR/$DB_NAME-$TIMESTAMP.sql.gz"

echo "Yedekleme baslatiliyor: $DB_NAME..."

# Yedek al ve sıkıştır (Pipeline kullanımı)
mysqldump -u "$DB_USER" -p"$DB_PASS" "$DB_NAME" | gzip > "$FILENAME"

# İşlem başarılı mı kontrol et
if [ $? -eq 0 ]; then
    echo "BASARILI: Yedek suraya kaydedildi -> $FILENAME"
else
    echo "HATA: Yedekleme sirasinda bir sorun olustu!"
    exit 1
fi

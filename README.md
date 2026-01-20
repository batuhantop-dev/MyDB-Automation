# Açık Kaynak Sistemleri - Veritabanı Otomasyon Projesi

Bu proje, açık kaynak veritabanları için yedekleme, geri yükleme ve yapılandırma süreçlerini otomatize eden Bash tabanlı bir araç setidir.

## Özellikler
- **Otomatik Yedekleme:** Cronjob entegreli, zaman damgalı yedekler.
- **Geri Yükleme Sihirbazı:** Kullanıcı dostu, listeden seçimli restore işlemi.
- **Yapılandırma Yönetimi:** Veritabanı parametrelerini (max_connections) güncelleyen script.
- **Güvenlik:** Hassas veriler için .env kullanımı.

## Kullanım
1. Yedekleme: `./src/backup/backup.sh`
2. Geri Yükleme: `./src/restore/restore_wizard.sh`
3. Test Et: `./src/test.sh`

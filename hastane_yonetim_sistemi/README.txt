================================================================
  HASTANE YÖNETİM SİSTEMİ — PROJE DOSYALARI
  BLM2058 Veritabanı Yönetimi
  Ankara Üniversitesi Bilgisayar Mühendisliği Bölümü

  Hüseyin Can Özdüzen  — 25290935
  Mustafa Bademci      — 25291009
================================================================


DOSYA İÇERİĞİ
--------------
  hastane_yonetim_sistemi.sql   → Veritabanı oluşturma, örnek veriler ve sorgular
  index.html                    → Web arayüzü (HTML + CSS + JavaScript)
  api.php                       → Sunucu taraflı API (PHP)
  db.php                        → Veritabanı bağlantı ayarları
  hastane_proje_raporu.docx     → Proje raporu


ÇALIŞTIRMA TALİMATLARI
-----------------------

1. MySQL Workbench'i açınız ve "hastane_yonetim_sistemi.sql"
   dosyasını çalıştırınız. Bu işlem "hastane_db" adlı veritabanını,
   tüm tabloları ve örnek verileri otomatik olarak oluşturacaktır.

2. Proje klasörünü (index.html, api.php, db.php) bir HTTP sunucusunun
   web dizinine kopyalayınız.
   Örnek: C:\xampp\htdocs\hastane\

3. db.php dosyasını bir metin editörü ile açarak aşağıdaki satırı
   kendi MySQL bağlantı bilgilerinize göre güncelleyiniz:

       $password = 'buraya_mysql_sifrenizi_yaziniz';

   Kullanıcı adı ve port numarası varsayılan değerlerde bırakılmıştır
   (root, 3306). Farklı bir yapılandırma kullanılıyorsa ilgili
   satırlar da güncellenmelidir.

4. Apache sunucusunu başlatıp tarayıcıda şu adresi açınız:

       http://localhost/hastane/


NOT
---
  db.php dosyasındaki bağlantı bilgileri geliştirme ortamımıza
  özeldir. Projenin farklı bir bilgisayarda çalıştırılabilmesi için
  yukarıdaki 3. adımın uygulanması gerekmektedir. Herhangi bir
  konuda yardıma ihtiyaç duyulması halinde sunumda açıklamaya
  hazırız.

================================================================

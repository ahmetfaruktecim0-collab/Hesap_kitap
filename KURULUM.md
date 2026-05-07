# Hesap Kitap - Akıllı Finansal Mimari
## Kurulum ve Çalıştırma Kılavuzu (Ahmet Faruk Tecim)

Bu proje, Kocaeli Üniversitesi İktisat Bölümü "İktisatta Bilgisayar Uygulamaları" dersi için geliştirilmiştir.

### 1. Yerel Sunucunun Çalıştırılması
Uygulamanın AI (Yapay Zeka) modüllerinin ve veri yönetim sisteminin sağlıklı çalışması için bir yerel sunucu (Local Server) üzerinden açılması önerilir.

**Yöntem A (Python ile - Önerilen):**
Proje klasöründe terminal açın ve şu komutu yazın:
```bash
python -m http.server 8000
```
Ardından tarayıcıdan `http://localhost:8000` adresine gidin.

**Yöntem B (Node.js ile):**
```bash
npx serve .
```

### 2. Veritabanı (Database) Yapısı
Uygulama, verileri kalıcı olarak saklamak için tarayıcı tabanlı bir **Yerel JSON Veritabanı** mimarisi kullanır. Veriler `hesap_kitap_db_ahmet_faruk` anahtarı altında sistemde depolanır. Sayfa yenilense veya tarayıcı kapatılsa bile verileriniz kaybolmaz.

### 3. Kullanıcı Girişi
Sistem güvenliği için kullanıcı girişi zorunludur. Demo bilgilerle veya istediğiniz herhangi bir e-posta ile sisteme giriş yapabilirsiniz.

### 4. AI Fiş/Fatura Analizi
"İşlemler" menüsünden "AI Fiş / Fatura Analizi" butonuna tıklayarak bir dosya yüklediğinizde, sistem arka planda Google Gemini 1.5 Pro yapay zekasını kullanarak faturanın tarihini, tutarını ve kategorisini (Yakıt, Yemek, Giyim vb.) otomatik belirler.

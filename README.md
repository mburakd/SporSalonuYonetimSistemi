# Spor Salonu Yönetim Sistemi

Bu proje, bir spor salonunun günlük operasyonlarını dijital ortamda yönetmesini sağlayan kapsamlı bir otomasyon sistemidir.

## 🚀 Proje Ne Yapar?
Sistem üzerinden yeni üye kayıtları alınır, abonelik süreleri (1 aylık, 3 aylık, yıllık vb.) takip edilir, üyelerin fiziksel gelişimleri (mevcut kilo, hedef kilo takibi) kayıt altına alınır ve üyelere atanan antrenman programları sistemde tutulur. Ayrıca salonda satılan ek gıdaların (glutamin, tribulus, protein tozu vb.) stok ve satış takibi de bu sistem üzerinden yapılır.

## 💡 Hangi Problemi Çözer?
- **Abonelik Kaçakları:** Süresi biten üyelerin takibinin manuel yapılmasından kaynaklanan gelir kayıplarını otomatik uyarı sistemiyle çözer.
- **Gelişim Takibi Zorluğu:** Üyelerin ölçüm verilerinin (kilo değişimi vb.) kaybolmasını engeller, dijital ortamda tutar.
- **Stok ve Kasa Karmaşası:** Salondaki su ve supplement satışlarının elden yapılıp kasaya işlenmemesi sorununu, entegre satış modülüyle ortadan kaldırır.

## ⚙️ Gereksinimler
- **Roller:** Personel (Admin) ve Antrenör için ayrı giriş ekranları.
- **Teknolojiler:** C# ASP.NET Core MVC mimarisi, MS SQL Server ilişkisel veri tabanı.
- **Modüller:** Üye CRUD işlemleri, Antrenman programı atama, Hızlı ürün satışı.

---

## 📸 Ekran Görüntüleri

### 1. Ana Gösterge Paneli (Dashboard)
Sol menüde gezinme butonları yer alır. Ortada süresi biten üyeler, bugünkü satış cirosu ve aktif üye sayısı gibi özet bilgiler bulunur.
![Dashboard](screenshots/dashboard.png)

### 2. Üye Kayıt ve Profil Ekranı
Üyenin kişisel bilgilerinin girildiği ve gelişiminin (mevcut/hedef kilo) takip edildiği ekran.
![Üye Profil Ekranı](screenshots/member_profile.png)

### 3. Hızlı Satış Ekranı
Dokunmatik ekrana uygun, ürünlerin resimli butonlar halinde dizildiği hızlı ödeme ve sepet ekranı.
![Hızlı Satış Ekranı](screenshots/quick_sales.png)

---

## 💻 Kurulum ve Kullanım

1. Bu projeyi bilgisayarınıza indirin (`git clone`).
2. `Database.sql` dosyasını MS SQL Server üzerinde çalıştırarak veri tabanını oluşturun.
3. `SporSalonuYonetimSistemi.sln` dosyasını **Visual Studio** ile açın.
4. `appsettings.json` içerisinden veri tabanı bağlantı cümlenizi (Connection String) güncelleyin.
5. Projeyi çalıştırın (F5) ve varsayılan `admin` kullanıcısı ile giriş yapın.

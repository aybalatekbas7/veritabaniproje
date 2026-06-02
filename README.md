# 🎓 Akıllı Sınav ve Salon Atama Sistemi Veritabanı Mimarisi

Bu proje, Kastamonu Üniversitesi Veritabanı Yönetim Sistemleri dersi kapsamında geliştirilmiş, Microsoft SQL Server (MSSQL) tabanlı bir ilişkisel veritabanı (RDBMS) tasarımıdır. 

Sistem; dersler, sınavlar, salonlar ve gözetmenler arasındaki karmaşık ilişkileri 3. Normal Form (3NF) standartlarına uygun olarak yönetmeyi ve operasyonel hataları (çakışmaları) veritabanı seviyesinde önlemeyi amaçlamaktadır.

## 🚀 Proje Özellikleri ve İş Kuralları

- **Tam İlişkisel Mimari (3NF):** Veri tekrarını önleyen, birbirine `FOREIGN KEY` ile sıkı sıkıya bağlı 5 ana tablo.
- **Akıllı Çakışma Kontrolü (Trigger):** Bir gözetmenin aynı tarih ve saat aralığında birden fazla sınava atanmasını engelleyen, T-SQL ile yazılmış özel `INSTEAD OF INSERT` tetikleyicisi.
- **Kapasite ve Veri Bütünlüğü:** Salon kapasitelerinin sıfır veya negatif olmasını engelleyen `CHECK` kısıtlamaları.

## 🗂️ Veritabanı Şeması (ER Diyagramı)

Aşağıdaki şema, sistemin Entity-Relationship (Varlık-İlişki) modelini göstermektedir. Merkezde yer alan `SinavSalonAtama` tablosu, sistemin operasyonel kalbidir.

![Veritabanı ER Diyagramı](veritabanı.drawio.png)
*(Not: Bu görseli projeye dahil etmek için repo dosyalarınızın arasına `veritabanı.drawio.png` adlı görseli eklemeyi unutmayın.)*

## 🛠️ Kullanılan Teknolojiler

- **Veritabanı Motoru:** Microsoft SQL Server (MSSQL)
- **Sorgu Dili:** T-SQL (Veri Tanımlama, Veri İşleme ve Trigger yazımı)
- **Modelleme Aracı:** Draw.io

## 📋 Tablo Yapıları

1. **Dersler:** Ders adı ve kredi bilgilerini tutar.
2. **Gozetmenler:** Sınavlarda görev alacak akademik personelin ad, soyad ve unvan bilgilerini içerir.
3. **Salonlar:** Sınavın yapılacağı mekanları ve kapasite kısıtlamalarını yönetir.
4. **Sinavlar:** Hangi dersin sınavının, hangi tarihte ve saat aralığında yapılacağını tanımlar.
5. **SinavSalonAtama:** Önceden planlanmış bir sınavın, hangi salonda ve hangi gözetmenle yapılacağını eşleştiren merkezi operasyon tablosudur.

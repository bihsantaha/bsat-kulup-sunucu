# Bilişim Kulübü Web Sunucusu

- **Ad Soyad:** İhsan Taha Bulut
- **Port:** 8041

## Yapılan Adımlar

1. **Adım 1 (Makineyi tanıma):** Sunucuyu kurmadan önce Ubuntu sanal makinemin bellek, kök disk kullanımı, işlemci çekirdeği sayısı ve ağ arayüzü bilgilerini öğrenip kaydettim.
2. **Adım 2 (Kulüp klasörü):** Web dosyalarının duracağı `/srv/kulup` klasörünü açtım. `kulup` adında bir grup oluşturup kendi kullanıcımı gruba ekledim, klasör izinlerini de sahip ve grup yazabilecek, diğerleri sadece okuyabilecek şekilde `775` yaptım.
3. **Adım 3 (Web sunucusu):** Nginx kurup varsayılan ayar dosyasındaki portu `8041`, kök dizini ise `/srv/kulup` olarak güncelledim. Ayarları `nginx -t` ile test ettikten sonra servisi yeniden başlattım ve açılışta otomatik başlamasını sağladım.
4. **Adım 4 (Duyuru betiği ve cron):** `duyurular.txt` dosyasındaki satırları okuyup `/srv/kulup/index.html` sayfasını oluşturan `duyuru.sh` betiğindeki satır sayısı ve tarih kısımlarını tamamladım. Betiğe çalıştırma izni verip her 5 dakikada bir çalışması için crontab’a tam yoluyla ekledim ve yeni duyuru ekleyerek otomatik güncellendiğini gördüm.
5. **Adım 5 (Ağdan kontrol):** `ss` ile sunucunun `8041` portunu dinlediğini, `curl -I` ile de `200 OK` yanıtı döndüğünü doğruladım ve tarayıcıdan kulüp sayfasını açtım.
6. **Adım 6 (Günlükler):** Nginx servisinin systemd günlüklerinin ve `/var/log/nginx/access.log` erişim günlüğünün son 5 satırını alıp gelen istek kayıtlarını inceledim.
7. **Adım 7 (Yedekleme):** Ev dizinimde `yedek` klasörü oluşturup `/srv/kulup` içeriğini bugünün tarihiyle `.tar.gz` arşivi olarak yedekledim ve arşivi açmadan içini listeledim.

## Yapay Zekâ Kullanımı

Bazı komutların parametrelerini (`ip -br a`, `tar` bayrakları, `sed` ile ayar değiştirme ve `duyuru.sh` içinde `wc -l` kullanırken dosya adının çıkmaması için `cat` ile borulama) teyit etmek ve Mac’te tarayıcı yerel ağ izni sorununu çözmek için yapay zekâdan faydalandım. Tüm adımları kendi Ubuntu ortamımda sırayla çalıştırıp çıktıları kontrol ettim.

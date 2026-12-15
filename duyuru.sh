#!/bin/bash
# duyuru.sh — duyurular.txt dosyasından kulübün sayfasını üretir

KAYNAK="$HOME/kulup-sunucu/duyurular.txt"
SAYFA="/srv/kulup/index.html"

# Dosya adının da yanına yazılmaması için cat ile okuyup boruyla wc -l kullandım
SAYI=$(cat "$KAYNAK" | wc -l)
# Sayfanın ne zaman güncellendiğini göstermek için tarih ve saati bu formatta aldım
ZAMAN=$(date "+%d.%m.%Y %H:%M")

echo "<html><head><meta charset='utf-8'><title>Bilişim Kulübü</title></head><body>" > "$SAYFA"
echo "<h1>Bilişim Kulübü Duyuruları</h1>" >> "$SAYFA"
echo "<p>Son güncelleme: $ZAMAN · $SAYI duyuru</p><ul>" >> "$SAYFA"
# Her satırı sırayla okuyup liste elemanı olarak html dosyasına ekliyorum
while read -r SATIR; do
    echo "<li>$SATIR</li>" >> "$SAYFA"
done < "$KAYNAK"
echo "</ul></body></html>" >> "$SAYFA"

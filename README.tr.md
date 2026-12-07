# aendir-sit

Haritadaki bank ve sandalyelere ox_target ile oturma. Üç kişilik bankta üç kişi, iki kişilikte iki kişi, her sandalyede bir kişi oturur.

[English](README.md)

## Özellikler

- ox_target ile bir banka ya da sandalyeye bak, "Otur" seç
- Bankın kaç kişilik olduğu modelin boyutundan hesaplanır, tek tek yazman gerekmez
- Sana en yakın boş yere oturursun. Yerler sunucudan takip edilir, iki kişi aynı yere oturamaz
- Kalkmak için X
- Model bazında kişi sayısı, yükseklik, derinlik ve yön ayarı `config.lua` içinde
- Diller: English, Türkçe, Deutsch, Italiano, Русский, العربية, हिन्दी

## Kurulum

```
ensure aendir-sit
```

Yeni modelleri `Config.Benches` ya da `Config.Chairs` listesine ekle. Bir modelde karakter fazla yüksek, alçak ya da ters oturuyorsa `Config.Overrides` içine ekle.

## Lisans

MIT

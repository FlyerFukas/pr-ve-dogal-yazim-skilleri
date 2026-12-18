# PR ve doğal yazım skill'leri

Claude Code için Türkçe yazım skill'leri: bir duyuruyu **haber değeri en yüksek bilgiyle açan**, yazarın **kendi sesini koruyan** ve sonucu **YZ izi açısından ölçen** bir akış.

İlk kez bir LinkedIn gönderisinde kullanıldı: MSGSÜ öğrencilerinin 16. Uluslararası İllüstrasyon Araştırmaları Sempozyumu'na (Plymouth, 2026) katılımı. Örnek klasöründe dört sürüm adım adım duruyor.

## İçindekiler

| Klasör | Ne yapar | Durum |
|---|---|---|
| [`pr-yazim/`](pr-yazim/SKILL.md) | Ters piramit: en önemli haber ilk satırda, kim-ne-nerede-ne zaman ilk blokta. Haber değeri ölçütleri, başlık, alıntı, görsel sırası, LinkedIn 2026 dağıtım sinyalleri, PESO yayılım planı, basın bülteni şablonu. | Bu depoda |
| [`dogal-yazim/`](dogal-yazim/SKILL.md) | Robotik dili (kesik cümle, etiketli liste, şeyi özne yapma, duyuru cümlesi) yazarın kendi sesine çevirir. Önce yazarın cümle uzunluğunu ve kelimelerini çıkarır. | Bu depoda |
| [`yz-iz-denetimi/`](https://github.com/FlyerFukas/yz-iz-denetimi) | YZ izlerini ölçer: kalıp, ritim, üslup benzerliği, önceki metinlerle kıyas; .docx rapor. | Alt modül |
| [`commerce-digital-skills/`](https://github.com/FlyerFukas/commerce-digital-skills) | Ürün ve ikna psikolojisi (Cialdini, Kahneman, Eyal, Ariely, Sutherland). Buradan etik çerçeve: gerçek olguyu görünür kıl, olmayanı var gösterme. | Alt modül |
| `marketing:content-creation` | LinkedIn gönderi yapısı, ilk satırın önemi. Anthropic'in marketing eklentisinde; bu depoya kopyalanmadı. | Dış eklenti |

## Akış

```
olgular  ->  pr-yazim      (ne önce söylenir: haber değeri, ters piramit)
         ->  dogal-yazim   (nasıl söylenir: yazarın sesi, akan cümle)
         ->  yz-iz-denetimi (ölç: iz düzeyi DÜŞÜK, üslup benzerliği >= 0,90)
         ->  önceki sürümle içerik karşılaştırması, kırpma en alttan
```

## Kurulum

```powershell
git clone --recurse-submodules https://github.com/FlyerFukas/pr-ve-dogal-yazim-skilleri.git
cd pr-ve-dogal-yazim-skilleri
powershell -ExecutionPolicy Bypass -File kur.ps1
```

`kur.ps1` skill klasörlerini `%USERPROFILE%\.claude\skills\` altına kopyalar. Claude Code yeni oturumda skill'leri adlarıyla görür (`pr-yazim`, `dogal-yazim`, `yz-iz-denetimi`, `commerce-digital`...).

## Örnek: dört sürüm

`ornek/linkedin-msgsu-fanzin/`

| Dosya | Ne öğretir |
|---|---|
| `1_yazarin_surumu_2958.txt` | Yazarın kendi metni: içerik tam, ama haber 3. paragrafta, bazı yerler uzun. |
| `2_kirpilmis_robotik_2207.txt` | Yalnız kırpma ve netleştirme: kısaldı ama robotikleşti (kesik açılış, "Süreç üç adımda ilerledi:", etiketli numaralı liste). Bu, `dogal-yazim`'in neden yazıldığını gösterir. |
| `3_dogal_yazim_2363.txt` | `dogal-yazim` ile: yazarın sesi geri geldi, liste anlatıya döndü. Üslup benzerliği 0,90. |
| `4_pr_yazim_son_2445.txt` | `pr-yazim` ile: sempozyum haberi ilk satırda, 64 kelimelik giriş bloğu, sonra ders ve süreç, en sonda yazarın kendisi. Son hâl. |

## Kaynaklar

Her skill'in yanında `KAYNAKLAR.txt` var. Başlıcaları: Purdue OWL (ters piramit), PRSA (basın bülteni girişi), Galtung ve Ruge (haber değerleri), Paul Graham ("Write Like You Talk", "Write Simply"), Digital.gov plain language rehberi, Wikipedia "Signs of AI writing", LinkedIn 2026 algoritma rehberleri (Cleverly, HyperClapper), PESO modeli (Gini Dietrich).

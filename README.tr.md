# PR ve doğal yazım skill'leri

<p align="center">
  <img src=".github/kapak.gif" alt="Aynı LinkedIn gönderisinin öncesi ve sonrası: haber ilk satıra çıkıyor" width="100%">
</p>

**Duyuruyu en önemli haberle açan, bunu yaparken yazarın kendi sesini koruyan iki Claude Code skill'i. Türkçe metinler için yazıldı.** · [English](README.md)

Bir LinkedIn gönderimi kısaltırken metin robot gibi okunmaya başladı, asıl haber de üçüncü paragrafta kalmıştı. Bu iki skill o gönderiden çıktı. Dört sürümün hepsi [ornek/](ornek/linkedin-msgsu-fanzin/) klasöründe duruyor, farkı kendin okuyabilirsin.

| Sürüm | Ne oldu? |
|---|---|
| [1. Benim metnim](ornek/linkedin-msgsu-fanzin/1_yazarin_surumu_2958.txt) | İçerik tam, haber üçüncü paragrafta |
| [2. Yalnız kısaltılmış](ornek/linkedin-msgsu-fanzin/2_kirpilmis_robotik_2207.txt) | Kısaldı ama robotik bir dile döndü |
| [3. dogal-yazim ile](ornek/linkedin-msgsu-fanzin/3_dogal_yazim_2363.txt) | Ses geri geldi, liste anlatıya dönüştü |
| [4. pr-yazim ile](ornek/linkedin-msgsu-fanzin/4_pr_yazim_son_2445.txt) | Haber ilk satıra çıktı |

Örnekteki kişi adlarını yer tutucuyla değiştirdim.

## Kurulum

```powershell
git clone --recurse-submodules https://github.com/FlyerFukas/pr-and-natural-writing-skills.git
cd pr-and-natural-writing-skills
powershell -ExecutionPolicy Bypass -File kur.ps1
```

`kur.ps1` klasörleri `%USERPROFILE%\.claude\skills\` altına kopyalar, aynı adlı skill varsa dosyalarının üzerine yazar. Mac ya da Linux'ta klasörleri `~/.claude/skills/` altına elle kopyala. Sonra yeni bir oturumda "bu duyuruyu pr-yazim ile düzenle" demen yeterli.

## İçinde ne var?

- [`pr-yazim`](pr-yazim/SKILL.md): hangi bilginin haber olduğunu seçer ve ilk satıra taşır. LinkedIn gönderisi, basın bülteni ve kısa duyuru şablonları var.
- [`dogal-yazim`](dogal-yazim/SKILL.md): önce senin cümle uzunluğunu ve kelimelerini çıkarır, metni ona göre düzeltir.
- [`yz-iz-denetimi`](https://github.com/FlyerFukas/ai-writing-check): sonucu ölçer. Ayrı depoda, alt modül olarak gelir.
- [`commerce-digital-skills`](https://github.com/FlyerFukas/commerce-digital-skills): ikna psikolojisi ve etik sınırları. Bu da alt modül.

## Dayandığı kaynaklar

Her skill'in yanında `KAYNAKLAR.txt` var. Başlıcaları Purdue OWL (ters piramit), Galtung ve Ruge (haber değeri), Paul Graham'ın yazı üstüne denemeleri ve Wikipedia'nın "Signs of AI writing" sayfası. LinkedIn algoritmasıyla ilgili notlar sektör rehberlerinden geliyor, LinkedIn'in resmi belgesi değil.

## Lisans

Kişisel kullanım, araştırma ve eğitim ücretsiz ([PolyForm Noncommercial 1.0.0](LICENSE)). Şirket ya da ajans işinde kullanmak için [COMMERCIAL.md](COMMERCIAL.md).

# Status Platform Blogger (Last Verified: 2026-12-11)

> **Catatan Penting:** Blog resmi Blogger (`blogger.googleblog.com`) terakhir diperbarui 20 Mei 2020. Informasi di bawah ini bersumber dari **Blogger Help Center** dan **Blogger Announcements**, bukan update 2025–2026 dari blog resmi.

## 1. Image Storage (`blogger.googleusercontent.com`)

- **URL gambar Blogger:** `blogger.googleusercontent.com` (semoga tidak kedaluwarsa).
- **Aturan baru** (`/answer/13656070`): gambar baru/dipindahkan disajikan dari domain ini; **URL tidak kedaluwarsa**.
- **Dashboard pengelolaan:** `Settings > Manage blog > Manage unsupported image URLs` — ada untuk menangani gambar lama/Photos1/third-party.
- **Gambar lama:** Foto yang diunggah sebelum perpindahan atau dari sumber third-party **tidak selalu otomatis dipindahkan** ke domain baru. Periksa manually di dashboard jika gambar tidak muncul.
- **Aktivitas 2024–2026:** Tidak ada laporan resmi tentang sunset/perubahan lebih lanjut di domain gambar; status saat ini stabil.

## 2. GData API v2.0

- **Tanggal sunset:** 30 September 2024.
- **Aksi migrasi:** Berganti ke **Blogger API v3.0** untuk aplikasi/skrip yang masih menggunakan GData v2.0.
- **Bagi tema XML:** Tidak relevan sehari-hari; tapi catat jika skrip pembuatan/automasi still pakai GData lama.

## 3. FollowByEmail Widget

- **Dihapus:** Juli 2021.
- **Dampak:** Widget `FollowByEmail` sudah tidak tersedia di Blogger. Jika tema/macamu masih merujuk, hapus/komentari.

## 4. Layouts Version & Widget Version

- **`b:layoutsVersion='3'`**: atribut root modern pada template Contempo (2018+) dan starter minimal. Menyatakan penggunaan fitur widget generasi 2 (`version='2'`) dan `b:responsive='true'`.
- **`b:defaultwidgetversion='2'`**: direkomendasikan untuk widget (`version='2'`). Widget versi 1 masih berfungsi tapi tidak akan memperoleh fitur baru.
- **`b:responsive='true'`**: menandakan layar responsif; disarankan ditempatkan di `<html>` root.

## 5. Theme Designer (`$(...)` vs legacy `$var`)

- **Sintaks modern:** `$(nama.variabel)` di dalam `<b:skin>` — ini baru pengganti warisan `$var` yang lama.
- **Dokumentasi lama:** masih merujuk `$bgcolor` tapi **sintaks baku sekarang** adalah `$(body.background)`.
- **Fallback:** untuk CSS custom property, duplikakn `:root { --bg: $(body.background); }`.

## 6. Widget `b:defaultmarkup` / `b:defaultmarkups`

- **`b:defaultmarkups`** (collection) & **`b:defaultmarkup`** (single): menyediakan markup default untuk tipe widget tertentu (seperti `Blog`, `Header`). Berguna bila ingin *patch* atau *override* selectively tanpa menuliskan seluruh includable dari nol.
- **Pola:** `<b:defaultmarkup type='Blog'> ... </b:defaultmarkup>` ditempatkan di dalam widget. Bagian yang tidak ditulis tetap pakai default Blogger.
- **Catatan:** Dokumentasi resmi menyebut ini untuk *advanced* override; kebanyakan tema cukup pakai `version='2'` dan override includable `main`.

## 7. `data:post.featuredImage` sebagai Objek

- **Bukan string plain:** `data:post.featuredImage` adalah **objek** dengan properti:
  - `.isYoutube` — betul jika gambar unggulan adalah video YouTube.
  - `.youtubeMaxResDefaultUrl` — URL maksimal resolusi YouTube.
  - `.url` — URL gambar (bila bukan YouTube).
  - `.width`, `.height` — dimensi (bila ada).
- **Gunakan includable `responsiveImage`:**
  ```xml
  <b:include data='{ image: data:post.featuredImage, imageSizes: [32, 64, 128, 256], imageRatio: "1:1" }' name='responsiveImage'/>
  ```
- **Untuk YouTube:** `resizeImage(data:post.featuredImage.youtubeMaxResDefaultUrl, 945, "945:600")` jika `.isYoutube` true.
- **Fallback:** Selalu sediakan `b:if cond='data:post.featuredImage'` dan `b:else`.

## 8. `b:switch` / `b:case` / `b:default` / `b:eval` / `b:with`

- **`b:switch`/`b:case`/`b:default`**: kondisional multi-way di dalam XML Layout. Tergantung kondisi `cond`.
- **`b:eval`**: mengevaluasi ekspresi bawaan; gunakan dengan hati-hati (bisa menimpa variabel).
- **`b:with`**: alias data — `<b:with value='data:post.labels' var='labels'> ... </b:with>`.

## 9. SEO & Performa 2026 — Catatan Akurat

- **Core Web Vitals:** INP (Interaction to Next Paint) adalah metrik terbaru setelah FID. Minim JS berat; vanilla JS untuk TOC/share/dark mode.
- **`fetchpriority`:** gunakan `fetchpriority="high"` pada gambar hero/LCP, `low` pada gambar non-kritis.
- **`aspect-ratio`:** beri `aspect-ratio: "16/9"` di CSS atau `width/height` atribut gambar untuk mencegah CLS.
- **`content-visibility`:** gunakan `content-visibility: auto` pada blok konten panjang (hati-hati: bisa mempengaruhi render).
- **GDPR / Google Fonts:** jika menggunakan Google Fonts, beri `crossorigin='anonymous'` di `<link>` dan periksa konsentris data ke Google. Atau gunakan font sistem sebagai fallback.
- **WCAG 2.2:** kontras warna minimum 4.5:1 (AA), fokus keyboard `:focus-visible`, skip link, `alt` teks bermakna.
- **Schema.org limitations:** `BlogPosting` rich result butbut membutuhkan `featuredImage` URL valid dan `dateModified`. `FAQPage` hanya emit kalau Q&A benar-benar ditemukan di HTML (bukan hanya disematkan).
- **Lazy-load:** gambar non-kritis `loading="lazy"`; **hati-hati** lazy-load gambar hero above-the-fold/LCP (bisa merusak LCP score).

## 10. "Last Verified" Discipline

Setiap perubahan fitur di atas diedarkan dengan catatan:
- Sumber: **Blogger Help Center** (`/answer/...`) atau **Announcements** resmi.
- Tidak mengklaim fitur "baru" dari blog resmi Blogger sejak 2020.
- Jika tidak ada sumber resmi terverifikasi, tandai sebagai **"tidak diverifikasi"** dan jangan sertakannya sebagai praktik baku.

---
*Status ini akan diperbarui saat informasi resmi Blogger terbit lebih lanjut. "Last verified" di atas mencerminkan kondisi 2026-12-11.*
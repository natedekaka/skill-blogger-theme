# SEO & Performa untuk Tema Blogger (2026)

## 1. Meta tag dasar (di `<head>`)

Letakkan sebelum `</head>`. Gunakan kondisional agar tiap halaman punya
judul/deskripsi yang sesuai.

```xml
<meta content='width=device-width, initial-scale=1' name='viewport'/>
<meta expr:content='data:blog.languageDirection' name='direction'/>
<meta expr:content='data:blog.locale' name='locale'/>

<b:include data='blog' name='all-head-content'/>
<title><data:view.title.escaped/></title>

<b:if cond='data:view.description'>
  <meta expr:content='data:view.description.escaped' name='description'/>
<b:elseif cond='data:blog.metaDescription'/>
  <meta expr:content='data:blog.metaDescription.escaped' name='description'/>
</b:if>

<!-- Canonical -->
<link expr:href='data:view.url.canonical' rel='canonical'/>

<!-- Robots: cegah indeks halaman pencarian/arsip duplikat bila perlu -->
<b:if cond='data:view.isSearch or data:view.isArchive'>
  <meta content='noindex,follow' name='robots'/>
</b:if>
```

Catatan: `all-head-content` sudah menyisipkan beberapa meta/og/canonical bawaan
Blogger. Jika Anda menulis meta sendiri, hindari duplikasi berlebihan; uji hasil
akhir.

### `fetchpriority` untuk gambar hero/LCP

Gunakan `fetchpriority="high"` pada elemen gambar utama (hero/LCP) dan
`fetchpriority="low"` pada gambar non-kritis di bawah fold:

```xml
<img expr:src='resizeImage(data:post.featuredImage, 800, "16:9")'
     expr:alt='data:post.title'
     loading='lazy'
     fetchpriority='high'/>
```

## 2. Open Graph & Twitter Card

```xml
<meta expr:content='data:view.title.escaped' property='og:title'/>
<meta expr:content='data:view.description.escaped' property='og:description'/>
<meta expr:content='data:view.url.canonical' property='og:url'/>
<b:if cond='data:view.featuredImage'>
  <b:if cond='data:post.featuredImage.isYoutube'>
    <meta expr:content='data:post.featuredImage.youtubeMaxResDefaultUrl' property='og:image'/>
  <b:else/>
    <meta expr:content='data:post.featuredImage.url' property='og:image'/>
  </b:if>
</b:if>
<meta content='article' property='og:type'/>
<meta expr:content='data:blog.title' property='og:site_name'/

<meta content='summary_large_image' name='twitter:card'/>
<meta expr:content='data:view.title.escaped' name='twitter:title'/>
<meta expr:content='data:view.description.escaped' name='twitter:description'/>
<b:if cond='data:view.featuredImage'>
  <b:if cond='data:post.featuredImage.isYoutube'>
    <meta expr:content='data:post.featuredImage.youtubeMaxResDefaultUrl' name='twitter:image'/>
  <b:else/>
    <meta expr:content='data:post.featuredImage.url' name='twitter:image'/>
  </b:if>
</b:if>

Untuk halaman non-post, `og:type` bisa `website`. Sesuaikan kondisional bila
perlu.

## 3. Schema.org (JSON-LD) &raquo; updated 2026

Taruh di `<head>` atau sebelum `</body>`. Gunakan data yang ada; jangan mengarang
nilai.

### Contoh BlogPosting pada halaman post

```xml
<b:if cond='data:view.isPost'>
  <script type='application/ld+json'>
  {
    "@context": "https://schema.org",
    "@type": "BlogPosting",
    "headline": "<data:post.title.jsEscaped/>",
    "mainEntityOfPage": {"@type": "WebPage", "@id": "<data:post.url.canonical.jsEscaped/>"},
    <b:if cond='data:post.featuredImage'>
    "image": "<data:post.featuredImage.url.jsEscaped/>",
    </b:if>
    "datePublished": "<data:post.date.iso8601/>",
    "dateModified": "<data:post.lastUpdated.iso8601/>",
    "author": {"@type": "Person", "name": "<data:post.author.name.jsEscaped/>"},
    "publisher": {
      "@type": "Organization",
      "name": "<data:blog.title.jsEscaped/>"
    },
    "description": "<data:view.description.jsEscaped/>"
  }
  </script>
</b:if>
```

**Penting:** `image` di Schema.org harus berupa URL absolut. Gunakan `.url` dari
`data:post.featuredImage` (bukan string langsung), dan pastikan diapit dengan
`.jsEscaped` karena XML.

### BreadcrumbList (contoh sederhana untuk post)

```xml
<b:if cond='data:view.isPost'>
  <script type='application/ld+json'>
  {
    "@context": "https://schema.org",
    "@type": "BreadcrumbList",
    "itemListElement": [
      {"@type":"ListItem","position":1,"name":"Beranda","item":"<data:blog.homepageUrl.jsEscaped/>"},
      {"@type":"ListItem","position":2,"name":"<data:post.title.jsEscaped/>","item":"<data:post.url.canonical.jsEscaped/>"}
    ]
  }
  </script>
</b:if>
```

Catatan: JSON-LD di dalam XML harus tetap well-formed. Hindari karakter `&` mentah;
gunakan `.jsEscaped` untuk string. Uji dengan Rich Results Test setelah dipasin.

### Catatan Schema.org 2026 limitations

- `BlogPosting`: butuh `featuredImage` URL valid dan `dateModified`. Schema
  kosong (tanpa propertinya wajib) tidak akan memicu rich result.
- `FAQPage`: hanya emit kalau Q&A benar-benar ditemukan di HTML (bukan hanya
  disematkan ke dalam `.post-body` sebagai `.accordion` tanpa detail/tanya jawab
  yang terstruktur). Hindari schema FAQPage jika konten accordion hanya dipakai
  untuk gaya, bukan Q&A sebenarnya.
- `Product`, `Recipe`, `HowTo`: Blogger bukan platform e-commerce/resep, jangan
  memasang schema jenis ini kecuali benar-benar ada kontennya.

## 4. Struktur heading

- Satu `<h1>` per halaman: judul blog di beranda (atau judul post di halaman post).
- Di listing, judul post gunakan `<h2>` (link ke post). Di halaman post, judul
  post `<h1>`.
- Jangan melompat level heading untuk alasan gaya; atur gaya lewat CSS.
- Widget judul sidebar gunakan `<h2>`/`<h3>` yang konsisten.

## 5. Gambar & media

- Selalu beri `alt`: `expr:alt='data:post.title'` atau deskriptif.
- **`aspect-ratio`:** beri `aspect-ratio: "16/9"` di CSS atau `width='800' height='450'` atribut gambar untuk mengurangi CLS (Cumulative Layout Shift).
- **`fetchpriority`:** gunakan `fetchpriority="high"` pada gambar hero/LCP, `low` pada gambar non-kritis.
- **Lazy-load:** gambar non-kritis `loading='lazy'`; **hati-hati** lazy-load gambar hero above-the-fold/LCP (bisa merusak LCP score).
- Gunakan `resizeImage()` untuk ukuran yang sesuai (jangan muat gambar 1600px untuk thumbnail 300px).

```xml
<img expr:src='resizeImage(data:post.featuredImage, 800, "16:9")'
     expr:alt='data:post.title'
     loading='lazy'
     fetchpriority='high'
     width='800' height='450'/>
```

## 6. Performa (Core Web Vitals 2026)

- **LCP (Largest Contentful Paint):** gambar utama/post hero **boleh** lazy-load,
  tapi pastikan elemen LCP muncul cepat. Pertimbangkan `preconnect` untuk font/
  gambar CDN yang dipakai.
- **CLS (Cumulative Layout Shift):** beri `width`/`height` atau `aspect-ratio` pada
  semua gambar. Hindari menyisipkan konten di atas fold tanpa ruang yang ter-
  cadang. Gunakan `content-visibility: auto` pada blok konten panjang (hati-hati:
  bisa mempengaruhi render).
- **INP (Interaction to Next Paint):** metrik baru setelah FID. Minim JS berat;
  hindari library untuk fitur sederhana (TOC/share/dark mode bisa vanilla JS
  kecil). Gunakan `defer` untuk eksternal JS.
- **CSS:** satu blok CSS utama di `b:skin`; hindari `@import` berantai. Gunakan
  `rel="preload"` untuk font kritis.
- **Font:** batasi jumlah family/weight. Pakai `display=swap` untuk menghindari
  FOUT yang panjang.
  ```xml
  <link rel='preconnect' href='https://fonts.googleapis.com'/>
  <link rel='preconnect' href='https://fonts.gstatic.com' crossorigin='anonymous'/>
  <link href='https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&amp;display=swap' rel='stylesheet'/>
  ```
  (Perhatikan `&amp;` di URL.)

- **Google Fonts & GDPR:** jika menggunakan Google Fonts, beri
  `crossorigin='anonymous'` di `<link>` dan periksa bahwa request font ke Google
  sesuai kebijakan privasi audiens. Atau gunakan font sistem (system-ui) sebagai
  fallback yang lebih hemat.

## 7. Aksesibilitas dasar (WCAG 2.2)

- Link "Loncat ke konten": `<a class='skip-link' href='#main-wrap'>Loncat ke konten</a>`.
- Landmark: `<header>`, `<nav>`, `<main>`, `<aside>`, `<footer>`.
- `aria-label` pada nav/form yang perlu.
- **Kontras warna** teks/latar minimum 4.5:1 (WCAG AA sebagai target).
- **Fokus keyboard** terlihat (`:focus-visible`).
- Teks tautan bermakna (hindari "klik di sini" saja).
- `alt` gambar deskriptif, bukan sekadar "image" atau judul post.

## 8. Hal yang jangan dilakukan

- Jangan sembunyikan teks untuk manipulasi ranking.
- Jangan duplikasi konten berlebihan (atur robots untuk arsip/pencarian).
- Jangan pasang banyak script tracking tanpa kebutuhan.
- Jangan blokir render dengan JS/CSS yang tidak perlu.
- Jangan gunakan schema.org tipe yang tidak relevan dengan konten Blogger
  (mis. `Product`, `Recipe`, `HowTo` tanpa propertinya).

## 9. Contoh lengkap: meta + OG + schema bersamaan

```xml
<b:include data='blog' name='all-head-content'/>
<meta content='width=device-width, initial-scale=1' name='viewport'/>

<title><data:view.title.escaped/></title>

<b:if cond='data:view.description'>
  <meta expr:content='data:view.description.escaped' name='description'/>
</b:if>

<link expr:href='data:view.url.canonical' rel='canonical'/>

<b:if cond='data:view.isPost'>
  <meta expr:content='data:post.title.escaped' property='og:title'/>
  <meta expr:content='data:view.description.escaped' property='og:description'/>
  <meta expr:content='data:view.url.canonical' property='og:url'/>
  <b:if cond='data:post.featuredImage'>
    <b:if cond='data:post.featuredImage.isYoutube'>
      <meta expr:content='data:post.featuredImage.youtubeMaxResDefaultUrl' property='og:image'/>
    <b:else/>
      <meta expr:content='data:post.featuredImage.url' property='og:image'/>
    </b:if>
  </b:if>
  <meta content='article' property='og:type'/>
  <meta expr:content='data:blog.title' property='og:site_name'/>
  <meta content='summary_large_image' name='twitter:card'/>
  <meta expr:content='data:view.title.escaped' name='twitter:title'/>
  <meta expr:content='data:view.description.escaped' name='twitter:description'/>
  <b:if cond='data:post.featuredImage'>
    <b:if cond='data:post.featuredImage.isYoutube'>
      <meta expr:content='data:post.featuredImage.youtubeMaxResDefaultUrl' name='twitter:image'/>
    <b:else/>
      <meta expr:content='data:post.featuredImage.url' name='twitter:image'/>
    </b:if>
  </b:if>
</b:if>

<b:if cond='data:view.isPost'>
  <script type='application/ld+json'>
  {
    "@context": "https://schema.org",
    "@type": "BlogPosting",
    "headline": "<data:post.title.jsEscaped/>",
    "mainEntityOfPage": {"@type": "WebPage", "@id": "<data:post.url.canonical.jsEscaped/>"},
    <b:if cond='data:post.featuredImage'>
    "image": "<data:post.featuredImage.url.jsEscaped/>",
    </b:if>
    "datePublished": "<data:post.date.iso8601/>",
    "dateModified": "<data:post.lastUpdated.iso8601/>",
    "author": {"@type": "Person", "name": "<data:post.author.name.jsEscaped/>"},
    "publisher": {
      "@type": "Organization",
      "name": "<data:blog.title.jsEscaped/>"
    },
    "description": "<data:view.description.jsEscaped/>"
  }
  </script>
</b:if>
```
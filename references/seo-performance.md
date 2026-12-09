# SEO & Performa untuk Tema Blogger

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

## 2. Open Graph & Twitter Card

```xml
<meta expr:content='data:view.title.escaped' property='og:title'/>
<meta expr:content='data:view.description.escaped' property='og:description'/>
<meta expr:content='data:view.url.canonical' property='og:url'/>
<b:if cond='data:view.featuredImage'>
  <meta expr:content='data:view.featuredImage' property='og:image'/>
</b:if>
<meta content='article' property='og:type'/>
<meta expr:content='data:blog.title' property='og:site_name'/>

<meta content='summary_large_image' name='twitter:card'/>
<meta expr:content='data:view.title.escaped' name='twitter:title'/>
<meta expr:content='data:view.description.escaped' name='twitter:description'/>
<b:if cond='data:view.featuredImage'>
  <meta expr:content='data:view.featuredImage' name='twitter:image'/>
</b:if>
```

Untuk halaman non-post, `og:type` bisa `website`. Sesuaikan kondisional bila
perlu.

## 3. Schema.org (JSON-LD)

Taruh di `<head>` atau sebelum `</body>`. Gunakan data yang ada; jangan mengarang
nilai.

Contoh BlogPosting pada halaman post:

```xml
<b:if cond='data:view.isPost'>
  <script type='application/ld+json'>
  {
    "@context": "https://schema.org",
    "@type": "BlogPosting",
    "headline": "<data:post.title.jsEscaped/>",
    "mainEntityOfPage": {"@type": "WebPage", "@id": "<data:post.url.canonical.jsEscaped/>"},
    <b:if cond='data:post.featuredImage'>"image": "<data:post.featuredImage.jsEscaped/>",</b:if>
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

BreadcrumbList (contoh sederhana untuk post):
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
gunakan `.jsEscaped` untuk string. Uji dengan Rich Results Test setelah dipasang.

## 4. Struktur heading

- Satu `<h1>` per halaman: judul blog di beranda (atau judul post di halaman post).
- Di listing, judul post gunakan `<h2>` (link ke post). Di halaman post, judul
  post `<h1>`.
- Jangan melompat level heading untuk alasan gaya; atur gaya lewat CSS.
- Widget judul sidebar gunakan `<h2>`/`<h3>` yang konsisten.

## 5. Gambar & media

- Selalu beri `alt`: `expr:alt='data:post.title'` atau deskriptif.
- Lazy-load gambar non-kritis: `loading='lazy'`. Jangan lazy-load gambar hero
  above-the-fold/LCP.
- Gunakan `resizeImage()` untuk ukuran yang sesuai (jangan muat gambar 1600px
  untuk thumbnail 300px).
- Beri `width`/`height` atau `aspect-ratio` CSS untuk mengurangi layout shift.

```xml
<img expr:src='resizeImage(data:post.featuredImage, 800, "16:9")'
     expr:alt='data:post.title'
     loading='lazy' width='800' height='450'/>
```

## 6. Performa (Core Web Vitals)

- **LCP:** jangan lazy-load gambar utama post; pastikan font/hero cepat.
  Pertimbangkan `preconnect` untuk font/CDN yang dipakai.
- **CLS:** beri dimensi gambar, hindari sisipan konten di atas fold tanpa ruang.
- **INP:** minim JS; hindari library berat untuk fitur sederhana (TOC/share/dark
  mode bisa vanilla JS kecil).
- **CSS:** satu blok CSS utama di `b:skin`; hindari `@import` berantai.
- **Font:** batasi jumlah family/weight. Pakai `display=swap`.
  ```xml
  <link rel='preconnect' href='https://fonts.googleapis.com'/>
  <link rel='preconnect' href='https://fonts.gstatic.com' crossorigin='anonymous'/>
  <link href='https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&amp;display=swap' rel='stylesheet'/>
  ```
  (Perhatikan `&amp;` di URL.)
- **JS:** taruh sebelum `</body>`, gunakan `defer` bila eksternal. Hindari
  `document.write`.

## 7. Aksesibilitas dasar

- Link "Loncat ke konten": `<a class='skip-link' href='#main-wrap'>Loncat ke konten</a>`.
- Landmark: `<header>`, `<nav>`, `<main>`, `<aside>`, `<footer>`.
- `aria-label` pada nav/form yang perlu.
- Kontras warna teks/latar minimal memadai (WCAG AA sebagai target).
- Fokus keyboard terlihat (`:focus-visible`).
- Teks tautan bermakna (hindari "klik di sini" saja).

## 8. Hal yang jangan dilakukan

- Jangan sembunyikan teks untuk manipulasi ranking.
- Jangan duplikasi konten berlebihan (atur robots untuk arsip/pencarian).
- Jangan pasang banyak script tracking tanpa kebutuhan.
- Jangan blokir render dengan JS/CSS yang tidak perlu.

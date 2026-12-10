# Widget & Pola Layout Blogger

## 1. Widget bawaan yang umum

| Type | Kegunaan | Catatan |
|---|---|---|
| `Blog` | Menampilkan posting (listing + item) | **Wajib**. Biasanya `id='Blog1' locked='true'`. Jantung tema. |
| `Header` | Judul/logo & deskripsi blog | Biasanya `Header1`. |
| `BlogSearch` | Form pencarian | Gunakan `data:blog.searchUrl`. |
| `Label` | Daftar label/kategori | Bisa cloud/list. |
| `PopularPosts` | Post populer | Punya opsi thumbnail/snippet. |
| `BlogArchive` | Arsip berdasarkan waktu | Hierarkis. |
| `HTML` | HTML/JS bebas | Paling fleksibel untuk kustom. |
| `Text` | Teks sederhana | |
| `Image` | Gambar | |
| `LinkList` | Daftar tautan | Cocok untuk menu sederhana. |
| `PageList` | Daftar halaman statis | Sering dipakai nav. |
| `Profile` | Profil penulis | |
| `ContactForm` | Form kontak | Butuh konfigurasi Blogger. |
| `FeaturedPost` | Post unggulan | |
| `Attribution` | Atribusi Blogger | Sering ada di footer. |

Aturan: satu `Blog` per halaman (praktis). Widget lain boleh beberapa.

## 2. Pola layout section

Pola 2 kolom (sidebar kanan), paling umum:

```xml
<body>
  <div id='wrap'>
    <header id='site-header'>
      <b:section id='header' class='header' maxwidgets='2' showaddelement='yes'>
        <b:widget id='Header1' locked='true' title='Blog' type='Header' version='2'/>
      </b:section>
      <b:section id='nav' class='nav' maxwidgets='1' showaddelement='yes'>
        <b:widget id='LinkList1' locked='false' title='Menu' type='LinkList' version='2'/>
      </b:section>
    </header>

    <div id='content' class='content'>
      <main id='main-wrap'>
        <b:section id='main' class='main' showaddelement='yes'>
          <b:widget id='Blog1' locked='true' title='Postingan Blog' type='Blog' version='2'/>
        </b:section>
      </main>
      <aside id='sidebar-wrap'>
        <b:section id='sidebar' class='sidebar' showaddelement='yes'>
          <b:widget id='BlogSearch1' title='Cari' type='BlogSearch' version='2'/>
          <b:widget id='PopularPosts1' title='Populer' type='PopularPosts' version='2'/>
          <b:widget id='Label1' title='Label' type='Label' version='2'/>
        </b:section>
      </aside>
    </div>

    <footer id='site-footer'>
      <b:section id='footer' class='footer' showaddelement='yes'>
        <b:widget id='HTML99' title='Footer' type='HTML' version='2'>
          <b:widget-settings><b:widget-setting name='content'>© Blog</b:widget-setting></b:widget-settings>
          <b:includable id='main'><data:content/></b:includable>
        </b:widget>
      </b:section>
    </footer>
  </div>
</body>
```

Variasi:
- **1 kolom (personal/minimal):** hapus sidebar, `main` full width.
- **Majalah:** tambah section `top-featured` sebelum main, section `footer-1/2/3`
  dalam grid.
- **Navigasi dari PageList:** ganti `LinkList` dengan `PageList`.

## 3. Mengustom tampilan widget Blog (v2)

Widget `Blog` versi 2 memiliki includable default yang banyak. Dua pendekatan:

1. **Pakai default (aman):** `<b:widget id='Blog1' ... type='Blog' version='2'/>`
   self-closing. Blogger merender markup default. Cocok untuk mulai cepat.
2. **Override includable (kontrol penuh):** definisikan ulang includable `main`
   (dan yang dipanggilnya) di dalam widget. Ini memberi kontrol markup, tapi
   Anda harus menangani semua kondisi (index/item/page/comments/pagination).

Pola override terarah (disarankan): override hanya `post`/`main` seperlunya,
pertahankan pemanggilan includable komentar/pagination bawaan bila memungkinkan.

Kerangka override minimal (konseptual):

```xml
<b:widget id='Blog1' locked='true' title='Postingan' type='Blog' version='2'>
  <b:includable id='main' var='this'>
    <b:if cond='data:view.isMultipleItems'>
      <div class='post-list'>
        <b:loop values='data:posts' var='post'>
          <b:include name='postCard' data='post'/>
        </b:loop>
      </div>
      <b:include name='postPagination'/>
    <b:else/>
      <b:loop values='data:posts' var='post'>
        <b:include name='postFull' data='post'/>
        <b:include name='comments' data='post'/>
      </b:loop>
    </b:if>
  </b:includable>

  <b:includable id='postCard' var='post'>
    <article class='card'>
      <b:if cond='data:post.featuredImage'>
        <a expr:href='data:post.url'>
          <img class='card-thumb' expr:src='resizeImage(data:post.featuredImage, 600, "16:9")' expr:alt='data:post.title' loading='lazy'/>
        </a>
      </b:if>
      <h2 class='card-title'><a expr:href='data:post.url'><data:post.title/></a></h2>
      <p class='card-snippet'><data:post.snippet/></p>
    </article>
  </b:includable>

  <b:includable id='postFull' var='post'>
    <article class='post'>
      <h1 class='post-title'><data:post.title/></h1>
      <div class='post-meta'>
        <span class='author'><data:post.author.name/></span>
        <time expr:datetime='data:post.date.iso8601'><data:post.date/></time>
      </div>
      <div class='post-body'><data:post.body/></div>
      <b:include name='postLabels' data='post'/>
    </b:includable>

  <b:includable id='postLabels' var='post'>
    <b:if cond='data:post.labels'>
      <div class='labels'>
        <b:loop values='data:post.labels' var='label'>
          <a class='label' expr:href='data:label.url' rel='tag'><data:label.name/></a>
        </b:loop>
      </div>
    </b:if>
  </b:includable>
</b:widget>
```

> Catatan: contoh di atas disederhanakan. Saat override nyata, pastikan
> includable `comments`, `postPagination`, `nextPageLink`, `previousPageLink`,
> `homePageLink` juga tersedia (definisikan atau panggil nama default yang
> didukung versi widget). Jika ragu, mulai dari default lalu override bertahap.

## 4. Menu navigasi responsif (pola)

Markup sederhana (LinkList/PageList di section nav) + CSS toggle:

```html
<nav class='main-nav' aria-label='Menu utama'>
  <button class='nav-toggle' aria-expanded='false' aria-controls='nav-menu'>Menu</button>
  <ul id='nav-menu' class='nav-menu'> ... </ul>
</nav>
```

JS toggle kecil (dibungkus CDATA). Pastikan menu tetap terbuka/terlihat bila JS
mati (progressive enhancement), atau gunakan CSS-only fallback.

## 5. Slot konten umum

- **Breadcrumb:** tampil di post/page/label/search (lihat `assets/snippets/breadcrumb.xml`).
- **Related posts:** berbasis label, ambil via feed JSON (lihat snippet).
- **Share:** tautan share tanpa JS berat (intent URL) — `share-buttons.xml`.
- **Share perluasan:** copy-link, native share, LinkedIn — `share-buttons-extra.xml`.
- **TOC:** bangun dari heading `h2/h3`, satu heading, smooth scroll, scroll-margin — `toc.xml`.
- **Accordion + ARIA + keyboard** — `accordion-aria.xml`; perbaiki `.lenght` → `.length`.
- **FAQ schema.org FAQPage** dari accordion/details/FAQ di `.post-body` — `faq-schema-jsonld.xml`.
- **Reading progress** bar scroll — `reading-progress.xml`.
- **Print button + `@media print`** — `print-button.xml`.
- **Responsive table wrapping + auto lazy iframe** — `responsive-table-lazy-iframe.xml`.
- **Social links** header/footer + iconfont — `social-links.xml`.

## 6. Praktik widget

- Beri `id` section deskriptif dan stabil: `header`, `main`, `sidebar`,
  `footer-1`, dll.
- Satu section bisa berisi beberapa widget; urutan di XML = urutan default.
- Widget `HTML` berguna untuk blok kustom (iklan, banner, teks tentang).
- Saat menambah widget baru di tema, beri `id` unik yang belum dipakai.
- Jangan andalkan nomor id berurutan rapat; bentrok id menyebabkan error saat
  pasang tema.

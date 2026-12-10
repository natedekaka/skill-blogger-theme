---
name: blogger-theme
description: >
  Panduan ahli membuat, memodifikasi, dan men-debug tema Blogger/Blogspot
  (template XML). Mencakup tema dari nol maupun modifikasi tema existing:
  anatomi XML Blogger (b:skin, b:section, b:widget, b:includable, b:if/b:loop,
  data:/expr:), Variable definitions agar bisa diatur di Theme Designer,
  layout responsif, halaman index/item/static/search/label/archive/404, SEO
  (meta dinamis, Open Graph, schema.org), performa (lazyload, Core Web Vitals),
  dan fitur umum (dark mode, TOC, related posts, breadcrumb, share). Bisa
  menerjemahkan referensi gaya (URL/screenshot) menjadi tema Blogger. Gunakan
  bila pengguna meminta: buat tema Blogger/Blogspot, edit/modifikasi template
  XML Blogger, perbaiki error tema Blogger, tambah fitur ke tema Blogspot,
  tiru tampilan web menjadi tema Blogger, atau belajar struktur template
  Blogger. Triggers: tema blogger, template blogspot, b:skin, b:section,
  b:widget, edit HTML blogger, Blogger XML theme.
---

# Skill: Blogger Theme (Ahli Tema Blogger/Blogspot)

Skill ini menjadikan agent ahli dalam membuat dan memelihara **tema Blogger**
(template XML). Workflow inti ada di file ini; detail teknis ada di
`references/`.

## Aturan keras

1. **Informasikan dulu, eksekusi kemudian.** Sebelum membuat/mengubah file tema
   untuk proyek baru atau perubahan besar, sampaikan proposal singkat (tujuan
   blog, gaya, fitur, struktur section/widget, file yang akan dibuat/diubah) dan
   tunggu persetujuan pengguna. Untuk perbaikan kecil yang diminta eksplisit,
   tetap jelaskan apa yang akan diubah sebelum mengedit.
2. **Jangan merusak data/widget.** Saat memodifikasi tema existing:
   - Kerjakan pada salinan; jangan menimpa file asli tanpa backup.
   - Jangan menghapus/merename `id` widget yang sudah ada (terutama `Blog1`,
     `Header1`) kecuali diminta; itu bisa menghilangkan konfigurasi/data widget.
   - Pertahankan namespace XML Blogger (`xmlns`, `xmlns:b`, `xmlns:data`,
     `xmlns:expr`).
3. **XML harus valid.** Template Blogger adalah XML yang ketat: tag harus
   tertutup, atribut dikutip, `&` di-escape (`&amp;`), dan skrip/style yang
   mengandung karakter raw dibungkus dengan aman (lihat `references/anatomy.md`).
4. **Blogger-only.** Ini untuk template Blogger/Blogspot (XML). Bukan WordPress,
   bukan static site generator. Jika kebutuhan berubah ke situs dinamis/app
   dengan backend, arahkan ke skill yang sesuai.
5. **Jangan menyalin aset/merek mentah-mentah.** Saat meniru gaya referensi,
   tiru layout/teknik/token desain; jangan menyalin logo, teks, atau aset
   berhak cipta.
6. **Mobile-first & aman.** Default responsif, teks terbaca, kontras cukup, dan
   tidak menyisipkan skrip berbahaya/asing tanpa sepengetahuan pengguna.

## Workflow wajib

### 1. Intake (tanya sebelum coding)

Kumpulkan; yang belum jelas, tanyakan — jangan mengarang:

- **Mode:** buat tema dari nol, atau modifikasi/debug tema existing?
- **Tujuan blog & audiens:** personal, tutorial/guru, majalah/berita, portofolio?
- **Referensi gaya:** URL/screenshot? (jika ada, lihat langkah 2b)
- **Fitur wajib:** dark mode, TOC, related posts, breadcrumb, share, komentar,
  pencarian, slider, dll. (lihat `references/widgets.md` & `assets/snippets/`)
- **Struktur layout:** jumlah kolom, posisi sidebar, menu navigasi apa.
- **Bahasa tampilan** (default Indonesia) dan arah teks (LTR/RTL).
- **Sumber kerja:** file XML existing (minta path) atau mulai dari
  `templates/starter-minimal.xml`.
- **Batasan:** harus kompatibel Theme Designer? perlu dukung RTL? target
  ringan/performant?

### 2. Proposal & gerbang persetujuan

Sampaikan: mode kerja, struktur section/widget, daftar fitur, token desain
(warna/font/radius), dan file yang akan dibuat/diubah. Minta konfirmasi.
Tunggu "lanjut/eksekusi" sebelum membuat file.

### 2b. Jika ada referensi gaya (URL/screenshot)

Analisis referensi (struktur section, warna, tipografi, spacing, pola
komponen). Petakan ke komponen Blogger: header/nav, hero/listing post, kartu
post, sidebar widget, footer. Tuliskan mapping itu di proposal. Jangan menyalin
aset/merek; hasilkan implementasi orisinal dengan gaya serupa.

### 3. Siapkan dasar

- **Baru:** salin `templates/starter-minimal.xml` ke file tujuan (mis.
  `theme.xml` / nama yang disepakati). Ini kerangka valid, bukan tema jadi.
- **Modifikasi:** baca file existing, buat backup (`nama.backup.xml`), lalu
  identifikasi section/widget/skin yang relevan. Gunakan `grep` untuk mencari
  `b:section`, `b:widget`, `b:includable` yang akan disentuh.
- Baca referensi yang relevan sebelum mengedit:
  - struktur/aturan XML: `references/anatomy.md`
  - tag data/ekspresi: `references/data-tags.md`
  - widget & pola: `references/widgets.md`
  - variabel Theme Designer: `references/theme-designer-vars.md`
  - SEO/performa: `references/seo-performance.md`
  - error umum: `references/troubleshooting.md`

### 4. Bangun/ubah tema

Kerjakan berurutan agar tidak merusak struktur:

1. **Variable definitions & `b:skin`** — definisikan warna/font/ukuran sebagai
   variabel agar bisa diubah lewat Theme Designer (`references/theme-designer-vars.md`).
   Letakkan CSS di `b:skin`; CSS yang perlu diekspresikan pakai `expr:`/variabel.
2. **Struktur layout (section)** — susun `b:section` (header, main, sidebar,
   footer). Satu `b:section` punya `id` unik dan atribut `class/showaddelement`.
   Taruh `b:widget` di dalam section. Jangan buat section di dalam widget.
3. **Widget & includable** — gunakan widget standar (`Blog`, `Header`,
   `HTML`, `LinkList`, `Label`, `PopularPosts`, dll.). Override tampilan lewat
   `b:includable` (default includable yang relevan) bila perlu; pertahankan
   struktur data yang diharapkan widget.
4. **Markup halaman** — bedakan kondisi tampilan dengan `data:view.*` /
   `data:blog.pageType`:
   - index/home: daftar posting (judul, snippet/thumbnail, meta, pagination)
   - item (post): judul, meta, body, label, share, navigasi next/prev, komentar,
     related posts
   - static_page: konten halaman
   - label/search/archive: listing dengan konteks
   - error_page (404): pesan ramah + tautan kembali
5. **Fitur** — tambahkan dari `assets/snippets/` seperlunya; sesuaikan
   selector/variabel dengan tema. Aktifkan hanya yang diminta (hindari bloat).
6. **SEO & performa** — terapkan `references/seo-performance.md` (meta dinamis,
   canonical, OG, schema.org, lazyload gambar, heading rapi).
7. **Responsif & aksesibilitas** — mobile-first, nav bisa dipakai di layar
   kecil, gambar `alt`, kontras warna cukup, fokus keyboard terlihat.

### 5. Verifikasi

Jalankan checklist `references/troubleshooting.md` bagian verifikasi:

- **Well-formed XML:** tidak ada tag tak tertutup, `&` liar, atribut tanpa
  kutip. (Cek cepat: `xmllint --noout file.xml` bila tersedia.)
- **Struktur Blogger:** namespace ada, `b:skin`/`b:section`/`b:widget` tersarang
  benar, id section/widget unik, widget wajib ada (`Blog1`).
- **Kondisi halaman:** index, item, static page, label/search, archive, 404.
- **Fitur:** dark mode toggle, TOC (hanya post dengan heading), related posts,
  pagination, komentar tampil.
- **SEO:** title/description/canonical/OG berubah sesuai halaman; schema.org
  valid secara struktur.
- **Mobile & performa:** tidak overflow horizontal, gambar lazyload, tidak ada
  JS berat yang menghalangi render.
- Laporkan hasil cek dan hal yang perlu diuji langsung di Blogger (karena
  render akhir hanya bisa diverifikasi di engine Blogger).

### 6. Handoff / cara pasang

Sertakan instruksi singkat:
- Backup tema lama: Tema → panah samping "Sesuaikan" → **Cadangkan**.
- Pasang: Tema → **Edit HTML** → pilih semua, tempel/unggah XML baru → Simpan.
  (Atau Pulihkan → unggah file.)
- Jika ada widget baru/berubah: cek Tata Letak (Layout) untuk atur posisinya.
- Catat bagian yang **jangan dihapus** (id widget, namespace) dan variabel yang
  bisa diubah di Theme Designer.

## Prinsip desain implementasi

- **Progressive enhancement:** konten posting harus tetap terbaca tanpa JS.
- **CSS variabel + Theme Designer vars:** warna/font utama lewat Variable
  definitions, dipakai ulang di CSS.
- **Minim ketergantungan eksternal:** hindari CDN berat; jika pakai (font/icon),
  sebutkan dan beri fallback.
- **Pertahankan kebersihan:** indentasi konsisten, komentar secukupnya pada
  blok besar, jangan duplikasi includable tanpa alasan.

## Referensi

- `references/anatomy.md` — anatomi XML & aturan penulisan
- `references/data-tags.md` — kamus data tag/ekspresi
- `references/widgets.md` — widget & pola layout
- `references/theme-designer-vars.md` — Variable definitions
- `references/seo-performance.md` — SEO & performa
- `references/troubleshooting.md` — error umum & checklist verifikasi
- `templates/starter-minimal.xml` — kerangka tema minimal valid
- `assets/snippets/` — potongan fitur siap pakai
  - `breadcrumb.xml`, `dark-mode.xml`, `lazyload-images.xml`, `related-posts.xml`, `schema-jsonld-post.xml`, `share-buttons.xml`, `toc.xml`
  - `accordion-aria.xml`, `faq-schema-jsonld.xml`, `print-button.xml`, `reading-progress.xml`, `responsive-table-lazy-iframe.xml`, `share-buttons-extra.xml`, `social-links.xml`

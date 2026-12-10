# Troubleshooting & Checklist Verifikasi

## 1. Error umum & penyebab

### "XML error message" / tema gagal disimpan
- **Tag tidak tertutup.** Pastikan setiap `<div>`, `<b:if>`, `<b:loop>`,
  `<b:includable>`, `<b:widget>`, `<b:section>` punya penutup. Tag tunggal pakai
  `/>` (`<br/>`, `<meta .../>`, `<img .../>`).
- **`&` mentah.** Ganti dengan `&amp;` di URL/atribut. Ini penyebab paling umum.
  Contoh salah: `href="...?a=1&b=2"`. Benar: `href='...?a=1&amp;b=2'`.
- **`<` / `>` / `&&` di JavaScript.** Bungkus script dengan:
  ```xml
  <script>//<![CDATA[
    if (a && b < c) { ... }
  //]]></script>
  ```
- **Atribut tanpa kutip / kutip tidak cocok.**
- **Komentar XML berisi `--`.** Jangan pakai `--` di dalam `<!-- ... -->`.
- **Namespace hilang.** Elemen root `<html>` harus punya `xmlns:b`, `xmlns:data`,
  `xmlns:expr`.
- **Duplikat id widget/section.** Setiap `id` harus unik.

### Tema tersimpan tapi tampilan rusak / kosong
- **`b:section` di dalam `b:widget`** (hierarki terbalik) — tidak valid.
- **Widget `Blog1` hilang/terganti id-nya.** Posting tidak akan tampil. Pulihkan
  `Blog1` (type `Blog`).
- **CSS rusak karena `$(var)` salah nama.** Nama variabel di CSS harus sama
  persis dengan `name` di Variable definition.
- **Markup default tertimpa tapi includable wajib tidak lengkap.** Saat override
  widget Blog, pastikan pagination/komentar tetap ditangani.

### Widget hilang setelah ganti tema
- Biasanya karena `id` widget berubah atau widget dihapus dari XML. Solusi:
  kembalikan widget dengan `id`/`type` yang sama, atau tambah ulang lewat Layout.
  Pencegahan: jangan ubah id widget existing saat modifikasi.

### "Tidak bisa menampilkan" / bagian kosong
- Kondisi `b:if` salah: cek `data:view.*` yang dipakai. Contoh: `isSearch` juga
  true pada halaman label; bedakan dengan `isLabelSearch`.
- Data tidak ada di konteks: mis. `data:post.*` hanya ada di dalam loop posts.
- `visible='false'` pada widget.

### Gambar tidak muncul
- `data:post.featuredImage` kosong (post tanpa gambar). Selalu sediakan fallback
  `b:else`.
- URL gambar pakai `http` di blog `https` (mixed content) — pakai `https:` atau
  URL protocol-relative yang valid.

### Komentar tidak tampil
- Override includable komentar salah; untuk Blog v2 paling aman gunakan
  includable `comments` default.
- Komentar dimatikan di setelan Blogger/post.

## 2. Debugging praktis

- **Validasi XML lokal (jika tersedia):**
  ```bash
  xmllint --noout theme.xml && echo "XML OK"
  ```
  Ini menangkap well-formedness, bukan logika Blogger.
- **Cek struktur cepat:**
  ```bash
  grep -n "b:section\|b:widget id=" theme.xml
  ```
- **Cari `&` bermasalah (kasar):**
  ```bash
  grep -n "&" theme.xml | grep -v "&amp;\|&lt;\|&gt;\|&quot;\|&apos;"
  ```
- **Blogger Theme Preview:** Tema → Edit HTML → ikon pratinjau. Cek halaman
  berbeda (klik posting, label, cari).
- **Tes di blog percobaan** sebelum pasang ke blog utama.

## 3. Checklist verifikasi sebelum serah/pasang

### XML & struktur
- [ ] XML well-formed (xmllint/parse OK).
- [ ] Namespace `xmlns`, `xmlns:b`, `xmlns:data`, `xmlns:expr` ada di `<html>`.
- [ ] Semua `b:section` punya `id` unik; semua `b:widget` punya `id` unik.
- [ ] `Blog1` (type Blog) ada dan tidak di-rename.
- [ ] Tidak ada `b:section` bersarang di dalam `b:widget`/`b:section`.
- [ ] `&` di URL/teks sudah `&amp;`; JS raw dibungkus CDATA.

### Tampilan & halaman
- [ ] Beranda (index) menampilkan daftar post.
- [ ] Halaman post (item) menampilkan judul, meta, body, label, komentar.
- [ ] Halaman statis (page) tampil benar.
- [ ] Halaman label menampilkan listing label.
- [ ] Halaman pencarian menampilkan hasil/kata kunci.
- [ ] Halaman arsip tampil.
- [ ] Halaman 404 menampilkan pesan ramah.
- [ ] Pagination next/prev berfungsi.

### Responsif & UX
- [ ] Tidak ada overflow horizontal di lebar 360px.
- [ ] Navigasi bisa dipakai di mobile.
- [ ] Gambar tidak pecah layout (punya dimensi/aspect-ratio).
- [ ] Kontras teks terbaca; link dapat dibedakan.
- [ ] Skip link & fokus keyboard ada (dasar aksesibilitas).

### SEO & performa
- [ ] `<title>` dan meta description dinamis per halaman.
- [ ] Canonical ada.
- [ ] OG/Twitter card dasar ada.
- [ ] Satu `<h1>` per halaman.
- [ ] Gambar punya `alt`; gambar non-kritis `loading="lazy"`.
- [ ] Tidak ada JS berat blocking yang tidak perlu.

### Tema/Designer
- [ ] Variable definitions ada dan dipakai di CSS (`$(...)`).
- [ ] Nilai default/value variabel konsisten.
- [ ] (Jika modifikasi) id widget existing dipertahankan.

## 4. Catatan "hanya bisa diuji di Blogger"

Hal-hal ini tidak bisa diverifikasi 100% secara lokal:
- Refer status terbaru ke `references/platform-status.md` untuk gambar, API, dan fitur platform Blogger.
- Render akhir includable default Blogger.
- Perilaku komentar login/threaded.
- Data gadget (PopularPosts/Archive) yang nyata.
- Hasil Theme Designer (preview warna/font).
- Redirect/canonical bawaan Blogger.

Selalu laporkan ini ke pengguna saat menyerahkan tema.


## 5. Pitfalls terverifikasi

- **Full-file diff padahal hanya menambah.** Line-ending CRLF→LF oleh Python
  `read/write`. Restore backup + re-apply preserving `newline=''`, `\r\n`.
  Normalisasi hanya bare LF (`(?<!\r)\n` → `\r\n`). 
- **Skrip tidak jalan / hilang karena salah tempat.** Salah insert sebelum
  `</body>`, `</body>`, `</b:section>`, atau di dalam `&lt;!--...--&gt;`.
  Cari anchor asli `&lt;!--</body>--&gt;&lt;/body&gt;`; sisipkan sebelum itu.
  Gunakan `grep -n id='print-btn'` + `xmllint`. 
- **`.lenght`.** Typo accordion minified; perbaiki `.lenght` → `.length`. 
- **`querySelectorAll(".post-body h2, h3")`.** Komma tanpa re-scope matches `h3`
  di luar `.post-body`. Pakai `.post-body h2, .post-body h3`. Untuk
  `tocHeading='h2, h3'`, bangun `i.split(',').map(...).join(',')`. 
- **TOC h2 + h3 `querySelectorAll('.post-body ' + i)`.** Tidak otomatis
  meng-scope komma. 
- **Share URL.** `data:blog.canonicalUrl` = URL halaman saat ini;
  `data:blog.canonicalHomepageUrl` = homepage. Blogger `blogPostUrl` di share
  includable yang benar adalah `data:blog.canonicalUrl`. 
- **`xmllint` namespace error.** `Namespace prefix b for ... is not defined`
  sering cuma namespace check; `xmllint --noout file 2>/dev/null; echo $?` untuk
  lihat exit; pastikan XML well-formed. **Jangan** menghapus namespace Blogger
  yang memang di-inject Blogger. Untuk template standar, namespace `xmlns`,
  `xmlns:b`, `xmlns:data`, `xmlns:expr` sebaiknya ada, tapi beberapa template
  Blogger valid tetap mengandalkan Blogger. 
- **Raw `&` check di CDATA.** `&`, `<`, `>` di dalam `<![CDATA[ ... ]]>`
  (JS/CSS) tidak perlu `&amp;`. Cek raw `&` harus menghapus CDATA terlebih
  dahulu. 
- **FAQ scan.** Pola accordion template `.accordion-toggle` +
  `.accordion-content`; nextElementSibling. FAQPage hanya emit kalau Q&A
  ditemukan; hindari schema kosong. 
- **Social links placeholder.** `href='#'` harus diganti user; jangan
  memasukkan profil sosial pribadi pihak ketiga. 

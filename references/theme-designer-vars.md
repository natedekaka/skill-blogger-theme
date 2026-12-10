# Variable Definitions (Theme Designer Blogger)

Agar warna/font/ukuran bisa diubah lewat **Tema → Sesuaikan (Theme Designer)**,
definisikan variabel di bagian atas `b:skin` menggunakan komentar khusus.

## 1. Format

Diletakkan di dalam `<b:skin><![CDATA[ ... ]]>` (sebelum CSS biasa):

```css
/* =====================
   Variable definitions
   ===================== */
/*
<Group description="Warna Utama" selector="body">
  <Variable name="body.background" description="Latar Halaman" type="color" default="#ffffff" value="#ffffff"/>
  <Variable name="body.text.color" description="Warna Teks" type="color" default="#1f2937" value="#1f2937"/>
  <Variable name="link.color" description="Warna Tautan" type="color" default="#2563eb" value="#2563eb"/>
  <Variable name="link.hover.color" description="Warna Tautan Hover" type="color" default="#1d4ed8" value="#1d4ed8"/>
</Group>
<Group description="Header" selector=".site-header">
  <Variable name="header.bg" description="Latar Header" type="color" default="#ffffff" value="#ffffff"/>
  <Variable name="header.text" description="Teks Header" type="color" default="#111827" value="#111827"/>
</Group>
<Group description="Font" selector="body">
  <Variable name="body.font" description="Font Utama" type="font" default="normal normal 16px system-ui, -apple-system, sans-serif" value="normal normal 16px system-ui, -apple-system, sans-serif"/>
  <Variable name="title.font" description="Font Judul" type="font" default="bold normal 28px system-ui, -apple-system, sans-serif" value="bold normal 28px system-ui, -apple-system, sans-serif"/>
</Group>
*/
```

Aturan:
- Blok `<Group>` berada di dalam komentar CSS `/* ... */`.
- `name` unik, konvensi pakai titik (`body.background`).
- `type`: `color`, `font`, `length`, `string`, `background`, `url`.
- `default` = nilai bawaan; `value` = nilai aktif (Blogger memperbarui `value`
  saat user mengubah di Theme Designer). Saat membuat tema baru, samakan
  `default` dan `value`.
- `selector` di Group memberi konteks area yang dipengaruhi (informasional).

### Penting: `$(...)` hanyalah di dalam `b:skin`

- Sintaks `$(nama.variabel)` diproses oleh engine Blogger, **hanya** di dalam
  `<b:skin>`. Jika digunakan di file CSS eksternal atau di blok `<b:template-skin>`,
  akan tidak bekerja dan nilai akan tampak literal.
- Untuk diekspos sebagai CSS custom property di luar `b:skin`, duplikakan:
  ```css
  :root {
    --bg: $(body.background);
    --text: $(body.text.color);
  }
  body { background: var(--bg); color: var(--text); }
  ```
- **Jangan pernah** pakai `$var` legacy (seperti `$bgcolor`) di variabel
  modern Blogger. Gunakan `$(body.background)` sesuai konvensi terbaru.
- Catatan: dokumentasi lama masih merujuk `$bgcolor`, tapi sintaks baku
  sekarang adalah `$(body.background)`.

## 2. Memakai variabel di CSS

Gunakan sintaks `$(nama.variabel)` di dalam `b:skin`:

```css
body {
  background: $(body.background);
  color: $(body.text.color);
  font: $(body.font);
}
a { color: $(link.color); }
a:hover { color: $(link.hover.color); }
.site-header { background: $(header.bg); color: $(header.text); }
.post-title { font: $(title.font); }
```

Catatan:
- Sintaks `$(...)` ini diproses oleh engine Blogger, **hanya** di dalam `b:skin`.
- Jangan pakai `$(...)` di file CSS eksternal.
- Untuk nilai yang juga ingin diekspos sebagai CSS custom property (berguna bila
  ada CSS/JS tambahan), duplikasi:

```css
:root {
  --bg: $(body.background);
  --text: $(body.text.color);
  --link: $(link.color);
}
body { background: var(--bg); color: var(--text); }
```

Ini memberi dua jalur: Theme Designer mengubah `$(...)`, dan CSS modern memakai
`var(--...)`.

## 3. Set variabel yang direkomendasikan (minimal)

- Latar halaman, warna teks utama, warna teks sekunder/muted.
- Warna tautan & hover.
- Warna aksen/utama (tombol, badge).
- Latar header, teks header.
- Latar footer, teks footer.
- Font body, font judul.
- Lebar konten (length) opsional.

Contoh set ringkas:

```css
/*
<Group description="Warna Dasar" selector="body">
  <Variable name="body.background" description="Latar" type="color" default="#ffffff" value="#ffffff"/>
  <Variable name="body.text" description="Teks" type="color" default="#1f2937" value="#1f2937"/>
  <Variable name="body.muted" description="Teks Sekunder" type="color" default="#6b7280" value="#6b7280"/>
  <Variable name="color.accent" description="Aksen" type="color" default="#2563eb" value="#2563eb"/>
  <Variable name="color.accent.text" description="Teks di Aksen" type="color" default="#ffffff" value="#ffffff"/>
</Group>
<Group description="Header" selector=".site-header">
  <Variable name="header.bg" description="Latar Header" type="color" default="#111827" value="#111827"/>
  <Variable name="header.text" description="Teks Header" type="color" default="#f9fafb" value="#f9fafb"/>
</Group>
<Group description="Footer" selector=".site-footer">
  <Variable name="footer.bg" description="Latar Footer" type="color" default="#111827" value="#111827"/>
  <Variable name="footer.text" description="Teks Footer" type="color" default="#d1d5db" value="#d1d5db"/>
</Group>
<Group description="Tipografi" selector="body">
  <Variable name="font.body" description="Font Body" type="font" default="normal normal 16px system-ui, -apple-system, Segoe UI, Roboto, sans-serif" value="normal normal 16px system-ui, -apple-system, Segoe UI, Roboto, sans-serif"/>
  <Variable name="font.heading" description="Font Judul" type="font" default="bold normal 24px system-ui, -apple-system, Segoe UI, Roboto, sans-serif" value="bold normal 24px system-ui, -apple-system, Segoe UI, Roboto, sans-serif"/>
</Group>
*/
```

## 4. Panjang & background

```css
<Variable name="content.width" description="Lebar Konten" type="length" default="1100px" min="800px" max="1400px" value="1100px"/>
<Variable name="body.background" description="Background" type="background" color="#ffffff" default="$(color) none repeat scroll top left" value="$(color) none repeat scroll top left"/>
```

Untuk `type="background"`, nilai bisa berupa gabungan warna+gambar+repeat.

## 5. Praktik

- Jangan hapus variabel yang sudah dipakai user di tema existing (mengubah
  `name` memutus nilai yang tersimpan).
- Beri `description` yang jelas (Bahasa Indonesia sesuai audiens).
- Kelompokkan logis dengan `Group`.
- Pastikan kontras teks/latar tetap terbaca pada nilai default.
- Variabel Theme Designer adalah nilai statis hasil render; untuk dark mode
  dinamis pakai CSS custom property + class toggle (lihat snippet dark-mode),
  bukan mengganti nilai Theme Designer saat runtime.

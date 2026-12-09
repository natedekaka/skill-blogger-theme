# Anatomi Template XML Blogger

## 1. Kerangka dokumen

Template Blogger adalah **XML**. Kerangka minimal:

```xml
<?xml version="1.0" encoding="UTF-8" ?>
<!DOCTYPE html>
<html b:css='false' b:js='false'
      xmlns='http://www.w3.org/1999/xhtml'
      xmlns:b='http://www.google.com/2005/gml/b'
      xmlns:data='http://www.google.com/2005/gml/data'
      xmlns:expr='http://www.google.com/2005/gml/expr'>
  <head>
    <meta charset='UTF-8'/>
    <meta content='width=device-width, initial-scale=1' name='viewport'/>
    <b:include data='blog' name='all-head-content'/>
    <title><data:view.title.escaped/></title>
    <b:skin><![CDATA[ /* CSS + Variable definitions */ ]]></b:skin>
  </head>
  <body>
    <b:section id='main' class='main' showaddelement='yes'>
      <b:widget id='Blog1' locked='true' title='Posting Blog' type='Blog' version='2'/>
    </b:section>
  </body>
</html>
```

Catatan:
- `b:css='false' b:js='false'` mencegah Blogger menyuntik CSS/JS default-nya
  (memberi kontrol penuh). Jika dihapus, Blogger menambah stylesheet bawaan.
- `all-head-content` menyisipkan meta standar Blogger (canonical, og default,
  dll.). Banyak tema tetap memakainya lalu menimpa seperlunya.
- Selalu pertahankan keempat namespace (`xmlns`, `b`, `data`, `expr`).

## 2. Aturan XML yang wajib dipatuhi

- Semua tag ditutup: `<br/>`, `<meta .../>`, atau `<div></div>`.
- Atribut memakai kutip (`'` atau `"`), konsisten.
- Escape karakter: `&amp;` untuk `&`, `&lt;` `&gt;` bila perlu di teks.
  **Jebakan umum:** `&&` di JS dan `&` di URL/query CSS/HTML memecah XML.
- JS/CSS mentah yang mengandung `&`, `<`, `>` aman dibungkus `<![CDATA[ ... ]]>`.
  Tapi perhatikan: isi `b:skin` adalah CSS + markup Variable Blogger (bukan
  CDATA murni di beberapa kasus) — praktik umum: `b:skin><![CDATA[ ... ]]></b:skin>`
  lalu taruh Variable definitions di dalam komentar khusus (lihat
  `theme-designer-vars.md`).
- Jangan menaruh `--` di dalam komentar XML.

## 3. `<b:skin>` dan `<b:template-skin>`

- `<b:skin><![CDATA[ ... ]]></b:skin>`: CSS utama tema (yang tampil di blog).
  Di sinilah **Variable definitions** diletakkan (di dalam `/* <Group> ... */`
  komentar khusus) agar muncul di Theme Designer.
- `<b:template-skin><![CDATA[ ... ]]></b:template-skin>` (opsional): CSS untuk
  tampilan Tata Letak (Layout editor) di dashboard, bukan untuk halaman blog.

## 4. Section, widget, includable

Hierarki ketat:

```
b:section (wadah/layout) 
  └─ b:widget (unit konten/fungsi)
       └─ b:includable (template render)
            └─ (markup, b:if, b:loop, data:*, b:include ...)
```

### b:section
```xml
<b:section id='sidebar' class='sidebar' name='Sidebar' showaddelement='yes' maxwidgets=''>
  <!-- widget di sini -->
</b:section>
```
- `id` wajib, unik, huruf/angka (jadi class CSS juga). Jangan pakai spasi.
- `showaddelement='yes'|'no'` — bolehkah user tambah gadget via Layout.
- `maxwidgets` opsional. `growth='horizontal'|'vertical'` opsional.
- Section **tidak boleh** bersarang di section/widget.

### b:widget
```xml
<b:widget id='HTML1' locked='false' title='Tentang' type='HTML' visible='true' version='2'>
  <b:widget-settings> ... </b:widget-settings>
  <b:includable id='main'> ... </b:includable>
</b:widget>
```
- `id` = tipe + angka, unik global (mis. `Blog1`, `Header1`, `Label1`). **Jangan
  ubah id widget existing** saat modifikasi tema.
- `type`: `Blog`, `Header`, `HTML`, `Text`, `Image`, `LinkList`, `Label`,
  `PopularPosts`, `BlogArchive`, `Profile`, `ContactForm`, `BlogSearch`,
  `PageList`, `FeaturedPost`, `Attribution`, dll.
- `locked='true'` mencegah pemindahan/penghapusan mudah.
- `version='2'` memakai markup widget generasi baru (direkomendasikan untuk
  widget yang mendukung).
- Widget kosong (self-closing) memakai default includable bawaan Blogger — cara
  paling aman untuk widget standar seperti `Blog1`.

### b:includable
```xml
<b:includable id='main' var='this'>
  ... markup ...
</b:includable>
```
- `id='main'` adalah entry point widget. Bisa definisikan includable lain dan
  panggil dengan `<b:include name='nama' data='obj'/>`.
- `var` memberi nama variabel data konteks.

## 5. Kontrol alur & ekspresi

```xml
<b:if cond='data:view.isPost'>
  ... post tunggal ...
<b:elseif cond='data:view.isHomepage'/>
  ... beranda ...
<b:else/>
  ... lainnya ...
</b:if>

<b:loop values='data:posts' var='post'>
  <h2><data:post.title/></h2>
</b:loop>

<!-- include includable lain -->
<b:include name='post' data='post'/>

<!-- alias/rename data -->
<b:with value='data:post.labels' var='labels'> ... </b:with>

<!-- cetak nilai -->
<data:post.title/>
<data:post.title.escaped/>

<!-- atribut dinamis -->
<a expr:href='data:post.url' expr:title='data:post.title'>
  <img expr:src='data:post.thumbnailUrl' expr:alt='data:post.title'/>
</a>

<!-- class dinamis -->
<div expr:class='data:view.isHomepage ? "home" : "page"'>...</div>
```

Operator di `cond/expr`: `== != < > <= >= and or not`, `?:` (ternary),
`+` (gabung string), `contains`, `has`, `in` (tergantung konteks). Fungsi umum:
`resizeImage(url, size, ratio)`, `escape(str)`, `jsEsc(str)`.

## 6. Markup bersyarat di root (body class)

Pola berguna untuk styling per-halaman:

```xml
<body>
  <b:class cond='data:view.isHomepage' name='is-home'/>
  <b:class cond='data:view.isPost' name='is-post'/>
  <b:class cond='data:view.isPage' name='is-page'/>
  <b:class cond='data:view.isLabelSearch' name='is-label'/>
  <b:class cond='data:view.isSearch and !data:view.isLabelSearch' name='is-search'/>
  <b:class cond='data:view.isArchive' name='is-archive'/>
  <b:class cond='data:view.isError' name='is-404'/>
  ...
</body>
```
`b:class` menambah class ke elemen induknya secara kondisional.

## 7. Praktik aman

- Bungkus JS yang memakai `&&`, `<`, `>` dalam `//<![CDATA[` ... `//]]>` atau
  pindahkan ke file JS eksternal.
- Untuk URL dengan `&` di atribut, tulis `&amp;`.
- Hindari mengandalkan struktur internal default includable yang rapuh; bila
  override includable widget `Blog`, salin dari versi default yang sesuai lalu
  ubah seperlunya.
- Uji render di Blogger sungguhan: pratinjau lokal hanya memvalidasi XML, bukan
  output akhir engine Blogger.

# Anatomi Template XML Blogger

## 1. Kerangka dokumen

Template Blogger adalah **XML**. Kerangka minimal modern (versi 3):

```xml
<?xml version="1.0" encoding="UTF-8" ?>
<!DOCTYPE html>
<html b:css='false' b:js='false' b:layoutsVersion='3' b:defaultwidgetversion='2' b:responsive='true'
      expr:dir='data:blog.languageDirection' expr:lang='data:blog.locale'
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

Catatan Penting (`b:layoutsVersion='3'`, `b:defaultwidgetversion='2'`, `b:responsive='true'`):

- **`b:layoutsVersion='3'`**: atribut root modern. Menyatakan penggunaan fitur widget versi 2 (`version='2'`) dan `b:include` dengan `data` beserta `imageSizes`/`imageRatio`. Template Contempo (2018) dan starter minimal menggunakan atribut ini. **Jika dihapus**, Blogger akan menggunakan fallback versi 1 dan beberapa `b:include` modern (`responsiveImage`) mungkin tidak berfungsi sebagaimana mestinya.
- **`b:defaultwidgetversion='2'`**: direkomendasikan untuk semua widget (`type='Blog'`, `type='Header'`, dst.). Widget versi 1 masih berfungsi tapi tidak akan memperoleh fitur baru seperti `b:include data='{...}' name='responsiveImage'`.
- **`b:responsive='true'`**: menandakan tema responsif; digunakan oleh engine Blogger untuk mengaktifkan kelas CSS dan perilaku responsif bawaan.

### `b:defaultmarkup` / `b:defaultmarkups`

- **`b:defaultmarkup type='Blog'`** (dan tipe widget lainnya): menyediakan markup default untuk widget tersebut. Dapat diletakkan di dalam `<b:widget>` untuk *patch* atau *override* selective — bagian yang tidak ditulis tetap pakai default Blogger.
- **`b:defaultmarkups`**: koleksi dari beberapa `b:defaultmarkup`. Berguna bila ingin mengganti perilaku beberapa tipe widget sekaligus tanpa menimpa seluruh includable.
- **Pola ringkas:**
  ```xml
  <b:widget id='Blog1' locked='true' title='Posting Blog' type='Blog' version='2'>
    <b:defaultmarkup type='Blog'>
      <b:if cond='data:view.isMultipleItems'>
        <div class='post-list'>
          <b:loop values='data:posts' var='post'>
            <b:include name='postCard' data='post'/>
          </b:loop>
        </div>
      <b:else/>
        <b:loop values='data:posts' var='post'>
          <b:include name='postFull' data='post'/>
        </b:loop>
      </b:if>
    </b:defaultmarkup>
  </b:widget>
  ```
- **Catatan:** kebanyakan tema cukup pakai `version='2'` dan override includable `main`; `b:defaultmarkup` adalah opsi *advanced* untuk *patch* selective.

## 2. Aturan XML yang wajib dipatuhi

- Semua tag ditutup: `<br/>`, `<meta .../>`, atau `<div></div>`.
- Atribut memakai kutip (`'` atau `"`), konsisten.
- Escape karakter: `&amp;` untuk `&`, `&lt;` `&gt;` bila perlu di teks.
- **Jebakan umum:** `&&` di JS dan `&` di URL/query CSS/HTML memecah XML.
- JS/CSS mentah yang mengandung `&`, `<`, `>` aman dibungkus `<![CDATA[ ... ]]>`.
  Tapi perhatikan: isi `b:skin` adalah CSS + markup Variable Blogger (bukan
  CDATA murni di beberapa kasus) — praktik umum: `b:skin><![CDATA[ ... ]]></b:skin>`
  lalu taruh Variable definitions di dalam komentar khusus (lihat
  `theme-designer-vars.md`.
- Jangan menaruh `--` di dalam komentar XML.

## 3. `<b:skin>` dan `<b:template-skin>`

- `<b:skin><![CDATA[ ... ]]></b:skin>`: CSS utama tema (yang tampil di blog).
  Di sinilah **Variable definitions** dilekatkan (di dalam `/* <Group> ... */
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

## 7. Kontrol alur canggih: `b:switch`, `b:case`, `b:default`, `b:eval`, `b:with`

```xml
<!-- b:switch/multi-way cond -->
<b:switch cond='data:view.pageType'>
  <b:case cond='data:view.isHomepage'>
    ... tampilan beranda ...
  <b:case cond='data:view.isPost'>
    ... tampilan post tunggal ...
  <b:default/>
    ... lainnya ...
</b:switch>

<!-- b:eval: evaluate expression (hati-hati) -->
<b:eval expr='data:post.title + " - ' + data:blog.title' var='pageTitle'/>

<!-- b:with: alias data -->
<b:with value='data:post.labels' var='labels'>
  <b:loop values='var.labels' var='label'>
    <a expr:href='data:label.url' rel='tag'><data:label.name/></a>
  </b:loop>
</b:with>
```

Operator di `cond/expr`: `== != < > <= >= and or not`, `?:` (ternary),
`+` (gabung string), `contains`, `has`, `in` (tergantung konteks). Fungsi umum:
`resizeImage(url, size, ratio)`, `escape(str)`, `jsEsc(str)`.

## 8. Praktik aman

- Bungkus JS yang memakai `&&`, `<`, `>` dalam `//<![CDATA[` ... `//]]>` atau
  pindahkan ke file JS eksternal.
- Untuk URL dengan `&` di atribut, tulis `&amp;`.
- Hindari mengandalkan struktur internal default includable yang rapuh; bila
  override includable widget `Blog`, salin dari versi default yang sesuai lalu
  ubah seperlunya.
- Uji render di Blogger sungguhan: pratinjau lokal hanya memvalidasi XML, bukan
  output akhir engine Blogger.

## 9. Mengedit template secara terprogram (aman)

### Line endings
- Blogger templates banyak memakai **CRLF (`\r\n`)**. Backup dulu
  (`nama.backup.xml`); restore + re-apply kalau diff jadi seluruh file.
- Saat mengedit dengan Python:
  ```python
  with open(path, encoding='utf-8', newline='') as f: s = f.read()
  # ... replacements ...
  with open(path, 'w', encoding='utf-8', newline='') as f: f.write(s)
  ```
  Kalau perlu normalisasi, hanya `(?<!\r)\n` → `\r\n`, jangan replace `\n`
  polos kalau file sudah CRLF (dapat jadi `\r\r\n`). Kalau file LF, jangan
  konversi ke CRLF tanpa perlu.
- Pastikan no-op diff: `diff backup modified` harus hanya menampilkan perubahan
  yang dimaksud. Full-file diff sering hanya karena line-ending.
- Inserted `\n` di dalam string kalau file CRLF, konversi `eol()`:
  `def eol(x): return x.replace('\n', '\r\n')`. 

### Tempat sisipkan
- **CSS `b:skin`:** sisipkan sebelum penutup `]]></b:skin>`. Sesuaikan `\n`
  vs `\r\n`. 
- **Body akhir Blogger:** Blogger menyimpan penutup dalam bentuk
  `&lt;!--</body>--&gt;&lt;/body&gt;`. Sisipkan **sebelum**
  `&lt;!--</body>--&gt;&lt;/body&gt;`. 
  - **Jangan** pakai `s.rfind('</body>')` buta — bisa menyasar `</body>` yang
    berada di dalam `&lt;!--...--&gt;`. 
  - Bentuk `&lt;!--</body>--&gt;` adalah escaped `<!--</body>-->`. Blogger
    mengeluarkan `<!--</body>--></body>`. 
  - Seluruh `<html>...` kadang dibungkus `<b:with>`. 
- Cek `repr(s[-300:])` atau `repr(s[i-50:i+100])`.

### Discovery struktur template
- `<b:widget id='Blog1'>...</b:widget>` di template simpanan bisa **kosong**
  (default Blogger akan mengisi); jangan menilai includable hanya dengan scan
  di dalam `Blog1`. 
- Custom includables widget `Blog` sering berada di
  **`<b:defaultmarkup type='Blog'>`**. Patch `singlePost`, `staticPage`,
  `postBodySingle`, `shareButtons`, `postMetaSingle`, `postTitleSingle`, dll. 
- Widget `HTML` di template simpanan sering tidak membawa `<data:content>`
  content; user mengisi di Tata Letak. Slot `HTML1` kosong + `<data:content/>`
  harus tetap dipertahankan.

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


## 8. Mengedit template secara terprogram (aman)

### Line endings
- Blogger templates banyak memakai **CRLF (`\r\n`)**. Backup dulu
  (`nama.backup.xml`); restore + re-apply kalau diff jadi seluruh file.
- Saat mengedit dengan Python:
  ```python
  with open(path, encoding='utf-8', newline='') as f: s = f.read()
  # ... replacements ...
  with open(path, 'w', encoding='utf-8', newline='') as f: f.write(s)
  ```
  Kalau perlu normalisasi, hanya `(?<!\r)\n` → `\r\n`, jangan replace `\n`
  polos kalau file sudah CRLF (dapat jadi `\r\r\n`). Kalau file LF, jangan
  konversi ke CRLF tanpa perlu.
- Pastikan no-op diff: `diff backup modified` harus hanya menampilkan perubahan
  yang dimaksud. Full-file diff sering hanya karena line-ending.
- Inserted `\n` di dalam string kalau file CRLF, konversi `eol()`:
  `def eol(x): return x.replace('\n', '\r\n')`. 

### Tempat sisipkan
- **CSS `b:skin`:** sisipkan sebelum penutup `]]></b:skin>`. Sesuaikan `\n`
  vs `\r\n`. 
- **Body akhir Blogger:** Blogger menyimpan penutup dalam bentuk
  `&lt;!--</body>--&gt;&lt;/body&gt;`. Sisipkan **sebelum**
  `&lt;!--</body>--&gt;&lt;/body&gt;`. 
  - **Jangan** pakai `s.rfind('</body>')` buta — bisa menyasar `</body>` yang
    berada di dalam `&lt;!--...--&gt;`. 
  - Bentuk `&lt;!--</body>--&gt;` adalah escaped `<!--</body>-->`. Blogger
    mengeluarkan `<!--</body>--></body>`. 
  - Seluruh `<html>...` kadang dibungkus `<b:with>`. 
- Cek `repr(s[-300:])` atau `repr(s[i-50:i+100])`. 

### Discovery struktur template
- `<b:widget id='Blog1'>...</b:widget>` di template simpanan bisa **kosong**
  (default Blogger akan mengisi); jangan menilai includable hanya dengan scan
  di dalam `Blog1`. 
- Custom includables widget `Blog` sering berada di
  **`<b:defaultmarkup type='Blog'>`**. Patch `singlePost`, `staticPage`,
  `postBodySingle`, `shareButtons`, `postMetaSingle`, `postTitleSingle`, dll. 
- Widget `HTML` di template simpanan sering tidak membawa `<data:content>`
  content; user mengisi di Tata Letak. Slot `HTML1` kosong + `<data:content/>`
  harus tetap dipertahankan. 

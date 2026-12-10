# Kamus Data Tag & Ekspresi Blogger

Ringkasan tag data yang paling sering dipakai. Gunakan `data:` untuk mencetak,
`expr:` untuk atribut/kondisi. Variasi `.escaped` / `.jsEscaped` / `.jsonEscaped`
/ `.cssEscaped` dipakai sesuai konteks.

## 1. Konteks tampilan (`data:view`)

Dipakai untuk mendeteksi jenis halaman (paling andal di tema modern):

| Ekspresi | Benar ketika |
|---|---|
| `data:view.isHomepage` | beranda |
| `data:view.isPost` | halaman posting tunggal |
| `data:view.isPage` | halaman statis |
| `data:view.isLabelSearch` | halaman label |
| `data:view.search.label` | nama label (di halaman label) |
| `data:view.isSearch` | hasil pencarian (termasuk label) |
| `data:view.search.query` | kata kunci pencarian |
| `data:view.isArchive` | halaman arsip |
| `data:view.isError` | 404 |
| `data:view.isMultipleItems` | listing (home/label/search/arsip) |
| `data:view.isSingleItem` | satu item (post atau page) |
| `data:view.isPreview` | mode pratinjau |
| `data:view.title` | judul halaman saat ini |
| `data:view.description` | deskripsi halaman |
| `data:view.url` | URL kanonik halaman |
| `data:view.featuredImage` | gambar unggulan halaman (bila ada) |

`data:blog.pageType` (legacy, masih sering dipakai): `index`, `item`,
`static_page`, `archive`, `error_page`.

## 2. Blog (`data:blog` / `data:blog.*`)

| Tag | Isi |
|---|---|
| `data:blog.title` | judul blog |
| `data:blog.pageTitle` | judul halaman (blog + konteks) |
| `data:blog.url` | URL saat ini |
| `data:blog.homepageUrl` | URL beranda |
| `data:blog.canonicalUrl` | URL kanonik halaman saat ini |
| `data:blog.canonicalHomepageUrl` | URL kanonik beranda |
| `data:blog.blogId` | id numerik blog |
| `data:blog.locale` | locale (mis. `id`, `en`) |
| `data:blog.languageDirection` | `ltr` / `rtl` |
| `data:blog.isMobileRequest` | request mobile |
| `data:blog.metaDescription` | deskripsi blog |

Gunakan `<b:include data='blog' name='all-head-content'/>` di `<head>` untuk
meta standar otomatis.

## 3. Post (di dalam loop `data:posts`)

```xml
<b:loop values='data:posts' var='post'> ... </b:loop>
```

| Tag | Isi |
|---|---|
| `data:post.id` | id post |
| `data:post.title` | judul |
| `data:post.body` | isi HTML penuh |
| `data:post.snippet` | ringkasan teks |
| `data:post.url` | URL post |
| `data:post.link` / `data:post.url.canonical` | URL kanonik |
| `data:post.date` | tanggal terformat |
| `data:post.lastUpdated` | tanggal diperbarui |
| `data:post.author.name` | nama penulis |
| `data:post.author.profileUrl` | URL profil penulis |
| `data:post.author.authorPhoto.image` | foto penulis |
| `data:post.thumbnailUrl` | URL thumbnail (bisa kosong) |
| `data:post.featuredImage` | gambar unggulan |
| `data:post.labels` | daftar label (loop) |
| `data:post.numberOfComments` | jumlah komentar |
| `data:post.hasComments` | ada komentar? |
| `data:post.allowComments` | komentar diizinkan? |
| `data:post.commentsUrl` | URL komentar |
| `data:post.labels` | label (loop: `label.name`, `label.url`) |

Thumbnail dengan ukuran tertentu:
```xml
<!-- resizeImage(url, size, ratio) ; ratio "1:1" utk kotak, "4:3" dst. -->
<img expr:src='resizeImage(data:post.featuredImage, 800, "16:9")'
     expr:alt='data:post.title'/>
<!-- fallback bila tak ada gambar -->
<b:if cond='data:post.featuredImage'>
  <img expr:src='resizeImage(data:post.featuredImage, 600, "4:3")' expr:alt='data:post.title'/>
<b:else/>
  <img src='https://via.placeholder.com/600x450?text=No+Image' alt='No image'/>
</b:if>
```

Label post:
```xml
<b:loop values='data:post.labels' var='label'>
  <a expr:href='data:label.url' rel='tag'><data:label.name/></a>
</b:loop>
```

## 4. Komentar

Di dalam widget Blog, data komentar tersedia saat `data:view.isPost` /
`data:view.isPage`. Pola modern (v2) memakai includable `comments` bawaan;
override hanya bila perlu kustomisasi besar. Akses umum:

- `data:post.comments` — daftar komentar
- `data:comment.author`, `data:comment.body`, `data:comment.timestamp`,
  `data:comment.id`, `data:comment.inReplyTo`

Untuk kebanyakan tema, biarkan includable komentar default widget Blog versi 2
agar fitur login/reply/threaded Blogger tetap berfungsi.

## 5. Widget umum

### Header (`type='Header'`)
`data:title`, `data:description`, `data:imagePlacement`, `data:sourceUrl`
(logo), `data:width`, `data:height`.

### BlogSearch (`type='BlogSearch'`)
`data:view.isSearch`, `data:view.search.query`. Form pencarian:
```xml
<form expr:action='data:blog.searchUrl' method='get'>
  <input name='q' expr:value='data:view.search.query' placeholder='Cari...'/>
  <button type='submit'>Cari</button>
</form>
```

### Label (`type='Label'`)
`data:labels` (loop) → `label.name`, `label.url`, `label.count`.

### BlogArchive (`type='BlogArchive'`)
Gunakan default includable; struktur data hierarkis (tahun/bulan).

### PopularPosts (`type='PopularPosts'`)
`data:posts` dengan field mirip post (title, url, thumbnailUrl, snippet).

### LinkList / PageList
`data:links` → `link.name`, `link.target`.

## 6. Navigasi halaman (pagination)

Di widget Blog (v2) biasanya lewat includable `postPagination`/`nextPageLink`/
`previousPageLink`. Manual:
```xml
<b:if cond='data:newerPageUrl'>
  <a expr:href='data:newerPageUrl'>Postingan Lebih Baru</a>
</b:if>
<b:if cond='data:olderPageUrl'>
  <a expr:href='data:olderPageUrl'>Postingan Lebih Lama</a>
</b:if>
```
`data:blog.homepageUrl` untuk tautan beranda.

## 7. Ekspresi berguna

```xml
<!-- gabung string -->
<data:blog.pageTitle + ' - Situs Saya'/>

<!-- ternary -->
expr:class='data:post.featuredImage ? "has-thumb" : "no-thumb"'

<!-- cek ada label -->
<b:if cond='data:post.labels'> ... </b:if>

<!-- resize gambar -->
resizeImage(data:post.featuredImage, 1200, "16:9")

<!-- escape untuk atribut/JS -->
data:post.title.escaped
data:post.title.jsEscaped
```

## 8. `b:message` (i18n)

Blogger menyediakan pesan lokal:
```xml
<b:message name='messages.home'/>
<b:message name='messages.olderPosts'/>
<b:message name='messages.newerPosts'/>
```
Berguna bila ingin tema mengikuti bahasa blog; atau tulis string Indonesia
langsung jika target hanya Indonesia.

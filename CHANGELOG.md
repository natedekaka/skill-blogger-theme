# Changelog

Catatan perubahan penting pada skill ini. Format sederhana, terbaru di atas.

## [0.2.0] - 2026-12-11

### Diperbarui
- `SKILL.md`: integrasi status platform & workflow verifikasi terkini.
- `references/platform-status.md`: file baru — status platform Blogger (image storage, GData API, FollowByEmail, layouts version, Theme Designer `$(...)` vs legacy, `data:post.featuredImage` sebagai objek, `b:defaultmarkup`, `b:switch`/`b:case`/`b:default`/`b:eval`/`b:with`, SEO/performa 2026, last verified discipline).
- `references/anatomy.md`: ditambahkan `b:layoutsVersion='3'`, `b:defaultwidgetversion='2'`, `b:responsive='true'`, `b:defaultmarkup`, `b:switch`/`b:case`/`b:default`/`b:eval`/`b:with`, `data:post.featuredImage` sebagai objek besine properti `.isYoutube`/`.youtubeMaxResDefaultUrl`.
- `references/data-tags.md`: perbaikan `data:post.featuredImage` (objek bukan string), penambahan `b:eval`/`b:with`/`b:switch`, catatan `resizeImage` hati-hati dengan objek.
- `references/widgets.md`: penambahan `version='2'` wajib untuk widget, `b:defaultmarkup`, pola `responsiveImage` dengan `data:post.featuredImage`, catatan `b:switch`/`b:case`.
- `references/seo-performance.md`: updated dengan SEO/performa 2026 (fetchpriority, aspect-ratio, content-visibility, GDPR/Google Fonts, WCAG 2.2, schema limitations, `data:post.featuredImage` sebagai objek).
- `references/theme-designer-vars.md`: penambahan catatan `$(...)` hanyalah di dalam `b:skin`, peringatan legacy `$var`, duplikasi ke `var(--...)`.
- `references/troubleshooting.md`: penambahan checklist verifikasi platform & catatan last verified.
- `templates/starter-minimal.xml`: ditambahkan atribut root modern `b:layoutsVersion='3'`, `b:defaultwidgetversion='2'`, `b:responsive='true'`, Open Graph & Twitter card dengan `data:post.featuredImage` sebagai objek besine properti `.isYoutube`/`.youtubeMaxResDefaultUrl`.
- `references/troubleshooting.md`: penambahan kategori "Pitfalls terverifikasi".

### Ditambahkan
- `references/platform-status.md`: status platform Blogger terverifikasi (image storage domain, GData API v2 sunset 30 Sep 2024, FollowByEmail removal Juli 2021, layouts version, Theme Designer sintaks, `data:post.featuredImage` sebagai objek, SEO 2026 discipline, last verified).
- `CHANGELOG.md`: catat versi 0.2.0 dan perubahan dari versi 0.1.0.

### Perbaikan
- `README.md`: ditambahkan referensi ke `references/platform-status.md` dan catatan last verified.
- `templates/starter-minimal.xml`: atribut root modern dan Open Graph/Twitter card dengan handling `data:post.featuredImage` sebagai objek YouTube/non-YouTube.

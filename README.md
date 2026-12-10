# skill-blogger-theme

Skill agent untuk **membuat dan memodifikasi template tema Blogger/Blogspot** (format XML).  
Skill ini bersifat universal (bisa dipasang di PC/laptop mana pun) dan dirancang untuk **terus berkembang**.

> "Tema Blogger" di sini maksudnya: **template tema Blogger** — file XML yang dipasang lewat **Tema → Edit HTML** / **Cadangkan & Pulihkan** di Blogger.

## Apa yang bisa dilakukan skill ini

- Membuat **template tema Blogger dari nol** (mulai dari kerangka valid).
- **Memodifikasi / debug** template tema Blogger yang sudah ada (tanpa merusak widget/id).
- Menyusun struktur XML Blogger: `b:skin`, `b:section`, `b:widget`, `b:includable`, `b:if/b:loop`, `data:` / `expr:`.
- Membuat **Variable definitions** agar warna/font bisa diatur lewat **Theme Designer**.
- Layout responsif (mobile-first), halaman index/item/static page/label/search/archive/404.
- SEO dasar: title/description dinamis, canonical, Open Graph, schema.org.
- Performa & aksesibilitas dasar: lazyload gambar, heading rapi, skip link.
- Fitur umum (snippet siap pakai): dark mode, daftar isi (TOC), breadcrumb, related posts, tombol share.
- Menerjemahkan **referensi gaya** (URL/screenshot) menjadi template Blogger (gaya ditiru, aset/merek tidak disalin).

## Isi repositori

```text
.
├── SKILL.md                        # Instruksi utama skill (workflow + aturan)
├── README.md                       # Dokumen ini
├── CHANGELOG.md                    # Riwayat perkembangan
├── LICENSE                         # MIT
├── install.sh                      # Pemasang Linux/macOS
├── install.ps1                     # Pemasang Windows (PowerShell)
├── references/                     # Referensi teknis Blogger
│   ├── anatomy.md                  # Anatomi XML Blogger
│   ├── data-tags.md                # Kamus data tag/ekspresi
│   ├── widgets.md                  # Widget & pola layout
│   ├── theme-designer-vars.md      # Variable definitions (Theme Designer)
│   ├── seo-performance.md          # SEO & performa
│   ├── troubleshooting.md          # Error umum & checklist verifikasi
│   └── platform-status.md          # Status platform Blogger (last verified) — BARU
├── templates/
│   └── starter-minimal.xml         # Kerangka tema minimal yang valid (ditengahi atribut root modern)
└── assets/
    └── snippets/                   # Potongan fitur siap pakai
        ├── dark-mode.xml
        ├── toc.xml
        ├── breadcrumb.xml
        ├── related-posts.xml
        ├── share-buttons.xml
        ├── lazyload-images.xml
        └── schema-jsonld-post.xml
        ├── accordion-aria.xml
        ├── faq-schema-jsonld.xml
        ├── print-button.xml
        ├── reading-progress.xml
        ├── responsive-table-lazy-iframe.xml
        ├── share-buttons-extra.xml
        └── social-links.xml
```

## Prasyarat

- **Git** terpasang.
- Sebuah **coding agent** yang mendukung skill berbasis folder berisi `SKILL.md`
  (contoh: OpenCode dan agent lain yang membaca folder skills). Skill ini adalah
  kumpulan instruksi + referensi (bukan aplikasi yang dijalankan sendiri).

## Cara pasang (mudah)

Pilih salah satu cara berikut. Tujuannya: folder skill ini berada di
`~/.agents/skills/blogger-theme` (lokasi standar yang dipakai banyak agent).

### Opsi A — Paling mudah (Linux / macOS)

Buka Terminal, lalu jalankan:

```bash
git clone https://github.com/natedekaka/skill-blogger-theme.git ~/.agents/skills/blogger-theme
```

Selesai. Lalu **mulai ulang / reload session agent** Anda agar skill terbaca.

### Opsi B — Pakai skrip pemasang (Linux / macOS)

```bash
git clone https://github.com/natedekaka/skill-blogger-theme
cd skill-blogger-theme
./install.sh
```

Skrip akan memasang skill ke `~/.agents/skills/blogger-theme` (default: symlink,
bisa juga mode copy — lihat `./install.sh --help`).

### Opsi C — Windows (PowerShell)

Buka PowerShell, lalu jalankan:

```powershell
git clone https://github.com/natedekaka/skill-blogger-theme.git $env:USERPROFILE\.agents\skills\blogger-theme
```

Atau pakai skrip pemasang:

```powershell
git clone https://github.com/natedekaka/skill-blogger-theme
cd skill-blogger-theme
.\install.ps1
```

Setelah itu **mulai ulang / reload session agent**.

### Opsi D — Untuk OpenCode (opsional, bila perlu di-link eksplisit)

Jika agent OpenCode Anda membaca skills dari `~/.config/opencode/skills/`, buat
tautan ke skill yang sudah terpasang:

```bash
ln -s ~/.agents/skills/blogger-theme ~/.config/opencode/skills/blogger-theme
```

> Catatan: di beberapa setup, `~/.agents/skills` sudah cukup. Jika skill sudah
> terbaca, langkah ini tidak perlu.

## Cara memastikan skill terpasang

1. Pastikan file ini ada:
   - Linux/macOS: `~/.agents/skills/blogger-theme/SKILL.md`
   - Windows: `%USERPROFILE%\.agents\skills\blogger-theme\SKILL.md`
2. Buka agent Anda, lalu minta sesuatu seperti:
   - "Gunakan skill blogger-theme untuk membuat template tema Blogger personal yang minimal."
3. Agent seharusnya mengenali skill `blogger-theme` dan mulai dengan **mengajukan
   proposal dulu** sebelum menulis file.

## Cara pakai (contoh prompt)

- "Buatkan template tema Blogger gaya blog personal minimal, responsif, ada dark mode."
- "Saya punya file tema Blogger `theme.xml`. Tambahkan TOC otomatis dan tombol share."
- "Tiru gaya halaman ini (URL/screenshot) menjadi template tema Blogger."
- "Tema Blogger saya error saat disimpan, bantu debug file `theme.xml`."

> Skill ini memang dirancang untuk **mengusulkan dulu** (struktur section/widget,
> fitur, file yang disentuh) lalu menunggu persetujuan Anda sebelum mengeksekusi.

## Cara update

Masuk ke folder skill, lalu tarik pembaruan:

```bash
cd ~/.agents/skills/blogger-theme
git pull
```

Jika Anda memasang dengan mode copy (bukan clone langsung ke folder skills),
jalankan ulang `install.sh` / `install.ps1` setelah `git pull` di folder repo sumber.

## Cara uninstall

Hapus folder/symlink skill:

Linux/macOS:
```bash
rm -rf ~/.agents/skills/blogger-theme
# jika tadi membuat symlink OpenCode:
rm -f ~/.config/opencode/skills/blogger-theme
```

Windows (PowerShell):
```powershell
Remove-Item -Recurse -Force "$env:USERPROFILE\.agents\skills\blogger-theme"
```

## Batasan penting

- Skill ini khusus **template Blogger/Blogspot (XML)**, bukan WordPress / static site generator.
- Render akhir template ditentukan engine Blogger. Selalu uji dengan **Preview** /
  pasang di **blog percobaan** sebelum dipakai di blog utama.
- Saat modifikasi tema existing, selalu **backup** dulu (Tema → Cadangkan).

## Berkontribusi / mengembangkan

Skill ini sengaja dibuat modular agar mudah berkembang:

1. **Tambah pengetahuan:** buat/ubah file di `references/`.
2. **Tambah pola siap pakai:** taruh snippet di `assets/snippets/`.
3. **Perbaiki kerangka dasar:** perbarui `templates/starter-minimal.xml`.
4. **Ubah alur kerja:** perbarui `SKILL.md` (jaga aturan keras & prinsipnya).
5. Catat perubahan di `CHANGELOG.md`.

Saran kontribusi yang berguna:
- variasi template starter (magazine, tutorial, landing),
- snippet fitur (komentar modern, dark mode berbasis class Blogger, widget populer kustom),
- panduan migrasi tema lama ke layout v3,
- perbaikan kompatibilitas/aksesibilitas.

## Lisensi

MIT — lihat [LICENSE](./LICENSE).
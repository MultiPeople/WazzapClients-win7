# WazzapClients untuk Windows 7

Repository ini mengikuti rilis [Chomosuke9/WazzapClients](https://github.com/Chomosuke9/WazzapClients)
dan mem-build-nya untuk Windows 7 (64-bit). Yang dipakai dari sini hanya folder `win7/`
dan `.github/workflows/win7.yml`: kode aplikasinya selalu diambil dari tag rilis di
repository asli, jadi salinan kode lain di sini boleh ketinggalan.

## Alurnya

Setiap 6 jam, workflow **Windows 7 release** mengecek rilis terbaru di repository asli.
Kalau belum ada di sini, ia:

1. mengambil kode rilis itu dan menjalankan `prepare.sh`,
2. menjalankan tes dan build dengan Go untuk Windows 7 (`go.env`),
3. menandatangani hasilnya dan membuat **draft release** dengan nomor versi yang sama,
4. menyebut @Chomosuke9 di komentar commit, supaya ada email.

Aplikasi di laptop baru melihat update setelah draft-nya di-**Publish**. Kalau ada
langkah yang gagal, tidak ada yang dirilis dan GitHub mengirim email.

Supaya langsung terbit tanpa dicoba dulu, buat variable `AUTO_PUBLISH` berisi `true` di
**Settings > Secrets and variables > Actions > Variables**.

Mem-build versi tertentu: **Actions > Windows 7 release > Run workflow**. Draft yang sudah
ada harus dihapus dulu kalau mau dibuat ulang.

## Isi folder ini

| File | Isi |
| --- | --- |
| `gio.patch` | Perubahan Gio untuk Windows 7: mouse tanpa WM_POINTER, gambar lewat CPU kalau GPU tidak didukung. Dipasang setelah `patches/gio.patch` |
| `prepare.sh` | Memasang patch, dan mengarahkan update ke repository ini dengan kuncinya |
| `update-key.pub` | Kunci publik update; pasangannya adalah secret `RELEASE_SIGNING_KEY` |
| `go.env` | Versi dan checksum [go-legacy-win7](https://github.com/thongtech/go-legacy-win7) |
| `checkexe.py` | Memastikan exe bisa dibuka di Windows 7 |

## Kalau gagal

- **`gio.patch` tidak cocok lagi** (Gio atau patch aslinya berubah di tempat yang sama):
  perbaiki di `third_party/gio`, lalu buat ulang `gio.patch`.
- **Go terlalu lama** ("requires go >= ..."): naikkan versi dan checksum di `go.env`.

## Kunci

Simpan cadangan kunci privatnya. Kalau hilang, aplikasi yang sudah terpasang menolak semua
update berikutnya dan harus dipasang ulang dengan tangan.

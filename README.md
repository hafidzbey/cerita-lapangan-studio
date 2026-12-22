<p align="center">
  <img src="assets/logo.svg" alt="CeritaLapangan Studio logo" width="640">
</p>

<h1 align="center">CeritaLapangan Studio</h1>
<p align="center"><strong>Riset cerita olahraga, jadi naskah dokumenter.</strong></p>
<p align="center">
  <img alt="Status" src="https://img.shields.io/badge/status-planned%20wave%203-991B1B">
  <img alt="Founder" src="https://img.shields.io/badge/founder-Abdulloh%20Hafidz-111827">
</p>

## Status

**Planned — Wave 3, belum dibangun.** Repo ini berisi logo, brand detail, dan rencana produk. Studio ini tidak menyediakan footage/foto berlisensi. Belum ada user atau penjualan.

Repo ini saat ini berisi logo, brand detail, dan rencana produk. Kode menyusul setelah tahap build/QA produk ini selesai — tidak ada fitur yang diklaim live.

## Masalah

Kreator olahraga kecil tidak punya tim riset. Cerita atlet dan pertandingan tersebar, menyusun outline sinematik memakan waktu, dan recap skor tidak membangun penonton setia.

## Untuk siapa

Kreator konten olahraga Indonesia, termasuk SportsDecoded dan Tennis Story TV sebagai user pertama.

## Flow MVP

1. Pilih topik, atlet, atau pertandingan.
2. Riset terstruktur dari sumber publik dengan sitasi.
3. Outline dokumenter dan draft script Bahasa Inggris/Indonesia.
4. Daftar shot dan kebutuhan aset berlisensi per episode.

## Fitur & arah produk

- Riset bersumber — setiap klaim script wajib punya rujukan.
- Outline sinematik, bukan recap skor.
- Checklist aset dan lisensi agar kreator tidak asal pakai footage.

## Roadmap

- [ ] Dipakai sendiri untuk episode SportsDecoded berikutnya.
- [ ] MVP riset → outline → script → daftar aset.
- [ ] Paket kreator dan tim kecil.

## Catatan stack produk ini

Belum ada kode. Target: riset terstruktur bersitasi, generator outline/script, manajemen episode.

## Tech Stack & Architecture

> Status jujur: bagian ini adalah **arsitektur target / rencana integrasi**. Kode di repo ini belum tentu sudah memakai stack di bawah — lihat bagian Status untuk kondisi sebenarnya. Tidak ada klaim integrasi yang belum terjadi.

| Lapisan | Pilihan target | Catatan |
|---|---|---|
| Frontend | Next.js + TypeScript | App Router, server components bila cocok |
| UI | shadcn/ui + Tailwind CSS | Komponen dimiliki sendiri di repo, bukan black box |
| Autentikasi | Better Auth (pilihan utama) | Clerk dicatat sebagai alternatif bila kebutuhan berubah |
| Backend & data | Supabase (Postgres + Storage) | Row Level Security wajib aktif di semua tabel user |
| Deploy | Vercel dan/atau Cloudflare | Dipilih per produk berdasarkan kebutuhan edge/storage |
| Email transaksional | Resend (rencana) | Hanya setelah domain pengirim terverifikasi |

Kode integrasi Supabase sudah ada di repo ini dan siap dihubungkan nanti: `src/lib/supabase/client.ts` (browser client, anon key, aman mode demo tanpa env), `src/lib/supabase/server.ts` (server client, service role hanya di server), `src/lib/env.ts` (validasi env: demo vs production), dan `supabase/migrations/0001_init.sql` (tabel inti produk ini + `owner_id` + RLS default-deny + policy owner-only). Langkah menghubungkan project ada di [docs/SUPABASE.md](docs/SUPABASE.md). **Belum ada project Supabase live yang terhubung ke repo ini.**

Prinsip: rahasia hanya lewat environment variables (lihat `.env.example`, tanpa nilai), tidak ada secret di repo, dan setiap tabel Supabase yang menyimpan data user wajib RLS sebelum dipakai produksi.

## Brand

| Elemen | Detail |
|---|---|
| Nama | CeritaLapangan Studio (working title — menunggu cek brand/trademark final sebelum peluncuran komersial) |
| Tagline | Riset cerita olahraga, jadi naskah dokumenter. |
| Logo | `assets/logo.svg` — mark geometris original + wordmark, terbaca di ukuran kecil |
| Warna utama | `#991B1B` |
| Warna aksen | `#FACC15` |
| Warna latar lembut | `#FEF2F2` |
| Tipografi | Headline: sans kondensasi tebal ala poster pertandingan. Body: Inter. Aksen angka besar untuk statistik bersumber. |
| Voice/tone | Sinematik dan faktual. Cerita besar diceritakan dengan sumber yang bisa dicek, tanpa mengarang. |

## Founder

Dibangun oleh **Abdulloh Hafidz** (Hafidz Dev) — full-stack developer & SEO dari Indonesia.
Portfolio: [abdullohhafidz.web.id](https://abdullohhafidz.web.id)

Produk ini bagian dari portofolio 10 produk yang dibangun bertahap dengan prinsip:
produk benar-benar dipakai user nyata dulu, baru fitur dan credit menyusul.
Angka user/penjualan hanya dilaporkan apa adanya — nol disebut nol.

## Lisensi

All rights reserved — prototype, not open source. Kode dan brand di repo ini milik Abdulloh Hafidz; repo publik untuk transparansi build-in-public, bukan lisensi penggunaan.

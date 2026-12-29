# Absensi Coffeeshop

Sistem absensi karyawan mobile-first untuk coffeeshop. Menggabungkan QR pribadi, selfie live, GPS, jadwal shift, validasi jam kerja, serta dashboard admin dalam satu aplikasi.

[![Next.js](https://img.shields.io/badge/Next.js-16-black?logo=next.js)](https://nextjs.org)
[![React](https://img.shields.io/badge/React-19-149eca?logo=react)](https://react.dev)
[![Supabase](https://img.shields.io/badge/Supabase-Postgres%20%2B%20Storage-3ecf8e?logo=supabase)](https://supabase.com)
[![Deploy](https://img.shields.io/badge/deploy-Vercel-black?logo=vercel)](https://vercel.com)

## Fitur

### Karyawan

- Login melalui QR pribadi tanpa password.
- Selfie live sebagai bukti absensi.
- Validasi GPS, radius toko, akurasi lokasi, dan perangkat.
- Validasi jadwal masuk serta perhitungan keterlambatan.
- Validasi jam buka absen keluar.
- Status otomatis `LEMBUR` setelah jam keluar normal.
- Pengajuan izin, sakit, dan tukar shift.
- Tampilan mobile-first untuk Android, iPhone, dan browser modern.

### Admin / Owner

- Dashboard operasional toko.
- Kelola karyawan dan QR pribadi.
- Kelola jadwal shift:
  - Jam buka absen masuk.
  - Batas tepat waktu.
  - Jam buka absen keluar.
  - Jam keluar normal untuk perhitungan lembur.
- Filter log absensi berdasarkan tanggal dan karyawan.
- Preview foto bukti absensi.
- Statistik kehadiran, keterlambatan, lembur, dan absensi keluar.
- Kelola pengajuan izin dan tukar shift.
- Pengaturan lokasi toko dan radius GPS.

## Stack

- Next.js 16 App Router
- React 19 + TypeScript
- Tailwind CSS 4
- Supabase PostgreSQL
- Supabase Storage
- `lucide-react`
- Vitest
- Vercel

## Menjalankan secara lokal

### 1. Clone dan install

```bash
git clone https://github.com/rakalivestrong/tugassisteminformasi.git
cd tugassisteminformasi
npm install
```

### 2. Buat environment

Salin `.env.example` menjadi `.env.local`:

```env
NEXT_PUBLIC_SUPABASE_URL=https://PROJECT_ID.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=YOUR_PUBLISHABLE_KEY
SUPABASE_SERVICE_ROLE_KEY=YOUR_SECRET_KEY

ADMIN_PASSWORD=buat-password-admin-kuat
ADMIN_SESSION_SECRET=random-secret-minimal-32-karakter
CRON_SECRET=random-cron-secret
APP_BASE_URL=http://localhost:3000
```

`SUPABASE_SERVICE_ROLE_KEY` hanya untuk server. Jangan gunakan prefix `NEXT_PUBLIC_`.

### 3. Siapkan database

Buka **Supabase → SQL Editor**, lalu jalankan berurutan:

```text
supabase/schema.sql
supabase/migrations/20261208_security_hardening.sql
supabase/migrations/20261230_overtime_status.sql
```

### 4. Buat bucket foto

Buat bucket Supabase Storage:

```text
Name: attendance-photos
Public: OFF
File size limit: 2 MB
Allowed MIME types: image/jpeg, image/png, image/webp
```

### 5. Jalankan aplikasi

```bash
npm run dev
```

Buka [http://localhost:3000](http://localhost:3000).

## Script tersedia

```bash
npm run dev        # development server
npm run build      # production build
npm run start      # production server
npm run lint       # ESLint
npm run typecheck  # TypeScript check
npm test           # unit dan API tests
npm run check      # lint + typecheck + test
```

## Deploy ke Vercel

1. Import repository ke Vercel.
2. Tambahkan semua variable dari `.env.local` pada environment **Production**.
3. Set `APP_BASE_URL` ke URL deployment Vercel.
4. Deploy.
5. Jalankan SQL schema dan migration di Supabase.
6. Pastikan bucket `attendance-photos` sudah tersedia.

## Keamanan

- Password admin disimpan di environment server.
- Session admin menggunakan cookie `HttpOnly`.
- Endpoint admin membutuhkan autentikasi dan validasi same-origin.
- Endpoint sensitif memakai rate limit.
- Service role key tidak dikirim ke browser.
- Foto absensi disimpan pada bucket private.
- Token QR tidak berisi data rahasia selain identifier akses karyawan.
- Jangan commit `.env`, `.env.local`, atau secret key ke Git.

## Struktur utama

```text
app/
├── admin/                 # dashboard owner
├── absen/                 # halaman absensi karyawan
└── api/                   # API absensi, admin, izin, dan status

components/
├── AdminDashboard.tsx     # UI dashboard admin
└── AttendanceClient.tsx   # UI absensi karyawan

lib/
├── attendance-logic.ts    # aturan shift dan status absensi
├── admin-auth.ts          # autentikasi admin
├── storage.ts             # validasi foto dan storage
└── validation.ts          # validasi input

supabase/
├── schema.sql
└── migrations/
```

## Lisensi

Project internal untuk operasional coffeeshop.

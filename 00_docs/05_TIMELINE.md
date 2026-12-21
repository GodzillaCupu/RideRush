# Ride Rush! — Timeline sampai Publish dan World Tour

> Versi 0.1 · disusun 21 Desember 2026. Asumsi: 1 pengembang utama dengan bantuan AI, ±20–30 jam/minggu. **Tambahkan buffer 20–30%** untuk risiko. Perbarui kolom Status tiap fase.

## 1. Ringkasan

| Fase | Periode | Durasi | Hasil | Status |
|---|---|---|---|---|
| P0 Setup & pra-produksi | 21 Des 2026 – 3 Jan 2027 | 2 mgg | Tooling, place, dokumen, prototype kendaraan | Berjalan |
| P1 Prototype loop inti | 4 – 31 Jan | 4 mgg | Kendaraan, order loop, reward, data | Belum |
| P2 Vertical slice | 1 – 28 Feb | 4 mgg | GBK jadi, garasi/upgrade, level, UI, tutorial | Belum |
| P3 Konten & sosial | 1 Mar – 4 Apr | 5 mgg | Menteng + Monas, outfit, boncengan, tilang, 8 kendaraan, pengaturan bahasa/region | Belum |
| P4 Monetisasi & ekonomi | 5 Apr – 2 Mei | 4 mgg | Gacha + odds, pass, dev product, anti-eksploit | Belum |
| P5 Alpha/beta & polish | 3 Mei – 6 Jun | 5 mgg | Playtest, performa, bugfix, aset publikasi | Belum |
| P6 Soft launch | 7 Jun – 4 Jul | 4 mgg | Rilis terbatas, ukur KPI, perbaikan | Belum |
| **P7 Rilis publik v1.0 (Jakarta)** | **5 Jul 2027** | — | Game layak publish | Belum |

## 2. Pasca-rilis

| Rilis | Perkiraan | Isi |
|---|---|---|
| v1.1 | Jul – Agu 2027 | Aksesoris kendaraan, buku koleksi + bonus set, event dinamis, leaderboard, Season Pass, langganan; terjemahan Inggris siap tinjau |
| v1.2 | Agu – Sep 2027 | Prestige, jalur khusus (sepeda, busway), Custom outfit, item avatar Marketplace |
| **World Tour 1: England** | ±Okt 2027 | Peta London (3 distrik), 7 kendaraan (black cab, minicab, pedicab, kereta kuda wisata, dll), outfit regional, **bahasa Inggris aktif**, deteksi GB |
| World Tour 2: Thailand | ±Des 2027 | Bangkok, tuk-tuk, motor taksi, samlor; bahasa Thai |
| World Tour 3: Jepang | ±Feb 2028 | Tokyo/Kyoto, jinrikisha wisata, taksi, kei car; bahasa Jepang |
| World Tour 4: India | ±Apr 2028 | Mumbai/Delhi, auto-rickshaw, e-rickshaw; bahasa Hindi |
| **World Tour lengkap (4 region + 5 bahasa)** | ±Apr 2028 | Semua region aktif dengan deteksi otomatis |

Per region: ±8 minggu pengerjaan (peta, kendaraan, outfit, terjemahan + tinjauan penutur asli, QA). Pengerjaan region berikutnya dimulai saat region sebelumnya dalam polish. Urutan dan tanggal dapat berubah mengikuti data pemain dan pendapatan. Filipina dan Vietnam ditunda.

## 3. Detail per fase dan gerbang (gate)

### P0 — Setup & pra-produksi
- Pasang Rojo + plugin Studio, buat place Roblox, hubungkan.
- Tentukan art direction dan anggaran performa (jumlah part, NPC).
- Prototype kendaraan satu motor di graybox.
- **Gerbang:** `rojo build` sukses; kendaraan bisa dikendarai di Studio; keputusan sumber aset.

### P1 — Prototype loop inti
- Kontrol kendaraan mobile + PC; kamera.
- Order: spawn penumpang NPC, pickup, drop, reward (server otoritatif).
- Penyimpanan data pemain (koin, XP, level).
- Kerangka lokalisasi: semua teks lewat key (bahasa sumber Indonesia), RegionService mendeteksi negara/bahasa.
- **Gerbang:** 5 orang bisa memainkan loop 10 menit tanpa crash; data tersimpan.

### P2 — Vertical slice
- Distrik GBK kualitas hampir final; 3 kendaraan; upgrade dan service.
- Level driver, UI utama, tutorial 2 menit.
- **Gerbang:** tutorial diselesaikan ≥ 70% penguji; FPS ≥ 30 di HP lemah.

### P3 — Konten & sosial
- Menteng dan Monas; 8 kendaraan (turun ke 5 jika terlambat); outfit (jaket, helm, celana) dengan rarity.
- Layar Pengaturan (bahasa dan region); putuskan arsitektur region (satu place atau per region) di akhir P2.
- Boncengan pemain lain; tilang lampu merah; rating.
- **Gerbang:** 3 distrik terhubung; boncengan stabil; tidak ada soft-lock.

### P4 — Monetisasi & ekonomi
- Gacha (outfit/kendaraan/aksesoris) dengan layar odds; tiket; gacha harian.
- Pass: Premium, Sultan, Auto-Accept/Radar+, kapasitas, kosmetik; dev product; Starter Pack.
- Anti-eksploit (validasi remote, rate limit), pengecekan ekonomi (sink/source).
- **Gerbang:** semua pembelian diuji di Studio test mode; odds akurat dan total 100%; tidak ada duplikasi item.

### P5 — Alpha/beta & polish
- Playtest tertutup 20–50 orang; ukur retensi/crash.
- Performa HP low-end; ikon, thumbnail, trailer singkat, deskripsi, tag.
- Siapkan akun: verifikasi ID, Plus/Premium bila perlu.
- **Gerbang:** like ratio uji ≥ 80%; tidak ada bug kritis terbuka; checklist moderasi lolos.

### P6 — Soft launch
- Rilis dengan promosi kecil; pantau D1/D7, konversi, ARPDAU.
- Seimbangkan ekonomi dan harga.
- **Gerbang:** KPI minimum (lihat PRD bagian 7) atau rencana perbaikan jelas.

### P7 — Rilis publik v1.0
- Aktifkan iklan sesuai anggaran, siapkan event pembuka.
- **Definisi layak publish:** lihat `02_PRD.md` bagian 10.

## 4. Risiko jadwal

| Risiko | Dampak | Mitigasi |
|---|---|---|
| Fisika kendaraan sulit | P1 mundur 1–2 mgg | Prototype lebih awal di P0 |
| Aset 3D lama | P2/P3 mundur | Beli kit; gunakan low-poly |
| Kebijakan Roblox berubah | Rework monetisasi | Cek Creator Hub tiap fase |
| Burnout/kapasitas | Semua mundur | Potong lingkup v1.0 (kurangi Monas dulu) |
| Playtest buruk | Putar ulang loop | Sisakan buffer 2–3 mgg sebelum P7 |

## 5. Opsi percepat (bila terlambat)

1. Rilis v1.0 dengan 2 distrik (GBK + Menteng); Monas masuk v1.1.
2. Tunda boncengan pemain ke v1.1 (tetapi ini pembeda utama, hindari bila bisa).
3. Kurangi kendaraan awal menjadi 3.

## 6. Log perubahan jadwal

| Tanggal | Perubahan | Alasan |
|---|---|---|
| 21 Des 2026 | Dokumen dibuat | — |
| 21 Des 2026 | England masuk sebagai World Tour 1; urutan England → Thailand → Jepang → India; lokalisasi dimasukkan ke P1/P3; kendaraan Jakarta 5 → 8 | Permintaan pemilik proyek |

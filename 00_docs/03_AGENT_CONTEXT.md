# Ride Rush! — Konteks untuk Agent (AI/Agentic)

> **Baca file ini PERTAMA di setiap sesi.** Fungsinya: menjaga pekerjaan agent tetap sejalan dengan `01_GDD.md` dan `02_PRD.md`, dan menyimpan **status terakhir produk** supaya sesi baru tidak mulai dari nol.

## 1. Aturan emas

1. **Sumber kebenaran:** `02_PRD.md` (apa dan untuk siapa) → `01_GDD.md` (bagaimana). Jika kode atau permintaan bertentangan dengan keduanya, **berhenti dan tanyakan** ke pemilik proyek; jangan menyimpang diam-diam.
2. **Ubah desain = ubah dokumen dulu.** Fitur baru, harga, rarity, atau aturan ekonomi harus dicatat di GDD/PRD (dengan persetujuan pemilik), baru dikodekan.
3. **Ikuti timeline** (`05_TIMELINE.md`). Jangan mengerjakan fitur fase berikutnya sebelum gerbang fase sekarang selesai, kecuali diminta.
4. **Catat biaya** yang timbul ke `04_FINANCIAL_REPORT.md` (kolom Aktual) bila agent tahu ada pengeluaran.
5. **Perbarui bagian "Status Terakhir" (bagian 8) di akhir setiap sesi kerja.** Ini wajib.
6. Jangan commit, push, publish ke Roblox, atau menghabiskan Robux/uang kecuali diminta eksplisit.
7. Jangan menambah dependensi, layanan eksternal, atau perubahan struktur besar tanpa persetujuan.

## 2. Ringkasan produk (1 menit)

- **Ride Rush!** = game Roblox simulasi ojek: cari penumpang → jemput → antar → reward → upgrade/koleksi. PvE, multiplayer server kecil, boncengan antar-pemain.
- Rilis v1.0: **Jakarta** (GBK → Menteng → Monas). World Tour (region luar negeri) setelah v1.0.
- Monetisasi: gamepass (Premium, Sultan, Auto-Accept/Radar+, kapasitas, kosmetik), dev product, langganan, season pass; gacha dengan **odds disclosure wajib**.
- PvE saja; pay-to-win hanya mempercepat progres; semua kekuatan harus bisa dicapai gratis.

## 3. Larangan keras

- Tidak memakai merek/IP nyata (Gojek, Grab, Indomaret, logo, jaket hijau resmi, dll). Gunakan merek fiktif.
- Tidak membuat gacha/item acak berbayar **tanpa** tampilan odds numerik (total 100%) yang bisa diakses sebelum pembelian. Berlaku juga untuk tiket, kunci, luck boost, pity.
- Tidak menjual atau menampilkan konten kekerasan, politik, agama sensitif, seksual, narkoba pada item.
- Tidak memberi opsi avatar R6.
- Tidak menghitung reward, pembelian, atau inventori di client. **Server adalah otoritas.**
- Tidak menyimpan rahasia (API key, token) di repo.
- Tidak menjadikan fitur PvP berbayar.

## 4. Arsitektur kode

Proyek memakai **Rojo** (`default.project.json`). Pemetaan:

| Folder | Menjadi |
|---|---|
| `src/shared/` | `ReplicatedStorage.Shared` (modul bersama, config, tipe) |
| `src/server/` | `ServerScriptService.Server` (layanan server) |
| `src/client/` | `StarterPlayer.StarterPlayerScripts.Client` (controller dan UI) |

Konvensi:
- Bahasa: **Luau**, `--!strict` di semua modul baru.
- Penamaan: modul/kelas `PascalCase`, fungsi/variabel `camelCase`, konstanta `UPPER_SNAKE_CASE`, remote `PascalCase`.
- Server: layanan di `src/server/Services/*.luau`, masing-masing mengekspor `Init()` dan `Start()`; `src/server/init.server.luau` memuatnya.
- Client: controller di `src/client/Controllers/*.luau`, UI di `src/client/UI/`.
- Config/data desain (rarity, kendaraan, harga, odds) di `src/shared/Config/` — **bukan** di dalam kode logika.
- Semua remote divalidasi tipe, rate limit, dan kepemilikan di server.
- Data pemain: versi skema, session locking, retry.
- Performa: StreamingEnabled, batasi part/NPC, pool NPC.
- Teks pemain: **selalu lewat key** di `src/shared/Localization` (`Localization.t(language, key, args)`). Key baru ditambah ke `Locales/id.luau` lebih dulu (bahasa sumber). Tidak ada string literal di UI. Aktifkan bahasa lain hanya setelah `missingKeys` kosong dan terjemahan ditinjau.
- Region dan negara: baca lewat `RegionService`/`Config/Regions`; jangan hardcode negara di logika game.
- Kendaraan: hanya kendaraan penumpang kecil; **dilarang bus, trem, kereta**. Data di `Config/Vehicles.luau`.
- Uji logika murni di `tests/`.

## 5. Alur kerja

1. Baca bagian 8 (status) dan fase timeline aktif.
2. Kerjakan tugas sesuai gerbang fase; cek GDD/PRD untuk keputusan desain.
3. Jalankan pemeriksaan yang tersedia (lint/format/test) sebelum menyatakan selesai.
4. Perbarui bagian 8 (status, keputusan, tugas berikutnya) dan, bila relevan, GDD/PRD/timeline/finansial.
5. Commit hanya bila diminta. Pesan commit: `fase: ringkasan` (contoh: `P1: tambah loop order dasar`).

## 6. Definisi selesai tugas

- Sesuai GDD/PRD, tidak melanggar larangan di bagian 3.
- Jalan di Studio (diuji atau dinyatakan belum diuji dengan jelas).
- Dokumen terkait diperbarui; status di bagian 8 diperbarui.

## 7. Dokumen terkait

| File | Isi |
|---|---|
| `01_GDD.md` | Desain game |
| `02_PRD.md` | Identitas, target pengguna, tujuan |
| `04_FINANCIAL_REPORT.md` | Anggaran vs aktual |
| `05_TIMELINE.md` | Jadwal dan gerbang fase |
| `06_REGIONS.md` | Detail region (Jakarta, England, Thailand, Jepang, India) |
| `../../00_research/` | Riset pasar (file 01–04) |

---

## 8. Status Terakhir (perbarui setiap sesi)

**Terakhir diperbarui:** 21 Desember 2026

**Fase aktif:** P0 — Setup & pra-produksi

**Keadaan produk:** Belum ada prototype. Hanya dokumen (GDD, PRD, agent context, finansial, timeline) dan kerangka proyek Rojo kosong dengan skrip awal (placeholder). Data kendaraan, region, dan modul lokalisasi sudah ada sebagai konfigurasi/skrip placeholder. Belum diuji di Roblox Studio. Belum ada akun/aset Roblox yang dibuat atau dipublikasikan.

**Keputusan yang sudah diambil:**
| Tanggal | Keputusan |
|---|---|
| 21 Des 2026 | Nama game: **Ride Rush!** |
| 21 Des 2026 | v1.0 hanya Indonesia/Jakarta; World Tour setelah v1.0 |
| 21 Des 2026 | PvE saja; pay-to-win boleh sebatas mempercepat progres |
| 21 Des 2026 | Gacha: tiket berbayar + gacha harian dari pass/langganan; odds numerik wajib |
| 21 Des 2026 | Multiplier income lewat level driver + upgrade (aditif), pass hanya mempercepat |
| 21 Des 2026 | Kendaraan diperbanyak: 8 di Jakarta; England sebagai World Tour 1 (taksi hitam, minicab, pedicab, kereta kuda wisata). Tanpa bus, trem, kereta |
| 21 Des 2026 | World Tour: England → Thailand → Jepang → India. Filipina dan Vietnam ditunda |
| 21 Des 2026 | Alih bahasa: infrastruktur sejak awal; v1.0 hanya Indonesia; target Inggris, Thai, Jepang, Hindi. Deteksi negara pemain → Home Region (override bisa) |

**Pertanyaan terbuka:**
- Harga final pass dan dev product (tentukan saat playtest).
- Arsitektur region: satu place (A) atau satu place per region via TeleportService (B). Rekomendasi sementara B; putuskan di P2.
- Kota India (Mumbai atau Delhi) belum final.
- Sumber aset 3D (buat sendiri / beli / komisi).
- Alat di dalam Studio: Rojo, Wally/Pesde, Selene/StyLua belum terpasang di mesin ini (lihat bagian 9).
- Nilai tukar IDR dan kurs Robux di laporan finansial masih asumsi.

**Tugas berikutnya (urut):**
1. Pasang Rojo + plugin Studio, uji `rojo build`.
2. Buat place Roblox baru, hubungkan Rojo.
3. Prototype kendaraan (kontrol, fisika arcade) di graybox.
4. Implementasi order loop dasar (server otoritatif).
5. Penyimpanan data pemain.

**Catatan sesi:**
- 21 Des 2026: Dokumen awal dan kerangka proyek dibuat. Belum ada kode game.
- 21 Des 2026: Ditambahkan 8 kendaraan Jakarta + 7 kendaraan England (data), Config/Regions, modul Localization (id aktif, en draf), RegionService. Dokumen GDD/PRD/timeline/finansial diperbarui. Belum diuji di Studio.
- 21 Des 2026: Dokumen `06_REGIONS.md` dibuat (detail semua region). Data kendaraan Thailand (5), Jepang (4), India (5) dan key terjemahannya ditambahkan. Catatan sensitif: Thailand (tanpa simbol kerajaan/Buddha), India (tanpa peta batas, simbol agama), Jepang (klakson dilarang, etiket).

## 9. Lingkungan pengembangan (kondisi mesin saat dibuat)

- OS Windows 11; git terpasang. **Rojo/Aftman/Rokit tidak terdeteksi** saat kerangka dibuat; pemilik proyek perlu memasangnya (lihat README).
- File `default.project.json` belum divalidasi dengan `rojo build` karena Rojo belum terpasang.

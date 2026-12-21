# Ride Rush! — Product Requirements Document (PRD)

> Versi 0.1 · 21 Desember 2026. Patokan identitas, tujuan, dan target pengguna. Detail mekanik ada di `01_GDD.md`.

## 1. Identitas produk

| Item | Isi |
|---|---|
| Nama | **Ride Rush!** |
| Kategori | Game Roblox, simulation/tycoon ringan |
| Tagline (usulan) | "Jemput. Antar. Kumpulkan. Keliling dunia." |
| Nilai inti | Cepat dimainkan, seru dikoleksi, bisa dimainkan bersama teman |
| Pembeda | (1) Ojek/ride-hail sebagai tema utama, (2) boncengan antar-pemain, (3) World Tour (England, Thailand, Jepang, India) dengan deteksi region dan alih bahasa otomatis, (4) fashion driver + kustomisasi kendaraan |

## 2. Masalah dan peluang

- Tema ojek/angkot sudah ada (Rojek Simulator ±6,7 rb, Ojol Simulator ±1 rb pemain bersamaan), tetapi belum ada yang menguasai segmen ini dengan loop koleksi dan sosial yang matang.
- Game baru yang meledak memakai loop sederhana "Verb a Noun" dengan monetisasi jelas.
- Pasar Asia Tenggara tumbuh cepat (booking Indonesia +700% Q4 2025; 37% pemain game buatan Indonesia dari luar negeri).
- Peluang: menggabungkan loop viral global dengan tema yang dikenal luas di Asia Tenggara.

Data pendukung: `../../00_research/` (file 01–04).

## 3. Tujuan produk

**Tujuan bisnis**
1. Menghasilkan pendapatan Robux berkelanjutan dari pass, dev product, langganan.
2. Membangun IP yang bisa diperluas lewat World Tour dan item avatar.
3. Mencapai target ambang DevEx (30.000 Earned Robux) secepat mungkin setelah publish.

**Tujuan pemain**
1. Merasakan progres cepat dalam 10 menit pertama.
2. Mengoleksi dan menampilkan outfit/kendaraan.
3. Bermain bersama teman.

**Tujuan teknis**
1. Stabil di HP low-end (≥ 30 FPS target).
2. Ekonomi seimbang dan aman dari eksploit.

## 4. Target pengguna

| Segmen | Profil | Kebutuhan | Prioritas |
|---|---|---|---|
| **Primer** | Pemain Roblox Indonesia 9–17 th, banyak lewat HP | Game ringan, tema familiar, bisa dengan teman | Tinggi |
| **Sekunder** | Pemain Asia Tenggara & global yang suka simulator/tycoon | Loop koleksi, update rutin | Tinggi |
| **Tersier** | Pemain 18+ yang suka simulation/roleplay | Progres mendalam, kustomisasi | Sedang (rate DevEx 18+ AS lebih tinggi hanya untuk pemain AS terverifikasi) |

Persona singkat:
- **Raka (13, Jakarta)** — main di HP, ingin tampil keren, ajak teman jadi penumpang.
- **Mia (11, Manila)** — suka koleksi outfit dan pet-style items, cari event baru.
- **Alex (19, AS)** — suka grind dan optimasi, mau semua koleksi lengkap.

### Bahasa dan pasar
| Bahasa | Region | Kapan |
|---|---|---|
| Indonesia | Jakarta | v1.0 |
| Inggris | England | World Tour 1 |
| Thai | Thailand | World Tour 2 |
| Jepang | Jepang | World Tour 3 |
| Hindi | India | World Tour 4 |

Pemain di negara yang belum punya region otomatis masuk Jakarta dengan bahasa sumber (Indonesia) hingga bahasa mereka rilis.

## 5. Fitur dan prioritas (MoSCoW)

### Must (v1.0)
- Loop trip lengkap (cari → jemput → antar → reward).
- Garasi dengan 5 kendaraan; upgrade dan service.
- Outfit (jaket, helm, celana) dengan rarity.
- Peta Jakarta 3 distrik.
- Level driver dan penyimpanan data.
- Toko + gacha dengan odds disclosure.
- Gamepass inti dan dev product.
- Boncengan pemain lain (co-op).
- Tilang lampu merah.
- Infrastruktur multi-bahasa dan deteksi region (konten v1.0 Bahasa Indonesia saja).
- 8 kendaraan Jakarta (tanpa bus, trem, kereta).

### Should (v1.1)
- Aksesoris kendaraan, buku koleksi + bonus set.
- Event dinamis (hujan, jam sibuk), leaderboard.
- Season Pass, langganan Roblox.

### Could (v1.2+)
- Prestige/rebirth, jalur khusus (sepeda, busway), Custom outfit.
- Item avatar Marketplace.

### World Tour (pasca v1.0)
- England (taksi hitam, minicab, pedicab, kereta kuda wisata) — bahasa Inggris.
- Thailand — bahasa Thai. Jepang — bahasa Jepang. India — bahasa Hindi.
- Deteksi negara pemain → masuk Home Region dan bahasa yang sesuai; pemain bisa override.

### Won't (sekarang)
- PvP, trading, UGC editor, voice, rute bebas penuh.

## 6. Model bisnis

| Sumber | Mekanik |
|---|---|
| Gamepass | Premium, Sultan, Auto-Accept/Radar, kapasitas, kosmetik |
| Dev product | Paket Koin, tiket gacha, boost, kit, gift |
| Langganan | Bulanan (Permata, VIP, kosmetik) |
| Season Pass | Jalur gratis + berbayar |
| Creator Rewards | Bonus Robux dari engagement |
| Item avatar | Marketplace (setelah syarat dipenuhi): 70% kreator bila dijual di game sendiri |

Fakta resmi yang dipakai: pass dan dev product 70% ke kreator; kurs DevEx 0,0038 USD per Earned Robux; syarat DevEx ≥13 tahun dan ≥30.000 Earned Robux. (`../../00_research/03_verifikasi_discover_revshare.md`)

## 7. Metrik keberhasilan (KPI)

| Fase | KPI | Target |
|---|---|---|
| Playtest tertutup | Selesai tutorial | ≥ 70% |
| Soft launch | Like ratio | ≥ 85% |
| Soft launch | D1 / D7 retensi | ≥ 25% / ≥ 8% |
| Rilis v1.0 | Pemain bersamaan puncak | 1.000+ (awal), 5.000+ (target tengah) |
| Rilis v1.0 | Konversi bayar | ≥ 2% |
| 3 bulan | Earned Robux | Lewat 30.000 |

Target-target ini hipotesis awal; ubah berdasarkan data playtest.

## 8. Asumsi dan batasan

- Tim: 1 pengembang utama + bantuan AI (agentic); aset 3D dibuat sendiri/beli/komisi.
- Anggaran terbatas; lihat `04_FINANCIAL_REPORT.md`.
- Akun perlu verifikasi ID dan Roblox Plus/Premium sebelum menjual item avatar.
- Aturan Roblox bisa berubah: selalu cek Creator Hub sebelum merilis.

## 9. Risiko produk

| Risiko | Dampak | Mitigasi |
|---|---|---|
| Niche terlalu kecil | Pemain rendah | Tema global, boncengan sosial, World Tour |
| Saingan meniru | Pangsa turun | Rilis cepat, update rutin, IP kuat |
| Pemain tidak bayar | Pendapatan rendah | Starter Pack, harga bertingkat, uji konversi |
| Moderasi menolak item | Penundaan | Patuhi kebijakan, merek fiktif |
| Burnout solo dev | Proyek berhenti | Timeline realistis, MVP sempit |

## 10. Definisi selesai (layak publish)

v1.0 layak publish bila:
1. Semua fitur Must selesai dan lolos QA.
2. Tidak ada eksploit ekonomi kritis; data tersimpan aman.
3. Performa HP low-end lolos target.
4. Odds disclosure gacha tampil dan akurat.
5. Ikon, thumbnail, deskripsi, tag, dan halaman game siap.
6. Lolos soft launch dengan KPI minimum.

## 11. Dokumen terkait

- `01_GDD.md` — desain game
- `03_AGENT_CONTEXT.md` — aturan agent dan status terbaru
- `04_FINANCIAL_REPORT.md` — biaya rencana vs aktual
- `05_TIMELINE.md` — jadwal sampai publish dan World Tour
- `06_REGIONS.md` — detail tiap region

# Ride Rush! — Game Design Document (GDD)

> Versi 0.1 · 21 Desember 2026 · Status: draf desain, belum ada prototype.
> Dokumen ini patokan pengembangan. Perubahan fitur wajib diperbarui di sini lebih dulu. Lihat `02_PRD.md` untuk identitas dan target pasar.

## 1. Ringkasan

| Item | Isi |
|---|---|
| Judul | **Ride Rush!** |
| Genre | Simulation / Tycoon ringan, loop collect + progres |
| Tema | Pengemudi ojek (motor taksi) dan kendaraan penumpang lain |
| Mode | Multiplayer PvE, server kecil 8–12 pemain |
| Platform | Roblox: HP (prioritas), PC, tablet, console menyusul |
| Region v1.0 | Indonesia, kota **Jakarta** |
| Ekspansi | World Tour setelah v1.0: **England → Thailand → Jepang → India** (urutan awal, dapat berubah) |
| Bahasa | v1.0: Indonesia. Infrastruktur multi-bahasa ada sejak awal. Target: Inggris, Thai, Jepang, Hindi (aktif saat region-nya rilis) |
| Avatar | R15 atau lebih tinggi (tidak ada opsi R6) |

**Pitch satu kalimat:** Jadilah pengemudi ojek: jemput penumpang, antar dengan selamat, kumpulkan outfit dan kendaraan, lalu keliling dunia.

## 2. Pilar desain

1. **Loop singkat, hadiah cepat.** Satu trip selesai kurang dari 90 detik di awal.
2. **Koleksi sebagai tujuan jangka panjang.** Outfit, kendaraan, aksesoris punya rarity dan bonus set.
3. **Sosial.** Pemain bisa menjemput dan diboncengkan pemain lain (fitur pembeda).
4. **Adil.** PvE saja. Semua kekuatan bisa dicapai gratis; uang hanya mempercepat atau menambah kosmetik.
5. **Ringan di HP low-end.** Anggaran performa lebih dulu daripada detail visual.

## 3. Core loop

### 3.1 Loop utama (per trip)
1. **Mencari** penumpang (status *Waiting*): radar menunjukkan titik jemput.
2. **Mendapat** penumpang (terima order manual, atau otomatis jika Auto-Accept aktif).
3. **Menjemput**: berkendara ke titik pickup.
4. **Pickup**: berhenti di zona, penumpang naik.
5. **Mengantar**: ikuti rute ke tujuan.
6. **Drop**: berhenti di zona tujuan, penumpang turun.
7. **Reward**: currency + XP + rating. Kembali ke langkah 1.

### 3.2 Loop progres
Dapat reward → **upgrade / service kendaraan** → trip lebih cepat dan untung → buka region/kendaraan/outfit → trip lebih menantang.

### 3.3 Loop koleksi
Gacha / event / toko → outfit, kendaraan, aksesoris → buku koleksi → bonus set → income lebih baik.

### 3.4 Loop sosial
Pemain A menjadi penumpang pemain B (boncengan). Keduanya mendapat reward; ada bonus kombinasi. Pemain tanpa teman memakai penumpang NPC.

## 4. Mekanik inti

### 4.1 Order dan penumpang
- Penumpang NPC muncul di titik acak (zona jemput). Ada tipe: biasa, buru-buru (bonus waktu), VIP (reward besar), barang titipan.
- Rating 1–5 bintang berdasarkan kecepatan, kehalusan (tidak menabrak), pelanggaran.
- Order pemain-ke-pemain: penumpang pemain memilih tujuan dari peta.

### 4.2 Mengemudi
- Kontrol sederhana (mobile: virtual joystick/tilt opsional + tombol gas/rem). Fisika arcade, bukan realistis.
- Kendaraan punya stat: Speed, Accel, Handling, Capacity, Durability, Fuel.
- Tabrakan mengurangi Durability; service di bengkel mengembalikan.

### 4.3 Rute dan navigasi
- v1.0: panah/minimap + waypoint ke tujuan; **rute alternatif** (jalan pintas) dengan risiko tilang atau macet.
- Peta penuh dengan rute bebas diperluas setelah MVP (opsional).

### 4.4 Tilang polisi
- Pelanggaran: terobos lampu merah, lawan arah, masuk jalur khusus (v1.1: jalur sepeda, busway).
- Hukuman: denda sebagian reward + rating turun. **Tidak memblokir permainan** (maks 3 detik berhenti jika tertangkap).
- NPC polisi punya pola patroli yang bisa dipelajari.

### 4.5 Event dinamis
Hujan (jalan licin), banjir (area tertutup), jam sibuk (macet + bonus), hari raya/hari libur (event musiman).

### 4.6 Level driver
- XP dari trip. Tiap level membuka: kecepatan dasar, kapasitas, radar range, region, kendaraan, slot outfit.
- Ada prestige/rebirth setelah level maksimum (bonus permanen, reset ringan). Detail ditunda ke v1.2.

### 4.7 Bahasa dan deteksi region

**Bahasa dan region dipisah.** Bahasa mengikuti bahasa Roblox pemain (LocaleId). Region mengikuti negara pemain.

| Aspek | Aturan |
|---|---|
| Bahasa didukung | Indonesia (aktif v1.0), Inggris, Thai, Jepang, Hindi. Tiap bahasa diaktifkan saat terjemahannya selesai ditinjau (flag Released) |
| Bahasa sumber | Indonesia. Fallback: bahasa pemain → Inggris → Indonesia |
| Teks | Semua teks lewat key (tanpa string literal di UI), memakai placeholder seperti {coins}; angka, mata uang, dan tanggal mengikuti format lokal |
| Font & layout | Font harus mendukung aksara Thai, Jepang (Kana/Kanji), dan Devanagari; sediakan ruang UI ekstra untuk teks yang lebih panjang |
| Deteksi negara | Saat join, server membaca negara lewat API resmi Roblox (LocalizationService). Kita tidak menyimpan atau memproses IP |
| Pemetaan | ID → Jakarta, GB → England, TH → Thailand, JP → Jepang, IN → India. Negara lain atau region belum rilis → Jakarta |
| Masuk region | Pemain baru masuk ke **Home Region**-nya jika sudah rilis; jika belum, ke Jakarta |
| Override | Pemain bisa mengganti bahasa dan region awal di Pengaturan (deteksi bisa salah: VPN, ekspatriat) |
| Home Region | Dapat dimainkan sejak level 1 dengan kendaraan awal region itu. Region lain dibuka lewat level driver atau Passport |
| Progres | Koin, XP, level, dan inventori **global** lintas region. Kendaraan dan outfit regional dapat dipakai di semua region |
| Sosial | Teman lintas region tetap bisa boncengan lewat Peta Dunia (teleport ke region teman) |

**Keputusan arsitektur (terbuka, putuskan di P2):**
- (A) Satu place, semua peta dengan StreamingEnabled dan zona.
- (B) Satu place per region (TeleportService).
- Rekomendasi sementara: **B**, supaya memori dan waktu muat ringan di HP low-end. Dampak: data pemain dan matchmaking harus lintas place.

**Terjemahan:**
- Teks sumber ditulis dalam Indonesia; terjemahan lewat tabel Localization Roblox atau modul Locales di repo, lalu **ditinjau penutur asli** sebelum bahasa diaktifkan.
- Teks kebijakan (odds gacha, deskripsi pembelian) wajib diterjemahkan dengan akurat.
- Pengecekan kelengkapan: Localization.missingKeys(language) harus kosong sebelum rilis bahasa.

## 5. Ekonomi

### 5.1 Mata uang
| Currency | Dapat dari | Dipakai untuk |
|---|---|---|
| **Koin** (soft) | Trip, event | Upgrade, service, bensin, outfit biasa |
| **Tiket Gacha** | Level, event, beli Robux | Gacha outfit/kendaraan/aksesoris |
| **Permata** (premium, opsional) | Beli Robux, langganan | Item eksklusif non-gacha, slot |
| **Robux** | Pembelian pemain | Gamepass, dev product |

### 5.2 Sink currency (wajib ada agar ekonomi sehat)
Upgrade (biaya naik bertahap), service, bensin, tilang, slot garasi, rebuild, renovasi bengkel.

### 5.3 Aturan formula
- Multiplier income **aditif** (+100%, +50% = +150%), bukan dikali, dengan batas atas.
- Biaya upgrade: `biaya(n) = dasar × 1.15^n` (nilai awal, di-tuning saat playtest).

## 6. Konten

### 6.1 Kendaraan

Prinsip: hanya **kendaraan penumpang kecil**. **Tidak ada bus, trem, atau kereta.** Setiap region punya kendaraan khas. Lalu lintas sisi kiri di semua region awal (Indonesia, England, Thailand, Jepang, India), sehingga satu aturan mengemudi untuk semua. Tiap kendaraan punya stat (lihat 4.2), skin berdasarkan rarity, dan aksesoris.

#### Jakarta / Indonesia (v1.0): 8 kendaraan
| Tier | Kendaraan | Catatan |
|---|---|---|
| 1 | Sepeda | Awal, gratis |
| 2 | Skuter listrik | Cepat dan murah |
| 2 | Becak | Lambat, kapasitas 2, bonus tip |
| 3 | Motor bebek | Dasar |
| 3 | Bajaj | Roda tiga, kapasitas 2 |
| 4 | Motor matic | Lebih cepat dan nyaman |
| 5 | Mobil sedan | Kapasitas 3 |
| 5 | Mobil listrik | Cepat, hemat bensin, mahal |

#### England (World Tour 1)
| Tier | Kendaraan | Catatan |
|---|---|---|
| 1 | Sepeda sewa kota | Awal, gratis |
| 2 | Pedicab (becak sepeda wisata) | Zona wisata |
| 3 | Minicab (sedan pesanan) | Dasar |
| 3 | Kereta kuda wisata | Heritage, lambat, hanya zona wisata |
| 4 | Black cab (taksi hitam klasik) | Kendaraan awal region, tangguh |
| 5 | Taksi listrik | Cepat, mahal |
| 5 | Taksi klasik (vintage) | Rarity tinggi |

#### Thailand (World Tour 2)
Tuk-tuk, motorcycle taxi, samlor (becak sepeda), tuk-tuk listrik, sedan taksi.

#### Jepang (World Tour 3)
Jinrikisha (zona wisata/heritage, ditarik pelari, tampil sebagai pengalaman wisata), taksi sedan Jepang, kei car, sepeda listrik.

#### India (World Tour 4)
Auto-rickshaw, cycle-rickshaw, e-rickshaw, taksi sedan klasik, motor taksi.

Catatan desain:
- Desain generik; **tanpa merek atau model berlisensi** (mis. nama pabrikan, logo, bentuk yang identik dengan satu merek).
- Kereta kuda dan jinrikisha adalah kendaraan wisata: tidak ada adegan hewan atau pekerja yang terluka; tampil positif dan hormat.
- Kendaraan heritage hanya aktif di zona wisata agar tidak mengganggu keseimbangan.
- Rarity skin: Common, Rare, Epic, Legendary, Custom.

### 6.2 Outfit
Slot: **Jaket, Helm, Celana, (Sepatu v1.1)**. Rarity: Common, Rare, Epic, Legendary, Custom (pemain mendesain warna/logo bebas merek). Bonus set kecil jika lengkap.
- Jangan memakai merek nyata (jaket hijau Gojek/Grab, logo) — gunakan merek fiktif.

### 6.3 Aksesoris kendaraan
Spion, velg, jok, stiker, klakson, lampu, box belakang. Rarity sama dengan outfit.

### 6.4 Peta: Jakarta (v1.0)
Tiga distrik, dibuka berurutan:
1. **GBK / Senayan** (pemula)
2. **Menteng** (menengah)
3. **Monas / Gambir** (lanjut)

Distrik tambahan (v1.1+): Kota Tua, SCBD. Landmark umum saja; tanpa merek komersial.

### 6.5 World Tour (pasca v1.0)

Region baru tiap update besar. Urutan awal: **England → Thailand → Jepang → India**.

| Region | Kota (placeholder) | Bahasa | Kendaraan khas | Catatan |
|---|---|---|---|---|
| England | London | Inggris | Black cab, minicab, pedicab, kereta kuda wisata | Landmark umum (jembatan, taman, alun-alun); tanpa merek |
| Thailand | Bangkok | Thai | Tuk-tuk, motor taksi, samlor | |
| Jepang | Tokyo/Kyoto | Jepang | Jinrikisha wisata, taksi, kei car | Perhatikan etiket dan sensitivitas |
| India | Mumbai/Delhi (belum final) | Hindi | Auto-rickshaw, e-rickshaw | |

Tiap region: peta 3 distrik, kendaraan khas, outfit regional, event dan musik, tilang lokal ringan, bahasa baru diaktifkan. Detail jadwal di 05_TIMELINE.md. Region Filipina dan Vietnam ditunda (opsional setelah 4 region ini).

Rancangan lengkap tiap region (peta, penumpang, lalu lintas, event, outfit, bahasa, catatan budaya) ada di `06_REGIONS.md`.

## 7. Monetisasi (garis besar)

Detail harga final ditentukan saat playtest. Semua item acak wajib mematuhi **Paid Random Items policy Roblox**: tampilkan semua kemungkinan hasil dan persentase numerik (total 100%) sebelum pembelian, termasuk tiket, kunci, luck boost, dan pity.

### 7.1 Gamepass
| Pass | Fungsi |
|---|---|
| Premium | Gacha harian jaket + helm |
| Sultan | Gacha harian outfit + kendaraan + aksesoris |
| Auto-Accept / Radar+ | Kenyamanan |
| Bigger Bag / Garasi+ | Kapasitas |
| Klakson / Emote Pack | Kosmetik |

### 7.2 Dev product
Paket Koin, tiket gacha, boost sementara (2x income, radar), repair/fuel kit, revive/skip tilang, gift.

### 7.3 Langganan Roblox
Bulanan: Permata harian, VIP tag, kosmetik eksklusif.

### 7.4 Lainnya
Starter Pack sekali beli, Season Pass (jalur gratis dan berbayar), item avatar Marketplace (jaket/helm) menyusul setelah akun memenuhi syarat.

### 7.5 Pay-to-win (PvE)
Diperbolehkan: mempercepat progres. Aturan: semua kekuatan bisa dicapai gratis; multiplier aditif dengan batas; tidak menjual hal yang merugikan pemain lain.

## 8. UI/UX
- HUD: radar, status order, koin, rating, bensin/durability.
- Layar: Garasi, Toko, Gacha (dengan tombol "Info Odds"), Koleksi, Peta Dunia, Profil/Level, Pengaturan (bahasa dan region).
- Mobile first: tombol besar, zona aman, mode hemat grafis.

## 9. Teknis
- **Rojo** + Luau, struktur `src/server`, `src/shared`, `src/client` (lihat `03_AGENT_CONTEXT.md`).
- StreamingEnabled, low-poly, LOD, batasi part/NPC per server.
- Data: **ProfileService** atau DataStoreService dengan retry dan session locking; versi skema data.
- Remote events divalidasi di server (anti-cheat): reward dan pembelian hanya dihitung server.
- Server maks 12 pemain; NPC dibatasi dan di-pool.
- Lokalisasi: modul Localization (key-based) + Config/Regions; RegionService mendeteksi negara dan bahasa saat join.
- Analytics: funnel tutorial, trip per sesi, retensi D1/D7, konversi.

## 10. Keamanan dan kepatuhan
- Tidak ada merek atau IP nyata tanpa izin.
- Tidak ada konten kekerasan/politik/agama sensitif pada item.
- Usia: tema aman semua umur.
- Konten budaya (Thailand, Jepang, India, England): tinjau penutur asli, hindari stereotip, simbol keagamaan, dan merek.
- Gacha: odds disclosure wajib; hormati batasan regional jika ada.

## 11. Metrik sukses (target awal, bukan janji)
| Metrik | Target soft launch |
|---|---|
| Like ratio | ≥ 85% |
| D1 retensi | ≥ 25% |
| D7 retensi | ≥ 8% |
| Sesi rata-rata | ≥ 15 menit |
| Konversi bayar | ≥ 2% |

## 12. Risiko
| Risiko | Mitigasi |
|---|---|
| Loop membosankan | Koleksi, event, boncengan pemain, region baru |
| Performa HP low-end | Anggaran part, StreamingEnabled, uji di perangkat lemah |
| Gacha ditolak moderasi | Odds disclosure sejak awal |
| Scope melebar | Ikuti timeline, MVP dulu |
| Plafon pasar niche | World Tour + tema global |

## 13. Di luar cakupan v1.0
Duel/PvP, rute bebas penuh, region luar negeri, item avatar Marketplace, trading antar pemain, UGC editor kendaraan.

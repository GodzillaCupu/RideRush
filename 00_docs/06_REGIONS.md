# Ride Rush! — Detail Region (Jakarta + World Tour)

> Versi 0.1 · 21 Desember 2026. Pelengkap `01_GDD.md` bagian 4.7, 6.1, 6.5. Berisi rancangan per region: peta, kendaraan, penumpang, aturan lalu lintas, event, outfit, bahasa, dan catatan budaya. Semua nama tempat adalah **landmark umum**; **tanpa merek, logo, atau toko nyata**. Nilai stat dan harga adalah placeholder (tuning saat playtest).

## 0. Aturan bersama semua region

| Aspek | Aturan |
|---|---|
| Lalu lintas | Sisi kiri di semua region (konsisten) |
| Kendaraan | Hanya kendaraan penumpang kecil. **Tanpa bus, trem, kereta.** Bus/trem/kereta boleh tampil hanya sebagai NPC latar jika terpaksa; jangan bisa dikendarai atau dinaiki |
| Peta | 3 distrik per region, dibuka berurutan. Distrik pertama = pemula |
| Loop | Sama (cari → jemput → antar → reward). Yang berbeda: kendaraan, penumpang, event, tilang lokal, estetika |
| Home Region | Dapat dimainkan sejak level 1 (kendaraan awal gratis). Region lain dibuka lewat level driver atau Passport |
| Progres | Koin, XP, level, inventori global; kendaraan dan outfit regional dapat dipakai di mana saja |
| Rilis | Region dirilis bersama bahasanya (terjemahan ditinjau penutur asli) |
| Konten sensitif | Tidak ada simbol agama/kerajaan/politik pada item, tidak ada tokoh nyata, tidak ada peta batas negara yang sensitif |
| Performa | Anggaran part dan NPC per region ditetapkan di P2; target FPS ≥ 30 di HP low-end |

Struktur tiap region di dokumen ini: Gambaran → Peta → Kendaraan → Penumpang → Lalu lintas dan tilang → Event dan cuaca → Outfit → Bahasa → Catatan budaya dan risiko.

---

## 1. Jakarta, Indonesia (v1.0) — bahasa Indonesia

**Gambaran:** kota padat, ramai, ojek sebagai ikon. Nuansa hangat, warna-warni, humor lokal.

**Peta (3 distrik, berurutan):**
1. **Senayan / GBK** — kompleks olahraga, taman, jalan lebar. Pemula; sedikit persimpangan.
2. **Menteng** — kawasan rindang, rumah kolonial, taman kota. Persimpangan sedang, lampu merah.
3. **Monas / Gambir** — lapangan besar, jalan protokol, lalu lintas padat. Lanjut.
Pasca-rilis (opsional): Kota Tua, SCBD (gedung, tanpa merek).

**Kendaraan (8):** sepeda, skuter listrik, becak, motor bebek, bajaj, motor matic, mobil sedan, mobil listrik. (Detail tier di GDD 6.1.)

**Penumpang (NPC):** pekerja kantoran, pelajar, ibu belanja, wisatawan, pesanan barang titipan, VIP (reward besar). Variasi: buru-buru (bonus waktu), bawa banyak barang (butuh kapasitas).

**Lalu lintas dan tilang:**
- v1.0: terobos lampu merah.
- v1.1: lawan arah, masuk jalur khusus (sepeda; jalur bus khusus ditampilkan sebagai larangan, tanpa bus yang bisa dikendarai).
- Macet jam sibuk: rute alternatif (gang kecil) lebih cepat tapi sempit dan berisiko.

**Event dan cuaca:** hujan, banjir (area tertutup sementara), jam sibuk, hari kemerdekaan (dekor merah-putih, tanpa slogan politik), mudik/libur panjang (penumpang bawa koper), tahun baru.

**Outfit:** jaket driver, helm, celana; set "Driver Lebaran" dan "Merah Putih". Merek fiktif ("Ojek Rush" atau sejenisnya).

**Bahasa:** Indonesia (sumber). Gaya santai dan ramah; hindari kata kasar.

**Catatan budaya dan risiko:** jangan memakai merek ojol/toko nyata; hindari simbol agama pada item; humor tidak merendahkan kelompok mana pun.

---

## 2. England (World Tour 1) — bahasa Inggris

**Gambaran:** kota tua bertemu modern, taksi hitam ikonik, cuaca berubah-ubah. Nuansa tenang, sopan, "dry humour".

**Peta (kota: London; 3 distrik):**
1. **Riverside** — tepi sungai, jembatan umum, taman sungai. Pemula; jalan datar dan jelas.
2. **Covent / Soho (kota tengah)** — gang sempit, teater, pasar, jalan satu arah. Menengah; banyak persimpangan.
3. **Westminster / Park Royal** — alun-alun besar, taman kerajaan umum, gerbang megah. Lanjut; lalu lintas padat dan zona khusus.
Pasca-rilis: kota kedua (mis. kota kampus dengan sepeda).
Landmark: bentuk umum (jam menara, jembatan, taman); tidak memakai model berlisensi.

**Kendaraan (7):** sepeda sewa kota (awal), pedicab, minicab, kereta kuda wisata, black cab (awal region; tangguh), taksi listrik, taksi klasik. (Detail GDD 6.1.)

**Penumpang:** pekerja kantoran, turis, penonton teater, pelajar, pembawa payung, pembawa anjing kecil (NPC hewan peliharaan, aman), VIP.

**Lalu lintas dan tilang:**
- Kotak kuning di persimpangan (jangan berhenti di dalamnya saat macet).
- Jalur khusus (sepeda; jalur bus khusus sebagai larangan).
- **Zona kemacetan berbayar** di pusat kota: biaya otomatis kecil; reward lebih besar. Pemain bisa memilih menghindar.
- Batas kecepatan di beberapa zona.

**Event dan cuaca:** hujan (jalan licin), kabut pagi (visibilitas rendah), musim dingin, festival teater, musim panas wisata, malam tahun baru.

**Outfit:** topi, mantel hujan, syal, payung (aksesoris), set "Black Cab Classic" dan "Rainy Day". Tanpa seragam polisi/militer asli, tanpa lambang kerajaan.

**Bahasa:** Inggris (Britania). Kata: "taxi", "queue", "mate"; ejaan British dipertimbangkan.

**Catatan budaya dan risiko:** hindari lambang kerajaan dan tokoh nyata; hindari merek taksi; kereta kuda wisata ditampilkan sehat dan dirawat (kebijakan hewan); jangan menyertakan bus merah atau kereta bawah tanah yang bisa dinaiki.

---

## 3. Thailand (World Tour 2) — bahasa Thai

**Gambaran:** kota tropis ramai, tuk-tuk ikonik, makanan jalanan, warna cerah.

**Peta (kota: Bangkok; 3 distrik):**
1. **Pasar Malam / Jalan Makanan** — pemula; jalan kecil dan ramai, kedai jalanan.
2. **Chinatown / Kawasan Kuno** — gang sempit, pasar, kanal kecil; menengah.
3. **Tepi Sungai / Pusat Belanja** — jembatan, dermaga (hiasan, tanpa kapal penumpang yang bisa dinaiki), mal (tanpa merek); lanjut.
Pasca-rilis: kota wisata lain (pantai) sebagai tambahan.

**Kendaraan (5 untuk v awal region):** tuk-tuk, motor taksi, samlor (becak sepeda), tuk-tuk listrik, taksi sedan. (Data di Config/Vehicles.)

**Penumpang:** wisatawan, pekerja, pedagang pasar membawa dagangan, pelajar, VIP. Variasi: turis tersesat butuh pemandu rute (bonus rating bila rute efisien).

**Lalu lintas dan tilang:** jalur motor khusus, putar balik di zona terlarang, parkir di zona dilarang; kepadatan motor tinggi (NPC); klakson boleh namun berlebih menurunkan rating.

**Event dan cuaca:** musim hujan (genangan), festival air (percikan air yang mengurangi visibilitas; opsional dan tidak memaksa), festival lampu (dekor lampion), pasar malam tematik.

**Outfit:** kemeja motif bunga, topi anyaman, sandal, helm bermotif; set "Pasar Malam". Tanpa simbol keagamaan atau kerajaan.

**Bahasa:** Thai. Font harus mendukung aksara Thai; ruang UI ekstra karena tanpa spasi antarkata.

**Catatan budaya dan risiko (penting):**
- Hukum Thailand sangat ketat soal penghinaan kerajaan: **jangan menampilkan keluarga kerajaan, potret, atau simbolnya sama sekali**.
- Jangan menampilkan patung Buddha sebagai dekorasi atau barang; kuil hanya sebagai latar jauh, tanpa interaksi tidak hormat; tidak ada item bertema Buddha.
- Hindari stereotip turis; pastikan terjemahan Thai ditinjau penutur asli.

---

## 4. Jepang (World Tour 3) — bahasa Jepang

**Gambaran:** rapi, tepat waktu, sopan. Nuansa tenang dan detail.

**Peta (kota: Tokyo, perluasan Kyoto; 3 distrik):**
1. **Asakusa / Kawasan Tradisional** — jalan wisata, toko suvenir (tanpa merek), area jinrikisha. Pemula.
2. **Persimpangan Padat (gaya Shibuya)** — persimpangan besar, pejalan kaki banyak. Menengah.
3. **Ginza / Menara (gaya Tokyo Tower)** — jalan lebar, gedung, lampu malam. Lanjut.
Pasca-rilis: Kyoto (jalan batu, bambu, tepi sungai) sebagai ekspansi.

**Kendaraan (4 untuk v awal region):** jinrikisha (zona wisata; ditarik pelari), taksi sedan Jepang, kei car, sepeda listrik. (Data di Config/Vehicles.)

**Penumpang:** pekerja berpakaian rapi, turis, pelajar berseragam, lansia (butuh kehalusan), VIP. Variasi: membutuhkan pengantaran tepat waktu (bonus punctuality).

**Lalu lintas dan tilang:** **aturan ketat**: batas kecepatan rendah, **klakson hampir dilarang** (menurunkan rating), pintu otomatis taksi (animasi sopan), pengemudi menunggu pejalan kaki. Bonus "omotenashi" (pelayanan sopan): rating tinggi bila mulus dan tepat waktu.

**Event dan cuaca:** musim sakura (kelopak bunga), musim hujan, typhoon (sebagian jalan ditutup), festival musim panas (dekor lampion), tahun baru.

**Outfit:** seragam pengemudi sopan, sarung tangan putih, topi; set "Sakura" dan "Matsuri". Tanpa seragam polisi/militer asli, tanpa simbol bendera perang atau simbol sensitif.

**Bahasa:** Jepang (Kana + Kanji). Font mendukung; gunakan tingkat sopan (です/ます). Ruang UI untuk teks lebih panjang.

**Catatan budaya dan risiko:**
- Jinrikisha ditampilkan sebagai pengalaman wisata yang menyenangkan; pelari sehat dan dihormati, tanpa kesan eksploitasi.
- Hindari simbol historis sensitif dan karakter berlisensi (anime/merek).
- Etiket: tidak ada humor yang merendahkan; terjemahan ditinjau penutur asli.

---

## 5. India (World Tour 4) — bahasa Hindi

**Gambaran:** ramai, penuh warna, auto-rickshaw sebagai ikon. Nuansa meriah, cepat, penuh energi.

**Peta (kota: Mumbai atau Delhi; belum final; 3 distrik):**
1. **Tepi Laut / Kawasan Wisata** — jalan pantai, taman, gerbang bentuk umum. Pemula.
2. **Pasar Lama** — gang sempit, pedagang, kerumunan. Menengah.
3. **Pusat Kota / Bundaran Besar** — bundaran besar, gedung, lalu lintas padat. Lanjut.
Kandidat landmark Mumbai: tepi laut, gerbang batu tepi pelabuhan. Kandidat Delhi: gerbang peringatan, bundaran pusat, pasar lama.

**Kendaraan (5 untuk v awal region):** cycle-rickshaw (awal), e-rickshaw, auto-rickshaw, motor taksi, taksi sedan klasik (hitam-kuning). (Data di Config/Vehicles.)

**Penumpang:** pekerja, pelajar, keluarga, pedagang membawa dagangan, wisatawan, VIP. Variasi: banyak penumpang berbagi (shared ride) untuk bonus.

**Lalu lintas dan tilang:** kepadatan NPC tinggi dan lalu lintas "kacau" yang dikontrol (maneuver skill); klakson umum dan tidak dihukum; tilang untuk terobos lampu merah dan lawan arah; zona sempit.

**Event dan cuaca:** **musim hujan (monsun)**: jalan tergenang dan licin; festival warna dan festival cahaya sebagai event umum (dekor saja; tinjauan penutur asli; tanpa simbol agama pada item); musim panas (debu, panas).

**Outfit:** kemeja motif, selendang/syal, topi, helm bermotif; set "Pasar Warna". Tanpa simbol agama, tanpa pakaian yang mengandung makna kasta/agama.

**Bahasa:** Hindi (Devanagari). Font mendukung; ruang UI ekstra. Pertimbangkan bahasa campuran Inggris-Hindi di UI.

**Catatan budaya dan risiko (penting):**
- Hindari peta batas negara dan wilayah yang disengketakan; tidak ada peta India penuh.
- Hindari simbol agama pada item dan stereotip (kemiskinan, kasta, agama); tampilkan driver sebagai profesional dihormati.
- Festival ditampilkan hormat dan netral; terjemahan dan konten ditinjau penutur asli.
- Pilih kota (Mumbai/Delhi) sebelum mulai pengerjaan peta.

---

## 6. Perbandingan ringkas

| Region | Kota | Bahasa | Kendaraan awal | Ciri khas | Tilang/aturan khas | Event utama |
|---|---|---|---|---|---|---|
| Jakarta | Jakarta | Indonesia | Sepeda | Ojek, becak, bajaj | Lampu merah, jalur khusus | Banjir, mudik, 17 Agustus |
| England | London | Inggris | Sepeda sewa / black cab | Taksi hitam, cuaca | Kotak kuning, zona biaya | Hujan, kabut, festival teater |
| Thailand | Bangkok | Thai | Samlor / tuk-tuk | Tuk-tuk, pasar | Jalur motor, putar balik | Festival air, hujan |
| Jepang | Tokyo (+Kyoto) | Jepang | Sepeda listrik / taksi | Rapi, omotenashi | Klakson dilarang, batas ketat | Sakura, typhoon |
| India | Mumbai/Delhi | Hindi | Cycle-rickshaw | Auto-rickshaw, kacau terkendali | Lampu merah, zona sempit | Monsun, festival |

## 7. Alur pengerjaan satu region (checklist)

1. Pilih kota dan distrik; riset referensi publik (tanpa merek).
2. Blok-out peta (graybox) dan rute; ukur performa.
3. Model dan stat kendaraan khas (Config/Vehicles); skin rarity.
4. Penumpang, event, aturan tilang lokal.
5. Outfit regional dan aksesoris kendaraan.
6. Teks: tambahkan key di Locales; terjemahkan; tinjau penutur asli; `missingKeys` kosong.
7. Uji performa HP low-end, uji deteksi negara (VPN/override), uji odds gacha teks.
8. Aktifkan flag Released region dan bahasa; rilis; pantau metrik.

## 8. Risiko lintas region

| Risiko | Mitigasi |
|---|---|
| Biaya aset/terjemahan melebihi rencana | Pakai kit bersama; komisi seperlunya; perbarui `04_FINANCIAL_REPORT.md` |
| Konten sensitif ditolak moderasi/menyinggung | Daftar larangan di atas; tinjau penutur asli |
| Beban performa peta besar | Anggaran part; pecah distrik; StreamingEnabled |
| Ekonomi tidak seimbang antar region | Reward regional ditata ulang; tes ekonomi lintas region |
| Deteksi region salah | Override pemain di Pengaturan |

## 9. Dokumen terkait
`01_GDD.md` (4.7, 6.1, 6.5) · `02_PRD.md` · `03_AGENT_CONTEXT.md` · `04_FINANCIAL_REPORT.md` · `05_TIMELINE.md` · kode: `src/shared/Config/Regions.luau`, `Vehicles.luau`, `src/shared/Localization/`.

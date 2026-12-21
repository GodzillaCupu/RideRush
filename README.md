# Ride Rush!

Game Roblox simulasi ojek: cari penumpang → jemput → antar → reward → upgrade dan koleksi. PvE, multiplayer, boncengan antar-pemain. Rilis v1.0: Jakarta; World Tour setelah itu.

Dokumen utama ada di [`00_docs/`](00_docs):

| File | Isi |
|---|---|
| [01_GDD.md](00_docs/01_GDD.md) | Desain game |
| [02_PRD.md](00_docs/02_PRD.md) | Identitas, tujuan, target pengguna |
| [03_AGENT_CONTEXT.md](00_docs/03_AGENT_CONTEXT.md) | Aturan agent + status terakhir |
| [04_FINANCIAL_REPORT.md](00_docs/04_FINANCIAL_REPORT.md) | Anggaran vs aktual |
| [05_TIMELINE.md](00_docs/05_TIMELINE.md) | Jadwal sampai publish dan World Tour |
| [06_REGIONS.md](00_docs/06_REGIONS.md) | Detail region: Jakarta, England, Thailand, Jepang, India |

Riset pasar: `../00_research/`.

## Struktur

```
01_ride_rush/
├─ 00_docs/                  dokumen produk
├─ src/
│  ├─ shared/                -> ReplicatedStorage.Shared
│  │  └─ Config/             data desain (Rarity, Vehicles, OrderStates)
│  ├─ server/                -> ServerScriptService.Server
│  │  ├─ init.server.luau
│  │  └─ Services/           DataService, OddsService, ...
│  └─ client/                -> StarterPlayer.StarterPlayerScripts.Client
│     ├─ init.client.luau
│     ├─ Controllers/
│     └─ UI/
├─ assets/                   aset sumber (bukan kode)
├─ tests/                    tes logika murni
├─ default.project.json      proyek Rojo
├─ stylua.toml, selene.toml  format dan lint
└─ CLAUDE.md                 pintu masuk agent
```

## Memulai

Prasyarat (belum terpasang saat kerangka dibuat): [Rojo](https://rojo.space), plugin Rojo untuk Roblox Studio, serta opsional StyLua dan Selene.

1. Pasang Rojo (mis. lewat Rokit/Aftman atau dari rilis resmi).
2. Buat place baru di Roblox Studio. Aktifkan **StreamingEnabled** di Workspace secara manual.
3. Jalankan server Rojo dari folder ini:

```powershell
rojo serve
```

4. Di Studio, buka plugin Rojo lalu **Connect**.

Build ke file place:

```powershell
rojo build -o build/RideRush.rbxl
```

## Aturan singkat
- Server otoritatif untuk reward, pembelian, inventori.
- Tidak memakai merek/IP nyata.
- Gacha berbayar wajib menampilkan odds numerik (total 100%).
- Jangan menyimpang dari GDD dan PRD; ubah dokumen dulu.

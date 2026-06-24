# Minecraft Bedrock Server di Railway

Server Minecraft Bedrock Edition yang siap deploy ke Railway, dibungkus dari
image resmi komunitas [`itzg/minecraft-bedrock-server`](https://github.com/itzg/docker-minecraft-bedrock-server).
Mendukung pemain dari Windows 10/11, Android, iOS, Xbox, PlayStation, dan
Nintendo Switch dalam satu server yang sama.

## Isi repo

- `Dockerfile` -- build instruction, berbasis image Bedrock resmi komunitas
- `railway.json` -- konfigurasi build & restart policy untuk Railway
- `.env.example` -- daftar environment variable yang perlu diisi di Railway
- `.gitignore` -- mencegah file env asli & data dunia ikut ter-commit

## Cara deploy ke Railway

### 1. Push repo ini ke GitHub

```bash
git init
git add .
git commit -m "Initial commit: Minecraft Bedrock server untuk Railway"
git branch -M main
git remote add origin https://github.com/USERNAME/minecraft-bedrock-railway.git
git push -u origin main
```

Ganti `USERNAME` dengan username GitHub kamu, dan buat repo kosong dulu di
GitHub (tanpa README/license otomatis) sebelum push.

### 2. Hubungkan ke Railway

1. Buka [railway.app](https://railway.app) dan login
2. **New Project** -> **Deploy from GitHub repo**
3. Pilih repo `minecraft-bedrock-railway` yang baru kamu push
4. Railway otomatis mendeteksi `Dockerfile` dan mulai build

### 3. Isi environment variables

Di tab **Variables** pada service, masukkan semua variabel dari
`.env.example`. Yang **wajib diisi** minimal:

| Variable | Nilai contoh | Keterangan |
|---|---|---|
| `EULA` | `TRUE` | Wajib, server tidak akan start tanpa ini |
| `SERVER_NAME` | `Server Saya` | Nama yang tampil di list server |
| `GAMEMODE` | `survival` | survival / creative / adventure |
| `MAX_PLAYERS` | `10` | Sesuaikan jumlah pemain kamu |

Variabel lain bisa dibiarkan default dari `.env.example`.

> Catatan: kalau `EULA=TRUE` tidak terbaca, coba ganti jadi huruf kecil
> `EULA=true` -- beberapa versi image lebih konsisten dengan lowercase.

### 4. Tambahkan persistent volume

1. Klik kanan pada service -> **Attach Volume** (atau tombol **+ New** -> **Volume**)
2. Set **Mount Path** = `/data`

Tanpa ini, dunia (world) akan **hilang setiap kali Railway redeploy**.

### 5. Expose port UDP

1. Masuk ke tab **Settings** -> **Networking**
2. Tambahkan port `19132` dengan protokol **UDP**
   (Bedrock wajib UDP, kalau salah pilih TCP pemain tidak akan bisa connect)
3. Railway akan memberi domain proxy publik, misalnya
   `xxxx.proxy.rlwy.net` beserta port mapping-nya

### 6. Hubungkan dari game

Di Minecraft Bedrock, pemain menambahkan server manual dengan:

- **Server Address**: domain dari Railway (`xxxx.proxy.rlwy.net`)
- **Port**: port yang Railway tampilkan di tab Networking (bisa berbeda dari 19132 karena Railway melakukan remap port)

## Menghemat kredit gratis (opsional)

Kalau server tidak dipakai 24/7, aktifkan mode **serverless** di pengaturan
deploy Railway -- service otomatis tidur setelah idle dan nyala lagi saat
ada yang coba join. Ini menghemat kredit trial/Hobby kamu secara signifikan
dibanding membiarkan service nyala terus tanpa pemain.

## Backup dunia

Dunia disimpan di volume `/data`. Unduh secara berkala lewat volume browser
Railway untuk jaga-jaga, terutama sebelum melakukan perubahan besar pada
environment variables atau upgrade versi.

## Troubleshooting

- **"Can't connect to server"** -> pastikan port di-set UDP, bukan TCP
- **Server gagal start, log menunjukkan kekurangan memori** -> upgrade dari
  Trial ke plan Hobby, RAM trial sering tidak cukup untuk Bedrock
- **Pemain mobile/console gagal connect, error "world not found"** -> pastikan
  semua pemain pakai versi Bedrock client yang sama

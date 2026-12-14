# PRIMOLAB Verus ARM Miner
### STB Armbian / Debian ARM64

PRIMOLAB Verus ARM Miner adalah paket instalasi dan pengelolaan miner VerusCoin (VRSC) untuk perangkat STB berbasis Armbian / Debian ARM64 (`aarch64`).

Proyek ini menggunakan PRIMO ARM Miner dengan sistem pengelolaan berbasis Bash. File program disimpan dalam format Base64 (`.b64`) di dalam arsip `encoded.zip`.

## 1. Persyaratan Sistem

| Komponen | Persyaratan |
|---|---|
| Perangkat | STB ARM64 |
| Sistem Operasi | Armbian / Debian |
| Arsitektur | aarch64 |
| Koneksi | Internet |
| Hak Akses | Root |
| Miner | PRIMO ARM Miner |
| Algoritma | VerusHash |

Periksa arsitektur perangkat:

```bash
uname -m
```

Jika hasilnya `aarch64`, berarti perangkat menggunakan arsitektur ARM64.

## 2. Persiapan Sistem

### Langkah 1 — Update dan Upgrade

```bash
apt update && apt upgrade -y
```

**Keterangan:**
- `apt update`: Memperbarui daftar paket.
- `apt upgrade -y`: Memperbarui paket sistem.
- `-y`: Menyetujui proses secara otomatis.

### Langkah 2 — Instal Paket Pendukung

```bash
apt install git curl wget nano bash coreutils unzip -y
```

**Keterangan:**

| Paket | Fungsi |
|---|---|
| git | Mengunduh repository GitHub |
| curl | Mengakses data melalui internet |
| wget | Mengunduh file |
| nano | Mengedit file |
| bash | Menjalankan skrip |
| coreutils | Menyediakan perintah dasar Linux |
| unzip | Mengekstrak file ZIP |

## 3. Mengunduh PRIMOLAB

### Langkah 3 — Clone Repository GitHub

```bash
git clone https://github.com/andiprasetyooo923-commits/verus-mining-andiencoe.git primolab-stb
```

Perintah ini mengunduh seluruh file proyek dari GitHub ke folder `primolab-stb`.

### Langkah 4 — Masuk ke Folder Proyek

```bash
cd /root/primolab-stb
```

Periksa file proyek:

```bash
ls -lah
```

## 4. Ekstraksi File Encoding

### Langkah 5 — Ekstrak encoded.zip

```bash
unzip -o encoded.zip
```

Perintah ini mengekstrak file encoding ke folder `encoded`.

Struktur folder:

```text
primolab-stb/
├── encoded.zip
└── encoded/
    ├── check-compat.b64
    ├── detect.b64
    ├── install.b64
    ├── manager.b64
    ├── monitoring.b64
    ├── obfuscate.b64
    ├── primolab.b64
    ├── start.b64
    ├── stop.b64
    └── verify.b64
```

### Langkah 6 — Siapkan Direktori Encoding

```bash
mkdir -p /opt/primolab/encoded
cp -fv encoded/*.b64 /opt/primolab/encoded/
```

**Keterangan:**
- `mkdir -p`: Membuat direktori encoding.
- `cp -fv`: Menyalin seluruh file `.b64`.
- Lokasi tujuan: `/opt/primolab/encoded/`.

**PENTING:** Langkah ini wajib dilakukan sebelum instalasi pada versi saat ini karena program membaca file encoding dari direktori tersebut.

Periksa hasil:

```bash
ls -lh /opt/primolab/encoded/
```

Pastikan `start.b64` dan file lainnya tersedia.

## 5. Memberikan Izin Eksekusi

### Langkah 7 — Aktifkan Izin File Skrip

```bash
chmod +x install.sh manager.sh start.sh stop.sh detect.sh check-compat.sh monitoring.sh verify.sh primolab.sh
```

**Keterangan:**

Perintah `chmod +x` memberikan izin eksekusi kepada seluruh file skrip PRIMOLAB.

Setelah izin diberikan, skrip dapat dijalankan langsung menggunakan `./nama-file.sh` tanpa mengetik `bash` di depannya.

## 6. Instalasi PRIMOLAB

### Langkah 8 — Jalankan Installer

```bash
./install.sh
```

**Keterangan:**

Menjalankan proses instalasi PRIMOLAB sesuai fungsi yang tersedia di dalam installer.

Tunggu sampai proses instalasi selesai.

### Langkah 9 — Jalankan Manager

```bash
./manager.sh
```

**Keterangan:**

Membuka menu utama PRIMOLAB untuk mengelola aktivitas miner.

Ikuti pilihan menu yang tersedia.

## 7. Perintah Pengelolaan Miner

| Perintah | Fungsi |
|---|---|
| `./manager.sh` | Membuka menu utama |
| `./start.sh` | Menjalankan miner |
| `./stop.sh` | Menghentikan miner |
| `./detect.sh` | Mendeteksi informasi sistem |
| `./check-compat.sh` | Memeriksa kompatibilitas |
| `./monitoring.sh` | Menjalankan monitoring |
| `./verify.sh` | Menjalankan verifikasi |
| `./primolab.sh` | Menjalankan program utama |

**Rekomendasi:** Gunakan `./manager.sh` sebagai cara utama untuk mengoperasikan PRIMOLAB.

## 8. Konfigurasi Miner

Lokasi konfigurasi:

```text
/opt/primolab/config.json
```

File konfigurasi digunakan untuk menyimpan pengaturan miner sesuai fitur yang tersedia, seperti:

- Wallet address.
- Worker name.
- Pool mining.
- Pengaturan koneksi.

### Pilihan Pool

| Nama Pool | Server |
|---|---|
| Luckpool Asia | ap.luckpool.net:3960 |
| Vipor Asia | sg.vipor.net:5040 |
| Custom Pool | Pengaturan manual |

Pastikan alamat wallet dan pengaturan pool sudah benar sebelum memulai mining.

## 9. Struktur Direktori Instalasi

### Folder Proyek

```text
/root/primolab-stb/
```

Berisi README, installer, manager, skrip pendukung, dan arsip encoding.

### Folder Instalasi

```text
/opt/primolab/
```

Merupakan direktori instalasi PRIMOLAB.

### Folder Encoding

```text
/opt/primolab/encoded/
```

Tempat penyimpanan seluruh file `.b64` yang dibutuhkan program.

### File Konfigurasi

```text
/opt/primolab/config.json
```

Tempat penyimpanan konfigurasi miner.

## 10. Troubleshooting

### Error: start.b64 No such file or directory

Contoh pesan:

```text
base64: /opt/primolab/encoded/start.b64:
No such file or directory
```

**Penyebab:** File encoding belum diekstrak atau belum disalin ke direktori instalasi.

**Solusi:**

```bash
cd /root/primolab-stb

unzip -o encoded.zip

mkdir -p /opt/primolab/encoded

cp -fv encoded/*.b64 /opt/primolab/encoded/
```

### Error: Permission Denied

**Penyebab:** File skrip belum memiliki izin eksekusi.

**Solusi:**

```bash
chmod +x install.sh manager.sh start.sh stop.sh detect.sh check-compat.sh monitoring.sh verify.sh primolab.sh
```

### Error: encoded.zip Tidak Ditemukan

**Penyebab:** Terminal tidak berada di folder proyek atau file ZIP tidak tersedia.

**Solusi:**

```bash
cd /root/primolab-stb
ls -lh encoded.zip
```

## 11. Lisensi

MIT License.

## 12. Pengembang

**Project:** PRIMOLAB Verus ARM Miner

**Developer:** ANDI ENCOE

**GitHub Repository:**

https://github.com/andiprasetyooo923-commits/verus-mining-andiencoe

---

**PRIMOLAB — Verus ARM Mining Project**

Developed for STB ARM64 / Armbian / Debian.

# Primolab Verus ARM Miner (STB Armbian / Debian ARM64)

Paket skrip instalasi, konfigurasi, dan manajemen proses untuk menjalankan **Verus ARM Miner (`primo-arm-miner`)** secara stabil di perangkat **STB (Set-Top Box)** berbasis **Armbian / Debian ARM64 (aarch64)**.

---

## 1. Spesifikasi & Persyaratan Sistem

- **Perangkat:** STB ARM64 (`aarch64` / `armv8`), seperti HG680P, B860H, X96, atau board ARM64 sejenis.
- **Sistem Operasi:** Armbian / Debian / Ubuntu ARM64.
- **Akses:** User `root` atau akun dengan hak `sudo`.
- **Koneksi:** Internet aktif di STB untuk mengunduh dependensi dan terhubung ke pool mining.

Cek arsitektur STB sebelum mulai:
```bash
uname -m
```
Pastikan output menampilkan **`aarch64`**.

---

## 2. Struktur File Repositori

| File | Fungsi |
| :--- | :--- |
| `install.sh` | Menginstal paket dependensi sistem, menyiapkan direktori `/opt/primolab`, dan mengatur izin file. |
| `start.sh` | Melakukan verifikasi integritas file (`SHA-256`) dan menjalankan proses miner. |
| `stop.sh` | Menghentikan proses miner yang sedang aktif dengan aman. |
| `config.json` | Menyimpan konfigurasi pool, alamat wallet Verus (VRSC), nama worker, jumlah thread CPU, dan algoritma. |

---

## 3. Langkah Instalasi di STB

### Langkah 1: Masuk ke STB via SSH
Login ke terminal STB sebagai `root`:
```bash
ssh root@IP_STB
```

### Langkah 2: Clone Repositori
Unduh repositori ini ke STB dan masuk ke foldernya:
```bash
git clone https://github.com/andiprasetyooo923-commits/primolab-stb.git
cd primolab-stb
```
*(Jika `git` belum terpasang di STB, jalankan `apt update && apt install -y git` terlebih dahulu.)*

### Langkah 3: Beri Izin Eksekusi pada Skrip
```bash
chmod +x install.sh start.sh stop.sh
```

### Langkah 4: Jalankan Instalasi
```bash
./install.sh
```
Skrip ini akan menyiapkan lingkungan kerja di `/opt/primolab` beserta dependensi yang dibutuhkan oleh miner.

---

## 4. Konfigurasi `config.json`

Sebelum menjalankan miner, sesuaikan isi `config.json` (atau `/opt/primolab/config.json`) dengan data pool dan wallet milikmu:

```bash
nano /opt/primolab/config.json
```

Pastikan bagian berikut sudah diisi dengan benar:
- **`url` / `pool`:** Alamat stratum pool Verus (contoh: `stratum+tcp://ap.luckpool.net:3956`).
- **`user` / `wallet`:** Alamat wallet Verus (`R...`) diikuti nama worker (contoh: `RWalletAnda.stb01`).
- **`pass`:** Password pool (umumnya `x` atau `hybrid`).
- **`algo`:** `verushash`
- **`threads`:** Jumlah core CPU STB yang ingin dipakai (misalnya `4` untuk STB quad-core; kurangi menjadi `3` jika suhu STB cepat panas).

Simpan perubahan di `nano` dengan menekan **`Ctrl + O`**, **`Enter`**, lalu **`Ctrl + X`**.

---

## 5. Menjalankan, Memantau, dan Menghentikan Miner

### Menjalankan Miner
Masuk ke direktori instalasi dan jalankan `start.sh`:
```bash
cd /opt/primolab
./start.sh
```

### Menjalankan di Latar Belakang (Agar Tetap Jalan Saat SSH Ditutup)
Gunakan `nohup`, `screen`, atau `tmux` supaya miner tidak berhenti ketika terminal SSH keluar:
```bash
cd /opt/primolab
nohup ./start.sh > /opt/primolab/miner.log 2>&1 &
```

### Memantau Status & Suhu STB
- **Cek apakah proses miner aktif:**
  ```bash
  ps aux | grep primo-arm-miner
  ```
- **Lihat log miner secara langsung:**
  ```bash
  tail -f /opt/primolab/miner.log
  ```
- **Cek suhu CPU STB (penting untuk operasi 24 jam):**
  ```bash
  cat /sys/class/thermal/thermal_zone0/temp
  ```
  *(Nilai dibagi 1000 adalah suhu dalam °C, misal `62000` = `62°C`. Usahakan suhu tetap di bawah `75°C` dengan heatsink/kipas tambahan.)*

### Menghentikan Miner
```bash
cd /opt/primolab
./stop.sh
```

---

## 6. Pemecahan Masalah Umum (Troubleshooting)

- **Permission denied saat menjalankan `./install.sh` atau `./start.sh`:**
  Jalankan ulang `chmod +x install.sh start.sh stop.sh` dan pastikan kamu login sebagai `root`.
- **Verifikasi SHA-256 gagal di `start.sh`:**
  Pastikan binary `primo-arm-miner` dan file pendukung di `/opt/primolab` tidak rusak atau terpotong saat proses unduhan.
- **STB restart sendiri atau *hang* saat mining:**
  Kurangi jumlah `threads` di `config.json` (misalnya dari `4` ke `3`), periksa adaptor daya STB (gunakan minimal 12V 2A), dan tambahkan pendingin/kipas pada heatsink STB.

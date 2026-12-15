# PRIMOLAB Verus ARM Miner
### Armbian / Debian ARM64 STB

PRIMOLAB Verus ARM Miner is an installation and management package for the VerusCoin (VRSC) miner designed for set-top box (STB) devices running Armbian / Debian ARM64 (`aarch64`).

This project uses PRIMO ARM Miner with a Bash-based management system. Program files are stored in Base64 (`.b64`) format inside the `encoded.zip` archive.

> **⚠️ CATATAN PENTING PENGGUNA / IMPORTANT USER NOTICE:**
> * **Sebelum memulai instalasi**, pengguna **wajib melakukan flash / update firmware Armbian versi terbaru** yang sesuai dengan tipe perangkat STB dan DTB masing-masing (misalnya Amlogic S905x / B860H / HG680P).
> * Pastikan perangkat sudah bisa *booting* normal ke Armbian (`aarch64`) dan terhubung ke internet sebelum menjalankan langkah-langkah di bawah ini.
> * *(Before starting, users **must flash or update to the latest Armbian release** compatible with their specific STB model and DTB, and ensure the device boots properly into `aarch64` with an active internet connection).*

---

## 1. System Requirements

| Component | Requirement |
|---|---|
| Device | ARM64 STB |
| Operating System | Latest Armbian / Debian (Flashed according to your device model & DTB) |
| Architecture | aarch64 |
| Connection | Internet |
| Privileges | Root |
| Miner | PRIMO ARM Miner |
| Algorithm | VerusHash |

Check the device architecture:

    uname -m

If the output is `aarch64`, the device uses the ARM64 architecture.

---

## 2. System Preparation

### Step 1 — Update and Upgrade

    apt update && apt upgrade -y

**Notes:**
- `apt update`: Updates the package list.
- `apt upgrade -y`: Upgrades system packages.
- `-y`: Automatically confirms prompts during the process.

### Step 2 — Install Required Packages

    apt install git curl wget nano bash coreutils unzip -y

**Notes:**

| Package | Function |
|---|---|
| git | Clones the GitHub repository |
| curl | Fetches data over the internet |
| wget | Downloads files |
| nano | Edits files |
| bash | Runs scripts |
| coreutils | Provides basic Linux utilities |
| unzip | Extracts ZIP archives |

---

## 3. Downloading PRIMOLAB

### Step 3 — Clone the GitHub Repository

    cd ~ && git clone https://github.com/andiprasetyooo923-commits/primolab-stb.git && cd primolab-stb

This command downloads all project files from GitHub into the `/root/primolab-stb` folder.

### Step 4 — Enter the Project Folder

    cd /root/primolab-stb

Check the project files:

    ls -lah

---

## 4. Extracting Encoded Files

### Step 5 — Extract encoded.zip

    unzip -o encoded.zip

This command extracts the encoded files into the `encoded` folder.

Folder structure:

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

### Step 6 — Prepare the Encoding Directory

    mkdir -p /opt/primolab/encoded && cp -fv encoded/*.b64 /opt/primolab/encoded/

**Notes:**
- `mkdir -p`: Creates the encoding directory.
- `cp -fv`: Copies all `.b64` files.
- Destination path: `/opt/primolab/encoded/`.

**IMPORTANT:** This step is required before installation in the current version because the program reads the encoded files from that directory.

Check the result:

    ls -lh /opt/primolab/encoded/

Make sure `start.b64` and the other files are present.

---

## 5. Setting Execute Permissions

### Step 7 — Enable Permissions on Script Files

    chmod +x install.sh manager.sh start.sh stop.sh detect.sh check-compat.sh monitoring.sh verify.sh primolab.sh

**Notes:**

The `chmod +x` command grants execute permission to all PRIMOLAB script files.

Once permissions are set, scripts can be run directly using `./script-name.sh` without typing `bash` in front of them.

---

## 6. Installing PRIMOLAB

### Step 8 — Run the Installer

    ./install.sh

**Notes:**

Runs the PRIMOLAB installation process according to the functions in the installer.

Wait until the installation completes.

### Step 9 — Run the Manager (Manual Test)

    ./manager.sh

**Notes:**

Opens the main PRIMOLAB menu to manage miner activity. Select option **`1`** and press **`Enter`** to verify that the miner starts properly before configuring auto-run.

---

## 7. Auto-Run on Boot (`systemd`)

Set up a `systemd` service so PRIMOLAB automatically runs `./manager.sh` and selects option **`1`** whenever the STB boots up.

### Step 10 — Create the `systemd` Service File

    cat <<'EOF' > /etc/systemd/system/primolab-stb.service
    [Unit]
    Description=Primolab STB Auto Run
    After=network-online.target
    Wants=network-online.target

    [Service]
    Type=oneshot
    User=root
    WorkingDirectory=/root/primolab-stb
    ExecStart=/bin/bash -c 'printf "1\n" | /root/primolab-stb/manager.sh'
    RemainAfterExit=yes

    [Install]
    WantedBy=multi-user.target
    EOF

### Step 11 — Enable, Start, and Verify the Service

    systemctl daemon-reload
    systemctl enable primolab-stb.service
    systemctl start primolab-stb.service
    systemctl status primolab-stb.service
    journalctl -u primolab-stb.service -n 40 --no-pager

### Step 12 — Install System to Internal eMMC (Optional)

If you are currently booting Armbian from a USB flash drive or MicroSD card and want the system (including the auto-run service) to remain active after removing external media:

    armbian-install

1. Select your exact STB model / DTB from the list and wait until the copy process completes.
2. Shut down the STB safely: `poweroff`
3. Unplug the USB flash drive or MicroSD card, then power the STB back on to boot directly from internal eMMC with auto-run enabled.

---

## 8. Miner Management Commands

| Command | Function |
|---|---|
| `./manager.sh` | Opens the main menu |
| `./start.sh` | Starts the miner |
| `./stop.sh` | Stops the miner |
| `./detect.sh` | Detects system information |
| `./check-compat.sh` | Checks compatibility |
| `./monitoring.sh` | Starts monitoring |
| `./verify.sh` | Runs verification |
| `./primolab.sh` | Runs the main program |
| `systemctl status primolab-stb.service` | Checks auto-run service status |
| `journalctl -u primolab-stb.service -n 40 --no-pager` | Views auto-run service logs |

**Recommendation:** Use `./manager.sh` as the primary way to operate PRIMOLAB.

---

## 9. Miner Configuration

Configuration path:

    /opt/primolab/config.json

The configuration file stores miner settings according to available features, such as:

- Wallet address.
- Worker name.
- Mining pool.
- Connection settings.

### Pool Options

| Pool Name | Server |
|---|---|
| Luckpool Asia | ap.luckpool.net:3960 |
| Vipor Asia | sg.vipor.net:5040 |
| Custom Pool | Manual configuration |

Make sure your wallet address and pool settings are correct before starting to mine.

---

## 10. Installation Directory Structure

### Project Folder

    /root/primolab-stb/

Contains the README, installer, manager, helper scripts, and encoding archive.

### Installation Folder

    /opt/primolab/

The PRIMOLAB installation directory.

### Encoding Folder

    /opt/primolab/encoded/

Stores all `.b64` files required by the program.

### Configuration File

    /opt/primolab/config.json

Stores the miner configuration.

### Auto-Run Service File

    /etc/systemd/system/primolab-stb.service

Stores the `systemd` unit configuration for automatic startup on boot.

---

## 11. Troubleshooting

### Error: start.b64 No such file or directory

Example message:

    base64: /opt/primolab/encoded/start.b64:
    No such file or directory

**Cause:** The encoded files have not been extracted or copied to the installation directory.

**Solution:**

    cd /root/primolab-stb
    unzip -o encoded.zip
    mkdir -p /opt/primolab/encoded
    cp -fv encoded/*.b64 /opt/primolab/encoded/

### Error: Permission Denied

**Cause:** The script files do not have execute permission.

**Solution:**

    chmod +x install.sh manager.sh start.sh stop.sh detect.sh check-compat.sh monitoring.sh verify.sh primolab.sh

### Error: encoded.zip Not Found

**Cause:** The terminal is not inside the project folder or the ZIP file is missing.

**Solution:**

    cd /root/primolab-stb
    ls -lh encoded.zip

### Issue: Auto-Run Does Not Start on Boot

**Cause:** The `systemd` service is not enabled or `manager.sh` is not executable.

**Solution:**

    chmod +x /root/primolab-stb/manager.sh
    systemctl daemon-reload
    systemctl enable primolab-stb.service
    systemctl restart primolab-stb.service
    systemctl status primolab-stb.service

---

## 12. License

MIT License.

---

## 13. Developer

**Project:** PRIMOLAB Verus ARM Miner

**Developer:** ANDI ENCOE

**GitHub Repository:**

https://github.com/andiprasetyooo923-commits/verus-mining-andiencoe

---

**PRIMOLAB — Verus ARM Mining Project**

Developed for ARM64 STB / Armbian / Debian.

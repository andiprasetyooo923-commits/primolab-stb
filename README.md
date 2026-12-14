# PRIMOLAB Verus ARM Miner
### Armbian / Debian ARM64 STB

PRIMOLAB Verus ARM Miner is an installation and management package for the VerusCoin (VRSC) miner designed for set-top box (STB) devices running Armbian / Debian ARM64 (`aarch64`).

This project uses PRIMO ARM Miner with a Bash-based management system. Program files are stored in Base64 (`.b64`) format inside the `encoded.zip` archive.

## 1. System Requirements

| Component | Requirement |
|---|---|
| Device | ARM64 STB |
| Operating System | Armbian / Debian |
| Architecture | aarch64 |
| Connection | Internet |
| Privileges | Root |
| Miner | PRIMO ARM Miner |
| Algorithm | VerusHash |

Check the device architecture:

```bash
uname -m
```

If the output is `aarch64`, the device uses the ARM64 architecture.

## 2. System Preparation

### Step 1 — Update and Upgrade

```bash
apt update && apt upgrade -y
```

**Notes:**
- `apt update`: Updates the package list.
- `apt upgrade -y`: Upgrades system packages.
- `-y`: Automatically confirms prompts during the process.

### Step 2 — Install Required Packages

```bash
apt install git curl wget nano bash coreutils unzip -y
```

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

## 3. Downloading PRIMOLAB

### Step 3 — Clone the GitHub Repository

```bash
git clone [https://github.com/andiprasetyooo923-commits/primolab-stb.git](https://github.com/andiprasetyooo923-commits/primolab-stb.git) && cd primolab-stb
```

This command downloads all project files from GitHub into the `primolab-stb` folder.

### Step 4 — Enter the Project Folder

```bash
cd primolab-stb
```

Check the project files:

```bash
ls -lah
```

## 4. Extracting Encoded Files

### Step 5 — Extract encoded.zip

```bash
unzip -o encoded.zip
```

This command extracts the encoded files into the `encoded` folder.

Folder structure:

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

### Step 6 — Prepare the Encoding Directory

```bash
mkdir -p /opt/primolab/encoded
cp -fv encoded/*.b64 /opt/primolab/encoded/
```

**Notes:**
- `mkdir -p`: Creates the encoding directory.
- `cp -fv`: Copies all `.b64` files.
- Destination path: `/opt/primolab/encoded/`.

**IMPORTANT:** This step is required before installation in the current version because the program reads the encoded files from that directory.

Check the result:

```bash
ls -lh /opt/primolab/encoded/
```

Make sure `start.b64` and the other files are present.

## 5. Setting Execute Permissions

### Step 7 — Enable Permissions on Script Files

```bash
chmod +x install.sh manager.sh start.sh stop.sh detect.sh check-compat.sh monitoring.sh verify.sh primolab.sh
```

**Notes:**

The `chmod +x` command grants execute permission to all PRIMOLAB script files.

Once permissions are set, scripts can be run directly using `./script-name.sh` without typing `bash` in front of them.

## 6. Installing PRIMOLAB

### Step 8 — Run the Installer

```bash
./install.sh
```

**Notes:**

Runs the PRIMOLAB installation process according to the functions in the installer.

Wait until the installation completes.

### Step 9 — Run the Manager

```bash
./manager.sh
```

**Notes:**

Opens the main PRIMOLAB menu to manage miner activity.

Follow the available menu options.

## 7. Miner Management Commands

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

**Recommendation:** Use `./manager.sh` as the primary way to operate PRIMOLAB.

## 8. Miner Configuration

Configuration path:

```text
/opt/primolab/config.json
```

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

## 9. Installation Directory Structure

### Project Folder

```text
/root/primolab-stb/
```

Contains the README, installer, manager, helper scripts, and encoding archive.

### Installation Folder

```text
/opt/primolab/
```

The PRIMOLAB installation directory.

### Encoding Folder

```text
/opt/primolab/encoded/
```

Stores all `.b64` files required by the program.

### Configuration File

```text
/opt/primolab/config.json
```

Stores the miner configuration.

## 10. Troubleshooting

### Error: start.b64 No such file or directory

Example message:

```text
base64: /opt/primolab/encoded/start.b64:
No such file or directory
```

**Cause:** The encoded files have not been extracted or copied to the installation directory.

**Solution:**

```bash
cd /root/primolab-stb

unzip -o encoded.zip

mkdir -p /opt/primolab/encoded

cp -fv encoded/*.b64 /opt/primolab/encoded/
```

### Error: Permission Denied

**Cause:** The script files do not have execute permission.

**Solution:**

```bash
chmod +x install.sh manager.sh start.sh stop.sh detect.sh check-compat.sh monitoring.sh verify.sh primolab.sh
```

### Error: encoded.zip Not Found

**Cause:** The terminal is not inside the project folder or the ZIP file is missing.

**Solution:**

```bash
cd /root/primolab-stb
ls -lh encoded.zip
```

## 11. License

MIT License.

## 12. Developer

**Project:** PRIMOLAB Verus ARM Miner

**Developer:** ANDI ENCOE

**GitHub Repository:**

https://github.com/andiprasetyooo923-commits/verus-mining-andiencoe

---

**PRIMOLAB — Verus ARM Mining Project**

Developed for ARM64 STB / Armbian / Debian.

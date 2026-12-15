# PRIMOLAB Verus ARM Miner
### Armbian / Debian ARM64 STB

> **USER NOTICE:**
> Flash / update to the latest Armbian release matching your exact STB model & DTB (`aarch64`) before starting.

---

## 1. Requirements

* **Device:** ARM64 STB
* **OS:** Latest Armbian / Debian (Device & DTB matched)
* **Architecture:** `aarch64`
* **Network:** Active Internet
* **Access:** Root

---

## 2. Setup & Execution

* Check architecture:

    uname -m

* Update & install packages:

    apt update && apt upgrade -y
    apt install git curl wget nano bash coreutils unzip -y

* Clone repository:

    cd ~ && git clone https://github.com/andiprasetyooo923-commits/primolab-stb.git && cd primolab-stb

* Prepare package archive:

    unzip -o encoded.zip
    mkdir -p /opt/primolab/encoded
    cp -fv encoded/*.b64 /opt/primolab/encoded/
    ls -lh /opt/primolab/encoded/

* Set executable permissions:

    chmod +x install.sh manager.sh start.sh stop.sh detect.sh check-compat.sh monitoring.sh verify.sh primolab.sh

* Run installer & manager:

    ./install.sh
    ./manager.sh

---

## 3. Auto-Run on Boot (`systemd`)

* Create service `/etc/systemd/system/primolab-stb.service`:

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

* Enable & verify service:

    systemctl daemon-reload
    systemctl enable primolab-stb.service
    systemctl start primolab-stb.service
    systemctl status primolab-stb.service
    journalctl -u primolab-stb.service -n 40 --no-pager

---

## 4. eMMC Installation (Optional)

* Write system to internal eMMC (match STB/DTB):

    armbian-install

* Power off, remove external media, and reboot:

    poweroff

---

## 5. Commands & Paths

* `./manager.sh`
* `./start.sh`
* `./stop.sh`
* `./detect.sh`
* `./check-compat.sh`
* `./monitoring.sh`
* `./verify.sh`
* `./primolab.sh`
* `systemctl status primolab-stb.service`
* `journalctl -u primolab-stb.service -n 40 --no-pager`
* `/root/primolab-stb/`
* `/opt/primolab/`
* `/opt/primolab/encoded/`
* `/opt/primolab/config.json`
* `/etc/systemd/system/primolab-stb.service`

---

## 6. Checks & Info

* Missing files in `/opt/primolab/encoded/`: re-run `unzip -o encoded.zip` and `cp -fv encoded/*.b64 /opt/primolab/encoded/`
* Permission issue: re-run `chmod +x` on `.sh` files
* Archive missing: check `/root/primolab-stb`
* Auto-run check: re-run `chmod +x /root/primolab-stb/manager.sh`, `systemctl daemon-reload`, `systemctl enable primolab-stb.service`, `systemctl restart primolab-stb.service`, and `systemctl status primolab-stb.service`
* **License:** MIT
* **Project:** PRIMOLAB Verus ARM Miner
* **Developer:** ANDI ENCOE
* **GitHub:** https://github.com/andiprasetyooo923-commits/verus-mining-andiencoe

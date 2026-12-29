# MENCos 1.0

![MENCos Logo](assets/mencos-logo.png)

## Wersja Polska

**MENCos** to lekka polska dystrybucja systemu GNU/Linux oparta na **Debianie 13 (Trixie)** ze srodowiskiem graficznym **XFCE** oraz dockiem **Plank**, stworzona jako edukacyjna platforma do nauki administracji systemami i przygotowania do egzaminu zawodowego **INF.02**.

### Najwazniejsze funkcje
- **Interaktywny Trener INF.02 (`mencos-lab`):** 10 praktycznych zadan egzaminacyjnych z automatyczna weryfikacja w czasie rzeczywistym oraz plikiem sciagi `Instrukcja-INF02.txt` na pulpicie.
- **Prywatnosc i siec:** Wbudowany **Tor Browser** (`torbrowser-launcher`) oraz pelna obsluga **VPN (`WireGuard` + `OpenVPN`)** z poziomu menedzera sieci na gornym pasku.
- **Zabezpieczenia klasy produkcyjnej:** Aktywna zapora sieciowa **UFW** (*Default Deny Incoming*), **Fail2Ban**, **AppArmor**, automatyczne aktualizacje bezpieczenstwa (`unattended-upgrades`) oraz utwardzone parametry jadra i sieci (`sysctl` + `modprobe`).
- **Autorska oprawa graficzna:** Dedykowane logo MENCos, 3 autorskie tapety oraz graficzny instalator **Calamares**.

### Budowanie obrazu `.iso` ze zrodel
```bash
sudo apt update && sudo apt install -y live-build
mkdir -p ~/mencos-build && cp -r * ~/mencos-build/
cd ~/mencos-build
lb config --architecture amd64 --distribution trixie --archive-areas "main contrib non-free non-free-firmware"
sudo lb build
```

---

## English Version

**MENCos** is a lightweight Polish GNU/Linux distribution based on **Debian 13 (Trixie)** featuring the **XFCE** desktop environment and **Plank** dock, designed as an educational platform for Linux system administration and **INF.02** vocational IT exam preparation.

### Key Features
- **Interactive INF.02 Exam Trainer (`mencos-lab`):** 10 hands-on Linux administration tasks with real-time automated grading and an on-desktop command cheat sheet (`Instrukcja-INF02.txt`).
- **Production-Grade Security Hardening:** Active **UFW** firewall (*Default Deny Incoming*), **Fail2Ban**, **AppArmor**, automated security patches (`unattended-upgrades`), and hardened kernel/network parameters (`sysctl` + `modprobe`).
- **Custom Visual Identity:** Custom MENCos branding, 3 custom wallpapers, and the **Calamares** graphical installer.

### Building the `.iso` Image from Source
```bash
sudo apt update && sudo apt install -y live-build
mkdir -p ~/mencos-build && cp -r * ~/mencos-build/
cd ~/mencos-build
lb config --architecture amd64 --distribution trixie --archive-areas "main contrib non-free non-free-firmware"
sudo lb build
```

## License / Licencja
Distributed under the **MIT License** - see `LICENSE` for more information.

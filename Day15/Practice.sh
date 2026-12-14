## Safe Practice with Small Packeges

# 1. Refresh and check for upgrades

->$ sudo apt update

# Output ->

Hit:1 http://archive.ubuntu.com/ubuntu resolute InRelease
Hit:2 http://security.ubuntu.com/ubuntu resolute-security InRelease
Hit:3 http://archive.ubuntu.com/ubuntu resolute-updates InRelease
Hit:4 http://archive.ubuntu.com/ubuntu resolute-backports InRelease
Reading package lists...

->$ apt list --upgradable

# Output ->

Listing...
apt/resolute-updates 3.2.2ubuntu0.1 amd64 [upgradable from: 3.2.0]
base-files/resolute-updates 14ubuntu6.3 amd64 [upgradable from: 14ubuntu6.1]
binutils-common/resolute-updates,resolute-security 2.46-3ubuntu2.1 amd64 [upgradable from: 2.46-3ubuntu2]
binutils-x86-64-linux-gnu/resolute-updates,resolute-security 2.46-3ubuntu2.1 amd64 [upgradable from: 2.46-3ubuntu2]

# 2. Search for a package

->$ apt search tree

# Output ->
Sorting...
Full Text Search...
389-ds-base/resolute 3.1.2+vendor1-2 amd64
  389 Directory Server suite - server

ack/resolute 3.8.1-1 all
  grep-like program specifically for large source trees

acpica-tools/resolute 20251212-1 amd64
  ACPICA tools for the development and debug of ACPI tables

->$ apt show tree

# Output ->
Package: tree
Version: 2.3.1-1
Priority: optional
Section: universe/utils
Origin: Ubuntu
Maintainer: Ubuntu Developers <ubuntu-devel-discuss@lists.ubuntu.com>
Original-Maintainer: Florian Ernst <florian@debian.org>
Bugs: https://bugs.launchpad.net/ubuntu/+filebug
Installed-Size: 125 kB
Depends: libc6 (>= 2.38)

# 3. Simulate first

->$ sudo apt install --dry-run tree

# Output ->
Installing:
  tree

Summary:
  Upgrading: 0, Installing: 1, Removing: 0, Not Upgrading: 208
Inst tree (2.3.1-1 Ubuntu:26.04/resolute [amd64])
Conf tree (2.3.1-1 Ubuntu:26.04/resolute [amd64])

# 4. Install it for real

->$ sudo apt install tree

# Output ->
Installing:
  tree

Summary:
  Upgrading: 0, Installing: 1, Removing: 0, Not Upgrading: 208
  Download size: 53.5 kB
  Space needed: 125 kB / 1011 GB available

Get:1 http://archive.ubuntu.com/ubuntu resolute/universe amd64 tree amd64 2.3.1-1 [53.5 kB]
Fetched 53.5 kB in 2s (26.6 kB/s)
Selecting previously unselected package tree.
(Reading database ... 37373 files and directories currently installed.)
Preparing to unpack .../tree_2.3.1-1_amd64.deb ...
Unpacking tree (2.3.1-1) ...
Setting up tree (2.3.1-1) ...
Processing triggers for man-db (2.13.1-1build1) ...

# 5. Verify

->$ which tree
/usr/bin/tree

->$ tree --version
tree v2.3.1 © 1996 - 2026 by Steve Baker, Thomas Moore, Francesc Rocher, Florian Sesser, Kyosuke Tokoro

->$ apt list --installed | grep "^tree"
tree/resolute,now 2.3.1-1 amd64 [installed]

# 6. Use it
->$ tree /tmp

# Output ->
/tmp
├── snap-private-tmp  [error opening dir]
├── systemd-private-a3d9abf6d5b44fa18cc6f80aeda89baa-chrony.service-tOLmPt  [error opening dir]
├── systemd-private-a3d9abf6d5b44fa18cc6f80aeda89baa-polkit.service-zuAEXW  [error opening dir]
└── systemd-private-a3d9abf6d5b44fa18cc6f80aeda89baa-systemd-logind.service-dNHs2L  [error opening dir]

5 directories, 0 files

# 7. Remove (keep config), then purge (delete config)

->$ sudo apt remove tree

# Output ->
REMOVING:
  tree

Summary:
  Upgrading: 0, Installing: 0, Removing: 1, Not Upgrading: 208
  Freed space: 125 kB

Continue? [Y/n] y
(Reading database ... 37378 files and directories currently installed.)
Removing tree (2.3.1-1) ...
Processing triggers for man-db (2.13.1-1build1) ...

->$ sudo apt purge tree

# Output ->
Package 'tree' is not installed, so not removed
Summary:
  Upgrading: 0, Installing: 0, Removing: 0, Not Upgrading: 208

# 8. Clean up

->$ sudo apt autoremove

Summary:
  Upgrading: 0, Installing: 0, Removing: 0, Not Upgrading: 208

->$ sudo apt clean

## Try a Second Package

->$ sudo apt install htop

# Output ->
Installing:
  htop

Suggested packages:
  lm-sensors  strace

Summary:
  Upgrading: 0, Installing: 1, Removing: 0, Not Upgrading: 208
  Download size: 177 kB
  Space needed: 451 kB / 1011 GB available

Get:1 http://archive.ubuntu.com/ubuntu resolute/main amd64 htop amd64 3.4.1-5build2 [177 kB]
Fetched 177 kB in 2s (86.3 kB/s)
Selecting previously unselected package htop.
(Reading database ... 37373 files and directories currently installed.)
Preparing to unpack .../htop_3.4.1-5build2_amd64.deb ...
Unpacking htop (3.4.1-5build2) ...
Setting up htop (3.4.1-5build2) ...
Processing triggers for hicolor-icon-theme (0.18-2build1) ...
Processing triggers for man-db (2.13.1-1build1) ...

->$ htop
press q to quit

->$ sudo apt purge htop

# Output ->
REMOVING:
  htop*

Summary:
  Upgrading: 0, Installing: 0, Removing: 1, Not Upgrading: 208
  Freed space: 451 kB

Continue? [Y/n] y
(Reading database ... 37381 files and directories currently installed.)
Removing htop (3.4.1-5build2) ...
Processing triggers for man-db (2.13.1-1build1) ...
Processing triggers for hicolor-icon-theme (0.18-2build1) ...

## Check Disk Space Used by Cache

-> du -sh /var/cache/apt/archives


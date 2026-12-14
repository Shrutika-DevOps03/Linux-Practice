# Day 15: Master Package Management with APT

**Time Spent:** 90 min
**Difficulty:** ⭐⭐ Beginner-Intermediate

## Today's Learning
- Use `apt update` and `apt upgrade`
- Install packages with `apt install`
- Search for packages with `apt search`
- Remove packages with `apt remove` and `apt purge`
- Understand what a package manager and repository are
- Clean up unused packages safely

## Understanding APT

### What is APT?
APT (Advanced Package Tool) installs, updates and removes software on Debian-based systems (Ubuntu, Debian, Linux Mint). Software comes from online **repositories** listed in `/etc/apt/sources.list` and `/etc/apt/sources.list.d/`.

```
Package   = software bundled with its metadata and dependencies
Repository = server that stores packages
Dependency = another package your package needs to work
```

Installing, updating and removing require root, so use `sudo`. Searching and viewing do not.

## APT UPDATE vs APT UPGRADE

### apt update - Refresh the package LIST (installs nothing)
```bash
sudo apt update
# Downloads the latest list of available packages and versions
# Output ends with something like: "12 packages can be upgraded"
```

### apt upgrade - Install newer versions of installed packages
```bash
sudo apt upgrade              # Upgrade all installed packages
sudo apt upgrade -y           # Auto-answer yes (skip the prompt)
apt list --upgradable         # Preview what would be upgraded

# Upgrade one package only
sudo apt install --only-upgrade packagename
```

### apt full-upgrade - Upgrade and allow removals if needed
```bash
sudo apt full-upgrade         # Handles changing dependencies
```

### The Standard Routine
```bash
sudo apt update && sudo apt upgrade
```
Always run `update` first, otherwise `upgrade` works from an outdated list.

## APT INSTALL

```bash
sudo apt install htop                 # Install one package
sudo apt install htop tree curl       # Install several at once
sudo apt install -y tree              # Skip the confirmation prompt
sudo apt install --dry-run tree       # Simulate: show what WOULD happen
sudo apt install tree=2.1.1-2         # Specific version (if available)
sudo apt install --reinstall tree     # Reinstall a broken package
```

### Reading the Install Output
```
The following NEW packages will be installed:   <- what is being added
  tree
0 upgraded, 1 newly installed, 0 to remove      <- summary
Need to get 47 kB of archives.                  <- download size
After this operation, 116 kB disk space used.   <- disk impact
Do you want to continue? [Y/n]                  <- your chance to cancel
```

## APT SEARCH and SHOW

```bash
apt search keyword                    # Search names and descriptions
apt search "^htop"                    # Names starting with htop (regex)
apt search editor | less              # Page through long results
apt show htop                         # Details: version, size, dependencies
apt list --installed                  # Everything installed
apt list --installed | grep python    # Is a package installed?
apt policy htop                       # Installed vs. available version
dpkg -l | grep htop                   # Another way to check
which htop                            # Where is the command?
```

## APT REMOVE vs APT PURGE

```bash
sudo apt remove htop          # Remove program, KEEP its config files
sudo apt purge htop           # Remove program AND its config files
sudo apt autoremove           # Remove dependencies nobody needs anymore
sudo apt autoremove --purge   # Same, and delete their config files
sudo apt clean                # Delete downloaded .deb files from the cache
```

| Command | Program | Config files | Leftover dependencies |
|---------|---------|--------------|-----------------------|
| `remove` | Deleted | Kept | Kept |
| `purge` | Deleted | Deleted | Kept |
| `autoremove` | Unchanged | Unchanged | Deleted |

**Rule of thumb:** use `remove` if you may reinstall later and want your settings; use `purge` for a clean slate.

## Practice Commands

### Safe Practice with Small Packages
```bash
# 1. Refresh and check for upgrades
sudo apt update
apt list --upgradable

# 2. Search for a package
apt search tree
apt show tree

# 3. Simulate first
sudo apt install --dry-run tree

# 4. Install it for real
sudo apt install tree

# 5. Verify
which tree
tree --version
apt list --installed | grep "^tree"

# 6. Use it
tree /tmp

# 7. Remove (keep config), then purge (delete config)
sudo apt remove tree
sudo apt purge tree

# 8. Clean up
sudo apt autoremove
sudo apt clean
```

### Try a Second Package
```bash
sudo apt install htop
htop                          # Press q to quit
sudo apt purge htop
```

### Check Disk Space Used by Cache
```bash
du -sh /var/cache/apt/archives
```

## Key Takeaways

**Update vs Upgrade:**
- `apt update` = refresh the list (installs nothing)
- `apt upgrade` = install the newer versions
- Always run `update` before `install` or `upgrade`

**Installing and Searching:**
- `apt install` needs `sudo`; `apt search` and `apt show` do not
- `--dry-run` previews changes before they happen
- `apt show` reveals dependencies before you install

**Removing:**
- `remove` keeps config files, `purge` deletes them
- `autoremove` cleans leftover dependencies
- Read the removal list carefully before pressing Y

## Safe Practice Steps
1. Run `sudo apt update`
2. List upgradable packages: `apt list --upgradable`
3. Search: `apt search tree`
4. Inspect: `apt show tree`
5. Dry run: `sudo apt install --dry-run tree`
6. Install: `sudo apt install tree`
7. Verify: `which tree`
8. Remove: `sudo apt remove tree`
9. Purge: `sudo apt purge tree`
10. Clean: `sudo apt autoremove && sudo apt clean`

## Resources to Use
- `man apt`, `apt --help`
- `apt show <package>` for package details
- Ubuntu packages search: packages.ubuntu.com
- Practice with small, harmless packages (tree, htop, cowsay)

## Common Mistakes

```bash
# WRONG: Forgetting sudo
apt install tree                      # Permission denied

# CORRECT
sudo apt install tree

# WRONG: Installing without updating the list first
sudo apt install tree                 # May fail with "Unable to locate package"

# CORRECT
sudo apt update && sudo apt install tree

# WRONG: Using apt on non-Debian systems
apt install tree                      # Fedora/RHEL use dnf, Arch uses pacman

# WRONG: Blindly auto-confirming removals
sudo apt remove -y something          # Could remove many dependent packages

# CORRECT: Read the list first, then confirm
sudo apt remove something
```

## Struggle Points

**1. "Unable to locate package" and mixing up update vs. upgrade**
Beginners run `apt install` without `apt update`, or assume `update` installs new versions. Remember: `update` only refreshes the list, `upgrade` installs the new versions, and a stale list or a typo in the package name causes "Unable to locate package". Use `apt search` to confirm the exact name.

**2. Lock errors: "Could not get lock /var/lib/dpkg/lock-frontend"**
Only one package manager can run at a time, and Ubuntu often runs automatic updates in the background. Wait a few minutes and retry; don't delete lock files unless you're certain no apt process is running (`ps aux | grep apt`).

**3. `remove` vs. `purge`, and dangerous `autoremove`**
`remove` leaves config files behind, so reinstalling brings back old, possibly broken settings, while `purge` deletes them for good. Always read the list of packages `apt autoremove` or `apt remove` wants to delete before typing `Y`, since removing a core package can take dependent software with it.

## Notes
- `apt` is the friendly interface; `apt-get` is older and better for scripts
- Use `sudo` for install, remove, update and upgrade
- Don't use `-y` on removals until you know exactly what will go
- Use `--dry-run` whenever you're unsure
- Back up important configs before `purge`
- Fedora/RHEL use `dnf`, Arch uses `pacman`, Alpine uses `apk`
- Only add third-party repositories (PPAs) from sources you trust
- Run `sudo apt update && sudo apt upgrade` regularly to get security fixes

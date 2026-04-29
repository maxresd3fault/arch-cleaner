# Arch-cleaner

My own personal cleanup script. Runs once a week with a systemd timer.

## Files Deleted:

- **Everything** inside `/var/cache/pacman/pkg/` - many people do not like doing this, but for me if an update breaks something I'd rather use the [downgrade](https://aur.archlinux.org/packages/downgrade) tool in the AUR than keep at minimum two extra copies of every package on the system locally
- Contents of all user `.cache` folders (except `/root`)
- All logs older than one week (`journalctl --vacuum-time=1week`)

## Install

If you do not like any of the defined behavior above, make sure to edit `arch-cleaner.sh` and run `updpkgsums` before installing:

```sh
sudo pacman -S --needed git base-devel
git clone https://github.com/maxresd3fault/arch-cleaner.git
cd arch-cleaner
makepkg -si
```

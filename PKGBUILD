pkgname=arch-cleaner
pkgver=1.0
pkgrel=1
pkgdesc="Arch-cleaner runs once per week and removes the cache for all pacman packages, user .cache folders, and removes all but the last week of logs."
arch=('any')
license=('GPL3')
depends=('pacman' 'systemd')
install=arch-cleaner.install

source=('arch-cleaner.sh' 'arch-cleaner.service' 'arch-cleaner.timer')
sha256sums=('dbf436a3f634d58436fa7e9c34309c4c88a645659c7be704d07a6423144b26d7'
            'c1fdec9ba0a43ecd39c24744bc8cdf65c77bba940c2aa11a972037ef65c330bd'
            '4362b6607dc31d8d4486c72e81f59b10978bf0a71f176a63a4abf05f767544fb')

package() {
	install -Dm755 -t "${pkgdir}/usr/bin" arch-cleaner.sh
	install -Dm644 -t "${pkgdir}/usr/lib/systemd/system" arch-cleaner.service
	install -Dm644 -t "${pkgdir}/usr/lib/systemd/system" arch-cleaner.timer
}

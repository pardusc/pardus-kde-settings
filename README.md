# pardus-kde-settings

`debian/*` ve `Makefile`, `pardus-xfce-settings` ve `pardus-gnome-settings` ile benzer olacak şekilde yazıldı.

## Build

```sh
gbp buildpackage --git-ignore-new -us -uc && fakeroot debian/rules clean
```

## Eklenenler

- [x] `debian/*` + `Makefile`
- [x] `/etc/xdg/*`
- [x] Pardus Global Tema (`/usr/share/plasma/lookandfeel/org.pardus.desktop`)
    - [x] Pardus Splash
- [x] Pardus Arkaplanları (`/usr/share/wallpapers/Pardus`)

## Arkaplan Resimleri

`pardus-backgrounds` paketi arkaplan resimlerini `/usr/share/backgrounds/`'a koyuyor ama KDE `/usr/share/wallpapers/`'a bakıyor.

- `/usr/share/wallpapers/Pardus`: Varsayılan açık/koyu duvar kağıtlarını `Wallpaper/Images` KPackage formatında (`contents/images` ve `contents/images_dark`) içerir. Görsel adları Plasma'nın çözünürlük seçimi için `<genişlik>x<yükseklik>` biçimindedir.
- `/usr/share/wallpapers/Pardus-Backgrounds`: `/usr/share/backgrounds/` klasörüne symlink'tir; tüm Pardus arka planlarının KDE duvar kağıdı menüsünde tek tek görünmesini sağlar.

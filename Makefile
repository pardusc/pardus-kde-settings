#!/usr/bin/make -f
all:
	@echo "Nothing to build, call 'make install' instead."

install:
	mkdir -pv $(DESTDIR)
	cp -a etc usr $(DESTDIR)/.

	# Wallpaper paketi: varsayılan açık/koyu duvar kağıtları
	mkdir -pv $(DESTDIR)/usr/share/wallpapers/Pardus/contents/images \
	          $(DESTDIR)/usr/share/wallpapers/Pardus/contents/images_dark
	ln -sf /usr/share/backgrounds/pardus25-0_default-light.svg \
	       $(DESTDIR)/usr/share/wallpapers/Pardus/contents/images/3840x2160.svg
	ln -sf /usr/share/backgrounds/pardus25-0_default-dark.svg \
	       $(DESTDIR)/usr/share/wallpapers/Pardus/contents/images_dark/3840x2160.svg

	# KDE duvar kağıdı menüsünde tüm Pardus arka planlarını listele
	ln -sfn /usr/share/backgrounds \
	        $(DESTDIR)/usr/share/wallpapers/Pardus-Backgrounds

	# Splash logosu: desktop-base'in sağladığı logoya symlink
	mkdir -pv $(DESTDIR)/usr/share/plasma/look-and-feel/org.pardus.light.desktop/contents/splash/images
	ln -sf /usr/share/desktop-base/pardus-logos/logo-text-version.svg \
	       $(DESTDIR)/usr/share/plasma/look-and-feel/org.pardus.light.desktop/contents/splash/images/logo.svg
	mkdir -pv $(DESTDIR)/usr/share/plasma/look-and-feel/org.pardus.dark.desktop/contents/splash/images
	ln -sf /usr/share/desktop-base/pardus-logos/logo-text-version.svg \
	       $(DESTDIR)/usr/share/plasma/look-and-feel/org.pardus.dark.desktop/contents/splash/images/logo.svg

	# Artık kalıntı .in dosyaları varsa temizle
	find $(DESTDIR) -type f -iname "*.in" -delete

# vim:ts=4

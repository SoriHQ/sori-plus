# Samsung Music (2014) port for current Android. See README.md.
SERIAL ?=
ADB := adb $(if $(SERIAL),-s $(SERIAL))
PKG := com.sori.music

.PHONY: help tools build debug install run clean distclean check

help:
	@echo "make tools      download the pinned apktool/baksmali into tools/"
	@echo "make build      build build/Sori.apk from app/, shim/ and java/"
	@echo "make debug      same, but debuggable (adb run-as can read the app's database)"
	@echo "make install    install the APK on a device (SERIAL=<adb serial> to pick one)"
	@echo "make run        launch the app on the device"
	@echo "make check      compile the shim and java/, syntax-check the scripts"
	@echo "make clean      remove build/   |   make distclean  also remove tools/"

tools:
	scripts/fetch-tools.sh

build:
	scripts/build.sh

debug:
	SORI_DEBUG=1 scripts/build.sh

install:
	$(ADB) install -r build/Sori.apk

run:
	$(ADB) shell am start -n $(PKG)/com.sori.shim.LauncherActivity

check:
	scripts/check.sh

clean:
	rm -rf build

distclean: clean
	rm -rf tools

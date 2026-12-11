# Samsung Music (2014) port for current Android. See README.md.
SERIAL ?=
ADB := adb $(if $(SERIAL),-s $(SERIAL))
PKG := com.sec.android.app.music.legacy

.PHONY: help tools pull prepare build debug install run clean distclean check

help:
	@echo "make tools      download the pinned apktool/baksmali into tools/"
	@echo "make pull       copy the stock app + framework from a connected device into input/"
	@echo "make prepare    decode and deodex input/ into work/app"
	@echo "make build      patch work/app and build build/MusicLegacy.apk"
	@echo "make debug      same, but debuggable (adb run-as can read the app's database)"
	@echo "make install    install the APK on a device (SERIAL=<adb serial> to pick one)"
	@echo "make run        launch the app on the device"
	@echo "make check      compile the shim and the patch scripts (no input files needed)"
	@echo "make clean      remove build/   |   make distclean  also remove work/ and tools/"

tools:
	scripts/fetch-tools.sh

pull:
	scripts/pull-device-files.sh $(SERIAL)

prepare: tools
	scripts/prepare.sh

build:
	scripts/build.sh

debug:
	MUSICPORT_DEBUG=1 scripts/build.sh

install:
	$(ADB) install -r build/MusicLegacy.apk

run:
	$(ADB) shell am start -n $(PKG)/com.musicport.shim.LauncherActivity

check:
	scripts/check.sh

clean:
	rm -rf build

distclean: clean
	rm -rf work tools

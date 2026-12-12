SDKROOT := $(shell xcrun --show-sdk-path)
CC := $(shell xcrun -f clang)
ARCHS := -arch x86_64 -arch arm64 -arch arm64e
TARGET := build/libnoshadows.dylib

.PHONY: all clean

all: $(TARGET)

$(TARGET): noShadows/noShadows.m
	@mkdir -p build
	$(CC) -dynamiclib -fobjc-arc -O2 $(ARCHS) -isysroot $(SDKROOT) \
		-framework Foundation -framework AppKit -framework Cocoa \
		-install_name @rpath/libnoshadows.dylib -o $@ $<

clean:
	rm -rf build

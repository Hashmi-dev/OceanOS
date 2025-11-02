ASM     = nasm
ASMFLAGS= -f bin
IMG     = a.img
DOSBOX  = dosbox

BOOT    = os423V03.asm
BOOT_BIN= os423V03.bin
LOADER  = loaderV03.asm
LOADER_BIN = loaderV03.bin
DATETIME = datetimeV03.asm
DATETIME_BIN = datetimeV03.bin
LOGO    = logo.txt

.PHONY: all clean run

all: $(BOOT_BIN) $(LOADER_BIN) $(DATETIME_BIN)
	@if [ ! -f $(IMG) ]; then \
		dd if=/dev/zero of=$(IMG) bs=512 count=2880; \
	fi
	dd if=$(BOOT_BIN) of=$(IMG) bs=512 count=1 conv=notrunc
	dd if=$(LOGO) of=$(IMG) bs=512 seek=1 count=1 conv=notrunc
	dd if=$(LOADER_BIN) of=$(IMG) bs=512 seek=5 count=1 conv=notrunc
	dd if=$(DATETIME_BIN) of=$(IMG) bs=512 seek=6 count=1 conv=notrunc

$(BOOT_BIN): $(BOOT)
	$(ASM) $(ASMFLAGS) $< -o $@

$(LOADER_BIN): $(LOADER)
	$(ASM) $(ASMFLAGS) $< -o $@

$(DATETIME_BIN): $(DATETIME)
	$(ASM) $(ASMFLAGS) $< -o $@

run: all
	$(DOSBOX) $(IMG)

clean:
	rm -f $(BOOT_BIN) $(LOADER_BIN) $(DATETIME_BIN) $(IMG)
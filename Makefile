# Toolchain and flags
CC = riscv64-elf-gcc
CFLAGS = -nostdlib -Ttext=0x80000000
QEMU = qemu-system-riscv64
QEMU_FLAGS = -machine virt -bios none -display gtk -monitor none -parallel none

# Pattern rule: assemble & link .s to .elf
%.elf: %.s
	@echo "Assembling and Linking $<"
	$(CC) $(CFLAGS) -o $@ $<

# Default target: build all ELF files
all: $(patsubst %.s,%.elf,$(wildcard *.s))

# Run QEMU for a specific ELF file
run-%: %.elf
	@echo "Running $< in QEMU"
	$(QEMU) $(QEMU_FLAGS) -kernel $<

.PHONY: all clean

# Clean up generated files
clean:
	rm -f *.elf *~

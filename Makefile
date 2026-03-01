OBJ_DIR := build



CFLAGS := -g
LD :=

OBJS := start.o main.o

TARGET := main.elf

CC := riscv32-unknown-elf-gcc

# qemu
QEMU := qemu-system-riscv32
QFLAGS := -machine virt -cpu rv32 -smp 1 -nographic -m 256m -bios none

GDB := riscv32-unknown-elf-gdb
GDBFLAGS := -s -S

.PHONY: all clean qemu gdb

all: $(TARGET)

$(TARGET): $(OBJS)
	$(info linker is using.)
	$(CC) $(CFLAGS) -T my.ld $^ -o $@ -nostartfiles

%.o : %.c
	$(info [CC] $@ $<)
	@$(CC) $(CFLAGS) -c $< -o $@

%.o : %.s
	$(info [CC] $@ $<)
	@$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f *.o *.elf

qemu:
	@echo "qemu start"
	$(QEMU) $(QFLAGS) -kernel $(TARGET) $(GDBFLAGS)

gdb:
	@echo "gdb server..."
	$(GDB) $(TARGET) -ex "target remote localhost:1234"
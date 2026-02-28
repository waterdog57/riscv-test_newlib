OBJ_DIR := build

CC := riscv32-unknown-elf-gcc

CFLAGS :=
LD :=

OBJS := start.o main.o

TARGET := main.elf

.PHONY: all clean qemu

all: $(TARGET)

$(TARGET): $(OBJS)
	$(info linker is using.)
	$(CC) $(CFLAGS) -T my.ld $^ -o $@ -nostartfiles

%.o : %.c
	$(info build .c)
	$(CC) $(CFLAGS) -c $< -o $@

%.o : %.s
	$(info build .s)
	$(CC) $(CFLAGS) -c $< -o $@


clean:
	rm -f *.o *.elf

qemu:$(TARGET)


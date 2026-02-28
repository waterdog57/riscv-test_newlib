ENTRY(_mystart)

MEMORY{
    ram (rxw) : ORIGIN = 0x80000000, LENGTH = 128M
}

SECTIONS{
    . = ORIGIN(ram);

    .text : ALIGN(4)
    {
        text_start = .;
        KEEP(*(.vectors))
        *(.text*)
        *(.init_array)
        *(.fini_array)
        text_end = .;
    } >ram
    .rodata : ALIGN(4)
    {
        rodata_start = .;
        *(.rodata*)
        *(.srodat*)
        *(.eh_frame)
        rodata_end = .;
    } >ram
    .data : ALIGN(4)
    {
        data_start = .;
        *(.data*)
        *(.sdata*)
        data_end = .;
    } >ram
    .bss : ALIGN(4)
    {
        bss_start = .;
        *(.bss*)
        *(.sbss*)
        bss_end = .;
    } >ram

    . = ALIGN(8);
    _end = .;
    PROVIDE(_end = .);

    .heap : ALIGN(4) {
        __heap_start = .;
        . = . + 0x10000;
        __heap_end = .;
    } > ram

    .stack : ALIGN(4)
    {
        stack_bottom = .;
        . = ORIGIN(ram) + LENGTH(ram);
        stack_top = .;
        stack_size = stack_top - stack_bottom;
    } >ram
}
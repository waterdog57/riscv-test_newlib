.extern stack_top
.extern bss_start
.extern bss_end

.global _mystart
_mystart:
    csrr a0, mhartid    # Get hart ID
    bnez a0, hart_stop
    la sp, stack_top
    la a0, bss_start         # a0 指向 .bss 起始
    la a1, bss_end           # a1 指向 .bss 結束地址
clear_bss_loop:
    bgeu a0, a1, bss_done    # 如果 a0 >= a1，結束清除
    sw zero, 0(a0)           # 將該地址設0
    addi a0, a0, 4           # 移到下一個字（4 bytes）
    j clear_bss_loop
bss_done:
    j main

hart_stop:
    wfi
    j hart_stop

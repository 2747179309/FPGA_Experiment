.section .text.init
    .globl _start

_start:
    lui   sp, 0x14        # sp = 0x14000
    addi  sp, sp, -16      # sp = 0x13FF0（16 字节对齐）
    call  main              # 调 main
    ecall                   # 返回后停机
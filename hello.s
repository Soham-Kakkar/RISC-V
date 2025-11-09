    .section .text
    .globl _start
# Hello World!
.equ UART0, 0x10000000  # UART base address

_start:
    la t0, message      # Load address of message
loop:
    lbu t1, 0(t0)       # Load byte
    beqz t1, done       # If zero, we're done
    li t2, UART0        # UART base
    sb t1, 0(t2)        # Write char to UART
    addi t0, t0, 1
    j loop

done:
    li a0, 0         # exit code 0
    ebreak

.section .rodata
message:
    .asciz "Hello RISC-V!\n"

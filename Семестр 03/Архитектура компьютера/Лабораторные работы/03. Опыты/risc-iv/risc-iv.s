.text
_start:
    lw t0, 0x80(zero)

    lw t1, 0x80(zero)

    addi t2, zero, 32

    sub t3, t2, t1

    srl t4, t0, t1

    sll t5, t0, t3

    or t6, t4, t5

    sw t6, 0x84(zero)

    halt
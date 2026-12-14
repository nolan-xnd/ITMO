.text
_start:
    addi t0, zero, 10
    addi zero, zero, 5
    addi t1, zero, 10

    sw t0, 0x84(zero)
    sw t1, 0x84(zero)
    halt
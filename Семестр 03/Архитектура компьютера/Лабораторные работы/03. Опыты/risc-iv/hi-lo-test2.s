.text
_start:
    addi t0, zero, %lo(2047)
    addi t1, zero, %lo(2048)
    addi t2, zero, %lo(4095)

    lui t3, %hi(2048)
    addi t3, t3, %lo(2048)

    halt
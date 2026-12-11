.data
number_10: .word 10
number_5: .word 5
number_3: .word 3


.text
_start:
lui t0, %hi(number_10)
addi t0, t0, %lo(number_10)
lw t0, t0

lui t1, %hi(number_5)
addi t1, t1, %lo(number_5)
lw t1, t1

lui t2, %hi(number_3)
addi t2, t2, %lo(number_3)
lw t2, t2

add t3, t0, t1
mul t4, t3, t2

sw t4, 0x84(zero)
halt
.data
input_addr: .word 0x80
output_addr: .word 0x84
stack_top:   .word 0x600

.text
_start:
    lui sp, %hi(stack_top)
    addi sp, sp, %lo(stack_top)
    lw sp, 0(sp)

    lui t0, %hi(input_addr)
    addi t0, t0, %lo(input_addr)
    lw t0, 0(t0)

    lw a0, 0(t0)
    lw a1, 0(t0)

    jal ra, rotate_right

    lui t0, %hi(output_addr)
    addi t0, t0, %lo(output_addr)
    lw t0, 0(t0)

    sw a0, 0(t0)
    halt

rotate_right:
    addi sp, sp, -4
    sw ra, 0(sp)

    sub t0, zero, a1
    srl t1, a0, a1
    sll t2, a0, t0
    or a0, t1, t2

    lw ra, 0(sp)
    addi sp, sp, 4
    jalr zero, ra, 0
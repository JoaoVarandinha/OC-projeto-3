.data
q:      .word 2,-1,3,0,1,-2,4,1
k:      .word 1,3,-2,4,0,1,2,-1
result:  .word 0
.text
main:
    la a0,q
    la a1,k
    li a2,8
    jal ra,kernel
    la t0,result
    sw a0,0(t0)
    li a7,10
    ecall

kernel:
    li a3,0
    li t6,3
    beq a2,zero,done
    blt a2,t6,loop_remainder
loop:
    lw t0,0(a0)
    lw t1,0(a1)
    lw t2,4(a0)
    lw t3,4(a1)
    lw t4,8(a0)
    lw t5,8(a1)
    mul t0,t0,t1
    mul t2,t2,t3
    mul t4,t4,t5
    add a3,a3,t0
    add a3,a3,t2
    add a3,a3,t4
    addi a0,a0,12
    addi a1,a1,12
    addi a2,a2,-3
    bge a2,t6,loop
    beq a2,zero, done
    
loop_remainder:
    lw t0,0(a0)
    lw t1,0(a1)
    addi a0,a0,4
    mul t0,t0,t1
    add a3,a3,t0
    addi a1,a1,4
    addi a2,a2,-1
    bgt a2,zero,loop_remainder
done:
    mv a0,a3
    ret

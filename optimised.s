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
    beq a2,zero,done
    li t6,4
    bge a2,t6,loop
    li t6,1
    beq a2,t6,remainder_1
    j remainder_2

loop:
    lw t0,0(a0)
    lw t1,0(a1)
    lw t2,4(a0)
    lw t3,4(a1)
    mul t0,t0,t1
    mul t2,t2,t3
    add a3,a3,t0
    add a3,a3,t2

    lw t0,8(a0)
    lw t1,8(a1)
    lw t2,12(a0)
    lw t3,12(a1)
    mul t0,t0,t1
    mul t2,t2,t3
    add a3,a3,t0
    add a3,a3,t2

    addi a0,a0,16
    addi a1,a1,16
    addi a2,a2,-4

    bge a2,t6,loop
    beq a2,zero,done
    li t6,1
    beq a2,t6,remainder_1
    
remainder_2:
    lw t0,0(a0)
    lw t1,0(a1)
    lw t2,4(a0)
    lw t3,4(a1)
    mul t0,t0,t1
    mul t2,t2,t3
    add a3,a3,t0
    add a3,a3,t2

    addi a0,a0,8
    addi a1,a1,8
    addi a2,a2,-2

    beq a2,zero,done

remainder_1:
    lw t0,0(a0)
    lw t1,0(a1)
    addi a0,a0,4
    mul t0,t0,t1
    add a3,a3,t0
    addi a1,a1,4
    addi a2,a2,-1

done:
    mv a0,a3
    ret

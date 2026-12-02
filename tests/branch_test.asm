.text
    addi $t0, $zero, 10
    addi $t1, $zero, 10
    addi $t2, $zero, 20

    # beq tomado
    beq $t0, $t1, beq_taken
    addi $s0, $zero, 1       # NO debe ejecutarse
beq_taken:
    # beq no tomado
    beq $t0, $t2, beq_fail
    addi $s1, $zero, 2       # SÍ debe ejecutarse

    # bne tomado
    bne $t0, $t2, bne_taken
    addi $s2, $zero, 3       # NO debe ejecutarse
bne_taken:
    # bne no tomado
    bne $t0, $t1, bne_fail
    addi $s3, $zero, 4       # SÍ debe ejecutarse

beq_fail:
bne_fail:
    # Salir
    addi $v0, $zero, 10
    syscall
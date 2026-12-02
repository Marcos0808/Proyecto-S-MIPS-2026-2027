.text
    # Prueba de $zero
    addi $zero, $zero, 10    # Intentar escribir en $zero
    add $t0, $zero, $zero    # $t0 debería ser 0. Si es 10, tu Register File falla.

    # Aritmética básica
    addi $t1, $zero, 15
    addi $t2, $zero, 10
    add  $t3, $t1, $t2       # $t3 = 25
    sub  $t4, $t1, $t2       # $t4 = 5
    addu $t5, $t1, $t2       # $t5 = 25 (MARS usa esto para move)
    addiu $t6, $t1, 5        # $t6 = 20

    # Lógica
    and  $s0, $t1, $t2       # $s0 = 10 (1111 & 1010 = 1010)
    or   $s1, $t1, $t2       # $s1 = 15 (1111 | 1010 = 1111)
    andi $s2, $t1, 7         # $s2 = 7  (15 & 7)
    ori  $s3, $t2, 5         # $s3 = 15 (10 | 5)

    # Shifts
    sll  $s4, $t2, 2         # $s4 = 40 (10 << 2)
    srl  $s5, $s4, 1         # $s5 = 20 (40 >> 1)

    # slt (¡Revisa si tu ALU hace < o <=!)
    slt  $s6, $t2, $t1       # 10 <= 15 -> $s6 = 1
    slt  $s7, $t1, $t1       # 15 <= 15 -> $s7 = 1 (Si te da 0, tu ALU hace < estricto)
    slti $t7, $t2, 20        # 10 <= 20 -> $t7 = 1

    # lui
    lui  $t8, 0x1234         # $t8 = 0x12340000

    # Salir
    addi $v0, $zero, 10
    syscall
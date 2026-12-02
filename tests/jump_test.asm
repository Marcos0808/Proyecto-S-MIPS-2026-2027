.text
    # Test J
    j jump_target
    addi $s0, $zero, 1       # NO debe ejecutarse
jump_target:
    
    # Test JAL y JR
    jal funcion_suma
    addi $s1, $zero, 2       # Debe ejecutarse al volver

    # Salir
    addi $v0, $zero, 10
    syscall

funcion_suma:
    addi $t0, $zero, 5
    addi $t1, $zero, 5
    add  $v0, $t0, $t1       # $v0 = 10
    jr   $ra                 # Volver a la dirección guardada en $31
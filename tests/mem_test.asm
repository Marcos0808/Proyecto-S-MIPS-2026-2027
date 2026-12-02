.data
    var1: .word 0x12345678
    var2: .word 0x000000FF
    var3: .word 0x00000080

.text
    # Cargar dirección de .data
    ori $gp, $zero, 0x2000          # El doc dice que $gp inicial es 0x1800, pero .data empieza en 0x2000
    
    # Prueba lw / sw
    lw  $t0, 0($gp)          # $t0 = 0x12345678
    sw  $t0, 4($gp)          # Escribir en var2 (sobrescribe)

    # Prueba lb (Load Byte - Sign Extend) y lbu (Zero Extend)
    lb  $t1, 0($gp)          # Dirección base, byte 0x78. $t1 = 0x00000078
    lb  $t2, 3($gp)          # Dirección base+3, byte 0x12. $t2 = 0x00000012
    lb  $t3, 8($gp)          # Carga 0x80 (de var3). Debe dar 0xFFFFFF80
    lbu $t4, 8($gp)          # Carga 0x80 (de var3). Debe dar 0x00000080

    # Prueba sb (Store Byte)
    addi $t5, $zero, 0xAA    # 0xAA = 170
    sb   $t5, 1($gp)         # Escribe en el byte 1.
    lw   $t6, 0($gp)         # $t6 debería ser 0x1234AA78 (Little endian)

    # Salir
    addi $v0, $zero, 10
    syscall
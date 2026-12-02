# Proyecto: CPU Multiciclo S-MIPS

*  **Estudiante:** Marcos Daniel Miranda Alvarez
*  **Grupo:** C-211
*  **Asignatura:** Arquitectura de Computadoras
*  **Curso:** 2026-2027

## Descripción
Implementación de una CPU multiciclo que ejecuta el repertorio S-MIPS, desarrollada en **Logisim Evolution 5.0.0**. El diseño no utiliza entidades VHDL; está construido íntegramente con componentes nativos de Logisim.

## Estructura del repositorio
*   `circuit/`: Contiene el circuito principal `smips.circ` con la placa y la CPU implementada.
*   `programs/`: Programas de ejemplo proporcionados en la guía del proyecto.
*   `tests/`: Programas propios en ensamblador S-MIPS para verificar todas las instrucciones y casos exigidos.
*   `tools/`: Herramientas de automatización, incluyendo `run_tests.py` y el ensamblador.
*   `images/`: Archivos `.hex` generados para cargar los programas en la memoria de Logisim.
*   `salida-tests.txt`: Archivo de texto con el registro de los resultados obtenidos al ejecutar `run_tests.py`.
*   `informe.pdf`: Documentación completa del proyecto (ruta de datos, FSM, tabla de señales y resultados).

## Estado del proyecto
✅ **11/11 tests superados.** 
La CPU ejecuta correctamente todos los programas de prueba, finalizando antes del límite de 60,000 ciclos y coincidiendo exactamente con la salida esperada de MARS.

## Cómo ejecutar
1. Abrir `circuit/smips.circ` con Logisim Evolution 5.0.0.
2. Cargar la imagen `.hex` de la carpeta `images/` en la memoria (clic derecho sobre la RAM -> Cargar imagen).
3. Pulsar *Reset* en la placa y habilitar los *Ticks* del reloj para iniciar la simulación.

*(Alternativamente, puedes ejecutar la batería de pruebas automatizada desde la terminal con `python3 tools/run_tests.py`).*

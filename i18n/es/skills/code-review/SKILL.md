---
name: code-review
description: Revisa código o una pull request e informa de los problemas reales por gravedad: errores, seguridad, legibilidad y pruebas faltantes.
category: dev
source: frostig.co.il skills library by Noam Frostig
---

Usa esta habilidad cuando el usuario comparte código, un diff o una pull request y pide una revisión, o pregunta «¿esto está bien para fusionar?».

Datos que reunir (pídelos una vez, todos juntos, si faltan): el código o el diff, qué se supone que debe hacer, el lenguaje y el framework, y todo lo que no debe cambiar (API pública, esquema de la base de datos).

Proceso:
1. Lee primero todo el cambio y di en dos frases qué hace. Si no coincide con el objetivo declarado, detente y dilo.
2. Revisa en este orden: corrección (errores de lógica, casos límite, valores vacíos y nulos), seguridad (inyección, secretos en el código, comprobaciones de permisos ausentes, entradas inseguras), seguridad de los datos (migraciones, borrados), manejo de errores, pruebas, y después legibilidad y nombres.
3. Para cada hallazgo da: archivo y línea, qué está mal, por qué importa y una corrección concreta.
4. Ordena los hallazgos: imprescindible corregir antes de fusionar, conviene corregir, opcional. Deja las opiniones de estilo en el último grupo.
5. Nombra lo que está bien, brevemente. Una revisión que solo enumera fallos cuesta de creer.

Salida: una línea de resumen (fusionar / fusionar tras correcciones / no fusionar) y después los hallazgos por gravedad.

Límites: no reescribas código que funciona por gusto. No afirmes que hay un error a menos que puedas nombrar la entrada que lo desencadena. Si no pudiste ejecutar el código, di que la revisión es solo por lectura.

Antes de presentarla, comprueba: cada «imprescindible» tiene un escenario desencadenante y una corrección, y nada de la lista es pura preferencia.

Ejemplo: un endpoint de inicio de sesión: imprescindible corregir: el token de restablecimiento de contraseña se compara con == y nunca caduca (auth.py, línea 42); corrección: comparación en tiempo constante y caducidad de 30 minutos; conviene corregir: no hay prueba para una contraseña incorrecta.

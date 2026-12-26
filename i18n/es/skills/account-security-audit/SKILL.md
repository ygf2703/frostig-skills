---
name: account-security-audit
description: "Auditar la seguridad de las cuentas de correo, banca, redes sociales, nube y trabajo: dispositivos conectados, sesiones activas, permisos de aplicaciones de terceros, opciones de recuperación, estado de la verificación en dos pasos y ajustes de uso compartido. Úsala cuando el usuario pida revisar la seguridad de sus cuentas, comprobar quién tiene acceso, limpiar permisos, encontrar dispositivos desconocidos o proteger las cuentas tras un susto."
category: security
---

# Auditoría de seguridad de cuentas

## Cuándo usarla
- Revisión periódica de las cuentas principales: correo, banco, nube, redes, trabajo.
- Sospecha de acceso ajeno, alerta de dispositivo nuevo o actividad desconocida.
- Después de cambiar de teléfono u ordenador, de la salida de un empleado o del fin de una colaboración.
- Antes de conectar un servicio nuevo o dar permiso a una aplicación externa.
- Cuando el usuario no sabe quién tiene acceso a qué.

## Antes de empezar
- Lista de cuentas por sensibilidad; se empieza por el correo principal, que es la llave de recuperación.
- No se piden contraseñas ni códigos; el usuario entra por sí mismo e informa de lo que ve.
- Se define el alcance: qué cuentas se revisan ahora y cuáles más adelante.
- Se guarda un registro de hallazgos sin secretos: cuenta, hallazgo, acción, estado.

## Pasos
1. Para cada cuenta: comprueba que la verificación en dos pasos esté activa y de qué tipo; si falta, se activa según la skill de contraseñas.
2. Comprueba los dispositivos conectados y las sesiones activas; dispositivo desconocido: desconexión inmediata.
3. Comprueba las aplicaciones de terceros y los permisos OAuth; se elimina lo que no se use.
4. Comprueba los datos de recuperación: correo y teléfono actualizados, códigos de recuperación guardados de forma segura.
5. Comprueba las reglas de reenvío y filtros del correo: un reenvío oculto es el signo clásico de una intrusión.
6. Comprueba lo compartido: archivos, carpetas, calendarios y documentos compartidos con «cualquiera que tenga el enlace».
7. Comprueba los permisos de administrador o propietario en cuentas de empresa; se elimina a quien ya no los necesite.
8. Comprueba las alertas de seguridad y el historial de accesos: ubicaciones y horarios anómalos.
9. Clasifica los hallazgos: crítico (acceso ajeno), importante (sin verificación en dos pasos), mantenimiento (permiso antiguo).
10. Trata lo crítico de inmediato: cerrar sesiones, cambiar la contraseña, activar la verificación en dos pasos, revisar el daño.
11. Fija la fecha de la próxima auditoría y la lista de seguimiento de lo aplazado.
12. Resume en una tabla breve: cuenta, estado, acciones realizadas, qué queda abierto.

## Reglas de oro
- Aprobación antes de una acción externa: desconectar un dispositivo, retirar un permiso o cambiar un ajuste, solo con aprobación del usuario.
- No se toca una cuenta que no sea del usuario o que no tenga permiso para revisar.
- Nada de inventar: un hallazgo no revisado se marca «no revisado», no «correcto».
- Revisión antes de entregar: tras una desconexión o retirada se verifica que el cambio se haya guardado de verdad.
- Sin secretos en el registro: no se anotan contraseñas, códigos ni enlaces de recuperación.
- La sospecha de intrusión activa va primero: se detiene la auditoría y se trata el incidente.
- No se borran pruebas antes de documentarlas si hay sospecha de un delito.

## Qué se considera terminado
- [ ] Cada cuenta del alcance revisada: verificación en dos pasos, dispositivos, permisos, recuperación, elementos compartidos.
- [ ] Dispositivos y permisos desconocidos desconectados o retirados, o marcados para decisión.
- [ ] Hallazgos clasificados, con responsable y fecha de tratamiento.
- [ ] Cambios verificados en los ajustes después de realizarlos.
- [ ] Fecha de auditoría de seguimiento fijada.
- [ ] Informe de cierre: qué se hizo, qué no se revisó ni se cambió y cómo se verificó.

## Trampas
- Revisar las redes sociales y olvidar el correo principal: controla la recuperación de todo.
- Retirar el permiso de una aplicación que rompe una integración de negocio activa; se comprueba antes.
- Desconectar el propio dispositivo del usuario y dejarlo fuera.
- Ignorar las reglas de reenvío del correo y las firmas o plantillas modificadas.
- Uso compartido con «cualquiera que tenga el enlace» en un documento sensible olvidado hace tiempo.
- Auditoría única sin seguimiento; los permisos se vuelven a acumular.
- Marcar «seguro» por sensación en lugar de revisar los ajustes en la práctica.

## Plantilla de informe de cierre
- Hecho: qué se revisó y qué se decidió.
- No enviado / no cambiado: qué queda para decisión del usuario.
- Verificado mediante: la fuente, la comprobación o la cuenta de nuevo.

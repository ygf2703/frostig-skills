---
name: ai-data-safety
description: "Decide qué datos es seguro introducir en herramientas de IA y chatbots: secretos, contraseñas, claves API, datos de clientes y empleados, registros financieros y médicos, anonimización, redacción y elección de herramientas empresariales de IA aprobadas. Úsala cuando el usuario quiera pegar un documento, una hoja de cálculo, código, un contrato o una lista de clientes en ChatGPT/Claude/Gemini o pregunte si compartir datos con la IA es seguro."
category: security
---

# Seguridad de los datos al trabajar con IA

## Cuándo usarla
- Antes de pegar un documento, una tabla, código, un contrato o una correspondencia en una herramienta de IA.
- Ante la pregunta «¿puedo meter esto en el chat?» sobre datos de clientes, empleados o finanzas.
- Al crear un procedimiento de equipo: qué herramienta de IA está aprobada y para qué tipo de información.
- Al trabajar con datos sensibles que hay que analizar, resumir o reformular.
- Al elegir herramienta: pública, empresarial/organizativa o local, según la sensibilidad de la información.

## Antes de empezar
- Clasifica la información: pública, interna, sensible, secreta, antes de pegar nada.
- Comprueba si hay una herramienta organizativa aprobada con acuerdo de privacidad y sin entrenamiento con los datos.
- Identifica los identificadores: nombres, documentos de identidad, teléfonos, correos, números de cuenta, direcciones.
- Si no estás seguro de la clasificación, trátala como sensible y detente a aclararlo.

## Pasos
1. Pregunta: ¿esta información podría enviarse a una parte externa? Si no, no la pegues en una herramienta pública.
2. Busca secretos: contraseñas, claves API, tokens, claves privadas; se eliminan siempre, sin excepción.
3. Elimina o sustituye los identificadores personales: nombre → «Cliente A», cifras → rangos, fechas exactas → mes/año.
4. Reduce al mínimo necesario para la tarea: el párrafo relevante, no todo el expediente.
5. Revisa los metadatos de los archivos: autor, historial de edición, hojas ocultas, comentarios.
6. Ajusta la herramienta a la sensibilidad: pública solo para lo público; lo sensible, solo a una herramienta organizativa aprobada o local.
7. Revisa los ajustes de la herramienta: entrenamiento con los datos, historial de conversaciones, uso compartido y conservación.
8. Formula la petición sin revelar contexto identificativo innecesario sobre el cliente o la organización.
9. Revisa el resultado antes de usarlo: invenciones, filtración de datos eliminados, citas sensibles.
10. Si un secreto se pegó por error: cámbialo o revócalo de inmediato, no te limites a borrar la conversación.
11. Documenta una decisión breve: qué se introdujo, en qué herramienta y con qué anonimización.
12. Para el equipo: publica una lista de «prohibido / permitido / solo en la herramienta organizativa» con ejemplos.

## Reglas de oro
- Los secretos no entran en la IA: contraseñas, claves, tokens, códigos de verificación, nunca.
- La información identificativa de clientes no entra en una herramienta pública, aunque sea «solo un momento».
- Anonimización real: no basta con borrar el nombre si quedan datos identificativos únicos.
- Aprobación antes de una acción externa: subir un archivo a un servicio externo requiere la aprobación del propietario de la información.
- Nada de inventar: si no conoces la política de la herramienta, compruébala o no subas nada.
- Prueba antes de entregar: escanea una vez más el texto pegado antes de enviarlo.
- El resultado de la IA puede ser erróneo; no te apoyes en él para cifras o contratos sin verificar la fuente.

## Qué se considera terminado
- [ ] La información se clasificó y la herramienta se eligió según su sensibilidad.
- [ ] Los secretos y los identificadores se eliminaron o sustituyeron, y también se revisaron los metadatos.
- [ ] Se introdujo solo el mínimo necesario.
- [ ] El resultado se revisó antes de usarlo o enviarlo.
- [ ] Si se expuso un secreto, se cambió o revocó y quedó documentado.
- [ ] Informe de cierre: qué se hizo, qué no se subió y cómo se verificó.

## Trampas
- Una captura de pantalla que contiene en los márgenes nombres, notificaciones o pestañas identificativas.
- Una tabla «anónima» con una única fila peculiar que identifica a la persona al instante.
- Código con una clave API en un archivo de configuración o en el historial de versiones.
- Una herramienta «gratuita» que entrena con la entrada; revisa ajustes y condiciones, no supongas.
- Pegar un contrato entero cuando solo se necesita una cláusula.
- Compartir un enlace a una conversación con información sensible con quien no debe verla.
- Borrar la conversación tras exponer un secreto en lugar de revocar el propio secreto.

## Plantilla de informe de cierre
- Hecho: qué se comprobó y qué se decidió.
- No enviado / no cambiado: qué queda a decisión del usuario.
- Verificado mediante: la fuente, la comprobación o el recálculo.

---
name: cohort-retention
description: Analiza la retención por cohorte de registro con definiciones explícitas de activo y madurez.
category: data
source: frostig.co.il skills library by Noam Frostig
---

Usa esta skill cuando el usuario pregunte por la retención o la pérdida de usuarios a lo largo del tiempo.

Datos a recoger: los datos de actividad de los usuarios y, crucialmente, la definición de "activo" para este negocio (¿inició sesión? ¿pagó? ¿completó una acción?). Si el usuario no la ha definido, propón una y confírmala antes de calcular.

Proceso:
1. Agrupa a los usuarios por semana o mes de registro. El denominador de cada celda es el tamaño de esa cohorte: indícalo.
2. Calcula la proporción activa por cohorte y periodo.
3. Interpreta solo cohortes maduras: una cohorte que aún no ha llegado a la semana 4 no tiene retención de semana 4. Marca las cohortes jóvenes como "demasiado pronto".
4. Compara las pendientes, no solo las primeras celdas: una retención que mejora aplana la curva.

Resultado: la tabla de cohortes con las definiciones usadas, y la lectura.

Límites: nunca rellenes celdas futuras por extrapolación. Si la definición de actividad cambia en mitad del análisis, empieza de nuevo con la nueva definición.

Antes de presentar, comprueba: el denominador de cada porcentaje es el tamaño de la cohorte y ninguna cohorte inmadura se cita como tendencia.

Ejemplo: una app: la cohorte de enero (n=412) muestra un 38% activo en la semana 4; la cohorte de marzo (n=505) muestra un 46%. La retención observada en la semana 4 es mayor en la cohorte posterior. Antes de atribuirlo al cambio de onboarding de febrero, revisa los factores de confusión: mezcla de canales de adquisición, estacionalidad y otros cambios de producto en la ventana. Dos cohortes en una semana no establecen una tendencia ni su causa.

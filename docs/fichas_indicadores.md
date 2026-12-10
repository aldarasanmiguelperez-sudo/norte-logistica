# Fichas de indicadores · Norte Logística

Una ficha de indicador explica **para qué sirve** un número, **quién lo vigila**, **de dónde salen los datos**, **cómo se calcula**, **cuándo salta la alarma** y **qué se hace si sale mal**. Cada ficha se apoya en un caso real de los datos del proyecto.

---

## FLO-1.1 · Días hasta la ITV

| Apartado | Contenido |
|---|---|
| **Proceso** | Mantenimiento de la flota |
| **Objetivo** | Que ningún camión circule con la ITV caducada |
| **Responsable** | Departamento de Taller |
| **Entrada** | Tabla `camiones`: matrícula y fecha de la próxima ITV |
| **Cálculo** | Días hasta la ITV = fecha de la próxima ITV − fecha de hoy |
| **Comienza** | Cuando se actualiza el informe de Power BI |
| **Incluye** | Revisar los camiones con pocos días, pedir cita en la ITV y retirar de la ruta los que estén caducados |
| **Termina** | Cuando el camión pasa la ITV y se actualiza la fecha en la tabla |
| **Salida** | Lista de camiones con los días que les quedan, con los urgentes en rojo |
| **Frecuencia** | Cada semana |
| **Dónde se ve** | Página **Flota** del informe de Power BI |
| **Umbral de alarma** | Rojo si quedan menos de 30 días; caducada si sale negativo |
| **Caso real** | El 1 de diciembre de 2026, el **CAM-02** tenía la ITV caducada (−7 días) y al **CAM-11** le quedaban 7 días |

---

## TRA-1.1 · % de envíos con retraso

| Apartado | Contenido |
|---|---|
| **Proceso** | Planificación de rutas y entregas |
| **Objetivo** | Detectar a tiempo los retrasos, buscar su causa y evitar perder clientes |
| **Responsable** | Departamento de Tráfico |
| **Entrada** | Tabla `envios`: fecha de entrega prevista, fecha de entrega real y días de retraso |
| **Cálculo** | Envíos con días de retraso > 0 ÷ envíos ya entregados (los envíos en tránsito no cuentan, porque todavía no se sabe si llegarán tarde) |
| **Frecuencia** | Cada mes |
| **Dónde se ve** | Páginas **Resumen** y **Conductores** del informe de Power BI |
| **Umbral de alarma** | Más del 10 % |
| **Qué se hace si salta** | Revisar el estado del camión y quién lo conduce habitualmente: si es un conductor fijo o un correturnos. Primero se busca la causa, no un culpable |
| **Resultado del año** | **73 de 493** envíos entregados con retraso = **14,8 %**. La alarma salta en **8 de los 12 meses**, y el peor es agosto de 2026, con un **30 %** |
| **Caso real** | El **CAM-11** tiene un **36,8 %** de retraso (35 de 95 envíos), más del doble que el siguiente camión (CAM-09, 16 %). Tuvo **9 averías** en el año: los retrasos vienen del camión, no de la conductora |

---

*Fichas basadas en el modelo de ficha de procesos logísticos (objetivo, responsable, entrada, salida, seguimiento).*

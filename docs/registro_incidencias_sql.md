# Norte Logística · Registro de incidencias · SQL

Base de datos: **norte_logistica.db** (SQLite), creada el 03/12/2026 a partir del Excel limpio de Aldara (norte_logistica_powerquery_powerpivot.xlsx). Se abre con **DB Browser for SQLite** (proyecto guardado: norte_logistica.sqbpro, en la misma carpeta que la base de datos).

## Cómo se creó la base de datos
- **11 tablas** con las mismas filas que en Power BI: clientes 40, camiones 11, empleados 28, envios 500, jornadas_tacografo 2.400, ausencias 81, repostajes 638, mantenimiento 68, gastos 346, facturas_rutas 171, presupuestos 3.
- Totales comprobados, iguales a Power BI: envíos 108.166,58 €, rutas 1.376.395,89 €, gastos generales 1.087.374,61 €, gasoil 245.513,92 €, mantenimiento 55.105,31 €.
- Se respetan las decisiones de la limpieza: sueldo de Breogán vacío, capacidad del CAM-10 vacía y cliente CLI-99 sin tocar.
- Las fechas se guardan como texto en formato **AAAA-MM-DD** (2026-03-15), que es el estándar de SQL.
- Control_vacaciones no se ha pasado como tabla: se puede volver a calcular con SQL (GROUP BY).

## Ajustes de formato (no cambian ningún valor)
| # | Qué pasaba | Qué se hizo |
|---|---|---|
| D1 | En la hoja Camiones, fecha_matriculacion salía como número de serie de Excel (44387) | Pasada a fecha (2021-07-10) |
| D2 | En Ausencias, dias_calculados estaba guardado como texto ("1") | Pasado a número entero, para poder sumarlo |
| D3 | dias_hasta_itv es una «foto» del día en que se guardó el Excel (CAM-02 = −1) | Se deja así; en SQL no se recalcula sola. Pendiente: calcularla con la fecha de hoy |

## Incidencias al escribir consultas · 03/12/2026
| # | Qué pasó | Causa | Solución |
|---|---|---|---|
| S1 | Los camiones salían del más nuevo al más viejo | Puse DESC | Sin DESC (o con ASC) ordena de menor a mayor: el año más pequeño es el camión más viejo |
| S2 | Error «near "Refrigerado": syntax error» | Faltaba el **=** y usé comillas dobles | `tipo_envio = 'Refrigerado'`: cada condición tiene columna + comparación + valor, y el texto va con **comillas simples** |
| S3 | No veía qué camión tenía los retrasos | Me faltó id_camion en el SELECT | Añadir la columna al SELECT, separada con coma |
| S4 | Quería poner el filtro de Refrigerado en el SELECT | Confusión entre ver y filtrar | SELECT = lo que quiero VER; WHERE = qué filas se tienen en cuenta |
| S5 | (Prevención) 'refrigerado' en minúscula devolvería 0 filas | En SQLite el = distingue mayúsculas y minúsculas | Escribir el texto tal cual está en los datos: 'Refrigerado' |
| S6 | Volvió el error de sintaxis en la consulta con GROUP BY | Otra vez faltaba el = | Revisar las tres partes de cada condición |

## Incidencias al escribir consultas · 09/12/2026
| # | Qué pasó | Causa | Solución |
|---|---|---|---|
| S7 | `SELECT SUM AS (importe_facturado)` no funcionaba | Piezas en otro orden | Primero la función con su columna entre paréntesis y después el nombre: `SUM(importe_facturado) AS total_facturado` |
| S8 | La suma del refrigerado antes de mayo daba **NULL** | Escribí 'refrigerado' con minúscula | NULL en una suma = el WHERE no encontró filas. Revisar cómo está escrito el texto con `SELECT DISTINCT tipo_envio FROM envios;` |
| S9 | Error «ambiguous column name: id_camion» | Al unir envios y camiones, las dos tablas tienen id_camion | Poner la tabla delante en el SELECT **y** en el GROUP BY: `envios.id_camion` |
| S10 | En el WHERE escribí `dias_retraso 0>` | Orden cambiado | Columna + símbolo + valor: `dias_retraso > 0` |
| S11 | `GROUP BY cliente.empresa` | La tabla se llama **clientes** | Escribir el nombre exacto de la tabla |
| S12 | Para «4 o más» puse `> 4` | > deja fuera el 4 | «4 o más» = `>= 4` |
| S13 | Con el GROUP BY por empresa, tipo y camión y el HAVING >= 4 solo salían 4 clientes | Al agrupar por más columnas los grupos son más pequeños, y Supermercados Bierzo y Carnicerías O Xinzo tienen los retrasos repartidos | El HAVING filtra los grupos que tú hayas hecho: para ese detalle, quitar el HAVING |
| S14 | Al revisar Carnicerías O Xinzo se me escapó una fila (Palet CAM-04) | Muchas filas en pantalla | Sumar las filas de un cliente y comprobar que da su total (1+1+1+1 = 4) |

## Hallazgos con SQL · 09/12/2026 (datos confirmados)
- Facturación de envíos por tipo: Palet 59.331,27 €, Refrigerado 44.350,78 €, Paquetería 4.484,53 € (total 108.166,58 €). Con el año completo, el palet supera al refrigerado (en el primer Excel, con 50 envíos, ganaba el refrigerado).
- Refrigerado: 26.232,50 € de noviembre a abril y 18.118,28 € de mayo a octubre: **−31 %** (dos mitades de 6 meses, comparables).
- Clientes que más facturan en envíos: Supermercados Bierzo 8.527,79 €, Conservas Ría Baixa 6.042,52 €, Hipermercados Mariña 5.902,23 €, Supermercados Cantábrico 5.621,66 € (cliente nuevo, solo 8 meses), Pizarras Valdeorras 5.465,07 €.
- **Envío huérfano:** ENV-0285, cliente CLI-99 (no existe en clientes), 717,85 €. El JOIN normal lo deja fuera (usa 499 de 500 envíos); con LEFT JOIN + IS NULL se encuentra.
- Media de días de retraso por camión: CAM-11 (Iveco, 2012) **0,57**, el más alto; CAM-08 (DAF, 2018, Manuel) **0,0**. El CAM-06 también es Iveco y viejo (2014) pero tiene solo 0,13: la edad sola no explica los retrasos.
- Camiones con más de 50 envíos: CAM-11 (95), CAM-03 (59), CAM-01 (51).
- Clientes con 4 o más envíos con retraso (6): Supermercados Bierzo, Pescados Arousa, Lácteos do Deza, Frutas do Bierzo, Conservas Ría Baixa y Carnicerías O Xinzo. De sus 24 retrasos, 21 son de refrigerado y 20 del CAM-11; Carnicerías O Xinzo tiene 2 de palet (CAM-04 y CAM-07) y Supermercados Bierzo 1 de palet (CAM-06).

## Lecciones
1. **SELECT** elige columnas, **FROM** la tabla, **WHERE** filtra filas, **ORDER BY** ordena (DESC = de mayor a menor).
2. Texto entre **comillas simples**; números sin comillas; dos condiciones con **AND**.
3. **GROUP BY + COUNT(\*)** es como una tabla dinámica: agrupa y cuenta. **AS** pone nombre a la columna.
4. El resultado de una consulta **no se guarda**: se guarda el archivo .sql, el proyecto (.sqbpro) o se crea una **vista** (CREATE VIEW), que es como una consulta de Power Query con nombre.
5. Mismos datos, mismo resultado: SQL confirma lo que salió en Power Pivot (73 retrasos; 35 de los 40 refrigerados con retraso son del CAM-11).
6. **SUM, AVG, ROUND**: la función va pegada a su paréntesis con la columna dentro; se pueden meter una dentro de otra: `ROUND(AVG(columna), 2)`.
7. **Fechas** en SQL: entre comillas simples y como año-mes-día; se comparan con <, >= como los números.
8. **JOIN** une tablas por su llave (como las relaciones de Power Pivot), pero **solo deja las filas con pareja**: puede perder datos sin avisar. **LEFT JOIN + IS NULL** encuentra los huérfanos.
9. Con dos tablas, poner **tabla.columna** para que no haya columnas ambiguas.
10. **HAVING** filtra grupos (después de agrupar); **WHERE** filtra filas (antes). Orden: SELECT, FROM, JOIN, WHERE, GROUP BY, HAVING, ORDER BY.
11. En el GROUP BY van todas las columnas del SELECT que no son funciones; se pueden poner varias, separadas por comas.
12. Un número «bueno» puede esconder un problema (el 0,0 del CAM-08) y un número «malo» puede tener otra causa (la edad no explica sola los retrasos): hay que cruzar varias pistas.

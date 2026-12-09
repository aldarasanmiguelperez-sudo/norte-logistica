# Diario de Norte Logística · Aldara

## Día 1 · 18 de noviembre de 2026

**Hoy empecé mi proyecto Norte Logística.**

Empecé por Excel: primero creé las tablas y después calculé la columna de días de retraso con la función **SI**. Luego calculé las entregas a tiempo, los envíos entregados y el % a tiempo con las funciones **CONTAR** y **CONTAR.SI**. También usé **CONTAR.SI.CONJUNTO** para ver los retrasos por tipo de envío: paquetería, palet o refrigerado.
Por último, apliqué un **formato condicional** a los días de retraso: si el valor es mayor que 0, la celda se pone con fondo rojo y texto rojo, y así los retrasos se ven de un vistazo.

**Dónde me atasqué:**
En la fórmula de días de retraso tuve un fallo: puse **comas** en vez de **punto y coma**, y la fórmula daba error. Aprendí lo importante que es escribir bien las fórmulas.
También tuve un problema con **CONTAR.SI.CONJUNTO**: al arrastrar la fórmula, **se me movían los rangos**. Eso se arregla poniendo el símbolo del **dólar ($)** para dejarlos fijos.

**Segunda parte: la facturación**

Calculé el **total facturado** con **SUMA** y la facturación por tipo de envío con **SUMAR.SI**. El **coste medio por envío** lo saqué con **PROMEDIO**, el **envío más caro** con **MAX** y el **más barato** con **MIN**. También calculé el **porcentaje de facturación** de cada tipo de envío, dividiendo lo facturado por cada tipo entre el total facturado.

Después busqué el envío más caro, el **ENV-009**, y analicé por qué lo era. Es refrigerado, lleva 4 bultos, pesa 2.389 kg y recorre 200 km. El más barato es de paquetería: 1 bulto, 21,6 kg y solo 5 km. El refrigerado es más caro porque necesita un equipo de frío (Thermo King) y la paquetería no; además, pesa más y recorre más kilómetros.

**Conclusión para la dirección:**
El refrigerado es nuestro servicio más importante: supone el **42 % de la facturación**, pero también es el que **más se retrasa (36 %)**. Tenemos que buscar la causa de esos retrasos.

**Propuestas:**
1. Revisar las rutas de refrigerado y averiguar por qué se llega tarde.
2. **Una vez solucionados los retrasos**, conseguir más clientes de refrigerado, que es el servicio que más factura.

## Día 2 · 20 de noviembre de 2026

Creé una hoja nueva llamada **Resumen** para separar los datos de los resultados. En la tabla de envíos usé la función **BUSCARX** para traer de la hoja Clientes la empresa, la ciudad y el sector de cada envío. En la hoja Resumen calculé lo que factura cada cliente con **SUMAR.SI** y cuántos envíos tiene con **CONTAR.SI**.
También hice mi primera **tabla dinámica**, para ver qué sector factura más y cuántos envíos hay de cada sector. Le añadí un **gráfico dinámico** y una **segmentación de datos** por tipo de envío, para filtrar con botones.

**Qué descubrí:**
- El envío en tránsito con retraso es de una **farmacia**. Es un retraso delicado, porque pueden ser medicamentos para pacientes.
- El cliente con **más envíos** es Librería Compostela Nova (7), pero está **5.º en facturación**. El que más factura es **Supermercados Bierzo**.
- **Mobles Mariñas** tiene el ticket medio más alto, pero solo con **1 envío**. Este análisis podría ser erróneo: tendríamos que esperar a ver si es algo puntual o si va a hacer más envíos.
- El sector que más factura es **Alimentación**, también en refrigerado.
- Al filtrar por refrigerado vi envíos de sectores que no necesitan frío (textil, ferretería, electrodomésticos). Es un problema de **calidad de datos**: habría que comprobar si es un error al registrarlos antes de sacar conclusiones.

## Día 3 · 22 de noviembre de 2026

Hice tablas dinámicas de facturación por **ciudad**, por **provincia** y por **mes**. Para la provincia añadí una columna con **BUSCARX** y entendí que `id_cliente` es **la llave que une las dos tablas**.
Aprendí a usar la **escala de tiempo**, que no sabía hacer, y **conecté** la segmentación y la escala de tiempo a todas las tablas. Con eso monté mi primer **panel** con gráficos de facturación por sector y por provincia.

**Dónde me atasqué:**
Al filtrar por fechas puse el filtro en la **fecha de entrega prevista** en vez de en la **fecha de salida**, y me salían mal los números. Hay que mirar bien qué columna se filtra. También perdí un gráfico al moverlo, pero lo volví a hacer desde la tabla dinámica.

**Qué descubrí:**
- Ourense es **penúltima** por ciudad, pero **segunda** por provincia: según cómo mires los datos, cambia la conclusión.
- Noviembre parecía un desastre, pero **no estaba completo**. Comparando del 1 al 16 de cada mes, la caída **sigue siendo real**.
- Mi hipótesis: en octubre hubo retrasos y puede que esos clientes no quieran más por eso. Se cumple **en parte**: 4 de los 6 clientes que dejaron de enviar habían tenido retrasos, pero no todos. Para estar seguros habría que **preguntarles**.

## Día 4 · 23 de noviembre de 2026

Empecé con **Power Query** y los datos nuevos de Norte Logística: un año entero, con 8 archivos de distintos departamentos. Antes diseñé el modelo de datos: qué tablas tendría la empresa y qué llaves las unen. Además, pedí que los sueldos siguieran el **convenio de Ourense** y que el tacógrafo cumpliera la **normativa de conducción y descanso**.

Limpié la tabla de **envíos**: quité 3 duplicados, igualé los tipos de envío mal escritos, pasé los códigos de cliente a mayúsculas, convertí un peso imposible de 99.999 kg en vacío, quité el signo de una distancia negativa y arreglé dos fechas con el año mal tecleado. También creé la columna de **días de retraso**.
En el **tacógrafo** arreglé unas horas que salían en 775 por un punto decimal. Y lo más difícil: **crucé envíos con el tacógrafo** (Combinar consultas, como un JOIN de SQL) para encontrar a los dos conductores que faltaban.

**Dónde me atasqué:**
Al filtrar para mirar los datos se me llenaba la receta de pasos «Filas filtradas»: hay que pulsar Cancelar. Y en el cruce la fórmula fallaba porque la columna se llamaba distinto: hay que coger el nombre exacto de la lista.

**Qué descubrí:**
- Hay un cliente, **CLI-99**, que no existe. No lo borro ni lo invento: hay que preguntar a Comercial.
- No todo lo raro es un error: **25 km** puede ser un reparto en Ourense, pero **6,5 horas y 0 km** es imposible.
- Un conductor, el **EMP-23**, conduce muchos días **más horas de las que permite la ley**. Eso no se corrige: hay que investigarlo.

## Día 5 · 24 de noviembre de 2026

Hoy **terminé de limpiar los 8 archivos** de Norte Logística con Power Query: clientes, empleados, ausencias, camiones, repostajes y mantenimiento. ¡Y encontré **todos los errores** que había escondidos!

En **clientes** quité un cliente duplicado, dejé las provincias en 7 (había «Orense», «OURENSE», «A Coruna»…) y corregí sectores y nombres. En **empleados** arreglé un nombre en mayúsculas, el departamento «almacen» y una fecha en texto, y puse el dinero como **número decimal fijo** para no perder céntimos. En **ausencias** arreglé unas fechas al revés y unos días que no cuadraban, y comprobé con una consulta de control que **todos tienen sus 30 días de vacaciones**, como marca el convenio. En **camiones** arreglé una matrícula y creé una **alarma de ITV** que cuenta los días que faltan. En **repostajes** quité un ticket repetido y uno de 0 litros, y en **mantenimiento** arreglé los tipos de revisión y un coste negativo.

**Dónde me atasqué:**
Al reemplazar «aceite» sin marcar «coincidir con todo el contenido de la celda» me salió «Cambio de Cambio de aceite y filtros y filtros». Lo arreglé borrando los pasos y repitiéndolos bien.

**Qué decidí:**
- El **sueldo de Breogán** lo dejo vacío: aunque el convenio marca el salario base, puede haber algo especial. **Hay que preguntar a RRHH.**
- La **capacidad del CAM-10** no la copio de otros frigoríficos, porque es otra marca y otro modelo. **Hay que mirarla en los papeles del camión.**
- Un **0 no es lo mismo que un vacío**: la gerente tiene 0 de gratificaciones porque tiene un contrato aparte.

**Qué descubrí:**
- La **ITV del CAM-02 caduca hoy** y la del **CAM-11**, el camión más viejo, dentro de dos semanas. ¡Aviso urgente a Flota!

## Día 6 · 25 de noviembre de 2026

Hoy empecé con **Power Pivot**. Metí las 8 tablas en el **modelo de datos** y las uní con **12 relaciones**, usando sus llaves (id_cliente, id_camion, id_empleado) y una **tabla de fechas** (Calendar). Aprendí a escribir **medidas en DAX**: SUM, COUNTROWS, DIVIDE, DATE y la más importante, **CALCULATE**.

**Dónde me atasqué:**
Power Pivot dejó de abrirse y **tuve que reparar Office**. Al crear relaciones arrastrando se soltaban en la columna equivocada: con los menús no falla. El calendario empezaba en 1899 por las horas del tacógrafo, y una medida no puede llamarse igual que una columna.

**Qué descubrí:**
- El **CAM-11**, el camión más viejo, tiene **9 averías**, **22.675 €** de mantenimiento y un **37 % de retrasos**. **Este camión hay que jubilarlo.**
- **Manuel** no se retrasa nunca, pero conduce **más horas de las permitidas** y se salta los descansos. **Eso no es bueno: es ilegal y podemos entrar en un conflicto.**
- **Diego** es el que más se retrasa, pero es **correturno**: **hay que planificarle mejor los viajes y darle un GPS**.
- El **CAM-05** gasta un **34 % más de gasoil desde junio**, con el mismo conductor: **hay que revisar el camión, seguramente los inyectores**.
- Los clientes que sufrieron retrasos **facturan la mitad** que antes y los demás crecen. Mi hipótesis del primer domingo **se cumple**: los retrasos nos hacen perder clientes, y **vienen sobre todo del camión viejo**.

## Día 7 · 25 de noviembre de 2026 · Fase 2: gastos e ingresos

Hoy Claude me preparó los datos de la **fase 2**: los gastos generales de la empresa (sueldos, Seguridad Social, seguros, leasing, alquiler de la nave, luz…), las **facturas de las rutas regulares** y **tres presupuestos** de un frigorífico nuevo para sustituir el CAM-11. Le pedí que la empresa tuviera **beneficios**.

Los limpié en **Power Query**, en el mismo Excel de ayer. Ahora tengo **12 consultas**: las 8 de la fase 1, mi «Control vacaciones» y las 3 nuevas.

- **Gastos generales:** un **tipo de IVA vacío** en la asesoría, que rellené con 21 % porque los otros 11 meses lo tenían; categorías mal escritas; un gasto duplicado; el alquiler de septiembre escrito como texto con «€», que tenía que ser número; y una fecha de **2027** en el agua de marzo, que cambié a 2026 en vez de borrarla. También había un importe negativo, pero era un **abono** del seguro y lo dejé tal cual: **un negativo puede ser real**.
- **Facturas de rutas:** una factura duplicada; una factura **sin cliente**, que recuperé por la ruta (CLI-36); un cliente en minúsculas (el 18 estaba mal) y pasé toda la columna a mayúsculas; un importe con el «€» pegado; y una factura de CLI-18 a la que **se le corrió la coma**: 76.928,4 en vez de 7.692,84. Esa sola inflaba los ingresos en unos 69.000 €.
- **Presupuestos del frigorífico:** venían bien; solo revisé los tipos de datos.

**Lo que aprendí:**
Antes de corregir hay que **buscar pruebas** en los otros meses o en otra columna. Solo relleno cuando lo puedo demostrar.

**Próximo paso:**
Relacionar las tablas nuevas en Power Pivot y calcular por fin el **beneficio** de Norte Logística… y si compensa jubilar el CAM-11.

## Día 8 · 26 de noviembre de 2026 · Las cuentas de la empresa y Power BI

Hoy metí las tablas de la fase 2 en el modelo de Power Pivot y las relacioné: las facturas de rutas con Clientes y con Calendar, y los gastos con Calendar. Los presupuestos se quedan sueltos, porque solo son ofertas para comparar.

Hice **7 medidas nuevas en DAX**, algunas sumando, restando y dividiendo otras medidas. Por fin sé si Norte Logística gana dinero: **ingresa 1.484.562,47 €, gasta 1.387.993,84 € y tiene un beneficio antes de impuestos de 96.568,63 € (6,50 %)**. Las cuentas se hacen sin IVA, porque el IVA no es dinero de la empresa.

**El caso del CAM-11:** tres clientes de refrigerado (Pescados Arousa, Frutas do Bierzo y Carnicerías O Xinzo) han cancelado o reducido su ruta. Hemos perdido **70.388,89 €**, que con las averías suman más de 93.000 €. Comparé las tres ofertas de un frigorífico nuevo y **recomiendo el Volvo**: es el más caro, pero tiene 3 años de garantía, el menor consumo y llega en 10 semanas.

**Empecé con Power BI:** importé todo mi Excel y monté la primera página del panel, con 4 tarjetas (ingresos, gastos, beneficio y margen), un gráfico de ingresos y gastos por mes y otro con el CAM-11 en rojo.

**Dónde me atasqué:**
- Las tablas nuevas no salían en Power Pivot porque no estaban agregadas al modelo, y en Gastos solo salía el agua porque se me quedó un filtro guardado.
- Con solo el mes en las columnas, noviembre y diciembre de 2025 salían al final y parecía que un cliente volvía: hay que poner año y mes.
- En Power BI entré primero por «Obtener datos» en vez de por «Importar».

**Qué descubrí:**
- En **julio y diciembre** la empresa pierde dinero por **las pagas extra**. No es un problema, pero hay que tener dinero guardado para esos meses.

## Día 9 · 27 de noviembre de 2026 · Power BI: clientes y conductores

Hoy fue poquito, pero hice **dos páginas nuevas** del panel.

- **Clientes:** un gráfico de líneas con los 3 clientes de refrigerado que se van y Supermercados Cantábrico, que llega en marzo; una tabla con lo que factura cada uno; y un recuadro con mi conclusión. El cliente nuevo ya factura más que cualquiera de los otros, pero también es de refrigerado: hay que cambiar el CAM-11 antes de que le pase lo mismo.
- **Conductores:** una tabla con envíos, % de retraso, jornadas de exceso y jornadas sin pausa, con **formato condicional** en rojo.

**Lo que aprendí:** a cambiar el color de cada línea con el desplegable de **Serie**, a colocar los objetos con **medidas exactas** para que queden alineados y qué es el **texto alternativo**.

**Qué descubrí:**
- **Marta** tiene un 32 % de retraso, pero es **correturno**, como Diego.
- **Paula** tiene un 35 % de retraso porque su camión es el **CAM-11**. No es culpa suya: es el camión.
- Detrás de un número rojo no siempre hay alguien que lo hace mal. **Primero hay que buscar la causa.**

## Día 10 · 1 de diciembre de 2026 · Power BI: flota y fiscalidad

Hoy **terminé mi informe de Power BI**: ya tiene **5 páginas** (Resumen, Clientes, Conductores, Flota y Fiscalidad), cada una con su conclusión.

- **Conductores:** arreglé que Manuel saliera en blanco en % Retraso sumando **+0** en la medida (ahora sale 0,00 %) y escribí la conclusión: Manuel no cumple la ley, Diego y Marta son correturnos y necesitan GPS, y Paula se retrasa por el CAM-11.
- **Flota:** un gráfico con el consumo de los tres rígidos, con el **CAM-05 en rojo**, que salta en junio y ya no baja; y una **alarma de ITV** con formato condicional al revés (pocos días = rojo). Al actualizar, la columna se calcula con la fecha de hoy: el **CAM-02 tiene la ITV caducada** (−7 días) y al **CAM-11 le quedan 7 días**. Decidí que hay que pasarle la ITV al CAM-11 aunque lo vayamos a cambiar, porque el Volvo tarda 10 semanas.
- **Fiscalidad:** calculé el **IVA** con **SUMX** (fila a fila, porque cada gasto tiene su tipo de IVA): cobramos 311.758,12 €, pagamos 98.268,35 € y hay que entregar a Hacienda **213.489,77 €**, unos 50.000 € cada trimestre. Creé una columna **Trimestre** en el calendario. Y el **Impuesto sobre Sociedades**: como nuestro ejercicio empieza en noviembre de 2025, nos toca el **24 %** de las empresas pequeñas: 23.176,47 €. Nos queda un **beneficio neto de 73.392,16 €**.

**Dónde me atasqué:**
- Al principio pensé que el Impuesto sobre Sociedades era sobre lo facturado, pero es sobre el **beneficio**.
- SUMX me lió un poco, hasta que vi que era igual que la fórmula anterior cambiando la tabla.
- Una medida se me creó en la tabla Ausencias y las fechas de la ITV salían con «0:00:00».

**Qué aprendí:**
- El **IVA no es dinero de la empresa**: se cobra y se entrega a Hacienda, así que hay que tenerlo ahorrado.
- Los trimestres del principio y del final salen más pequeños porque están **incompletos** (2 meses y 1 mes): antes de comparar, hay que mirar que los periodos sean iguales.
- El Volvo se puede pagar con el beneficio neto y cuesta mucho menos de lo que nos hace perder el CAM-11.

## Día 11 · 2 de diciembre de 2026 · Mi proyecto, publicado

Hoy **publiqué Norte Logística en GitHub y en LinkedIn**.

- Saqué las **capturas** de las 5 páginas y exporté el informe a **PDF**, para que se pueda ver sin tener Power BI.
- Claude me preparó el **README** (la portada del proyecto) con mis conclusiones, y me ordenó todo mi «batiburrillo» de archivos en carpetas: datos, excel, powerbi, capturas y docs, con mi diario y mi registro de incidencias.
- Creé el **repositorio** `norte-logistica` y lo subí en **dos commits**: primero los datos originales y después el Excel, el Power BI, las capturas, los documentos y el README. Le puse una **descripción** y **temas** (power-bi, dax, power-query…) para que me encuentren.
- Escribí una **publicación en LinkedIn** con el enlace y el PDF del informe como documento. En unos minutos ya la habían visto **8 personas**.

**Lo que aprendí:**
- En GitHub se puede subir todo **arrastrando carpetas**, sin usar comandos.
- Mi navegador traduce GitHub al español: por eso veía «Temas» en vez de «Topics» y alguna frase cambiada en el README.
- Los enlaces de LinkedIn salen en negro mientras escribes y en azul al publicar.

**Mi proyecto:** https://github.com/aldarasanmiguelperez-sudo/norte-logistica

## Día 12 · 3 de diciembre de 2026 · Mi primer día de SQL

Hoy empecé con **SQL**. Claude convirtió mi Excel limpio en una **base de datos** (`norte_logistica.db`) con mis 11 tablas, y la abrí con **DB Browser for SQLite**. Antes de empezar, comprobamos que los totales eran **los mismos que en Power BI**.

Aprendí a escribir consultas:
- **SELECT** para elegir columnas, **FROM** para la tabla, **WHERE** para filtrar y **ORDER BY** para ordenar (con **DESC**, de mayor a menor).
- **GROUP BY** con **COUNT(\*)**, que es como una tabla dinámica, y **AS** para ponerle nombre a la columna.
- Creé mi primera **vista** (`retrasos_refrigerado_camion`), que es una consulta guardada con nombre, como una consulta de Power Query.

**Dónde me atasqué:**
- Ordené con DESC y los camiones me salieron del más nuevo al más viejo.
- Se me olvidó el **=** en el WHERE y puse **comillas dobles**: el texto va con **comillas simples** ('Refrigerado').
- Quería poner el filtro de Refrigerado en el SELECT, pero los filtros van en el **WHERE**.

**Qué descubrí:**
- El camión más viejo es el **CAM-11** (2012).
- Hay **73 envíos con retraso**, los mismos que en Power Pivot.
- De los **40 envíos refrigerados con retraso**, **35 son del CAM-11**: casi 9 de cada 10. SQL confirma lo mismo que Power BI.

**Qué decidí:** ir **despacio con SQL**, porque es la base de todo lo que viene después.

## Día 13 · 9 de diciembre de 2026 · SQL: sumar, unir tablas y filtrar grupos

Después de unos días sin tocarlo, hoy volví con SQL y abrí mi **proyecto guardado** de DB Browser: estaba todo como lo dejé.

Aprendí:
- **SUM**, **AVG** y **ROUND** para sumar, hacer medias y redondear, y a meter una función dentro de otra: `ROUND(AVG(...), 2)`.
- A filtrar por **fechas** (`'2026-05-01'`, entre comillas simples y como año-mes-día) y **DISTINCT** para ver cómo está escrito un texto.
- **JOIN** para unir tablas por su llave, como las relaciones de Power Pivot, y **LEFT JOIN** con **IS NULL** para encontrar datos «huérfanos».
- **HAVING** para filtrar grupos y **GROUP BY** con varias columnas.
- Le pedí a Claude que me hiciera primero **un ejemplo** que yo escribo y entiendo, y después hago otro **yo sola**. Así lo entiendo mejor.

**Dónde me atasqué:**
- Escribí `SUM AS (importe_facturado)` con las piezas desordenadas.
- La suma me dio **NULL** porque puse 'refrigerado' con minúscula.
- El error de **columna ambigua**: al unir envíos y camiones hay que poner `envios.id_camion`.
- Puse `> 4` para «4 o más», y es `>= 4`.

**Qué descubrí:**
- Con el año completo, el **palet** factura más (59.331,27 €) que el refrigerado (44.350,78 €). Con los 50 envíos del primer Excel ganaba el refrigerado: con pocos datos, las conclusiones pueden cambiar.
- El refrigerado factura un **31 % menos** desde mayo, cuando se fueron los clientes por los retrasos.
- **Supermercados Bierzo** sigue siendo el cliente que más factura, y **Supermercados Cantábrico**, el nuevo, ya es el 4.º.
- Hay **un envío huérfano** (ENV-0285, del cliente CLI-99, 717,85 €) que el JOIN normal deja fuera sin avisar.
- El **CAM-11** tiene la media de retraso más alta (0,57 días) y el de Manolito, el **CAM-08**, tiene 0,0… porque no respeta los descansos. El CAM-06 también es viejo y casi no se retrasa: **la edad sola no lo explica**.
- Los **6 clientes con más retrasos** son de alimentación, y casi todos sus retrasos son de refrigerado y del CAM-11.
- Hice un **experimento**: al dejar el HAVING con más columnas en el GROUP BY, dos clientes desaparecieron, porque sus retrasos estaban repartidos. ¡Curioso!

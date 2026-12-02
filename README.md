# 🚛 Norte Logística · Análisis de datos de una empresa de transporte

Proyecto de análisis de datos de principio a fin sobre **Norte Logística**, una empresa de transporte **ficticia** con almacén en Ourense (Galicia).
Lo hice para aprender análisis de datos desde la base, con **Excel, Power Query, Power Pivot (DAX) y Power BI**, y lo iré ampliando con SQL, Python y Machine Learning.

> ⚠️ Todos los datos son **ficticios** y se generaron para este proyecto. Llevan **errores escondidos a propósito** para practicar la limpieza de datos. Cualquier parecido con empresas reales es casualidad.

---

## 📊 El informe final (Power BI)

| | |
|---|---|
| ![Resumen](capturas/01_resumen.png) | ![Clientes](capturas/02_clientes.png) |
| ![Conductores](capturas/03_conductores.png) | ![Flota](capturas/04_flota.png) |
| ![Fiscalidad](capturas/05_fiscalidad.png) | |

📄 [Informe completo en PDF](powerbi/norte_logistica.pdf)

---

📔 [Diario del proyecto](docs/diario_norte_logistica.pdf) · 🗂️ [Registro de incidencias](docs/registro_incidencias.pdf)

---

## 🎯 Qué quería saber

1. ¿Gana dinero la empresa?
2. ¿Por qué se retrasan los envíos y qué consecuencias tiene?
3. ¿Qué camiones y qué conductores necesitan atención?
4. ¿Cuánto hay que pagar de impuestos y cuánto beneficio queda de verdad?

---

## 🗂️ Los datos

Un año completo (**noviembre de 2025 – octubre de 2026**), con **11 archivos** de distintos departamentos:

| Área | Archivos |
|---|---|
| Comercial | clientes, envíos, facturas de rutas regulares |
| Tráfico | jornadas del tacógrafo |
| RRHH | empleados, ausencias |
| Flota | camiones, repostajes, mantenimiento, presupuestos de un camión nuevo |
| Administración | gastos generales (sueldos, Seguridad Social, seguros, leasing, alquiler, suministros…) |

Para que fueran realistas, los datos siguen:
- la **normativa de conducción y descanso** del tacógrafo (Reglamento CE 561/2006),
- la **normativa de ITV** según la edad y el peso del camión,
- la estructura salarial del **convenio de transporte de Ourense**, con 30 días de vacaciones,
- los tipos de **Seguridad Social** de 2025-2026, el **IVA** y el **Impuesto sobre Sociedades**.

---

## 🛠️ Cómo lo hice

### 1. Excel básico
Primera versión con 50 envíos: fórmulas (SI, CONTAR.SI.CONJUNTO, SUMAR.SI, BUSCARX), formato condicional, tablas dinámicas, segmentaciones y un primer panel.

### 2. Power Query: limpieza de datos
Limpié los 11 archivos y encontré **todos los errores escondidos**: duplicados, textos mal escritos, códigos en minúsculas, fechas con el año mal tecleado, importes como texto, una coma corrida que multiplicaba una factura por 10…

Algunas decisiones que tomé:
- **Solo relleno un dato cuando lo puedo demostrar**: una factura sin cliente se recuperó por su ruta; un IVA vacío, por los otros 11 meses del mismo proveedor.
- **Si no hay pruebas, se pregunta** al departamento: un sueldo vacío (RRHH), la capacidad de un camión (Flota), un cliente que no existe (Comercial).
- **Corregir no es borrar**, y **no todo lo raro es un error**: un importe negativo era un abono real del seguro.
- Crucé los envíos con el tacógrafo (**Combinar consultas**, como un JOIN de SQL) para encontrar los conductores que faltaban.

Todo está documentado en el [registro de incidencias](docs/registro_incidencias.pdf).

### 3. Power Pivot: modelo de datos y DAX
- Modelo con **11 tablas + calendario** y **15 relaciones** (uno a varios).
- **Más de 25 medidas DAX**: SUM, COUNTROWS, CALCULATE con varias condiciones, DIVIDE, SUMX, medidas que usan otras medidas…

### 4. Power BI: informe de 5 páginas
Resumen · Clientes · Conductores · Flota · Fiscalidad, cada una con su **conclusión para la dirección**, formato condicional y una alarma de ITV que se calcula con la fecha del día.

---

## 💡 Conclusiones principales

| | Hallazgo | Propuesta |
|---|---|---|
| 💶 | La empresa **gana dinero**: ingresos de 1.484.562 €, beneficio antes de impuestos de **96.569 € (6,50 %)** y **beneficio neto de 73.392 €** | Tener ahorrado el IVA (~50.000 € por trimestre) y prever julio y diciembre, cuando las pagas extra dan pérdidas |
| 🚛 | El **CAM-11** (frigorífico de 2012) tiene 9 averías, el 41 % del coste de mantenimiento de la flota y un 37 % de retrasos | **Sustituirlo**. Comparé 3 ofertas y recomiendo un Volvo en leasing (29.520 €/año) |
| 📉 | Sus retrasos nos hicieron **perder 3 clientes de refrigerado: 70.389 €** en rutas | Cambiar el camión antes de que le pase lo mismo al cliente nuevo, que también es de refrigerado |
| ⚠️ | Un conductor **nunca se retrasa… porque no respeta los descansos** (21 jornadas de más de 10 h y 85 sin pausa) | Hablar con él y revisar sus rutas: es un riesgo legal |
| 🔄 | Los conductores con más retrasos son **correturnos**, que cambian de camión y de ruta | Planificarles mejor los viajes y darles un GPS |
| ⛽ | El **CAM-05** gasta un 34 % más desde junio, con el mismo conductor | Revisión en el taller (posible avería en los inyectores) |
| 🚨 | La **ITV del CAM-02 está caducada** | No puede circular hasta pasarla |

**La lección más importante:** detrás de un número rojo no siempre hay alguien que lo hace mal. Primero hay que buscar la causa.

---

## 📁 Estructura del repositorio

```
norte-logistica/
├── README.md
├── datos/
│   ├── fase1/     ← clientes, envíos, empleados, ausencias, tacógrafo, camiones, repostajes y mantenimiento (con sus errores) + LEEME
│   └── fase2/     ← gastos generales, facturas de rutas y presupuestos (con sus errores) + LEEME
├── excel/
│   ├── norte_logistica_escalon1.xlsx              ← primer análisis en Excel (fórmulas, tablas dinámicas, panel)
│   └── norte_logistica_powerquery_powerpivot.xlsx ← limpieza con Power Query y modelo con Power Pivot (DAX)
├── powerbi/
│   ├── norte_logistica.pbix   ← informe de Power BI
│   └── norte_logistica.pdf    ← el mismo informe en PDF
├── capturas/      ← imágenes de las 5 páginas del informe
└── docs/
    ├── diario_norte_logistica (.pdf y .docx)   ← diario del proyecto, día a día
    └── registro_incidencias (.pdf y .docx)     ← errores encontrados, decisiones y lecciones
```

> ℹ️ Las consultas de Power Query del Excel apuntan a las carpetas de mi ordenador. Si descargas el proyecto y quieres actualizar los datos, cambia la ruta de origen de cada consulta a tu carpeta `datos/`.

---

## 🧰 Herramientas y conocimientos

`Excel` · `Power Query (lenguaje M)` · `Power Pivot` · `DAX` · `Power BI` · limpieza y calidad de datos · modelado de datos · visualización · análisis de negocio · fiscalidad básica de empresa

---

## 🔜 Próximos pasos

- [ ] **SQL**: las mismas preguntas con consultas a una base de datos
- [ ] **Python**: análisis y gráficos con pandas
- [ ] **Machine Learning**: predecir qué clientes se van a ir y qué camiones se van a averiar
- [ ] **Big Data**

---

## 👩‍💼 Autora

**Aldara** · Analista de datos en formación (Ourense, Galicia)
Vengo del mundo sanitario (TCAE) y de la administración, y me estoy formando en análisis de datos, Big Data e IA.

<!-- Añade aquí tu LinkedIn: [LinkedIn](https://www.linkedin.com/in/...) -->

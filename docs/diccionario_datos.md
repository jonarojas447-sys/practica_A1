# Diccionario de datos

| variable | tipo | descripcion | valores_o_rango | notas_calidad |
|---|---|---|---|---|
| id_empleado | int | Identificador único del empleado (PK) | 1..N | Duplicados por ID eliminados |
| nombre | texto | Nombre del empleado | Libre | Espacios recortados |
| edad | int | Edad en años | 18-70 | Valores fuera de rango -> imputados con mediana por departamento |
| genero | texto | Género | F, M | Normalizado a mayúsculas |
| departamento | texto | Área de adscripción | Ventas, TI, Finanzas, Recursos Humanos, Operaciones | Unificado mayúsculas/espacios |
| ciudad | texto | Ciudad de adscripción | Ciudad de México, Guadalajara, Monterrey, Puebla, Desconocida | Nulos -> 'Desconocida' |
| salario | float | Salario mensual | 9,000 - 37,876 | No positivos -> imputados; atípicos topados con IQR 1.5 |
| fecha_ingreso | fecha | Fecha de ingreso | 2015-07-22 a 2026-04-19 | Fechas inválidas -> filas eliminadas |
| evaluacion | int | Evaluación de desempeño (ordinal) | 1-5 | Nulos -> mediana global |
| rango_edad | texto (derivada) | Rango de edad | 18-29, 30-39, 40-49, 50+ | Derivada de edad |
| antiguedad_anios | float (derivada) | Años desde ingreso hasta 2026-11-26 | 0.6 - 11.3 | Derivada de fecha_ingreso |
| salario_alto | int (derivada) | 1 si salario > mediana de su departamento | 0, 1 | Indicador binario |
| salario_por_anio_antig | float (derivada) | Salario / antigüedad (mín. 0.5 años) | > 0 | Ratio |

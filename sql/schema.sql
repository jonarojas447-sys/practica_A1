PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS empleados;
DROP TABLE IF EXISTS departamentos;
DROP TABLE IF EXISTS ciudades;

CREATE TABLE departamentos (
    id_departamento INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre          TEXT NOT NULL UNIQUE
);

CREATE TABLE ciudades (
    id_ciudad INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre    TEXT NOT NULL UNIQUE
);

CREATE TABLE empleados (
    id_empleado            INTEGER PRIMARY KEY,
    nombre                 TEXT    NOT NULL,
    edad                   INTEGER NOT NULL CHECK (edad BETWEEN 18 AND 70),
    genero                 TEXT    NOT NULL CHECK (genero IN ('F','M')),
    id_departamento        INTEGER NOT NULL REFERENCES departamentos(id_departamento),
    id_ciudad              INTEGER NOT NULL REFERENCES ciudades(id_ciudad),
    salario                REAL    NOT NULL CHECK (salario > 0),
    fecha_ingreso          TEXT    NOT NULL,          -- ISO 8601 (YYYY-MM-DD)
    evaluacion             INTEGER NOT NULL CHECK (evaluacion BETWEEN 1 AND 5),
    rango_edad             TEXT    NOT NULL,
    antiguedad_anios       REAL    NOT NULL,
    salario_alto           INTEGER NOT NULL CHECK (salario_alto IN (0,1)),
    salario_por_anio_antig REAL    NOT NULL
);

CREATE INDEX idx_emp_departamento ON empleados(id_departamento);
CREATE INDEX idx_emp_ciudad       ON empleados(id_ciudad);

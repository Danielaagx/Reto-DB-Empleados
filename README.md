# Base de Datos Gestión de Empleados

## Descripción

Diseño de una base de datos para gestionar información de empleados, aplicando la Tercera Forma Normal (3FN) para eliminar redundancias y mantener la integridad de los datos.

## Estructura de la Base de Datos

### Tabla Departamentos

| Campo | Tipo | Descripción |
|---------|---------|---------|
| ID_Departamento | INT | Clave primaria |
| NombreDepartamento | VARCHAR(50) | Nombre del departamento |

### Tabla Empleados

| Campo | Tipo | Descripción |
|---------|---------|---------|
| ID_Empleado | INT | Clave primaria |
| Nombre_Empleado | VARCHAR(100) | Nombre del empleado |
| Cargo | VARCHAR(50) | Cargo desempeñado |
| Salario | DECIMAL(10,2) | Salario del empleado |
| ID_Departamento | INT | Clave foránea |

## Relación

- Un departamento puede tener muchos empleados.
- Un empleado pertenece a un único departamento.

## Diagrama EER

<img width="611" height="328" alt="DIagrama" src="https://github.com/user-attachments/assets/7397b7da-24b8-4c0a-87dc-f2658c64c112" />


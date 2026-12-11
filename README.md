# Bases de datos — Sistema de Matrículas y Sistema Académico

Volcados SQL de las bases de datos del proyecto (IESTP Espinar), generados para la revisión del docente.

## Contenido

| Archivo | Motor | Base de datos | Descripción |
|---|---|---|---|
| `bd_matriculas.sql` | MySQL / MariaDB 11.8 (utf8mb4) | `bd_matriculas` | Sistema de Matrículas: programas, periodos, cursos, estudiantes, matrículas, pagos, notas, auditoría, integración. |
| `bd_academico.sql` | SQLite 3 | `database.sqlite` | Sistema Académico: docentes, catálogos, asignaciones, horarios, sílabos, evaluaciones, calificaciones, asistencias y actas. |

Los datos incluidos son **de demostración (ficticios)**, generados por los seeders del proyecto. No contienen información real de estudiantes.

## Cómo restaurar

### bd_matriculas.sql (MySQL / MariaDB)

1. Crear la base de datos (si no existe):

   ```sql
   CREATE DATABASE bd_matriculas CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   ```

2. Importar desde consola:

   ```bash
   mysql -u USUARIO -p bd_matriculas < bd_matriculas.sql
   ```

   O desde **phpMyAdmin**: seleccionar `bd_matriculas` → pestaña **Importar** → elegir `bd_matriculas.sql` → **Continuar**.

### bd_academico.sql (SQLite)

1. Opción consola:

   ```bash
   sqlite3 academico.db < bd_academico.sql
   ```

2. Opción gráfica: abrir el archivo con **DB Browser for SQLite** y ejecutar el script, o importarlo desde la pestaña "Ejecutar SQL".

## Usuarios de prueba

| Sistema | Correo | Contraseña |
|---|---|---|
| Matrículas (admin) | `admin@iestp.test` | `Demo_2026!` |
| Matrículas (secretaría) | `secretaria@iestp.test` | `Demo_2026!` |
| Matrículas (tesorería) | `tesoreria@iestp.test` | `Demo_2026!` |
| Académico (admin) | `admin@academico.test` | `Academico2026` |
| Académico (jefe académico) | `jefe@academico.test` | `Academico2026` |
| Académico (docentes) | `docente1@academico.test` … `docente4@academico.test` | `Academico2026` |

## Proyectos de código

- Sistema de Matrículas: <https://github.com/ANaandroid/SisMatricula>
- Sistema Académico: <https://github.com/ANaandroid/SisAcademico>

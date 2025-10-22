# 👥 Módulo de Gestión de Empleados

> Sistema CRUD completo desarrollado con PHP y AngularJS para la administración de información de empleados.

[![PHP](https://img.shields.io/badge/PHP-8.0%2B-777BB4?logo=php&logoColor=white)](https://www.php.net/)
[![AngularJS](https://img.shields.io/badge/AngularJS-1.8.2-E23237?logo=angularjs&logoColor=white)](https://angularjs.org/)
[![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?logo=mysql&logoColor=white)](https://www.mysql.com/)
[![Bootstrap](https://img.shields.io/badge/Bootstrap-5.3.3-7952B3?logo=bootstrap&logoColor=white)](https://getbootstrap.com/)

---

## 📋 Tabla de Contenidos

- [Vista Rápida](#-vista-rápida)
- [Características](#-características)
- [Tecnologías](#-tecnologías)
- [Requisitos Previos](#-requisitos-previos)
- [Instalación Rápida](#-instalación-rápida)
- [Configuración Detallada](#-configuración-detallada)
- [Uso de la Aplicación](#-uso-de-la-aplicación)
- [API REST](#-api-rest)
- [Solución de Problemas](#-solución-de-problemas)
- [Estructura del Proyecto](#-estructura-del-proyecto)

---

## 🎯 Vista Rápida

**¿Qué hace esta aplicación?**
- ✅ Crear, editar y listar empleados
- ✅ Buscar empleados por nombre o código
- ✅ Subir fotografías de empleados
- ✅ Generar reportes generales e individuales
- ✅ Ordenar reportes por cualquier columna
- ✅ Filtrar reportes por rango de fechas

**Tiempo de instalación:** ~10 minutos

---

## ✨ Características

### 🔐 Validaciones
- Cédula ecuatoriana de 10 dígitos
- Correo electrónico válido
- Fechas coherentes (mayores de 18 años)
- Imágenes JPG/PNG/GIF (máx. 5MB)

### 📊 Reportes
- Reporte general con todos los empleados
- Reporte individual por código
- Ordenamiento dinámico por columnas
- Filtrado por rango de fechas de ingreso

### 🎨 Interfaz
- Diseño responsive con Bootstrap 5
- Navegación por tabs (Datos Personales / Laborales)
- Alertas visuales con SweetAlert2
- Preview de imágenes en tiempo real

---

## 🛠 Tecnologías

### Backend
| Tecnología | Versión | Uso |
|-----------|---------|-----|
| PHP | 8.0+ | Lenguaje principal |
| MySQL | 5.7+ | Base de datos |
| PDO | - | Conexión segura a BD |
| Apache | 2.4+ | Servidor web |

### Frontend
| Tecnología | Versión | Uso |
|-----------|---------|-----|
| AngularJS | 1.8.2 | Framework SPA |
| Bootstrap | 5.3.3 | Estilos responsive |
| SweetAlert2 | 11 | Alertas modernas |
| Bootstrap Icons | 1.11.3 | Iconografía |

---

## 📦 Requisitos Previos

Antes de comenzar, asegúrate de tener instalado:

- [ ] **XAMPP** / **Laragon** / **WAMP** / **MAMP**
- [ ] **PHP 8.0** o superior
- [ ] **MySQL 5.7** o superior
- [ ] **Git** (opcional, para clonar)
- [ ] Navegador moderno (Chrome, Firefox, Edge)

### Verificar versiones instaladas

```bash
# PHP
php -v

# MySQL
mysql --version

# Apache (debe estar corriendo)
```

---

## ⚡ Instalación Rápida

### Opción 1: Con Git

```bash
# 1. Clonar repositorio
git clone <URL_DEL_REPO> prueba-tecnica

# 2. Mover a htdocs
mv prueba-tecnica /xampp/htdocs/
# O en Laragon: mv prueba-tecnica /laragon/www/

# 3. Crear base de datos
mysql -u root -p -e "CREATE DATABASE prueba_tecnica_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"

# 4. Importar datos
mysql -u root -p prueba_tecnica_db < prueba-tecnica/prueba_tecnica_db.sql

# 5. Dar permisos a uploads
chmod 777 prueba-tecnica/Backend/uploads/
```

### Opción 2: Manual (Paso a paso visual)

#### Paso 1: Descargar el proyecto
📥 Descarga y descomprime en `C:\xampp\htdocs\` (XAMPP) o `C:\laragon\www\` (Laragon)

#### Paso 2: Iniciar servicios
🟢 Abre XAMPP/Laragon y enciende **Apache** y **MySQL**

#### Paso 3: Crear base de datos
🗄️ Ve a http://localhost/phpmyadmin

```sql
CREATE DATABASE prueba_tecnica_db 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci;
```

#### Paso 4: Importar datos
📊 Selecciona `prueba_tecnica_db` → **Importar** → Selecciona `prueba_tecnica_db.sql` → **Continuar**

#### Paso 5: Configurar conexión
⚙️ Edita `Backend/index.php`:

```php
$dbConfig = [
    'host' => '127.0.0.1',      // O '127.0.0.1:3307' si usas puerto 3307
    'db'   => 'prueba_tecnica_db',
    'user' => 'root',
    'pass' => ''                 // Tu contraseña de MySQL (vacío por defecto)
];
```

#### Paso 6: Dar permisos a carpeta uploads
📁 Click derecho en `Backend/uploads` → **Propiedades** → **Seguridad** → **Editar** → Permitir **Escritura**

#### Paso 7: ¡Listo!
🎉 Abre http://localhost/prueba-tecnica/Frontend/

---

## 🔧 Configuración Detallada

### Configurar Puerto de MySQL

Si tu MySQL usa un puerto diferente al 3306:

```php
// Backend/index.php
$dbConfig = [
    'host' => '127.0.0.1:3307',  // ← Cambia aquí el puerto
    // ...
];
```

### Configurar .htaccess

Si tu proyecto está en una subcarpeta diferente:

```apache
# Backend/.htaccess
RewriteBase /MI_CARPETA/Backend/  # ← Cambia aquí
```

### Configurar URL de API en Frontend

```javascript
// Frontend/app.js (línea 4)
var apiUrl = "http://localhost/MI_CARPETA/Backend/";  // ← Cambia aquí
```

---

## 💻 Uso de la Aplicación

### 1. Pantalla de Listado
**URL:** `http://localhost/prueba-tecnica/Frontend/`

🔍 **Buscar empleados:**
- Por nombre o apellido
- Por código de empleado
- Ambos criterios combinados

🟢 **Botón "Crear":** Abre formulario de nuevo empleado

🟡 **Botón "Reporte":** Abre modal de filtrado por fechas

🔴 **Botón "Salir":** Limpia búsqueda y recarga

### 2. Formulario de Empleado
**Acceso:** Click en empleado o botón "Crear"

📝 **Tab Datos Personales (obligatorios):**
- Nombres *
- Apellidos *
- Cédula * (10 dígitos)
- Email *
- Provincia (opcional)
- Fecha nacimiento (opcional)
- Observaciones (opcional)
- Fotografía (JPG/PNG/GIF, máx. 5MB)

💼 **Tab Datos Laborales:**
- Fecha ingreso
- Cargo
- Departamento
- Provincia laboral
- Sueldo
- Jornada parcial (Sí/No)
- Observaciones

### 3. Reporte General
**Acceso:** Botón "Reporte" → Seleccionar fechas (opcional) → "Generar Reporte"

🔄 **Ordenamiento:** Click en cualquier encabezado de columna

📅 **Filtrado:** Rango de fechas de ingreso (Desde - Hasta)

### 4. Reporte Individual
**Acceso:** Editar empleado → Botón "Reporte Individual"

---

## 🔌 API REST

### Base URL
```
http://localhost/prueba-tecnica/Backend/
```

### Endpoints Disponibles

#### 📋 Listar Empleados
```http
GET /empleado/listar
GET /empleado/listar?nombre=JUAN
GET /empleado/listar?codigo=1234A
GET /empleado/listar?nombre=JUAN&codigo=1234A
```

**Respuesta exitosa (200):**
```json
{
  "empleados": [
    {
      "codigo": "1234A",
      "nombre_completo": "PEREZ JUAN",
      "status": "VIGENTE"
    }
  ]
}
```

#### 👤 Obtener Un Empleado
```http
GET /empleado/obtenerUno/{codigo}
```

**Respuesta exitosa (200):**
```json
{
  "codigo_empleado": "1234A",
  "nombres": "JUAN",
  "apellidos": "PEREZ",
  "cedula": "1234567890",
  "email": "juan@example.com",
  "cargo": "GERENTE",
  "sueldo": "1500.00",
  "status": "VIGENTE"
}
```

#### ➕ Crear Empleado
```http
POST /empleado/crear
Content-Type: multipart/form-data
```

**Parámetros:**
- `nombres` (requerido)
- `apellidos` (requerido)
- `cedula` (requerido, 10 dígitos)
- `email` (requerido, formato email)
- `archivoFoto` (opcional, max 5MB)
- `provincia_personal` (opcional)
- `fecha_nacimiento` (opcional, YYYY-MM-DD)
- ... (ver modelo completo)

**Respuesta exitosa (201):**
```json
{
  "mensaje": "Empleado creado exitosamente.",
  "codigo": "1234J"
}
```

#### ✏️ Actualizar Empleado
```http
POST /empleado/actualizar/{codigo}
Content-Type: multipart/form-data
```

**Nota:** Acepta los mismos parámetros que crear.

**Respuesta exitosa (200):**
```json
{
  "mensaje": "Empleado actualizado exitosamente."
}
```

#### 📊 Reporte General
```http
GET /empleado/reporteGeneral
GET /empleado/reporteGeneral?ordenarPor=SUELDO&direccion=DESC
GET /empleado/reporteGeneral?fechaInicio=2020-01-01&fechaFin=2023-12-31
```

**Parámetros de Query:**
- `ordenarPor`: NOMBRE, CODIGO, CARGO, SUELDO, etc.
- `direccion`: ASC, DESC
- `fechaInicio`: YYYY-MM-DD
- `fechaFin`: YYYY-MM-DD

#### 📄 Reporte Individual
```http
GET /empleado/reporteIndividual/{codigo}
```

#### 🌎 Listar Provincias
```http
GET /provincia/listar
```

**Respuesta exitosa (200):**
```json
{
  "provincias": [
    {
      "id": 1,
      "nombre": "Azuay"
    },
    {
      "id": 2,
      "nombre": "Bolivar"
    }
  ]
}
```

### Códigos de Estado HTTP

| Código | Significado |
|--------|-------------|
| 200 | Operación exitosa |
| 201 | Recurso creado exitosamente |
| 400 | Datos inválidos o faltantes |
| 404 | Recurso no encontrado |
| 409 | Conflicto (ej: cédula duplicada) |
| 500 | Error interno del servidor |
| 503 | Servicio no disponible |

---

## 🔍 Solución de Problemas

### ❌ Error: "Access Denied" al conectar BD

**Causa:** Credenciales incorrectas de MySQL

**Solución:**
```php
// Backend/index.php - Verifica estos valores:
$dbConfig = [
    'host' => '127.0.0.1',    // O 'localhost'
    'db'   => 'prueba_tecnica_db',
    'user' => 'root',          // Tu usuario MySQL
    'pass' => ''               // Tu contraseña MySQL
];
```

### ❌ Error 404 en rutas del Backend

**Causa:** `.htaccess` mal configurado o `mod_rewrite` deshabilitado

**Solución:**

1. Verifica que `mod_rewrite` esté activo:
```apache
# En httpd.conf (XAMPP: C:\xampp\apache\conf\httpd.conf)
# Busca y descomenta esta línea:
LoadModule rewrite_module modules/mod_rewrite.so
```

2. Verifica `.htaccess`:
```apache
# Backend/.htaccess
RewriteBase /prueba-tecnica/Backend/  # Debe coincidir con tu ruta
```

### ❌ Las imágenes no se guardan

**Causa:** Falta de permisos en carpeta `uploads/`

**Solución:**

**Windows:**
- Click derecho en `Backend/uploads/`
- Propiedades → Seguridad → Editar
- Selecciona "Usuarios" → Permitir "Escritura"

**Linux/Mac:**
```bash
chmod 777 Backend/uploads/
```

### ❌ El frontend no se conecta al backend

**Causa:** URL de API incorrecta

**Solución:**
```javascript
// Frontend/app.js - Línea 4
var apiUrl = "http://localhost/prueba-tecnica/Backend/";
// ↑ Verifica que esta URL coincida con tu instalación
```

### ❌ No aparecen datos de provincias

**Causa:** No se importó correctamente el SQL

**Solución:**
```sql
-- Ve a phpMyAdmin y ejecuta manualmente:
USE prueba_tecnica_db;

-- Copia y pega el contenido de prueba_tecnica_db.sql
-- O reimporta el archivo desde la pestaña "Importar"
```

### ❌ Error "Cannot read property of undefined"

**Causa:** AngularJS no se cargó correctamente

**Solución:**
- Verifica tu conexión a internet (usa CDNs)
- Abre la consola del navegador (F12) para ver errores específicos

---

## 📁 Estructura del Proyecto

```
prueba-tecnica/
│
├── Backend/                         # API REST con PHP
│   ├── api/
│   │   ├── core/                    # Núcleo del sistema
│   │   │   ├── Database.php         # Conexión PDO a MySQL
│   │   │   └── Router.php           # Enrutador de peticiones
│   │   │
│   │   ├── controllers/             # Controladores (lógica de negocio)
│   │   │   ├── EmpleadoController.php   # CRUD de empleados
│   │   │   └── ProvinciaController.php  # Listado de provincias
│   │   │
│   │   └── models/                  # Modelos (interacción con BD)
│   │       ├── Empleado.php         # Modelo empleado
│   │       └── Provincia.php        # Modelo provincia
│   │
│   ├── uploads/                     # Fotografías de empleados
│   ├── .htaccess                    # Reescritura de URLs
│   └── index.php                    # Punto de entrada (Front Controller)
│
├── Frontend/                        # SPA con AngularJS
│   ├── css/
│   │   └── style.css                # Estilos personalizados
│   │
│   ├── views/                       # Vistas de Angular
│   │   ├── formulario.html          # Crear/Editar empleado
│   │   ├── listado.html             # Lista y búsqueda
│   │   └── reporte.html             # Reportes
│   │
│   ├── app.js                       # Lógica de AngularJS
│   └── index.html                   # Punto de entrada del frontend
│
├── prueba_tecnica_db.sql           # Script de base de datos
└── README.md                        # Este archivo
```

### Flujo de Datos

```
┌─────────────┐     HTTP     ┌──────────────┐     PDO      ┌──────────┐
│             │   Request    │              │   Queries    │          │
│  Frontend   │─────────────>│   Backend    │─────────────>│  MySQL   │
│  (Angular)  │              │   (PHP API)  │              │          │
│             │<─────────────│              │<─────────────│          │
└─────────────┘   Response   └──────────────┘   Results    └──────────┘
                    (JSON)
```

---

## 📝 Notas Adicionales

### Base de Datos
- **Charset:** UTF-8 (utf8mb4)
- **Motor:** InnoDB
- **Tablas:** `empleado`, `provincia`
- **Datos de prueba:** 50 empleados, 24 provincias

### Validaciones Backend
- Cédula única (constraint en BD)
- Email formato válido (filter_var)
- Cédula 10 dígitos (regex)
- Imágenes: JPG/PNG/GIF < 5MB

### Seguridad
- ✅ PDO con prepared statements (previene SQL Injection)
- ✅ htmlspecialchars en inputs (previene XSS)
- ✅ Validación de tipos de archivo
- ✅ CORS configurado
- ⚠️ Sin autenticación (no requerida para prueba técnica)

### Performance
- Límite de 20 resultados en listado
- Índices en columnas de búsqueda
- Lazy loading de imágenes

---

## 🤝 Créditos

Desarrollado como prueba técnica para **PROVEDATOS**

**Stack Tecnológico:**
- Backend: PHP 8 + MySQL
- Frontend: AngularJS 1.8.2 + Bootstrap 5
- Arquitectura: MVC + SPA

---

## 📞 Soporte

Si encuentras algún problema no listado en la sección de solución de problemas:

1. 🔍 Revisa la consola del navegador (F12)
2. 📋 Verifica los logs de Apache/PHP
3. 🗄️ Confirma que la BD esté correctamente configurada

---


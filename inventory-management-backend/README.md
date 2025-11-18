# 🚀 Inventory Management API

Backend API para sistema de gestión de inventario construido con Express.js y Supabase.

## 📋 Características

- ✅ Autenticación con JWT
- ✅ CRUD completo de productos
- ✅ Búsqueda y paginación
- ✅ Validación de datos
- ✅ Manejo de errores
- ✅ Base de datos PostgreSQL (Supabase)
- ✅ Listo para despliegue en Render

## 🛠️ Tecnologías

- **Node.js** - Runtime de JavaScript
- **Express.js** - Framework web
- **Supabase** - Base de datos PostgreSQL
- **JWT** - Autenticación
- **Bcrypt** - Hash de contraseñas

## 📦 Instalación

### 1. Clonar o descargar el proyecto

```bash
cd inventory-management-backend
```

### 2. Instalar dependencias

```bash
npm install
```

### 3. Configurar variables de entorno

Crea un archivo `.env` basado en `.env.example`:

```bash
cp .env.example .env
```

Edita el archivo `.env` con tus credenciales:

```env
PORT=4100
SUPABASE_URL=tu_url_de_supabase
SUPABASE_ANON_KEY=tu_anon_key
SUPABASE_SERVICE_KEY=tu_service_key
JWT_SECRET=tu_secreto_jwt_super_seguro
NODE_ENV=development
```

### 4. Configurar Supabase

1. Ve a [supabase.com](https://supabase.com) y crea una cuenta
2. Crea un nuevo proyecto
3. Ve a **Settings** → **API** y copia:
   - Project URL → `SUPABASE_URL`
   - anon/public key → `SUPABASE_ANON_KEY`
   - service_role key → `SUPABASE_SERVICE_KEY`
4. Ve a **SQL Editor** y ejecuta el script `database/schema.sql`

### 5. Crear usuario administrador

Genera un hash de contraseña:

```bash
node -e "const bcrypt = require('bcryptjs'); console.log(bcrypt.hashSync('admin123', 10));"
```

Copia el hash y actualiza la línea en `schema.sql` donde dice `$2a$10$YourHashedPasswordHere`

### 6. Iniciar el servidor

**Modo desarrollo:**
```bash
npm run dev
```

**Modo producción:**
```bash
npm start
```

El servidor estará corriendo en `http://localhost:4100`

## 📚 Endpoints de la API

### Autenticación

#### POST /auth/login
Iniciar sesión

**Body:**
```json
{
  "email": "admin@inventory.com",
  "password": "admin123"
}
```

**Response:**
```json
{
  "success": true,
  "token": "jwt_token_here",
  "user": {
    "id": "uuid",
    "email": "admin@inventory.com",
    "name": "Administrador",
    "roles": [9999]
  }
}
```

#### POST /auth/register
Registrar nuevo usuario

**Body:**
```json
{
  "email": "usuario@ejemplo.com",
  "password": "password123",
  "name": "Nombre Usuario"
}
```

#### GET /auth/profile
Obtener perfil del usuario autenticado

**Headers:**
```
Authorization: Bearer <token>
```

### Productos

Todos los endpoints de productos requieren autenticación (token JWT).

#### GET /products
Listar productos con paginación y búsqueda

**Query params:**
- `page` (opcional): Número de página (default: 1)
- `limit` (opcional): Productos por página (default: 10)
- `search` (opcional): Buscar por nombre, SKU o categoría

**Ejemplo:**
```
GET /products?page=1&limit=10&search=laptop
```

**Response:**
```json
{
  "success": true,
  "products": [...],
  "total": 50,
  "page": 1,
  "limit": 10
}
```

#### GET /products/:id
Obtener un producto por ID

#### POST /products
Crear nuevo producto

**Body:**
```json
{
  "name": "Producto Ejemplo",
  "description": "Descripción del producto",
  "price": 99.99,
  "quantity": 100,
  "category": "Categoría",
  "sku": "PROD-001",
  "imageUrl": "https://ejemplo.com/imagen.jpg"
}
```

#### PUT /products/:id
Actualizar producto existente

**Body:** (todos los campos son opcionales)
```json
{
  "name": "Nuevo nombre",
  "price": 149.99,
  "quantity": 50
}
```

#### DELETE /products/:id
Eliminar producto

## 🚀 Despliegue en Render

### 1. Preparar el proyecto

El proyecto ya está listo para Render. Asegúrate de tener:
- ✅ `package.json` con script `start`
- ✅ Variables de entorno configuradas
- ✅ Base de datos Supabase configurada

### 2. Crear cuenta en Render

1. Ve a [render.com](https://render.com) y crea una cuenta
2. Conecta tu repositorio de GitHub

### 3. Crear Web Service

1. Click en **"New +"** → **"Web Service"**
2. Conecta tu repositorio
3. Configura:
   - **Name:** inventory-management-api
   - **Environment:** Node
   - **Build Command:** `npm install`
   - **Start Command:** `npm start`
   - **Instance Type:** Free

### 4. Configurar Variables de Entorno

En la sección **Environment**, agrega:

```
PORT=4100
SUPABASE_URL=tu_url
SUPABASE_ANON_KEY=tu_key
SUPABASE_SERVICE_KEY=tu_service_key
JWT_SECRET=tu_secreto
NODE_ENV=production
FRONTEND_URL=https://tu-frontend.netlify.app
```

### 5. Deploy

Click en **"Create Web Service"** y espera a que se despliegue.

Tu API estará disponible en: `https://tu-app.onrender.com`

## 🧪 Probar la API

### Con cURL

```bash
# Login
curl -X POST http://localhost:4100/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"admin@inventory.com","password":"admin123"}'

# Listar productos (con token)
curl http://localhost:4100/products \
  -H "Authorization: Bearer TU_TOKEN_AQUI"
```

### Con Postman o Thunder Client

1. Importa la colección de endpoints
2. Configura la variable de entorno `baseUrl` = `http://localhost:4100`
3. Haz login y copia el token
4. Usa el token en los headers de las demás peticiones

## 📁 Estructura del Proyecto

```
inventory-management-backend/
├── src/
│   ├── config/
│   │   └── database.js          # Configuración Supabase
│   ├── controllers/
│   │   ├── authController.js    # Lógica de autenticación
│   │   └── productController.js # Lógica de productos
│   ├── middleware/
│   │   ├── auth.js              # Middleware de autenticación
│   │   └── errorHandler.js      # Manejo de errores
│   ├── routes/
│   │   ├── authRoutes.js        # Rutas de auth
│   │   └── productRoutes.js     # Rutas de productos
│   └── index.js                 # Punto de entrada
├── database/
│   └── schema.sql               # Schema de la base de datos
├── .env.example                 # Ejemplo de variables de entorno
├── .gitignore
├── package.json
└── README.md
```

## 🔒 Seguridad

- ✅ Contraseñas hasheadas con bcrypt
- ✅ Autenticación con JWT
- ✅ Validación de datos de entrada
- ✅ CORS configurado
- ✅ Variables de entorno para datos sensibles
- ✅ Row Level Security en Supabase

## 🐛 Solución de Problemas

### Error de conexión a Supabase
- Verifica que las credenciales en `.env` sean correctas
- Asegúrate de que el proyecto de Supabase esté activo

### Error de autenticación
- Verifica que el token JWT sea válido
- Revisa que `JWT_SECRET` sea el mismo en todas las instancias

### Productos no se crean
- Verifica que el SKU sea único
- Asegúrate de estar autenticado
- Revisa que todos los campos requeridos estén presentes

## 📞 Soporte

Para problemas o preguntas, crea un issue en el repositorio.

## 📄 Licencia

ISC

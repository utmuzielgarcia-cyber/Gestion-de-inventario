# 🚀 Guía de Configuración Rápida

## Paso 1: Instalar dependencias

```bash
cd inventory-management-backend
npm install
```

## Paso 2: Configurar Supabase

1. Ve a [supabase.com](https://supabase.com)
2. Crea una cuenta y un nuevo proyecto
3. Espera a que se cree la base de datos (2-3 minutos)
4. Ve a **Settings** → **API**
5. Copia estas credenciales:
   - **Project URL**
   - **anon public key**
   - **service_role key** (¡Mantén esto secreto!)

## Paso 3: Crear archivo .env

Crea un archivo `.env` en la raíz del proyecto con:

```env
PORT=4100
SUPABASE_URL=https://tu-proyecto.supabase.co
SUPABASE_ANON_KEY=tu_anon_key_aqui
SUPABASE_SERVICE_KEY=tu_service_key_aqui
JWT_SECRET=mi_secreto_super_seguro_cambiar_en_produccion
NODE_ENV=development
```

## Paso 4: Crear las tablas en Supabase

1. Ve a tu proyecto en Supabase
2. Click en **SQL Editor** (icono de base de datos)
3. Click en **New Query**
4. Copia y pega el contenido de `database/schema.sql`
5. Click en **Run** o presiona `Ctrl + Enter`

## Paso 5: Generar hash para contraseña de admin

```bash
npm run hash admin123
```

Copia el hash generado y actualiza la línea en `schema.sql`:

```sql
INSERT INTO users (email, password, name, roles)
VALUES (
  'admin@inventory.com',
  'PEGA_EL_HASH_AQUI',  -- <-- Reemplaza esto
  'Administrador',
  ARRAY[9999]
);
```

Ejecuta nuevamente el INSERT en Supabase SQL Editor.

## Paso 6: Iniciar el servidor

```bash
npm run dev
```

Deberías ver:

```
╔════════════════════════════════════════╗
║  🚀 Servidor corriendo en puerto 4100  ║
║  📝 Modo: development              ║
║  🌐 URL: http://localhost:4100        ║
╚════════════════════════════════════════╝
```

## Paso 7: Probar la API

### Opción 1: Navegador
Ve a: `http://localhost:4100`

### Opción 2: cURL

```bash
# Health check
curl http://localhost:4100/health

# Login
curl -X POST http://localhost:4100/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"admin@inventory.com","password":"admin123"}'
```

## ✅ Verificación

Si todo está bien, deberías poder:
- ✅ Ver el mensaje de bienvenida en `/`
- ✅ Hacer login en `/auth/login`
- ✅ Obtener productos en `/products` (con token)

## 🐛 Problemas Comunes

### "Error conectando a Supabase"
- Verifica que las credenciales en `.env` sean correctas
- Asegúrate de que el proyecto de Supabase esté activo

### "Token inválido"
- Verifica que estés usando el token correcto del login
- El token expira en 24 horas

### "Producto no encontrado"
- Ejecuta los INSERTs de ejemplo en `schema.sql`

## 🚀 Siguiente Paso: Conectar el Frontend

En el frontend, actualiza `environment.development.ts`:

```typescript
export const environment = {
  production: false,
  apiUrl: 'http://localhost:4100'
};
```

¡Listo! Ahora tu frontend puede comunicarse con el backend.

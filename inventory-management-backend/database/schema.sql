-- Tabla de usuarios
CREATE TABLE IF NOT EXISTS users (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  email VARCHAR(255) UNIQUE NOT NULL,
  password VARCHAR(255) NOT NULL,
  name VARCHAR(255) NOT NULL,
  roles INTEGER[] DEFAULT ARRAY[1002],
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Tabla de productos
CREATE TABLE IF NOT EXISTS products (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  description TEXT NOT NULL,
  price DECIMAL(10, 2) NOT NULL CHECK (price >= 0),
  quantity INTEGER NOT NULL CHECK (quantity >= 0),
  category VARCHAR(100) NOT NULL,
  sku VARCHAR(100) UNIQUE NOT NULL,
  image_url TEXT,
  created_by UUID REFERENCES users(id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Índices para mejorar el rendimiento
CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);
CREATE INDEX IF NOT EXISTS idx_products_sku ON products(sku);
CREATE INDEX IF NOT EXISTS idx_products_category ON products(category);
CREATE INDEX IF NOT EXISTS idx_products_created_at ON products(created_at DESC);

-- Función para actualizar updated_at automáticamente
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Triggers para actualizar updated_at
CREATE TRIGGER update_users_updated_at
  BEFORE UPDATE ON users
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_products_updated_at
  BEFORE UPDATE ON products
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();

-- Habilitar Row Level Security (RLS)
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE products ENABLE ROW LEVEL SECURITY;

-- Políticas de seguridad para users (solo lectura de su propio perfil)
CREATE POLICY "Users can read their own data"
  ON users FOR SELECT
  USING (auth.uid() = id);

-- Políticas de seguridad para products (todos los usuarios autenticados pueden leer)
CREATE POLICY "Authenticated users can read products"
  ON products FOR SELECT
  TO authenticated
  USING (true);

-- Solo usuarios autenticados pueden crear productos
CREATE POLICY "Authenticated users can create products"
  ON products FOR INSERT
  TO authenticated
  WITH CHECK (true);

-- Solo usuarios autenticados pueden actualizar productos
CREATE POLICY "Authenticated users can update products"
  ON products FOR UPDATE
  TO authenticated
  USING (true);

-- Solo usuarios autenticados pueden eliminar productos
CREATE POLICY "Authenticated users can delete products"
  ON products FOR DELETE
  TO authenticated
  USING (true);

-- Insertar usuario administrador de ejemplo (contraseña: admin123)
-- Nota: Cambiar la contraseña en producción
INSERT INTO users (email, password, name, roles)
VALUES (
  'admin@inventory.com',
  '$2a$10$YourHashedPasswordHere', -- Debes generar el hash con bcrypt
  'Administrador',
  ARRAY[9999]
) ON CONFLICT (email) DO NOTHING;

-- Insertar productos de ejemplo
INSERT INTO products (name, description, price, quantity, category, sku)
VALUES
  ('Laptop Dell XPS 13', 'Laptop ultradelgada con procesador Intel i7', 1299.99, 15, 'Electrónica', 'LAP-DELL-001'),
  ('Mouse Logitech MX Master 3', 'Mouse inalámbrico ergonómico', 99.99, 50, 'Accesorios', 'MOU-LOG-001'),
  ('Teclado Mecánico Keychron K2', 'Teclado mecánico inalámbrico', 89.99, 30, 'Accesorios', 'KEY-KEY-001'),
  ('Monitor LG 27" 4K', 'Monitor 4K UHD de 27 pulgadas', 449.99, 20, 'Electrónica', 'MON-LG-001'),
  ('Auriculares Sony WH-1000XM4', 'Auriculares con cancelación de ruido', 349.99, 25, 'Audio', 'AUD-SON-001')
ON CONFLICT (sku) DO NOTHING;

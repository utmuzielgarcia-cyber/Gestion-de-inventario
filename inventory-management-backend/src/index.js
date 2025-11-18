import express from 'express';
import cors from 'cors';
import morgan from 'morgan';
import dotenv from 'dotenv';
import { testConnection } from './config/database.js';
import { errorHandler, notFound } from './middleware/errorHandler.js';
import authRoutes from './routes/authRoutes.js';
import productRoutes from './routes/productRoutes.js';

// Configuración
dotenv.config();

const app = express();
const PORT = process.env.PORT || 4100;

// Middlewares
app.use(cors({
  origin: process.env.NODE_ENV === 'production' 
    ? process.env.FRONTEND_URL 
    : ['http://localhost:4200', 'http://localhost:3000'],
  credentials: true
}));
app.use(express.json());
app.use(express.urlencoded({ extended: true }));
app.use(morgan('dev'));

// Ruta de health check
app.get('/', (req, res) => {
  res.json({
    success: true,
    message: 'API de Gestión de Inventario',
    version: '1.0.0',
    status: 'running'
  });
});

app.get('/health', (req, res) => {
  res.json({
    success: true,
    status: 'healthy',
    timestamp: new Date().toISOString()
  });
});

// Rutas
app.use('/auth', authRoutes);
app.use('/products', productRoutes);

// Manejo de errores
app.use(notFound);
app.use(errorHandler);

// Iniciar servidor
const startServer = async () => {
  try {
    // Verificar conexión a Supabase
    await testConnection();
    
    app.listen(PORT, () => {
      console.log(`
╔════════════════════════════════════════╗
║  🚀 Servidor corriendo en puerto ${PORT}  ║
║  📝 Modo: ${process.env.NODE_ENV || 'development'}              ║
║  🌐 URL: http://localhost:${PORT}        ║
╚════════════════════════════════════════╝
      `);
    });
  } catch (error) {
    console.error('❌ Error al iniciar el servidor:', error);
    process.exit(1);
  }
};

startServer();

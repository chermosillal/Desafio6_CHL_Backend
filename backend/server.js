import express from 'express';
import cors from 'cors';
import routes from './routes/index.js';

const app = express();
const PORT = 3000;

// Middleware
app.use(cors());
app.use(express.json());

// Ruta raíz
app.get('/', (req, res) => {
  res.send('API SoftJobs - Servidor Activo');
});

// Rutas de la API
app.use('/', routes);

// Manejo de errores global
app.use((err, req, res, next) => {
  console.error('Error capturado:', err.stack);
  res.status(500).json({ 
    message: 'Error interno del servidor',
    error: err.message 
  });
});

app.listen(PORT, () => {
  console.log(`Servidor corriendo en http://localhost:${PORT}`);
});

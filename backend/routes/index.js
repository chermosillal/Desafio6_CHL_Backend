import express from 'express';
import * as usuarioController from '../src/controllers/usuarioController.js';
import { verificarCredenciales } from '../src/middlewares/verificarCredenciales.js';
import { validarToken } from '../src/middlewares/validarToken.js';

const router = express.Router();

// POST /usuarios - Registrar un nuevo usuario
router.post('/usuarios', usuarioController.registrarUsuario);

// POST /login - Iniciar sesión
router.post('/login', verificarCredenciales, usuarioController.login);

// GET /usuarios - Obtener datos del usuario autenticado
router.get('/usuarios', validarToken, usuarioController.obtenerUsuario);

export default router;

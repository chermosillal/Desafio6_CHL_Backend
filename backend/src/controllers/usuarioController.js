import bcrypt from 'bcryptjs';
import jwt from 'jsonwebtoken';
import * as Usuario from '../models/usuarioModel.js';

const JWT_SECRET = process.env.JWT_SECRET || 'mi_clave_secreta_super_segura_2024';

// Registrar un nuevo usuario
export const registrarUsuario = async (req, res) => {
  try {
    const { email, password, rol, lenguage } = req.body;

    if (!email || !password || !rol || !lenguage) {
      return res.status(400).json({ 
        message: 'Todos los campos son obligatorios' 
      });
    }

    // Verificar si el usuario ya existe
    const usuarioExiste = await Usuario.verificarUsuarioExiste(email);
    
    if (usuarioExiste) {
      return res.status(400).json({ 
        message: 'El usuario ya existe' 
      });
    }

    // Encriptar la contraseña
    const passwordEncriptada = await bcrypt.hash(password, 10);

    // Crear el usuario
    const nuevoUsuario = await Usuario.crearUsuario({
      email,
      password: passwordEncriptada,
      rol,
      lenguage
    });

    res.status(201).json({ 
      message: 'Usuario creado exitosamente',
      usuario: {
        id: nuevoUsuario.id,
        email: nuevoUsuario.email,
        rol: nuevoUsuario.rol,
        lenguage: nuevoUsuario.lenguage
      }
    });
  } catch (error) {
    console.error('Error en POST /usuarios:', error.message);
    
    if (error.code === '23505') {
      return res.status(400).json({ 
        message: 'El email ya está registrado' 
      });
    }

    res.status(500).json({ 
      message: 'Error al registrar usuario',
      error: error.message 
    });
  }
};

// Iniciar sesión
export const login = async (req, res) => {
  try {
    const { email, password } = req.body;

    // Buscar el usuario por email
    const usuario = await Usuario.buscarUsuarioPorEmail(email);
    
    if (!usuario) {
      return res.status(401).json({ 
        message: 'Credenciales incorrectas' 
      });
    }

    // Verificar la contraseña
    const passwordValida = await bcrypt.compare(password, usuario.password);
    
    if (!passwordValida) {
      return res.status(401).json({ 
        message: 'Credenciales incorrectas' 
      });
    }

    // Generar token JWT
    const token = jwt.sign({ email: usuario.email }, JWT_SECRET, { expiresIn: '24h' });

    res.json({ token });
  } catch (error) {
    console.error('Error en POST /login:', error.message);
    res.status(500).json({ 
      message: 'Error al iniciar sesión',
      error: error.message 
    });
  }
};

// Obtener datos del usuario autenticado
export const obtenerUsuario = async (req, res) => {
  try {
    const email = req.userEmail;

    // Obtener datos del usuario (sin password)
    const usuario = await Usuario.obtenerUsuarioPorEmail(email);

    if (!usuario) {
      return res.status(404).json({ 
        message: 'Usuario no encontrado' 
      });
    }

    // Devolver como array (según lo esperado por el frontend)
    res.json([usuario]);
  } catch (error) {
    console.error('Error en GET /usuarios:', error.message);
    res.status(500).json({ 
      message: 'Error al obtener usuario',
      error: error.message 
    });
  }
};

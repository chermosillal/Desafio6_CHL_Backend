import jwt from 'jsonwebtoken';

const JWT_SECRET = process.env.JWT_SECRET || 'mi_clave_secreta_super_segura_2024';

// Middleware para validar el token JWT
export const validarToken = (req, res, next) => {
  try {
    const authHeader = req.headers.authorization;

    if (!authHeader) {
      return res.status(401).json({ 
        message: 'Token no proporcionado' 
      });
    }

    const token = authHeader.split(' ')[1];

    if (!token) {
      return res.status(401).json({ 
        message: 'Formato de token inválido' 
      });
    }

    const decoded = jwt.verify(token, JWT_SECRET);
    req.userEmail = decoded.email;
    
    next();
  } catch (error) {
    console.error('Error al validar token:', error.message);
    return res.status(401).json({ 
      message: 'Token inválido o expirado' 
    });
  }
};

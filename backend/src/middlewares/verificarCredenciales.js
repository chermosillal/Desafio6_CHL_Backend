// Middleware para verificar la existencia de credenciales
export const verificarCredenciales = (req, res, next) => {
  const { email, password } = req.body;

  if (!email || !password) {
    return res.status(400).json({ 
      message: 'Email y contraseña son obligatorios' 
    });
  }

  next();
};

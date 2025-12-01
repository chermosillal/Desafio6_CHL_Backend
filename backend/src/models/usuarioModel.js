import pool from '../../db/config.js';

// Modelo de datos para usuarios
export const crearUsuario = async ({ email, password, rol, lenguage }) => {
  const query = `
    INSERT INTO usuarios (email, password, rol, lenguage) 
    VALUES ($1, $2, $3, $4) 
    RETURNING *
  `;
  const values = [email, password, rol, lenguage];
  const { rows } = await pool.query(query, values);
  return rows[0];
};

export const buscarUsuarioPorEmail = async (email) => {
  const query = 'SELECT * FROM usuarios WHERE email = $1';
  const { rows } = await pool.query(query, [email]);
  return rows[0];
};

export const obtenerUsuarioPorEmail = async (email) => {
  const query = 'SELECT id, email, rol, lenguage FROM usuarios WHERE email = $1';
  const { rows } = await pool.query(query, [email]);
  return rows[0];
};

export const verificarUsuarioExiste = async (email) => {
  const query = 'SELECT * FROM usuarios WHERE email = $1';
  const { rows } = await pool.query(query, [email]);
  return rows.length > 0;
};

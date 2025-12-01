-- Datos de ejemplo para la tabla usuarios
-- NOTA: Las contraseñas ya deben estar encriptadas con bcrypt
-- Para crear usuarios, usa el endpoint POST /usuarios de la API

-- Ejemplo de consultas útiles:

-- Ver todos los usuarios (sin contraseña)
SELECT id, email, rol, lenguage FROM usuarios;

-- Buscar un usuario específico
SELECT id, email, rol, lenguage FROM usuarios WHERE email = 'docente@desafiolatam.com';

-- Contar usuarios registrados
SELECT COUNT(*) as total_usuarios FROM usuarios;

-- Eliminar un usuario (si es necesario durante desarrollo)
-- DELETE FROM usuarios WHERE email = 'usuario@ejemplo.com';

-- Vaciar la tabla (¡CUIDADO! elimina todos los registros)
-- TRUNCATE TABLE usuarios RESTART IDENTITY;

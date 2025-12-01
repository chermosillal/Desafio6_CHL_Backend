#!/bin/bash

echo "🧪 =========================================="
echo "   PRUEBAS DE API - SOFTJOBS BACKEND"
echo "============================================"
echo ""

BASE_URL="http://localhost:3000"

# Colores
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}📋 TEST 1: Verificar que el servidor esté activo${NC}"
response=$(curl -s -o /dev/null -w "%{http_code}" $BASE_URL)
if [ $response -eq 200 ]; then
    echo -e "${GREEN}✅ Servidor activo (HTTP $response)${NC}"
else
    echo -e "${RED}❌ Servidor no responde${NC}"
    exit 1
fi
echo ""

echo -e "${YELLOW}📋 TEST 2: Registrar un nuevo usuario${NC}"
register_response=$(curl -s -X POST $BASE_URL/usuarios \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@ejemplo.com",
    "password": "123456",
    "rol": "Full Stack Developer",
    "lenguage": "JavaScript"
  }')
echo "Respuesta: $register_response"
if echo "$register_response" | grep -q "Usuario creado exitosamente"; then
    echo -e "${GREEN}✅ Usuario registrado correctamente${NC}"
else
    echo -e "${YELLOW}⚠️  Usuario puede ya existir o hubo un error${NC}"
fi
echo ""

echo -e "${YELLOW}📋 TEST 3: Intentar registrar el mismo usuario (debe fallar)${NC}"
duplicate_response=$(curl -s -X POST $BASE_URL/usuarios \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@ejemplo.com",
    "password": "123456",
    "rol": "Backend Developer",
    "lenguage": "Python"
  }')
echo "Respuesta: $duplicate_response"
if echo "$duplicate_response" | grep -q "ya existe\|ya está registrado"; then
    echo -e "${GREEN}✅ Validación de email duplicado funciona${NC}"
else
    echo -e "${RED}❌ La validación de duplicados no funcionó${NC}"
fi
echo ""

echo -e "${YELLOW}📋 TEST 4: Login con credenciales correctas${NC}"
login_response=$(curl -s -X POST $BASE_URL/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@ejemplo.com",
    "password": "123456"
  }')
echo "Respuesta: $login_response"

# Extraer el token
TOKEN=$(echo $login_response | grep -o '"token":"[^"]*' | sed 's/"token":"//')

if [ ! -z "$TOKEN" ]; then
    echo -e "${GREEN}✅ Login exitoso - Token recibido${NC}"
    echo "Token: ${TOKEN:0:50}..."
else
    echo -e "${RED}❌ Login falló - No se recibió token${NC}"
    exit 1
fi
echo ""

echo -e "${YELLOW}📋 TEST 5: Login con credenciales incorrectas${NC}"
wrong_login=$(curl -s -X POST $BASE_URL/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@ejemplo.com",
    "password": "wrongpassword"
  }')
echo "Respuesta: $wrong_login"
if echo "$wrong_login" | grep -q "Credenciales incorrectas"; then
    echo -e "${GREEN}✅ Validación de credenciales funciona${NC}"
else
    echo -e "${RED}❌ La validación de credenciales no funcionó${NC}"
fi
echo ""

echo -e "${YELLOW}📋 TEST 6: Obtener perfil de usuario CON token${NC}"
profile_response=$(curl -s -X GET $BASE_URL/usuarios \
  -H "Authorization: Bearer $TOKEN")
echo "Respuesta: $profile_response"
if echo "$profile_response" | grep -q "test@ejemplo.com"; then
    echo -e "${GREEN}✅ Perfil obtenido correctamente${NC}"
else
    echo -e "${RED}❌ No se pudo obtener el perfil${NC}"
fi
echo ""

echo -e "${YELLOW}📋 TEST 7: Intentar obtener perfil SIN token${NC}"
no_token_response=$(curl -s -X GET $BASE_URL/usuarios)
echo "Respuesta: $no_token_response"
if echo "$no_token_response" | grep -q "Token no proporcionado"; then
    echo -e "${GREEN}✅ Middleware de autenticación funciona${NC}"
else
    echo -e "${RED}❌ Middleware de autenticación no funcionó${NC}"
fi
echo ""

echo -e "${YELLOW}📋 TEST 8: Intentar obtener perfil con token inválido${NC}"
invalid_token_response=$(curl -s -X GET $BASE_URL/usuarios \
  -H "Authorization: Bearer tokeninvalido123")
echo "Respuesta: $invalid_token_response"
if echo "$invalid_token_response" | grep -q "Token inválido\|Token inválido o expirado"; then
    echo -e "${GREEN}✅ Validación de token funciona${NC}"
else
    echo -e "${RED}❌ Validación de token no funcionó${NC}"
fi
echo ""

echo -e "${YELLOW}📋 TEST 9: Intentar login sin credenciales${NC}"
no_creds_response=$(curl -s -X POST $BASE_URL/login \
  -H "Content-Type: application/json" \
  -d '{}')
echo "Respuesta: $no_creds_response"
if echo "$no_creds_response" | grep -q "Email y contraseña son obligatorios\|obligatorias"; then
    echo -e "${GREEN}✅ Middleware de verificación de credenciales funciona${NC}"
else
    echo -e "${RED}❌ Middleware de verificación no funcionó${NC}"
fi
echo ""

echo "============================================"
echo -e "${GREEN}🎉 PRUEBAS COMPLETADAS${NC}"
echo "============================================"

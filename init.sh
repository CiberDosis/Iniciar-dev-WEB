#!/bin/bash

############################## Colores // CREADO POR CiberDosis
greenColour="\e[0;32m\033[1m"
purpleColour="\e[0;35m\033[1m"
turquoiseColour="\e[0;36m\033[1m"
endColour="\033[0m\e[0m"
blueColour="\e[0;34m\033[1m"
redColour="\e[0;31m\033[1m"
yellowColour="\e[0;33m\033[1m"
grayColour="\e[0;37m\033[1m"
######################## Ctrl_c
ctrl_c() {
  echo -e "${redColour}\n\n[!] Saliendo...${endColour}\n"
  exit 1
}
trap ctrl_c INT
directorios(){
echo -e "\n Escribe la ruta donde guardaras el proyecto web -->" && read dir_repo
mkdir -p $dir_repo && cd $dir_repo
echo -e "${blueColour}\n[+] Generando estructura de directorios...${endColour}\n"
# Lista de carpetas a crear
folders=(
  "$dir_repo/login"
  "$dir_repo/functions"
  "$dir_repo/assets"
  "$dir_repo/img"
  "$dir_repo/css"
  "$dir_repo/templates"
  "$dir_repo/scripts"
)

# Crear y verificar cada carpeta
for folder in "${folders[@]}"; do
  mkdir -p "$folder"
  if [ -d "$folder" ]; then
    echo -e "${greenColour}✅ Carpeta creada correctamente:${endColour} $folder"
  else
    echo -e "${redColour}❌ Error al crear la carpeta:${endColour} $folder"
  fi
done


}
crear_index() {
  echo -e "\n${yellowColour}¿El proyecto se iniciará con index.php o index.html?${endColour}"
  read -r index

  # Crear archivos base si no existen
  touch "$dir_repo/css/style.css"
  touch "$dir_repo/scripts/app.js"

  echo -e "${blueColour}\n[+] Creando archivo principal $index...${endColour}"

  # Validación de entrada
  if [[ "$index" != "index.php" && "$index" != "index.html" ]]; then
    echo -e "${redColour}⚠️  Entrada no válida. Se usará index.html por defecto.${endColour}"
    index="index.html"
  fi

  # Contenido dinámico según tipo de index
  if [[ "$index" == "index.php" ]]; then
    cat <<EOF > "$dir_repo/index.php"
<?php
// =====================================
// Proyecto Web Inicial - PHP
// =====================================
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Proyecto Web</title>

    <!-- Favicon -->
    <link rel="icon" type="image/png" href="img/favicon.png">

    <!-- CSS principal -->
    <link rel="stylesheet" href="css/style.css">

    <!-- Template / Bootstrap (opcional) -->
    <link rel="stylesheet" href="templates/bootstrap.min.css">

    <!-- Scripts -->
    <script src="scripts/app.js" defer></script>
</head>
<body>
<header class="navbar">
  <div class="container navbar__inner">
    <a class="brand" href="#">
      <span class="brand__logo"></span>
      <span>Mi Proyecto PHP</span>
    </a>

    <button class="nav-toggle" data-nav-toggle aria-label="Abrir menú">☰</button>

    <nav class="menu" data-nav-menu role="navigation" aria-label="Principal">
      <a href="#">Inicio</a>
      <a href="#">Docs</a>
      <a href="#">Contacto</a>
      <a class="btn btn--primary" href="#">Empezar</a>
    </nav>
  </div>
</header>

<main class="container hero">
  <h1>Bienvenido a tu nuevo proyecto PHP</h1>
  <p>Tu entorno está listo para empezar a desarrollar 🚀</p>
  <div class="stack-lg center">
    <a href="#" class="btn btn--primary">Ver más</a>
  </div>
</main>

<footer class="footer text-center">
  <p>&copy; \$(date +%Y) - Proyecto generado automáticamente</p>
</footer>
</body>
</html>
EOF

  else
    cat <<EOF > "$dir_repo/index.html"
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Proyecto Web</title>

    <!-- Favicon -->
    <link rel="icon" type="image/png" href="img/favicon.png">

    <!-- CSS principal -->
    <link rel="stylesheet" href="css/style.css">

    <!-- Template / Bootstrap (opcional) -->
    <link rel="stylesheet" href="templates/bootstrap.min.css">

    <!-- Scripts -->
    <script src="scripts/app.js" defer></script>
</head>
<body>
<header class="navbar">
  <div class="container navbar__inner">
    <a class="brand" href="#">
      <span class="brand__logo"></span>
      <span>Mi Proyecto Web</span>
    </a>

    <button class="nav-toggle" data-nav-toggle aria-label="Abrir menú">☰</button>

    <nav class="menu" data-nav-menu role="navigation" aria-label="Principal">
      <a href="#">Inicio</a>
      <a href="#">Docs</a>
      <a href="#">Contacto</a>
      <a class="btn btn--primary" href="#">Empezar</a>
    </nav>
  </div>
</header>

<main class="container hero">
  <h1>Bienvenido a tu nuevo proyecto web</h1>
  <p>Tu entorno está listo para empezar a desarrollar 🚀</p>
  <div class="stack-lg center">
    <a href="#" class="btn btn--primary">Ver más</a>
  </div>
</main>

<footer class="footer text-center">
  <p>&copy; \$(date +%Y) - Proyecto generado automáticamente</p>
</footer>
</body>
</html>
EOF
  fi

  # Confirmación
  if [ -f "$dir_repo/$index" ]; then
    echo -e "${greenColour}✅ Archivo '$index' creado correctamente en $dir_repo${endColour}\n"
  else
    echo -e "${redColour}❌ Error: no se pudo crear '$index'${endColour}\n"
  fi
}
crear_estilos_base() {
  echo -e "${blueColour}[+] Generando CSS base responsive...${endColour}"
  cat > "$dir_repo/css/style.css" << 'CSS'
/* =========================================================
   Base CSS - Responsive, moderno, accesible
   ========================================================= */

/* Reset básico */
*, *::before, *::after { box-sizing: border-box; }
body, h1, h2, h3, h4, h5, h6, p { margin: 0; }
img, video { max-width: 100%; display: block; }

/* Variables */
:root {
  --color-bg: #f8fafc;
  --color-text: #0f172a;
  --color-accent: #3b82f6;
  --color-muted: #64748b;
  --radius: 12px;
  --max-width: 1200px;
  --shadow: 0 4px 12px rgba(0,0,0,0.1);
  --transition: 0.2s ease-in-out;
}

/* Modo oscuro */
@media (prefers-color-scheme: dark) {
  :root {
    --color-bg: #0f172a;
    --color-text: #e2e8f0;
    --color-accent: #60a5fa;
    --color-muted: #94a3b8;
    --shadow: 0 4px 16px rgba(0,0,0,0.6);
  }
}

body {
  background-color: var(--color-bg);
  color: var(--color-text);
  font-family: 'Inter', system-ui, -apple-system, sans-serif;
  line-height: 1.6;
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

/* Contenedores */
.container {
  width: min(90%, var(--max-width));
  margin-inline: auto;
}

/* Navbar */
.navbar {
  background-color: var(--color-bg);
  box-shadow: var(--shadow);
  position: sticky;
  top: 0;
  z-index: 100;
}
.navbar__inner {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 1rem 0;
}
.brand {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  font-weight: bold;
  color: var(--color-accent);
}
.brand__logo {
  width: 32px;
  height: 32px;
  border-radius: 8px;
  background: var(--color-accent);
}
.menu {
  display: flex;
  gap: 1rem;
}
.menu a {
  color: var(--color-text);
  padding: 0.5rem 0.8rem;
  border-radius: var(--radius);
  transition: var(--transition);
}
.menu a:hover {
  background-color: var(--color-accent);
  color: white;
}
.nav-toggle {
  display: none;
  background: none;
  border: 1px solid var(--color-muted);
  border-radius: var(--radius);
  font-size: 1.4rem;
  padding: 0.4rem 0.8rem;
}

/* Hero */
.hero {
  text-align: center;
  padding: 3rem 0;
}
.hero h1 {
  font-size: clamp(2rem, 4vw, 3rem);
}
.hero p {
  color: var(--color-muted);
  font-size: 1.1rem;
}

/* Botones */
.btn {
  display: inline-block;
  padding: 0.7rem 1.2rem;
  border-radius: var(--radius);
  font-weight: 600;
  transition: var(--transition);
}
.btn--primary {
  background: var(--color-accent);
  color: white;
}
.btn--primary:hover {
  background: #2563eb;
}

/* Footer */
.footer {
  margin-top: auto;
  text-align: center;
  padding: 1rem;
  background-color: var(--color-bg);
  color: var(--color-muted);
  border-top: 1px solid var(--color-muted);
}

/* Responsive */
@media (max-width: 768px) {
  .menu { display: none; }
  .menu.is-open { display: flex; flex-direction: column; }
  .nav-toggle { display: block; }
}
CSS

  if [ -s "$dir_repo/css/style.css" ]; then
    echo -e "${greenColour}✅ CSS base creado en $dir_repo/css/style.css${endColour}"
  else
    echo -e "${redColour}❌ No se pudo generar el CSS base${endColour}"
  fi
}
crear_js_base() {
  echo -e "${blueColour}[+] Generando JS base...${endColour}"
  cat > "$dir_repo/scripts/app.js" << 'JS'
/* =========================================================
   JS base del proyecto
   - Toggle de menú móvil
   - Helpers DOM
   ========================================================= */

const ready = (fn) => (document.readyState !== 'loading')
  ? fn()
  : document.addEventListener('DOMContentLoaded', fn);

const qs = (sel, ctx=document) => ctx.querySelector(sel);
const qsa = (sel, ctx=document) => [...ctx.querySelectorAll(sel)];

ready(() => {
  const toggle = qs('[data-nav-toggle]');
  const menu = qs('[data-nav-menu]');

  if (toggle && menu) {
    toggle.addEventListener('click', () => menu.classList.toggle('is-open'));
    qsa('[data-nav-menu] a').forEach(a => 
      a.addEventListener('click', () => menu.classList.remove('is-open'))
    );
  }

  console.log("🚀 App iniciada correctamente");
});
JS

  if [ -s "$dir_repo/scripts/app.js" ]; then
    echo -e "${greenColour}✅ JS base creado en $dir_repo/scripts/app.js${endColour}"
  else
    echo -e "${redColour}❌ No se pudo generar el JS base${endColour}"
  fi
}
crear_login() {
  echo -e "${blueColour}\n[+] Generando sistema básico de login en PHP...${endColour}"

  mkdir -p "$dir_repo/login"

  # ---------- login.php ----------
  cat > "$dir_repo/login/login.php" <<'PHP'
<?php
session_start();
if (isset($_SESSION['usuario'])) {
    header('Location: ../index.php');
    exit();
}
?>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Login</title>
  <link rel="stylesheet" href="../css/style.css">
</head>
<body>
  <div class="container center" style="height:100vh;">
    <form action="login-handler.php" method="POST" class="card stack" style="max-width:400px;width:100%;">
      <h2>Iniciar sesión</h2>
      <label for="usuario">Usuario:</label>
      <input type="text" name="usuario" id="usuario" required class="input">

      <label for="password">Contraseña:</label>
      <input type="password" name="password" id="password" required class="input">

      <button type="submit" class="btn btn--primary">Entrar</button>
      <?php if(isset($_GET['error'])): ?>
        <p style="color:red;text-align:center;">Usuario o contraseña incorrectos</p>
      <?php endif; ?>
    </form>
  </div>
</body>
</html>
PHP

  # ---------- login-handler.php ----------
  cat > "$dir_repo/login/login-handler.php" <<'PHP'
<?php
session_start();

// Configuración de usuario (ejemplo)
$usuario_valido = "admin";
$password_valido = "1234";

if ($_SERVER["REQUEST_METHOD"] === "POST") {
    $usuario = trim($_POST["usuario"]);
    $password = trim($_POST["password"]);

    if ($usuario === $usuario_valido && $password === $password_valido) {
        $_SESSION["usuario"] = $usuario;
        header("Location: ../index.php");
        exit();
    } else {
        header("Location: login.php?error=1");
        exit();
    }
} else {
    header("Location: login.php");
    exit();
}
PHP

  # ---------- logout.php ----------
  cat > "$dir_repo/login/logout.php" <<'PHP'
<?php
session_start();
session_unset();
session_destroy();
header("Location: login.php");
exit();
PHP

  # ---------- Verificación ----------
  if [ -f "$dir_repo/login/login.php" ] && [ -f "$dir_repo/login/login-handler.php" ] && [ -f "$dir_repo/login/logout.php" ]; then
    echo -e "${greenColour}✅ Sistema de login generado correctamente en $dir_repo/login${endColour}\n"
  else
    echo -e "${redColour}❌ Error al generar los archivos de login${endColour}\n"
  fi
}
crear_headers_seguridad() {
  echo -e "${blueColour}\n[+] Generando módulo de cabeceras de seguridad...${endColour}"

  mkdir -p "$dir_repo/security"

  cat > "$dir_repo/security/headers.php" <<'PHP'
<?php
/**
 * ==========================================================
 * Cabeceras de Seguridad HTTP para tu aplicación PHP
 * Autor: Script de instalación automático
 * ==========================================================
 * Incluye este archivo al principio de cada script PHP:
 *   require_once __DIR__ . '/../security/headers.php';
 */

// ------------------ POLÍTICAS DE SEGURIDAD ------------------

// Evita el MIME sniffing
header("X-Content-Type-Options: nosniff");

// Protección XSS
header("X-XSS-Protection: 1; mode=block");

// Previene que el sitio sea embebido (clickjacking)
header("X-Frame-Options: SAMEORIGIN");

// CORS — ajusta según tus necesidades
header("Access-Control-Allow-Origin: https://tusitio.com");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type, Authorization");

// Política de Referrer (limita qué datos se envían en los referers)
header("Referrer-Policy: no-referrer-when-downgrade");

// Política de Permisos (limita APIs del navegador)
header("Permissions-Policy: camera=(), microphone=(), geolocation=()");

// Política de Contenido (CSP) — ajusta rutas según tu proyecto
header("Content-Security-Policy: default-src 'self'; script-src 'self' 'unsafe-inline'; style-src 'self' 'unsafe-inline'; img-src 'self' data:; font-src 'self'; connect-src 'self'; frame-ancestors 'none';");

// Fuerza HTTPS si el sitio lo soporta
if (isset($_SERVER['HTTPS']) && $_SERVER['HTTPS'] === 'on') {
    header("Strict-Transport-Security: max-age=31536000; includeSubDomains; preload");
}

// ------------------ FIN DE CABECERAS ------------------

?>
PHP

  # Verificación de creación
  if [ -f "$dir_repo/security/headers.php" ]; then
    echo -e "${greenColour}✅ Archivo de cabeceras creado correctamente en $dir_repo/security/headers.php${endColour}\n"
    echo -e "${yellowColour}ℹ️  Recuerda incluirlo al inicio de tus archivos PHP:${endColour}"
    echo -e "${grayColour}require_once __DIR__ . '/../security/headers.php';${endColour}\n"
  else
    echo -e "${redColour}❌ Error al crear el módulo de seguridad${endColour}\n"
  fi
}
crear_env() {
  echo -e "${blueColour}\n[+] Creando archivo .env y protecciones básicas...${endColour}"

  # Archivo .env
  cat > "$dir_repo/.env" <<'ENV'
# ==========================================
# CONFIGURACIÓN DE LA BASE DE DATOS
# ==========================================
DB_HOST=localhost
DB_NAME=proyecto_web
DB_USER=root
DB_PASS=1234
DB_CHARSET=utf8mb4

# ==========================================
# CONFIGURACIÓN GENERAL DEL PROYECTO
# ==========================================
APP_ENV=development
APP_DEBUG=true
APP_URL=http://localhost
ENV

  # Añadir .env al .gitignore si no está
  if ! grep -q ".env" "$dir_repo/.gitignore" 2>/dev/null; then
    echo ".env" >> "$dir_repo/.gitignore"
  fi

  # Proteger .env con .htaccess
  cat > "$dir_repo/.htaccess" <<'HTA'
<Files ".env">
    Require all denied
</Files>
HTA

  if [ -f "$dir_repo/.env" ]; then
    echo -e "${greenColour}✅ Archivo .env creado correctamente en $dir_repo${endColour}"
  else
    echo -e "${redColour}❌ Error al crear el archivo .env${endColour}"
  fi
}
crear_conexion_bbdd() {
  echo -e "${blueColour}\n[+] Generando conexión segura con PDO en assets/...${endColour}"

  mkdir -p "$dir_repo/assets"

  cat > "$dir_repo/assets/connection.php" <<'PHP'
<?php
/**
 * ==========================================================
 * Conexión segura con MariaDB/MySQL usando PDO + .env
 * ==========================================================
 * - Carga variables desde .env
 * - Aplica cabeceras de seguridad
 * - Limpia credenciales de memoria
 * ==========================================================
 */

require_once __DIR__ . '/../security/headers.php';

$envPath = __DIR__ . '/../.env';
if (!file_exists($envPath)) {
    die("❌ No se encontró el archivo .env");
}

// Leer variables del .env
$env = parse_ini_file($envPath, false, INI_SCANNER_TYPED);
if (!$env) {
    die("❌ Error al leer el archivo .env");
}

try {
    $dsn = "mysql:host={$env['DB_HOST']};dbname={$env['DB_NAME']};charset={$env['DB_CHARSET']}";
    $pdo = new PDO($dsn, $env['DB_USER'], $env['DB_PASS'], [
        PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES   => false,
        PDO::MYSQL_ATTR_INIT_COMMAND => "SET NAMES {$env['DB_CHARSET']}"
    ]);
} catch (PDOException $e) {
    error_log("[PDO ERROR] " . $e->getMessage());
    die("⚠️ Error al conectar con la base de datos. Contacta con el administrador.");
}

// 🔐 Limpia las credenciales de memoria
unset($env);
?>
PHP

  if [ -f "$dir_repo/assets/connection.php" ]; then
    echo -e "${greenColour}✅ Archivo de conexión creado correctamente en assets/connection.php${endColour}\n"
    echo -e "${yellowColour}ℹ️  Para usarlo en tus scripts PHP:${endColour}"
    echo -e "${grayColour}require_once __DIR__ . '/../assets/connection.php';${endColour}\n"
  else
    echo -e "${redColour}❌ Error al crear el archivo de conexión${endColour}\n"
  fi
}
sincronizar_gitlab() {
  echo -e "${blueColour}\n[+] Configuración y sincronización con repositorio GitLab...${endColour}"

  cd "$dir_repo" || { echo -e "${redColour}❌ No se pudo acceder al directorio del proyecto${endColour}"; return; }

  # Preguntar si desea sincronizar
  read -rp "$(echo -e "${turquoiseColour}\n¿Deseas sincronizar este proyecto con un repositorio GitLab? (Y/n): ${endColour}")" confirm
  confirm=$(echo "$confirm" | tr '[:upper:]' '[:lower:]')
  if [[ "$confirm" != "y" && "$confirm" != "" ]]; then
    echo -e "${yellowColour}⚠️  Sincronización con GitLab cancelada.${endColour}"
    return
  fi

  # Inicializar repo local si no existe
  if [ ! -d ".git" ]; then
    echo -e "${yellowColour}⚙️  Inicializando repositorio Git local...${endColour}"
    git init > /dev/null 2>&1
  fi

  # Preguntar por URL remota
  read -rp "$(echo -e "${turquoiseColour}🔗 Introduce la URL del repositorio GitLab (https://gitlab.com/usuario/repositorio.git): ${endColour}")" REMOTE_URL
  if [ -z "$REMOTE_URL" ]; then
    echo -e "${redColour}❌ No se proporcionó ninguna URL. Abortando.${endColour}"
    return
  fi

  # Reemplazar remoto existente
  if git remote | grep -q "origin"; then
    git remote remove origin > /dev/null 2>&1
  fi
  git remote add origin "$REMOTE_URL"
  echo -e "${greenColour}✅ Repositorio remoto configurado: $REMOTE_URL${endColour}"

  # Preguntar por rama
  read -rp "$(echo -e "${turquoiseColour}🌿 Nombre de la rama a sincronizar (por defecto: dev): ${endColour}")" BRANCH
  BRANCH=${BRANCH:-dev}

  echo -e "${blueColour}\n[+] Sincronizando con el remoto...${endColour}"
  git fetch origin "$BRANCH" 2>/dev/null

  # Sincronización
  if git ls-remote --exit-code origin "$BRANCH" &>/dev/null; then
    echo -e "${greenColour}✅ Rama '$BRANCH' encontrada. Haciendo pull...${endColour}"
    git pull origin "$BRANCH" --allow-unrelated-histories
  else
    echo -e "${yellowColour}⚠️  La rama '$BRANCH' no existe en el remoto. Creándola...${endColour}"
    git checkout -b "$BRANCH"
    git add .
    git commit -m "🚀 Inicialización del proyecto web"
    git push -u origin "$BRANCH"
  fi

  echo -e "${greenColour}✅ Sincronización con GitLab completada.${endColour}"

  # Preguntar si desea crear pipeline CI/CD
  read -rp "$(echo -e "${turquoiseColour}\n¿Deseas crear un pipeline para despliegue automático en el servidor de desarrollo? (Y/n): ${endColour}")" PIPE_CONFIRM
  PIPE_CONFIRM=$(echo "$PIPE_CONFIRM" | tr '[:upper:]' '[:lower:]')
  if [[ "$PIPE_CONFIRM" == "y" || "$PIPE_CONFIRM" == "" ]]; then
    read -rp "$(echo -e "${turquoiseColour}📁 Introduce la ruta del directorio del proyecto en el servidor destino (por ejemplo /var/www/miweb): ${endColour}")" SERVER_PATH
    SERVER_PATH=${SERVER_PATH:-/var/www/html}

    cat > "$dir_repo/.gitlab-ci.yml" <<YML
stages:
  - deploy

deploy_dev:
  stage: deploy
  only:
    - dev
  tags:
    - dev-runner  # Reemplaza este tag por el del runner configurado en tu servidor
  script:
    - echo "🚀 Desplegando localmente en el servidor dev..."
    - cd $SERVER_PATH
    - git fetch origin dev
    - git pull origin dev
YML

    echo -e "${greenColour}\n✅ Archivo .gitlab-ci.yml generado correctamente en $dir_repo${endColour}"
    echo -e "${yellowColour}\n⚠️  NOTA IMPORTANTE:${endColour}"
    echo -e "${grayColour}Para que el pipeline funcione, debes tener configurado un Runner GitLab en el servidor destino."
    echo -e "Si aún no lo tienes, puedes instalarlo con:${endColour}"
    echo -e "${blueColour}  sudo gitlab-runner register${endColour}"
    echo -e "${grayColour}Usa el tag especificado (por defecto: 'dev-runner') y apunta al mismo servidor.${endColour}"
  else
    echo -e "${yellowColour}ℹ️  Pipeline no creado.${endColour}"
  fi
}
generar_nginx_conf() {
  echo -e "${blueColour}\n[+] Generando configuración Nginx para tu proyecto...${endColour}"

  # Solicitar datos
  read -rp "$(echo -e "${turquoiseColour}🌐 Dominio o subdominio (por ejemplo miweb.local): ${endColour}")" SERVER_NAME
  read -rp "$(echo -e "${turquoiseColour}📁 Ruta completa del proyecto (por ejemplo /var/www/miweb): ${endColour}")" ROOT_PATH
  ROOT_PATH=${ROOT_PATH:-/var/www/html}

  read -rp "$(echo -e "${turquoiseColour}⚙️  ¿El proyecto usa PHP? (Y/n): ${endColour}")" USE_PHP
  USE_PHP=$(echo "$USE_PHP" | tr '[:upper:]' '[:lower:]')

  CONF_PATH="$dir_repo/${SERVER_NAME}.conf"

  # Crear conf base
  cat > "$CONF_PATH" <<CONF
# ============================================
# Nginx configuration for $SERVER_NAME
# Generated automatically by install.sh
# ============================================

server {
    listen 80;
    server_name $SERVER_NAME www.$SERVER_NAME;

    root $ROOT_PATH;
    index index.html index.htm index.php;

    access_log /var/log/nginx/${SERVER_NAME}_access.log;
    error_log  /var/log/nginx/${SERVER_NAME}_error.log;

    location / {
        try_files \$uri \$uri/ /index.php?\$query_string;
    }
CONF

  # Si usa PHP, añadir bloque PHP-FPM
  if [[ "$USE_PHP" == "y" || "$USE_PHP" == "" ]]; then
    cat >> "$CONF_PATH" <<'CONF'
    location ~ \.php$ {
        include snippets/fastcgi-php.conf;
        fastcgi_pass unix:/run/php/php8.2-fpm.sock; # Cambia la versión si es necesario
        fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
        include fastcgi_params;
    }
CONF
  fi

  # Añadir cierre de bloque
  cat >> "$CONF_PATH" <<'CONF'
    location ~ /\.ht {
        deny all;
    }
}
CONF

  # Mostrar confirmación
  if [ -f "$CONF_PATH" ]; then
    echo -e "${greenColour}\n✅ Archivo de configuración Nginx generado:${endColour} $CONF_PATH\n"

    echo -e "${yellowColour}🔧 Instrucciones:${endColour}"
    echo -e "${grayColour}1.${endColour} Copia el archivo al directorio de Nginx:"
    echo -e "   ${blueColour}sudo cp $CONF_PATH /etc/nginx/sites-available/${SERVER_NAME}.conf${endColour}"
    echo -e "${grayColour}2.${endColour} Activa el sitio:"
    echo -e "   ${blueColour}sudo ln -s /etc/nginx/sites-available/${SERVER_NAME}.conf /etc/nginx/sites-enabled/${SERVER_NAME}.conf${endColour}"
    echo -e "${grayColour}3.${endColour} Prueba la configuración:"
    echo -e "   ${blueColour}sudo nginx -t${endColour}"
    echo -e "${grayColour}4.${endColour} Reinicia Nginx:"
    echo -e "   ${blueColour}sudo systemctl reload nginx${endColour}"
  else
    echo -e "${redColour}❌ Error al crear el archivo de configuración Nginx${endColour}"
  fi
}

# ===========================
#     MENÚ PRINCIPAL
# ===========================
mostrar_menu() {
  clear
  echo -e "${purpleColour}"
  echo "=============================================="
  echo "     🚀 INSTALADOR DE PROYECTO WEB STACK     "
  echo "=============================================="
  echo -e "${endColour}"
  echo -e "${blueColour}1.${endColour} Crear estructura de directorios"
  echo -e "${blueColour}2.${endColour} Crear archivo .env y .gitignore"
  echo -e "${blueColour}3.${endColour} Crear cabeceras de seguridad (headers)"
  echo -e "${blueColour}4.${endColour} Crear conexión segura PDO (.env + assets)"
  echo -e "${blueColour}5.${endColour} Crear CSS base y JS base responsive"
  echo -e "${blueColour}6.${endColour} Crear archivo index (HTML/PHP)"
  echo -e "${blueColour}7.${endColour} Crear sistema de login (PHP)"
  echo -e "${blueColour}8.${endColour} Sincronizar con repositorio GitLab"
  echo -e "${blueColour}9.${endColour} Ejecutar instalación completa"
  echo -e "${blueColour}10.${endColour} Generar archivo de configuración Nginx"
  echo -e "${blueColour}0.${endColour} Salir"
  echo ""
}

ejecutar_opcion() {
  case $1 in
    1)
      directorios
      ;;
    2)
      crear_env
      ;;
    3)
      crear_headers_seguridad
      ;;
    4)
      crear_conexion_bbdd
      ;;
    5)
      crear_estilos_base
      crear_js_base
      ;;
    6)
      crear_index
      ;;
    7)
      crear_login
      ;;
    8)
      sincronizar_gitlab
      ;;
    9)
      echo -e "${turquoiseColour}\n🧩 Iniciando instalación completa...${endColour}"
      directorios
      crear_env
      crear_headers_seguridad
      crear_conexion_bbdd
      crear_estilos_base
      crear_js_base
      crear_index
      crear_login
      sincronizar_gitlab
      generar_nginx_conf
      echo -e "${greenColour}\n✅ Instalación completa finalizada correctamente.${endColour}"
      ;;
    10)
      generar_nginx_conf
      ;;

    0)
      echo -e "${redColour}\n[!] Saliendo del instalador...${endColour}"
      exit 0
      ;;
    *)
      echo -e "${redColour}\n❌ Opción no válida.${endColour}"
      ;;
  esac
}

# ===========================
#     BUCLE PRINCIPAL
# ===========================
while true; do
  mostrar_menu
  read -rp "$(echo -e "${yellowColour}Selecciona una opción: ${endColour}")" opcion
  ejecutar_opcion "$opcion"
  echo -e "\n${grayColour}Pulsa [Enter] para continuar...${endColour}"
  read
done

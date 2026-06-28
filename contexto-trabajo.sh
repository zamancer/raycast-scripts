#!/bin/bash

# Required parameters:
# @raycast.title Lanzar Contexto de Trabajo 🚀
# @raycast.author TuNombre
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 🧑‍💻
# @raycast.description Lanza VSCode, Chrome (Perfil Trabajo), Terminal y Slack, y los ordena.

# ---
# 1. ABRIR CHROME CON PERFIL DE TRABAJO Y URLS ESPECÍFICAS
#    Requisito 1: Perfiles de Chrome
#    Requisito 4: No destructivo (el comando 'open' no cierra nada)
# ---

# NOTA: Debes encontrar el nombre de tu perfil.
# 1. Abre Chrome con tu perfil de trabajo.
# 2. Escribe 'chrome://version' en la barra de URL.
# 3. Busca "Ruta del perfil" (Profile Path).
#    Verás algo como: /Users/TuUsuario/Library/Application Support/Google/Chrome/Profile 1
#    El nombre que buscas es "Profile 1" (o "Default" si es tu perfil principal).

PROFILE_DIR="Profile 1" # <-- ¡Reemplaza esto!
CHROME_APP="Google Chrome"

# Abrir localhost (se abrirá en una nueva pestaña si Chrome ya está abierto)
open -a "$CHROME_APP" --args --profile-directory="$PROFILE_DIR" "http://localhost:3000"

# Abrir Supabase
open -a "$CHROME_APP" --args --profile-directory="$PROFILE_DIR" "https://supabase.com/dashboard/project/zevjpcrjwtlndjuezken"

# ---
# 2. ABRIR PROYECTO EN VSCODE
#    Requisito 2: Abrir directorio específico
# ---
# Reemplaza la ruta con la ruta real a tu proyecto
open -a "Visual Studio Code" ~/code/remarks

# ---
# 3. ABRIR RESTO DE APPS
# ---
open -a "Slack"
open -a "Warp" # O "Terminal" o "Warp" o la que uses

# ---
# 4. ORDENAR VENTANAS CON RECTANGLE
#    Requisito 3: Distribución de espacio
# ---

# Este es el truco. No vamos a programar el movimiento, vamos a
# decirle a Rectangle que ejecute un atajo de teclado guardado.

# PRE-REQUISITO:
# 1. Abre todas estas apps manualmente UNA VEZ.
# 2. Arréglalas EXACTAMENTE como las quieres (Chrome/Supabase en monitor 1, Terminal/Slack en monitor 2).
# 3. En Rectangle, ve al menú y busca una opción como "Save current layout..."
#    (Si no existe, busca en sus configuraciones para ASIGNAR UN ATAJO DE TECLADO a tu layout).
# 4. Asigna un atajo de teclado que NO uses para nada más.
#    Ejemplo: Ctrl + Alt + Cmd + W (para "Work")

# Damos 2 segundos para que las apps terminen de abrirse
sleep 2

# Simulamos presionar el atajo de teclado (Ej: Ctrl + Alt + Cmd + W)
# 'w' es la tecla. '{control down, option down, command down}' son los modificadores.
# ¡Asegúrate de que esto coincida con el atajo que configuraste en Rectangle!

# osascript -e 'tell application "System Events" to keystroke "w" using {control down, option down, command down}'

echo "Contexto de Trabajo listo."

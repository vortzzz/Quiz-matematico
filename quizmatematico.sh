#!/bin/bash

# -------- COLORES --------
ROJO='\033[0;31m'
VERDE='\033[0;32m'
AMARILLO='\033[1;33m'
AZUL='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # Sin color

# -------- FUNCION PREGUNTAR --------
preguntar() {
  local expr="$1"
  local correcta="$2"
  local intentos=3

  while [ $intentos -gt 0 ]; do
    echo
    echo -e "${CYAN}¿Cuánto es $expr?${NC}"
    read -p "Respuesta: " r

    # Validar entero
    if ! [[ $r =~ ^-?[0-9]+$ ]]; then
      echo -e "${ROJO}Entrada inválida. Intenta de nuevo.${NC}"
      continue
    fi

    if [ "$r" -eq "$correcta" ]; then
      echo
      echo -e "${VERDE}================================${NC}"
      echo -e "${VERDE}✔ ¡CORRECTO! Muy bien hecho.${NC}"
      echo -e "${VERDE}🎉 Felicitaciones, respuesta correcta.${NC}"
      echo -e "${VERDE}================================${NC}"
      echo
      read -p "Presiona Enter para continuar..."
      return 0
      intentos=$((intentos - 1))

      if [ $intentos -gt 0 ]; then
        echo -e "${AMARILLO}✘ Incorrecto.${NC} Te quedan $intentos intento(s)."
      else
        echo -e "${ROJO}Sin intentos.${NC} La respuesta correcta es: ${VERDE}$correcta${NC}"
        read -p "Presiona Enter para volver al menú..."
        return 1
      fi
    fi
  done
}

# -------- SUMA --------
suma() {
  A=$((RANDOM % 101))
  B=$((RANDOM % 101))
  res=$((A + B))
  preguntar "$A + $B" "$res"
}

# -------- RESTA --------
resta() {
  A=$((RANDOM % 101))
  B=$((RANDOM % 101))

  # Ordenar SOLO en resta
  if [ "$A" -lt "$B" ]; then
    temp=$A
    A=$B
    B=$temp
  fi

  res=$((A - B))
  preguntar "$A - $B" "$res"
}

# -------- MULTIPLICACION --------
multiplicacion() {
  A=$((RANDOM % 100 + 1))  # 1-100
  B=$((RANDOM % 10 + 1))   # 1-10
  res=$((A * B))
  preguntar "$A * $B" "$res"
}

# -------- DIVISION --------
division() {
  A=$((RANDOM % 20 + 1))  # 1-20
  B=$((RANDOM % 10 + 1))  # 1-10

  A=$((A * B))  # garantizar resultado entero

  res=$((A / B))
  preguntar "$A / $B" "$res"
}

# -------- MENU --------
menu() {
  while true; do
    clear

    echo -e "${AZUL}================================${NC}"
    echo -e "${AMARILLO}       QUIZ MATEMÁTICO${NC}"
    echo -e "${AZUL}================================${NC}"
    echo -e "${CYAN}1)${NC} Problemas de suma"
    echo -e "${CYAN}2)${NC} Problemas de resta"
    echo -e "${CYAN}3)${NC} Problemas de multiplicación"
    echo -e "${CYAN}4)${NC} Problemas de división"
    echo -e "${ROJO}9) Salir${NC}"
    echo

    read -p "Elige una opción: " op

    case $op in
      1) suma ;;
      2) resta ;;
      3) multiplicacion ;;
      4) division ;;
      9)
        echo -e "${AMARILLO}Saliendo...${NC}"
        exit 0
        ;;
      *)
        echo -e "${ROJO}Opción inválida${NC}"
        sleep 1
        ;;
    esac
  done
}

# -------- EJECUCION --------
menu

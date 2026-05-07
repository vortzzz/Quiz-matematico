# README — Quiz Matemático
_Valeria Ortiz Zuleta - Santiago Gomez Robledo_ 

_Sistemas Operativos 2026-1_

---

> Documentación técnica completa del script **`quizmatematico.sh`** — un juego interactivo de operaciones matemáticas para la terminal de Linux/macOS.

---

## 1. Descripción General

`quizmatematico.sh` es un script de Bash que presenta al usuario un menú interactivo con cuatro tipos de operaciones matemáticas: suma, resta, multiplicación y división. El usuario tiene hasta **3 intentos** por pregunta para responder correctamente. El script valida la entrada, proporciona retroalimentación visual con colores y permite repetir distintos problemas matemáticos simples de forma indefinida hasta que el usuario decida salir.

---

## 2. Estructura del Script

El archivo está dividido en **6 bloques principales**:

- Bloque de colores
- Función `preguntar()`
- Función `suma()`
- Función `resta()`
- Función `multiplicacion()`
- Función `division()`
- Función `menu()` — punto de entrada

---

## 3. Bloque de Colores


Se definen variables de entorno con secuencias de escape ANSI para colorear el texto en la terminal:

| Variable   | Color      | Código ANSI      | Uso en el script                        |
|------------|------------|------------------|-----------------------------------------|
| `ROJO`     | Rojo       | `\033[0;31m`     | Errores, entrada inválida, opción salir |
| `VERDE`    | Verde      | `\033[0;32m`     | Respuesta correcta, felicitaciones      |
| `AMARILLO` | Amarillo   | `\033[1;33m`     | Título del menú, advertencias           |
| `AZUL`     | Azul       | `\033[0;34m`     | Marcos decorativos del menú             |
| `CYAN`     | Cian       | `\033[0;36m`     | Preguntas y opciones del menú           |
| `NARANJA_OSCURO` | Naranja Oscuro | `\033[38;5;166m'` | Respuesta incorrecta |
| `NC`       | Sin color  | `\033[0m`        | Resetea al color por defecto            |

**Modo de uso:**
```bash
echo -e "${VERDE}Texto${NC}"
# Imprime "Texto" en verde y luego restaura el color normal del terminal
```

---

## 4. Función `preguntar()`

Es el **núcleo lógico** del quiz. Recibe dos parámetros:

- `expr` — la expresión matemática a mostrar (ej: `34 + 57`)
- `correcta` — el valor numérico de la respuesta esperada

### 4.1 Flujo de ejecución

1. Inicia un contador de intentos en `3`.
2. Muestra la pregunta en color `CYAN` y lee la respuesta del usuario con `read`.
3. Valida que la respuesta sea un número entero (positivo o negativo) usando la expresión regular `^-?[0-9]+$`. Si no es válida, muestra error en `ROJO` y repite **sin consumir un intento**.
4. Si la respuesta es **correcta**, muestra un bloque de felicitación en `VERDE` y retorna `0` (éxito).
5. Si es **incorrecta**, descuenta un intento. Al llegar a `0`, revela la respuesta correcta en `VERDE` y retorna `1` (fallo).


---

## 5. Función `suma()`

Genera dos números aleatorios entre `0` y `100` usando `$((RANDOM % 101))`, calcula la suma y llama a `preguntar()` con la expresión y el resultado.

- **Rango:** 0 a 100 para ambos operandos → resultado posible: **0 a 200**

```bash
A=$((RANDOM % 101))
B=$((RANDOM % 101))
res=$((A + B))
preguntar "$A + $B" "$res"
```

---

## 6. Función `resta()`


Similar a `suma()`, pero incluye un paso adicional: **ordenamiento de operandos**. Si `A < B`, intercambia los valores para garantizar que el resultado de la resta siempre sea un número no negativo. Esto evita que el usuario tenga que ingresar números negativos como respuesta.

- **Rango:** resultado siempre entre **0 y 100**

```bash
if [ "$A" -lt "$B" ]; then 
#Verifica que A sea menor que B (A less than B)

  temp=$A; A=$B; B=$temp
#Si la condición se cumple, se guarda el valor original de A en una variable temporal, para luego reemplazar a B.

fi
```


---

## 7. Función `multiplicacion()`


Genera `A` entre `1` y `100` con `$((RANDOM % 100 + 1))` y `B` entre `1` y `10` con `$((RANDOM % 10 + 1))`. El multiplicador `B` se mantiene pequeño para que las operaciones sean manejables mentalmente.

- **Rango:** resultado de **1 a 1000**

```bash
A=$((RANDOM % 100 + 1))  # 1-100
B=$((RANDOM % 10 + 1))   # 1-10
res=$((A * B))
```

---

## 8. Función `division()`


Usa una estrategia para garantizar divisiones exactas (sin decimales):

1. Genera `B` (divisor) entre `1` y `10`.
2. Genera un multiplicador `A` entre `1` y `20`.
3. Calcula el dividendo como `A * B`, asegurando que `(A*B) / B` siempre sea entera y exacta.

- **Rango:** dividendo de 1 a 200, resultado de **1 a 20**

```bash
A=$((RANDOM % 20 + 1))  # 1-20
B=$((RANDOM % 10 + 1))  # 1-10
A=$((A * B))            # garantizar resultado entero
res=$((A / B))
```

---

## 9. Función `menu()`


Es el **punto de entrada** de la aplicación. Ejecuta un bucle `while true` que:

- Limpia la pantalla con `clear` en cada iteración.
- Muestra el encabezado del quiz con colores `AZUL` y `AMARILLO`.
- Presenta las 4 opciones de operación en `CYAN`.
- Opción `9` en `ROJO` para salir.
- Lee la opción del usuario y la evalúa con un bloque `case`.
- Opciones inválidas muestran mensaje en `ROJO` y esperan `1` segundo antes de redibujar el menú.

```bash
case $op in
  1) suma ;;
  2) resta ;;
  3) multiplicacion ;;
  4) division ;;
  9) exit 0 ;;
  *) echo -e "${ROJO}Opción inválida${NC}"; sleep 1 ;;
esac
```

---

## 10. Punto de Ejecución

La última línea del script (`menu`) invoca la función principal al ejecutar el archivo. No hay lógica fuera de funciones salvo esta llamada.

```bash
# -------- EJECUCION --------
menu
```

---

## 11. Rol de la Inteligencia Artificial en el Proyecto

### 11.1 Diseño y aplicación de colores

La IA fue utilizada para seleccionar y aplicar los colores ANSI en el script. Se definió un **esquema semántico de colores**: VERDE para aciertos, ROJO para errores y mensajes de salida, AMARILLO para títulos, CYAN para preguntas y opciones de menú, NARANJA OSCURO para el mensaje de error en la respuesta del usuario, y AZUL para decoración de marcos. La IA aplicó cada color de forma consistente en todos los puntos del script donde aparece retroalimentación al usuario.

### 11.2 Revisión de cumplimiento de requisitos

La IA revisó el script contra una lista de requisitos funcionales: menú interactivo, 4 tipos de operaciones, generación aleatoria de números, validación de entrada, límite de intentos, y retroalimentación visual. Por cada requisito, verificó si el código lo implementaba y marcó los que faltaban o estaban incompletos.

### 11.3 Correcciones y adiciones

Donde la revisión detectó ausencias o errores, la IA añadió o corrigió el código. Por ejemplo:

- Se incorporó el `clear` en el menú para limpiar la pantalla en cada ciclo.
- Se ajustó el **rango de los números** en multiplicación y división para mantener operaciones razonables.
- Se identificó el **bug de lógica** en `preguntar()`.

---

## 12. Cómo Ejecutar el Script

Desde la terminal, dar permisos de ejecución y ejecutar:

```bash
chmod +x quizmatematico.sh
./quizmatematico.sh
```


---

*Quiz Matemático — Bash Shell Script | Documentado con asistencia de IA*

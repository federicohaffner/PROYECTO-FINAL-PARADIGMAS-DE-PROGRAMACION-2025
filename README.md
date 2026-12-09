# Gestión de un Cine/Teatro

Trabajo práctico final de **Paradigmas de Programación** (UTN FRCU), hecho en **Smalltalk** con **VisualWorks 8.2**.

Sistema para administrar las películas y obras de teatro, las funciones, las salas y sus butacas, los socios, las críticas, las reservas y la venta de entradas de un cine/teatro.

## Cómo abrirlo

1. Abrir VisualWorks y hacer **File In** del archivo `CineTeatro.st` (desde el File Browser: botón derecho sobre el archivo → *File In*).
2. En un Workspace, evaluar con *Do it*:

   ```smalltalk
   VentanaCine open
   ```

3. La primera vez no hay datos: apretar **Cargar datos de prueba**. Genera un lote completo con fechas relativas al momento actual, así siempre hay funciones futuras para probar todas las reglas y consultas.

Todo el sistema se guarda en un único archivo, `cineTeatro.bos` (BOSS), al lado de la imagen. Cada alta, reserva o venta se graba en el momento.

## Arquitectura (3 capas)

| Capa | Clases | Responsabilidad |
|---|---|---|
| Interfaz | `VentanaCine` (subclase de `ApplicationModel`) | Pide datos y muestra resultados. Usa diálogos genéricos (`pedir:`, `elegir:de:titulo:`, `confirmar:`, `avisar:`) y un manejador central de errores (`ejecutar:`). |
| Dominio | `AdministradorCine` y las clases de negocio | Toda la lógica: validaciones, transacciones y consultas. |
| Persistencia | `AdministradorCine` | Se guarda entero en `cineTeatro.bos` con `BinaryObjectStorage`, así se conservan las referencias entre objetos. |

## Clases

| Clase | Descripción |
|---|---|
| `AdministradorCine` | Colecciones, validaciones, transacciones, consultas y guardado en disco |
| `Persona` | Datos personales de clientes, socios, críticos, actores y directores |
| `Socio` | Estado `#activo` / `#inactivo`; 20 % de descuento |
| `Critico`, `Critica` | Puntaje de 1 a 5, solo para películas |
| `ObraArtistica` | Clase abstracta (`subclassResponsibility`) con las subclases `Pelicula` (tiene críticas) y `ObraTeatro` |
| `Sala`, `Butaca` | La sala arma sus butacas (fila con letra, número y posición x, y para el plano) |
| `Funcion` | Tiene sus reservas y sus ventas; está agotada cuando no quedan butacas libres |
| `Reserva` | Su estado es un objeto **`EstadoReserva`** (patrón **State**): `ReservaPendiente`, `ReservaConfirmada` y `ReservaCancelada`. Cada estado decide qué pasa al confirmar o cancelar |
| `Venta` | Directa (`idReserva` = nil) o a partir de una reserva (mismas butacas, 20 % de descuento y la reserva queda confirmada). El medio de pago es un símbolo: `#efectivo`, `#tarjeta` o `#transferencia` |
| `VentanaCine` | La interfaz gráfica |
| `AccionCancelada` | La usa la interfaz cuando el usuario cancela un diálogo |

## Reglas principales

- Solo los socios activos reservan. Una reserva se cancela sin costo hasta **24 horas antes** de la función; después queda firme y hay que pagarla. Se usa siempre la hora real de la computadora.
- Solo se programan funciones de obras **en cartel**, en salas que admitan ese tipo, en el futuro y **sin superponerse** con otra función de la misma sala.
- No se puede eliminar una persona que sea socio, crítico o que dirija o actúe en una obra, ni una función con reservas pendientes o entradas vendidas.
- Cada dato se valida apenas se ingresa; si no es válido aparece un aviso y se vuelve a pedir (nombre y apellido con mayúscula, DNI de 7 u 8 dígitos y no repetido, celular solo con números, puntaje de 1 a 5, valores positivos, butacas existentes y libres, rangos de fechas).

## Consultas

**Del enunciado**

1. Sala libre entre fechas y horarios
2. Funciones por fecha / por película u obra
3. Clientes (socios) con reservas pendientes de pago
4. Películas en cartelera con mejores críticas
5. Resumen de ingresos entre fechas (total, socios y no socios)
6. Ocupación promedio de cada película/obra
7. Funciones agotadas

**Propias**

8. Butacas ocupadas y disponibles de una función, con el plano de la sala
9. Reservas vencidas sin pagar (función en menos de 24 horas)
10. Espectáculos en cartelera por tipo (películas u obras de teatro)

## Decisiones de diseño

- Una venta es "de socio" cuando viene de una reserva (solo los socios reservan). Las ventas directas no registran a la persona, como pide el enunciado, así que se cobran sin descuento y cuentan como "no socios" en el resumen de ingresos.

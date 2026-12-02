# Matriz de pruebas funcionales — Inventario

**Estudiante:** [Lidia Iveth Lopez Vasquez]  
**Fecha de ejecución:** [2/12/2026]  
**Dispositivo / versión:** [AndroidStudio]  
**Aplicación / commit probado:** []

Resultado observado después de ejecutar cada caso en Android o iOS. No marques una prueba como aprobada sin haberla ejecutado. Adjunta las capturas auténticas en `docs/evidencias/`.

| ID | Prueba | Datos de entrada | Resultado esperado | Resultado obtenido | Estado | Observaciones / evidencia |
|---|---|---|---|---|---|---|
| P01 | Consultar con BD vacía | Ninguno | Mensaje «No hay productos registrados.» | Pendiente de ejecución | Pendiente | |
| P02 | Crear registro | Audifonos, 50.00, 3 | SnackBar de guardado y producto visible | Pendiente de ejecución | Pendiente | E2 |
| P03 | Consultar registro | Producto registrado | Se muestran nombre, descripción, precio y cantidad | Pendiente de ejecución | Pendiente | E3 |
| P04 | Crear varios registros | laptop (1000, 10), | Registros visibles en orden alfabético | Pendiente de ejecución | Pendiente | E3 |
| P05 | Actualizar registro | Cambiar audifonos a precio 40
00 y cantidad 50 | Se muestran los datos actualizados | Pendiente de ejecución | Pendiente | E4 antes/después |
| P06 | Eliminar registro | Elegir un producto y confirmar | Desaparece del listado y aparece confirmación | Pendiente de ejecución | Pendiente | E5 |
| P07 | Eliminar y cancelar | Elegir un producto y cancelar | El producto permanece almacenado | Pendiente de ejecución | Pendiente | |
| P08 | Nombre vacío | Nombre vacío; demás campos válidos | «El nombre es obligatorio.» y no guarda | Pendiente de ejecución | Pendiente | E6 |
| P09 | Precio no numérico | Precio `abc` | «Ingrese un precio numérico.» y no guarda | Pendiente de ejecución | Pendiente | E6 |
| P10 | Precio negativo | Precio `-50` | «El precio no puede ser negativo.» y no guarda | Pendiente de ejecución | Pendiente | E6 |
| P11 | Cantidad inválida | Cantidad `40` o `30` | Mensaje de validación correspondiente; no guarda | Pendiente de ejecución | Pendiente | E6 |
| P12 | Descripción vacía | Descripción vacía | Guarda y muestra «Sin descripción» | Pendiente de ejecución | Pendiente | |
| P13 | Cerrar aplicación | Cerrar completamente desde recientes | La aplicación se cierra sin perder datos | Pendiente de ejecución | Pendiente | |
| P14 | Volver a abrir | Abrir de nuevo sin borrar datos | Se recuperan los productos almacenados | Pendiente de ejecución | Pendiente | E7 |
| P15 | Confirmar persistencia | Comparar antes y después del reinicio | Coinciden los registros, cantidades y precios | Pendiente de ejecución | Pendiente | E7 |
| P16 | Vaciar lista y reabrir | Eliminar todos; cerrar y abrir | Se muestra el mensaje de lista vacía | Pendiente de ejecución | Pendiente | |

## Evidencias E1–E8

| Código | Nombre sugerido | Qué debe mostrar |
|---|---|---|
| E1 | `E1_base_datos.png` | Aplicación iniciada y evidencia verificable de creación/estructura de la tabla SQLite. |
| E2 | `E2_registro.png` | Formulario completo y confirmación de guardado. |
| E3 | `E3_consulta.png` | Listado con al menos tres productos. |
| E4 | `E4_actualizacion_antes.png`, `E4_actualizacion_despues.png` | El mismo producto antes y después de editar. |
| E5 | `E5_eliminacion.png` | Diálogo de confirmación y listado después de eliminar. |
| E6 | `E6_validaciones.png` | Mensajes tras intentar guardar datos incorrectos. |
| E7 | `E7_persistencia.png` | Listado antes/después de cerrar y volver a abrir la aplicación. |
| E8 | `E8_matriz_pruebas.png` | Matriz completada con resultados reales. |


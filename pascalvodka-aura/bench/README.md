# Medir el tiempo de cuadro en PascalVODKA

`ab.py` lee registros locales con Python 3.10 o posterior. Sólo necesita la biblioteca estándar. No abre el juego ni carga archivos de usuario.

## Preparar una comparación

1. Usá una copia de los datos en un directorio de pruebas independiente. Verificá el valor de `LARP_DATA_DIR` antes de cada ejecución. Repetí con la misma copia inicial, el mismo perfil gráfico, la misma ruta y la caché caliente.
2. Configurá `LARP_LOG=info` y `LARP_HITCH_MS=1` en ambas ejecuciones. Guardá la salida de error en un registro por pasada. En esta versión el umbral del registro detallado es un entero positivo en milisegundos.
3. Ubicá la misma escena con capturas antes y después del intervalo. Excluí carga, menú, cambios de plano y capturas del intervalo cronometrado. Si usás `LARP_CARD_TIMES`, hacelo en otra ejecución. La instrumentación agrega trabajo.
4. Elegí los límites en segundos desde el inicio del proceso. El programa usa `process_age_s` si hay script de entrada. En caso contrario, toma la primera marca de tiempo del registro.

```powershell
python -B test_ab.py
python -B ab.py A.log B.log --start 120 --end 138
python -B ab.py A.log B.log --start 120 --end 138 --timeline --json
```

## Interpretar los resultados

* `sampled_base_fps` divide la cantidad de cuadros reales por la suma de los intervalos registrados. MVFG no suma cuadros a ese cálculo. Para `full_windows` sólo entran períodos completos con duración en microsegundos.
* `frame_ms.p99` usa el mismo índice redondeado del motor sobre todos los intervalos de la ventana. `largest_delta_ms` es el mayor salto absoluto entre intervalos consecutivos. Los contadores de preparación y espera se pueden solapar.
* Una diferencia de más del 10 % en dibujos por cuadro dispara una advertencia. Dos imágenes distintas invalidan la comparación aunque el número de dibujos coincida. El primer cuadro con 500 dibujos sirve para ubicar la carga, por sí solo no identifica la escena.
* `card_samples` contiene muestras espaciadas. Compará `card_mb` con `budget_mb` y `target_mb`. `no_room` cuenta reubicaciones sin espacio y `dropped` cuenta texturas retenidas desalojadas por compactación. `refused` corresponde al muestreo del asignador. Los dibujos sin pipeline y las ejecuciones indirectas descartadas aparecen por separado.
* Una ventana sin muestras de memoria no permite afirmar que hubo cero rechazos. Los errores del registro no reemplazan la revisión de eventos del controlador de Windows. No subas registros ni capturas al repositorio.

El análisis usa los formatos de [PascalVODKA 0.8.1](https://github.com/CheatoOfficial/pascalvodka/tree/38f857f) y la precaución sobre cargas de dibujo de [su herramienta de comparación](https://github.com/CheatoOfficial/pascalvodka/commit/75b0f2e4).

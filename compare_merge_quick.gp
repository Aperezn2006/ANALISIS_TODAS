### compare3.gp — compara tres .txt con el mismo formato
### Formato:  # N  n_elems  time  average_ob  min_ob  max_ob

# -------- parámetros --------
if (!exists("f1"))      f1 = "quicksort_median.txt"
if (!exists("f2"))      f2 = "quicksort_median_avg.txt"
if (!exists("f3"))      f3 = "quicksort_median_stat.txt"
if (!exists("out"))     out = "compare3.png"
if (!exists("metric"))  metric = "time"   # "time" | "avg" | "min" | "max"

# (Opcional) títulos personalizados en la leyenda
if (!exists("t1")) t1 = f1
if (!exists("t2")) t2 = f2
if (!exists("t3")) t3 = f3

# -------- entrada --------
set datafile separator whitespace
set datafile commentschars "#"

# -------- salida --------
set term pngcairo size 1280,720 enhanced
set output out

# -------- selección de columna y etiquetas --------
col = 3
yl  = "time (s)"
tt  = "Comparación de time"

if (metric eq "avg") { col = 4; yl = "average_ob"; tt = "Comparación de average_ob" }
if (metric eq "min") { col = 5; yl = "min_ob";     tt = "Comparación de min_ob" }
if (metric eq "max") { col = 6; yl = "max_ob";     tt = "Comparación de max_ob" }

set title tt
set xlabel "N"
set ylabel yl
set grid
set key outside top center horizontal

# Si comparas "time" suele ayudar:
if (metric eq "time") set format y "%.1e"

# -------- estilos (opcionales, puedes quitar estas líneas) --------
set style increment default
set pointsize 1.0

# -------- plot --------
plot f1 using 1:col with linespoints title sprintf("%s (%s)", t1, metric), \
     f2 using 1:col with linespoints title sprintf("%s (%s)", t2, metric), \
     f3 using 1:col with linespoints title sprintf("%s (%s)", t3, metric)

unset output

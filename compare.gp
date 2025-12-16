### compare2.gp — compara dos .txt con el mismo formato
### # N  n_elems  time  average_ob  min_ob  max_ob

# -------- parámetros --------
if (!exists("f1"))      f1 = "mergesort.txt"
if (!exists("f2"))      f2 = "quicksort_median_stat.txt"
if (!exists("out"))     out = "compare.png"
if (!exists("metric"))  metric = "time"   # "time" | "avg" | "min" | "max"

# -------- entrada --------
set datafile separator whitespace
set datafile commentschars "#"

# -------- salida --------
set term pngcairo size 1280,720 enhanced
set output out

# -------- selección de columna y etiquetas --------
col = 5
yl  = "max (ob's)"
tt  = "Comparación de obs"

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

# -------- plot --------
plot f1 using 1:col with linespoints title sprintf("%s (%s)", f1, metric), \
     f2 using 1:col with linespoints title sprintf("%s (%s)", f2, metric)

unset output

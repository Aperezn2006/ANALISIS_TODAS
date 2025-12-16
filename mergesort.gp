### plot.gp — grafica datos del formato:
### # N n_elems time average_ob min_ob max_ob
### Uso:
###   gnuplot -persist -e "infile='time_table_insert.txt';outfile='grafica.png'" plot.gp
### (si no pasas variables, usará defaults)

# ----- Parámetros (con valores por defecto) -----
if (!exists("infile"))  infile  = "time_table_insert.txt"
if (!exists("outfile")) outfile = "grafica.png"

# ----- Entrada -----
set datafile separator whitespace
set datafile commentschars "#"

# ----- Salida -----
set term pngcairo size 1280,720 enhanced
set output outfile

# ----- Estética -----
set title "Escalado con N"
set xlabel "N (tamaño de entrada)"
set ylabel "time (s)"
set y2label "observaciones (ob)"
set grid
set key outside top center horizontal

# Ejes: time en Y, observaciones en Y2
set ytics nomirror
set y2tics auto

# Como time es pequeño, formato científico ayuda
set format y "%.1e"

# ----- Trazado -----
# Columnas: 1:N  3:time  4:average_ob  5:min_ob  6:max_ob
plot infile using 1:3 axes x1y1 with linespoints t "time (s)", \
     ''     using 1:4 axes x1y2 with linespoints t "average_ob", \
     ''     using 1:5 axes x1y2 with linespoints t "min_ob", \
     ''     using 1:6 axes x1y2 with linespoints t "max_ob"

unset output

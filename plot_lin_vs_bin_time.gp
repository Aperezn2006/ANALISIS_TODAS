set terminal pngcairo size 1000,700
set output "plot_lin_vs_bin_time.png"
set title "Average time: Linear (unsorted) vs Binary (sorted) - uniform, n_times=1"
set xlabel "Dictionary size (N)"
set ylabel "Time (s)"
set key left top
plot \
  "lin_uniform_1.txt" using 1:3 with linespoints title "Linear", \
  "bin_uniform_1.txt" using 1:3 with linespoints title "Binary"

set output
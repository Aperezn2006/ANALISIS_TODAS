set terminal pngcairo size 1000,700
set output "plot_bin_vs_linauto_avgob.png"
set title "Average OB: Binary vs Self-organizing Linear (potential)"
set xlabel "Dictionary size (N)"
set ylabel "Average OB"
set key left top

plot \
  "bin_potential_1.txt" using 1:4 with lines title "Binary n_times=1", \
  "linauto_potential_1.txt" using 1:4 with lines title "Lin-Auto n_times=1", \
  "bin_potential_100.txt" using 1:4 with lines title "Binary n_times=100", \
  "linauto_potential_100.txt" using 1:4 with lines title "Lin-Auto n_times=100", \
  "bin_potential_10000.txt" using 1:4 with lines title "Binary n_times=10000", \
  "linauto_potential_10000.txt" using 1:4 with lines title "Lin-Auto n_times=10000"

set output

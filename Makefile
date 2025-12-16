#-----------------------
# IMPORTANTE: The values of the parameters for exercise?_test have to be conveniently adjusted.
# It is assumed that the name of the source files is exercise1.c, exercise2.c,...,exercise.h
#-----------------------

CC = gcc -ansi -pedantic
CFLAGS = -Wall
EXE = exercise1 exercise2

all : $(EXE)

.PHONY : clean
clean :
	rm -f *.o core $(EXE)

$(EXE) : % : %.o sorting.o search.o times.o permutations.o add_to_times.o
	@echo "#---------------------------"
	@echo "# Generating $@ "
	@echo "# Depepends on $^"
	@echo "# Has changed $<"
	$(CC) $(CFLAGS) -o $@ $@.o sorting.o search.o times.o permutations.o add_to_times.o

permutations.o : permutations.c permutations.h
	@echo "#---------------------------"
	@echo "# Generating $@ "
	@echo "# Depepends on $^"
	@echo "# Has changed $<"
	$(CC) $(CFLAGS) -c $<

sorting.o : sorting.c sorting.h
	@echo "#---------------------------"
	@echo "# Generating $@ "
	@echo "# Depepends on $^"
	@echo "# Has changed $<"
	$(CC) $(CFLAGS) -c $<

search.o : search.c search.h
	@echo "#---------------------------"
	@echo "# Generating $@ "
	@echo "# Depepends on $^"
	@echo "# Has changed $<"
	$(CC) $(CFLAGS) -c $<

times.o : times.c times.h
	@echo "#---------------------------"
	@echo "# Generating $@ "
	@echo "# Depepends on $^"
	@echo "# Has changed $<"
	$(CC) $(CFLAGS) -c $<

add_to_times.o : add_to_times.c add_to_times.h
	@echo "#---------------------------"
	@echo "# Generating $@ "
	@echo "# Depepends on $^"
	@echo "# Has changed $<"
	$(CC) $(CFLAGS) -c $<

exercise1_test:
	@echo Running exercise1
	@./exercise1 -size 10 -key 5

exercise1_valgrind:
	@echo Running exercise1 with Valgrind
	@valgrind --leak-check=full --show-leak-kinds=all --track-origins=yes \
		--error-exitcode=1 ./exercise1 -size 10 -key 5

exercise2_test:
	@echo Running exercise2
	@./exercise2 -num_min 10 -num_max 1000 -incr 1 -n_times 1 -outputFile bin_uniform_1.txt

exercise2_valgrind:
	@echo Running exercise2 with Valgrind
	@valgrind --leak-check=full --show-leak-kinds=all --track-origins=yes \
		--error-exitcode=1 ./exercise2 -num_min 10 -num_max 1000 -incr 1 -n_times 1 -outputFile bin_uniform_1.txt

# Uniform (linear vs binary) for 1000..10000 step 1000, n_times=1

exercise2_bin_uniform_1:
	@echo Running exercise2 binary uniform n_times=1
	@./exercise2 -num_min 1000 -num_max 10000 -incr 1000 -n_times 1 -outputFile bin_uniform_1.txt

exercise2_lin_uniform_1:
	@echo Running exercise2 linear uniform n_times=1
	@./exercise2 -num_min 1000 -num_max 10000 -incr 1000 -n_times 1 -outputFile lin_uniform_1.txt


# Potential (binary vs linear auto) for n_times = 1, 100, 10000

exercise2_bin_potential_1:
	@echo Running exercise2 binary potential n_times=1
	@./exercise2 -num_min 1000 -num_max 10000 -incr 1000 -n_times 1 -outputFile bin_potential_1.txt

exercise2_linauto_potential_1:
	@echo Running exercise2 linear-auto potential n_times=1
	@./exercise2 -num_min 1000 -num_max 10000 -incr 1000 -n_times 1 -outputFile linauto_potential_1.txt


exercise2_bin_potential_100:
	@echo Running exercise2 binary potential n_times=100
	@./exercise2 -num_min 1000 -num_max 10000 -incr 1000 -n_times 100 -outputFile bin_potential_100.txt

exercise2_linauto_potential_100:
	@echo Running exercise2 linear-auto potential n_times=100
	@./exercise2 -num_min 1000 -num_max 10000 -incr 1000 -n_times 100 -outputFile linauto_potential_100.txt


exercise2_bin_potential_10000:
	@echo Running exercise2 binary potential n_times=10000
	@./exercise2 -num_min 1000 -num_max 10000 -incr 1000 -n_times 10000 -outputFile bin_potential_10000.txt

exercise2_linauto_potential_10000:
	@echo Running exercise2 linear-auto potential n_times=10000
	@./exercise2 -num_min 1000 -num_max 10000 -incr 1000 -n_times 10000 -outputFile linauto_potential_10000.txt

potentials: exercise2_bin_potential_1 exercise2_linauto_potential_1 \
		   exercise2_bin_potential_100 exercise2_linauto_potential_100 \
		   exercise2_bin_potential_10000 exercise2_linauto_potential_10000

# plotting

plot: plot_lin_vs_bin_time.gp plot_lin_vs_bin_avgob.gp \
	  plot_bin_vs_linauto_time.gp plot_bin_vs_linauto_avgob.gp
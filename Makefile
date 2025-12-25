# Edit the following variables as needed
CC          = g++ -O3 -ffast-math -g 
#CFLAGS      = -O
# LIB         = -f openmp

ENZOHOP_OBJ =   para_hop.o                               \
                para_hop_kd.o                                \
                hop_smooth.o                   \
                para_median.o                       \
		hop_regroup.o                       \
		hop_slice.o

para_hop :      $(ENZOHOP_OBJ)
	$(CC) $(CFLAGS) -fopenmp -mavx -o  para_hop $(ENZOHOP_OBJ) $(LIB)

para_hop.o :    para_hop.c
	$(CC) $(CFLAGS) -c para_hop.c $(LIB)

para_hop_kd.o : para_hop_kd.c
	$(CC) $(CFLAGS) -c  para_hop_kd.c $(LIB)

hop_smooth.o : hop_smooth_simd.c smooth.h
	$(CC) $(CFLAGS) -c -fopenmp -mavx hop_smooth_simd.c $(LIB) -o hop_smooth.o

para_median.o : para_median.c
	$(CC) $(CFLAGS) -c para_median.c $(LIB)
hop_regroup.o : hop_regroup.c
	$(CC) $(CFLAGS) -c  hop_regroup.c $(LIB)
hop_slice.o   :hop_slice.c
	$(CC) $(CFLAGS) -c hop_slice.c $(LIB)
clean:
	rm -f *.o core

.SUFFIXES:.o.c


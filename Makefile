.SUFFIXES: .f90

FC = ifx

FFLAGS = -O2 -assume byterecl -g -traceback

OBJS = kind_mod.o       \
       matrix_mod.o     \
       ions_mod.o       \
       options_mod.o    \
       charge_mod.o     \
       chgcar_mod.o     \
       cube_mod.o       \
       io_mod.o         \
       bader_mod.o      \
       voronoi_mod.o    \
       multipole_mod.o  \
       weight_mod.o     \
       dsyevj3_mod.o    \
       jacobi_mod.o     \
       critpoint_mod.o  \
       automatedcp_mod.o



%.o %.mod : %.f90
	$(FC) $(FFLAGS) -c $*.f90

bader: $(OBJS) main.o
	rm -f bader.x
	$(FC)  main.o -o bader.x $(OBJS) 

dist: bader
	tar -cf bader_lnx_64.tar bader.x
	gzip -9 bader_lnx_64.tar

clean:
	rm -f *.o *.mod bader.x bader_lnx_64.tar.gz


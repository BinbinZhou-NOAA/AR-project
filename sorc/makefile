SRCS=convert_prate_to_apcp.f
CMD=convert_prate_to_apcp.x
DEBUG=-check all -ftrapuv
INC= ${G2_INC4}
LIBS= ${IP_LIB4} ${W3EMC_LIB4} ${BACIO_LIB4}  ${SP_LIB4} ${G2_LIB4} ${JASPER_LIB} ${PNG_LIB} ${Z_LIB}
FFLAGS += -O3 -auto -convert big_endian -I $(INC)

$(CMD):
	$(FC) $(FFLAGS) -o $(@) $(SRCS) $(LIBS)
all: $(CMD)
debug:FFLAGS += $(DEBUG)
debug:$(CMD)
clean:
	-rm -f *.o $(CMD)

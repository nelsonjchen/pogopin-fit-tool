SCAD = openscad
SCAD_FILE = pogopin_fit.scad
STL_FILE = pogopin_fit.stl

.PHONY: all clean

all: $(STL_FILE)

$(STL_FILE): $(SCAD_FILE)
	$(SCAD) -o $@ $<

clean:
	rm -f $(STL_FILE)

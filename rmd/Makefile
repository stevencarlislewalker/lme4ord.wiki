SRCext := $(wildcard *.Rmd)
SRC := $(SRCext:.Rmd=)

all: $(SRC).md

$(SRC).md: $(SRC).Rmd
	Rscript knit.R


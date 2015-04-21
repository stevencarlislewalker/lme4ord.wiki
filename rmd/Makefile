SRCext := $(wildcard *.Rmd)
SRC := $(SRCext:.Rmd=)

all: $(SRC).md figure

$(SRC).md: $(SRC).Rmd
	Rscript knit.R

figure: $(SRC).md
	Rscript figure.R

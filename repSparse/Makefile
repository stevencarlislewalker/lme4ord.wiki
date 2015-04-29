SRCext := $(wildcard *.Rmd)
SRC := $(SRCext:.Rmd=)

all: $(SRC).md

$(SRC).md: $(SRC).Rmd
	Rscript knit.R

Repeated-sparse-matrices.Rmd: mkMainPage.R
	Rscript mkMainPage.R

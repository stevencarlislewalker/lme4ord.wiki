`lme4` has the concept of a random effects term, which are the bracketed terms in formulas of the following form.

```r
respVar ~ explVar1 + explVar2 + (explVar1 | grpFac1) + (explVar2 | grpFac2)
```




### Subscripting


```r
nSpecies <- 3
X <- repSparse(1:nSpecies,
               rep(1:2, c(2, nSpecies - 2)),
               1:nSpecies, rep(1, nSpecies))
as.matrix(X, sparse = TRUE)
```

```
## 3 x 2 sparse Matrix of class "dgCMatrix"
##         
## [1,] 1 .
## [2,] 1 .
## [3,] . 1
```


```r
nSites <- 9
fac <- factor(letters[rep(sample(nSpecies), nSites)])
levels(fac) <- levels(fac)[sample(nSpecies)]
Z <- subset(X, as.numeric(fac))
fac
```

```
##  [1] a b c a b c a b c a b c a b c a b c a b c a b c a b c
## Levels: c b a
```


```r
image(t(update(Z, rnorm(nSpecies))))
```

![plot of chunk unnamed-chunk-4](https://github.com/stevencarlislewalker/lme4ord/wiki/rmd/figure/unnamed-chunk-4-1.png) 

```r
image(t(update(Z, rnorm(nSpecies))))
```

![plot of chunk unnamed-chunk-4](https://github.com/stevencarlislewalker/lme4ord/wiki/rmd/figure/unnamed-chunk-4-2.png) 

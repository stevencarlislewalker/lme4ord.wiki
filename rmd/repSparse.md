

### Subscripting

Begin with the following simple example matrix, of two axis scores
(columns) over three species (rows).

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
We then imagine that this matrix of loadings scores is expanded over 4
sites, according to the following grouping factor.

```r
nSites <- 4
(fac <- factor(letters[rep(sample(nSpecies), nSites)]))
```

```
##  [1] b c a b c a b c a b c a
## Levels: a b c
```


```r
Z <- subset(X, as.integer(fac))
as.matrix(       t(Z)                  )
```

```
##      [,1] [,2] [,3] [,4] [,5] [,6] [,7] [,8] [,9] [,10] [,11] [,12]
## [1,]    1    0    1    1    0    1    1    0    1     1     0     1
## [2,]    0    1    0    0    1    0    0    1    0     0     1     0
```

```r
as.matrix(update(t(Z), rnorm(nSpecies)))
```

```
##             [,1]       [,2]      [,3]        [,4]       [,5]      [,6]
## [1,] -0.01206038  0.0000000 -1.152284 -0.01206038  0.0000000 -1.152284
## [2,]  0.00000000 -0.6086746  0.000000  0.00000000 -0.6086746  0.000000
##             [,7]       [,8]      [,9]       [,10]      [,11]     [,12]
## [1,] -0.01206038  0.0000000 -1.152284 -0.01206038  0.0000000 -1.152284
## [2,]  0.00000000 -0.6086746  0.000000  0.00000000 -0.6086746  0.000000
```


```r
image(t(update(Z, rnorm(nSpecies))))
```

![plot of chunk unnamed-chunk-5](https://github.com/stevencarlislewalker/lme4ord/wiki/rmd/figure/unnamed-chunk-5-1.png) 

```r
image(t(update(Z, rnorm(nSpecies))))
```

![plot of chunk unnamed-chunk-5](https://github.com/stevencarlislewalker/lme4ord/wiki/rmd/figure/unnamed-chunk-5-2.png) 

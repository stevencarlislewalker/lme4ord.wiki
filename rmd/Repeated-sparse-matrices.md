

### Introduction

Many contemporary mixed models and latent variable models involve
large matrices, which at each iteration of an optimization algorithm
need to (1) have their values updated and (2) be involved in matrix
algebra.  Fortunately these large matrices have structure that can be
exploited for developing better fitting algorithms.  The first type of
structure is that these matrices are constructed by applying a small
number of simple operations on relatively small building-block
matrices.  This basis in build-block matrices makes it simpler to
update mixed model matrices.  The second type of structure is that
these mixed model matrices are often sparse, in that they contain a
relatively large number of zeros.  This sparsity allows for more
efficient matrix operations involved in the fitting proceedure.  There
is quite alot of machinery in the `Matrix` package for exploiting
sparcity, and this machinery is used in mixed-model packages such as
`lme4`, which `lme4ord` is based on.  There is less machinery for
exploiting the building-block property of mixed-model matrices.  The
`repSparse` objects in the `lme4ord` package is an attempt to develop
such machinery.

### Creating building-block matrices

Building-block matrices are constructed using the `repSparse`
function, which is very similar to the `sparseMatrix` function in the
`Matrix` package. The main difference is that (in triplet format)
`sparseMatrix` takes row indices, column indices, and values, whereas
`repSparse` takes row indices, column indices, value indices, and
values.

```r
(X <- repSparse(rowInds = 1:3,
                colInds = rep(1:2, c(2, 1)),
                valInds = rep(1:2, c(1, 2)),
                vals    = rnorm(2)))
```

```
## Repeated sparse matrix
## ----------------------
## dimensions:
##  3 rows and 2 columns
##  3 nonzero values
##  2 repeated values
## 
## repeated values:
## [1] 0.91904266 0.02341983
## 
## row, column, and value indices (with associated values):
##   rowInds colInds valInds       vals
## 1       0       0       1 0.91904266
## 2       1       0       2 0.02341983
## 3       2       1       2 0.02341983
```

```r
as(X, "sparseMatrix")
```

```
## 3 x 2 sparse Matrix of class "dgCMatrix"
##                           
## [1,] 0.91904266 .         
## [2,] 0.02341983 .         
## [3,] .          0.02341983
```
Here we see the difference between repeated sparse matrices and sparse
matrices, as the former can have fewer unique values than nonzero
values. The first benefit of this approach is that one may update just
the repeated values, and have all of the non-zero values filled in, as
the following example shows.

```r
(Xup <- update(X, rnorm(2)))
```

```
## Repeated sparse matrix
## ----------------------
## dimensions:
##  3 rows and 2 columns
##  3 nonzero values
##  2 repeated values
##  2 parameters
## 
## repeated values:
## [1] 0.2130480 0.1366122
## 
## initial parameters:
## [1] 0.91904266 0.02341983
## 
## row, column, and value indices (with associated values):
##   rowInds colInds valInds      vals
## 1       0       0       1 0.2130480
## 2       1       0       2 0.1366122
## 3       2       1       2 0.1366122
```

```r
as(Xup, "sparseMatrix")
```

```
## 3 x 2 sparse Matrix of class "dgCMatrix"
##                         
## [1,] 0.2130480 .        
## [2,] 0.1366122 .        
## [3,] .         0.1366122
```

### Expanding and combining building-block matrices

#### Binding

#### Repeated binding

#### Expansive subsetting

Begin with the matrix, `X`, of two axis scores (columns) over three
species (rows).  We then imagine that this matrix of loadings scores
is expanded over 4 sites, according to the following grouping factor.

```r
(fac <- factor(letters[rep(sample(3), 4)]))
```

```
##  [1] b a c b a c b a c b a c
## Levels: a b c
```
We can then expand the axis score matrix over these sites.

```r
Z <- subset(X, as.integer(fac))
as.matrix(t(Z))
```

```
##            [,1]      [,2]       [,3]       [,4]      [,5]       [,6]
## [1,] 0.02341983 0.9190427 0.00000000 0.02341983 0.9190427 0.00000000
## [2,] 0.00000000 0.0000000 0.02341983 0.00000000 0.0000000 0.02341983
##            [,7]      [,8]       [,9]      [,10]     [,11]      [,12]
## [1,] 0.02341983 0.9190427 0.00000000 0.02341983 0.9190427 0.00000000
## [2,] 0.00000000 0.0000000 0.02341983 0.00000000 0.0000000 0.02341983
```
And the really nice thing is we can update it by just passing the
three unique species scores, which are repeated throughout the
matrix.

```r
as.matrix(update(t(Z), rnorm(2)))
```

```
##           [,1]     [,2]      [,3]      [,4]     [,5]      [,6]      [,7]
## [1,] 0.4872379 1.205061 0.0000000 0.4872379 1.205061 0.0000000 0.4872379
## [2,] 0.0000000 0.000000 0.4872379 0.0000000 0.000000 0.4872379 0.0000000
##          [,8]      [,9]     [,10]    [,11]     [,12]
## [1,] 1.205061 0.0000000 0.4872379 1.205061 0.0000000
## [2,] 0.000000 0.4872379 0.0000000 0.000000 0.4872379
```

```r
image(Z)
```

![plot of chunk unnamed-chunk-6](rmd/figure/Repeated-sparse-matrices/unnamed-chunk-6-1.png) 

#### Kronecker and Khatri-Rao products

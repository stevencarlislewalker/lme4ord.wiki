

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
## [1] 1.226951 1.316499
## 
## row, column, and value indices (with associated values):
##   rowInds colInds valInds     vals
## 1       0       0       1 1.226951
## 2       1       0       2 1.316499
## 3       2       1       2 1.316499
```

```r
as(X, "sparseMatrix")
```

```
## 3 x 2 sparse Matrix of class "dgCMatrix"
##                       
## [1,] 1.226951 .       
## [2,] 1.316499 .       
## [3,] .        1.316499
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
## [1] -0.1024683 -0.3409150
## 
## initial parameters:
## [1] 1.226951 1.316499
## 
## row, column, and value indices (with associated values):
##   rowInds colInds valInds       vals
## 1       0       0       1 -0.1024683
## 2       1       0       2 -0.3409150
## 3       2       1       2 -0.3409150
```

```r
as(Xup, "sparseMatrix")
```

```
## 3 x 2 sparse Matrix of class "dgCMatrix"
##                          
## [1,] -0.1024683  .       
## [2,] -0.3409150  .       
## [3,]  .         -0.340915
```


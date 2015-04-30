### _Sparse_, _repetitive_, _parameterizable_, _combinable_, and _updatable_ matrices for mixed models

Many contemporary mixed models and latent variable models involve
large matrices.  The `repSparse` class of matrix objects have five key
properties that are particularly useful when working with such models.

##### Sparse

Many matrices in mixed models contain large numbers of zeros.  The
zeros arise b/c...  This sparcity must be exploited to maintain
scalable model-fitting algorithms.  The `Matrix` package for `R`
implements well-tested matrix tools for exploiting sparcity, and so
`repSparse` objects are designed to work well with the `Matrix`
packge.

##### Repetitive

Matrices in mixed models are also highly repetitive.  They are often
composed of many repetitions of the same building block matrices.
`repSparse` objects keep track of this repetitive structure, which
makes large objects easier to understand and work with.

##### Parameterizable

Even when matrix elements are not directly repeated, they tend to be
functions of low dimensional parameter vectors.  For example, an
entire high-dimensional covariance matrix for an auto-regressive
process is computable from just two parameters.  `repSparse` objects
keep track of these parameters and transformation functions, which
makes it easier to build model-fitting functions.

##### Combinable

The repetitive and parameterized structure of mixed model matrices
often arises from combining a relatively small number of
building-block matrices into one large and sparse matrix.  `repSparse`
facilitate such a construction scheme.

##### Updatable

Mixed-model fitting algorithms often require the values of matrix
elements to be iteratively updated.  Because the repeated non-zero
values and low-dimensional parameter vectors are tracked in
`repSparse` objects, such updating is easy to implement.


### Creating repeated sparse matrices

Example | Matrix | Constructor
------- | ------ | -----------
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Blank"><img src="repSparse/figure/Repeated-sparse-matrices/xBlank.png" border="0" alt="link"></a> | [Blank](https://github.com/stevencarlislewalker/lme4ord/wiki/Blank) | [repSparseBlank] (https://github.com/stevencarlislewalker/lme4ord/wiki/Blank)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Identity"><img src="repSparse/figure/Repeated-sparse-matrices/xIdent.png" border="0" alt="link"></a> | [Identity](https://github.com/stevencarlislewalker/lme4ord/wiki/Identity) | [repSparseIdent] (https://github.com/stevencarlislewalker/lme4ord/wiki/Identity)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Diagonal"><img src="repSparse/figure/Repeated-sparse-matrices/xDiag.png" border="0" alt="link"></a> | [Diagonal](https://github.com/stevencarlislewalker/lme4ord/wiki/Diagonal) | [repSparseDiag] (https://github.com/stevencarlislewalker/lme4ord/wiki/Diagonal)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Triangular"><img src="repSparse/figure/Repeated-sparse-matrices/xTri.png" border="0" alt="link"></a> | [Triangular](https://github.com/stevencarlislewalker/lme4ord/wiki/Triangular) | [repSparseTri] (https://github.com/stevencarlislewalker/lme4ord/wiki/Triangular)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Ones"><img src="repSparse/figure/Repeated-sparse-matrices/xOnes.png" border="0" alt="link"></a> | [Ones](https://github.com/stevencarlislewalker/lme4ord/wiki/Ones) | [repSparseOnes] (https://github.com/stevencarlislewalker/lme4ord/wiki/Ones)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Symmetric"><img src="repSparse/figure/Repeated-sparse-matrices/xSymm.png" border="0" alt="link"></a> | [Symmetric](https://github.com/stevencarlislewalker/lme4ord/wiki/Symmetric) | [repSparseSymm] (https://github.com/stevencarlislewalker/lme4ord/wiki/Symmetric)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Compound symmetry"><img src="repSparse/figure/Repeated-sparse-matrices/xCompSymm.png" border="0" alt="link"></a> | [Compound symmetry](https://github.com/stevencarlislewalker/lme4ord/wiki/Compound symmetry) | [repSparseCompSymm] (https://github.com/stevencarlislewalker/lme4ord/wiki/Compound symmetry)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/One off diagonal"><img src="repSparse/figure/Repeated-sparse-matrices/xOneOffDiag.png" border="0" alt="link"></a> | [One off diagonal](https://github.com/stevencarlislewalker/lme4ord/wiki/One off diagonal) | [repSparseOneOffDiag] (https://github.com/stevencarlislewalker/lme4ord/wiki/One off diagonal)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Constant variance Cholesky"><img src="repSparse/figure/Repeated-sparse-matrices/xConstVarChol.png" border="0" alt="link"></a> | [Constant variance Cholesky](https://github.com/stevencarlislewalker/lme4ord/wiki/Constant variance Cholesky) | [repSparseConstVarChol] (https://github.com/stevencarlislewalker/lme4ord/wiki/Constant variance Cholesky)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Correlation matrix Cholesky"><img src="repSparse/figure/Repeated-sparse-matrices/xCorMatChol.png" border="0" alt="link"></a> | [Correlation matrix Cholesky](https://github.com/stevencarlislewalker/lme4ord/wiki/Correlation matrix Cholesky) | [repSparseCorMatChol] (https://github.com/stevencarlislewalker/lme4ord/wiki/Correlation matrix Cholesky)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Structured covariance matrix"><img src="repSparse/figure/Repeated-sparse-matrices/xVarWithCovariate.png" border="0" alt="link"></a> | [Structured covariance matrix](https://github.com/stevencarlislewalker/lme4ord/wiki/Structured covariance matrix) | [repSparseVarWithCovariate] (https://github.com/stevencarlislewalker/lme4ord/wiki/Structured covariance matrix)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Exponential distance Cholesky"><img src="repSparse/figure/Repeated-sparse-matrices/xExpChol.png" border="0" alt="link"></a> | [Exponential distance Cholesky](https://github.com/stevencarlislewalker/lme4ord/wiki/Exponential distance Cholesky) | [repSparseExpChol] (https://github.com/stevencarlislewalker/lme4ord/wiki/Exponential distance Cholesky)

### Combining repeated sparse matrices

Example | Operation | Function
------- | --------- | --------
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Repeated block diagonal bind"><img src="repSparse/figure/Repeated-sparse-matrices/bindDiag.png" border="0" alt="link"></a> | [Repeated block diagonal bind](https://github.com/stevencarlislewalker/lme4ord/wiki/Repeated block diagonal bind) | [rep(..., type = diag)] (https://github.com/stevencarlislewalker/lme4ord/wiki/Repeated block diagonal bind)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Repeated row bind"><img src="repSparse/figure/Repeated-sparse-matrices/bindRow.png" border="0" alt="link"></a> | [Repeated row bind](https://github.com/stevencarlislewalker/lme4ord/wiki/Repeated row bind) | [rep(..., type = row)] (https://github.com/stevencarlislewalker/lme4ord/wiki/Repeated row bind)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Repeated column bind"><img src="repSparse/figure/Repeated-sparse-matrices/bindCol.png" border="0" alt="link"></a> | [Repeated column bind](https://github.com/stevencarlislewalker/lme4ord/wiki/Repeated column bind) | [rep(..., type = col)] (https://github.com/stevencarlislewalker/lme4ord/wiki/Repeated column bind)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Block diagonal bind"><img src="repSparse/figure/Repeated-sparse-matrices/repDiag.png" border="0" alt="link"></a> | [Block diagonal bind](https://github.com/stevencarlislewalker/lme4ord/wiki/Block diagonal bind) | [bind(..., type = diag)] (https://github.com/stevencarlislewalker/lme4ord/wiki/Block diagonal bind)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Row bind"><img src="repSparse/figure/Repeated-sparse-matrices/repRow.png" border="0" alt="link"></a> | [Row bind](https://github.com/stevencarlislewalker/lme4ord/wiki/Row bind) | [bind(..., type = row)] (https://github.com/stevencarlislewalker/lme4ord/wiki/Row bind)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/column bind"><img src="repSparse/figure/Repeated-sparse-matrices/repCol.png" border="0" alt="link"></a> | [column bind](https://github.com/stevencarlislewalker/lme4ord/wiki/column bind) | [bind(..., type = col)] (https://github.com/stevencarlislewalker/lme4ord/wiki/column bind)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Expansive subsetting"><img src="repSparse/figure/Repeated-sparse-matrices/subsetExample.png" border="0" alt="link"></a> | [Expansive subsetting](https://github.com/stevencarlislewalker/lme4ord/wiki/Expansive subsetting) | [subset] (https://github.com/stevencarlislewalker/lme4ord/wiki/Expansive subsetting)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Kronecker product"><img src="repSparse/figure/Repeated-sparse-matrices/kronExample.png" border="0" alt="link"></a> | [Kronecker product](https://github.com/stevencarlislewalker/lme4ord/wiki/Kronecker product) | [kron] (https://github.com/stevencarlislewalker/lme4ord/wiki/Kronecker product)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Khatri-Rao product"><img src="repSparse/figure/Repeated-sparse-matrices/krExample.png" border="0" alt="link"></a> | [Khatri-Rao product](https://github.com/stevencarlislewalker/lme4ord/wiki/Khatri-Rao product) | [kr] (https://github.com/stevencarlislewalker/lme4ord/wiki/Khatri-Rao product)

### Updating repeated sparse matrices

![plot of chunk update](repSparse/figure/Repeated-sparse-matrices/update.png) 

Operation | Function
----------|---------
[Update repSparse object](https://github.com/stevencarlislewalker/lme4ord/wiki/update) | [update](https://github.com/stevencarlislewalker/lme4ord/wiki/update)
[Update sparseMatrix object](https://github.com/stevencarlislewalker/lme4ord/wiki/mkSparseTrans) | [mkSparseTrans](https://github.com/stevencarlislewalker/lme4ord/wiki/mkSparseTrans)
[Reset initial parameters](https://github.com/stevencarlislewalker/lme4ord/wiki/setInit) | [setInit](https://github.com/stevencarlislewalker/lme4ord/wiki/setInit)


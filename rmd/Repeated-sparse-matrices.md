

### Introduction

Many contemporary mixed models and latent variable models involve large matrices, which at each iteration of an optimization algorithm need to (1) have their values updated and (2) be involved in matrix algebra.  Fortunately these large matrices have structure that can be exploited for developing better fitting algorithms.  The first type of structure is that these matrices are constructed by applying a small number of simple operations on relatively small building-block matrices.  This basis in build-block matrices makes it simpler to update mixed model matrices.  The second type of structure is that these mixed model matrices are often sparse, in that they contain a relatively large number of zeros.  This sparsity allows for more efficient matrix operations involved in the fitting proceedure.  There is quite alot of machinery in the `Matrix` package for exploiting sparcity, and this machinery is used in mixed-model packages such as `lme4`, which `lme4ord` is based on.  There is less machinery for exploiting the building-block property of mixed-model matrices.  The `repSparse` objects in the `lme4ord` package is an attempt to develop such machinery.

### Creating repeated sparse matrices

Example | Matrix | Constructor
------- | ------ | -----------
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Blank"><img src="rmd/figure/Repeated-sparse-matrices/xBlank.png" border="0" alt="link"></a> | [Blank](https://github.com/stevencarlislewalker/lme4ord/wiki/Blank) | [repSparseBlank] (https://github.com/stevencarlislewalker/lme4ord/wiki/Blank)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Identity"><img src="rmd/figure/Repeated-sparse-matrices/xIdent.png" border="0" alt="link"></a> | [Identity](https://github.com/stevencarlislewalker/lme4ord/wiki/Identity) | [repSparseIdent] (https://github.com/stevencarlislewalker/lme4ord/wiki/Identity)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Diagonal"><img src="rmd/figure/Repeated-sparse-matrices/xDiag.png" border="0" alt="link"></a> | [Diagonal](https://github.com/stevencarlislewalker/lme4ord/wiki/Diagonal) | [repSparseDiag] (https://github.com/stevencarlislewalker/lme4ord/wiki/Diagonal)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Triangular"><img src="rmd/figure/Repeated-sparse-matrices/xTri.png" border="0" alt="link"></a> | [Triangular](https://github.com/stevencarlislewalker/lme4ord/wiki/Triangular) | [repSparseTri] (https://github.com/stevencarlislewalker/lme4ord/wiki/Triangular)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Ones"><img src="rmd/figure/Repeated-sparse-matrices/xOnes.png" border="0" alt="link"></a> | [Ones](https://github.com/stevencarlislewalker/lme4ord/wiki/Ones) | [repSparseOnes] (https://github.com/stevencarlislewalker/lme4ord/wiki/Ones)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Symmetric"><img src="rmd/figure/Repeated-sparse-matrices/xSymm.png" border="0" alt="link"></a> | [Symmetric](https://github.com/stevencarlislewalker/lme4ord/wiki/Symmetric) | [repSparseSymm] (https://github.com/stevencarlislewalker/lme4ord/wiki/Symmetric)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Compound symmetry"><img src="rmd/figure/Repeated-sparse-matrices/xCompSymm.png" border="0" alt="link"></a> | [Compound symmetry](https://github.com/stevencarlislewalker/lme4ord/wiki/Compound symmetry) | [repSparseCompSymm] (https://github.com/stevencarlislewalker/lme4ord/wiki/Compound symmetry)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/One off diagonal"><img src="rmd/figure/Repeated-sparse-matrices/xOneOffDiag.png" border="0" alt="link"></a> | [One off diagonal](https://github.com/stevencarlislewalker/lme4ord/wiki/One off diagonal) | [repSparseOneOffDiag] (https://github.com/stevencarlislewalker/lme4ord/wiki/One off diagonal)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Constant variance Cholesky"><img src="rmd/figure/Repeated-sparse-matrices/xConstVarChol.png" border="0" alt="link"></a> | [Constant variance Cholesky](https://github.com/stevencarlislewalker/lme4ord/wiki/Constant variance Cholesky) | [repSparseConstVarChol] (https://github.com/stevencarlislewalker/lme4ord/wiki/Constant variance Cholesky)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Correlation matrix Cholesky"><img src="rmd/figure/Repeated-sparse-matrices/xCorMatChol.png" border="0" alt="link"></a> | [Correlation matrix Cholesky](https://github.com/stevencarlislewalker/lme4ord/wiki/Correlation matrix Cholesky) | [repSparseCorMatChol] (https://github.com/stevencarlislewalker/lme4ord/wiki/Correlation matrix Cholesky)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Structured covariance matrix"><img src="rmd/figure/Repeated-sparse-matrices/xVarWithCovariate.png" border="0" alt="link"></a> | [Structured covariance matrix](https://github.com/stevencarlislewalker/lme4ord/wiki/Structured covariance matrix) | [repSparseVarWithCovariate] (https://github.com/stevencarlislewalker/lme4ord/wiki/Structured covariance matrix)

### Combining repeated sparse matrices

Example | Operation | Function
------- | --------- | --------
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Repeated block diagonal bind"><img src="rmd/figure/Repeated-sparse-matrices/bindDiag.png" border="0" alt="link"></a> | [Repeated block diagonal bind](https://github.com/stevencarlislewalker/lme4ord/wiki/Repeated block diagonal bind) | [rep(..., type = diag)] (https://github.com/stevencarlislewalker/lme4ord/wiki/Repeated block diagonal bind)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Repeated row bind"><img src="rmd/figure/Repeated-sparse-matrices/bindRow.png" border="0" alt="link"></a> | [Repeated row bind](https://github.com/stevencarlislewalker/lme4ord/wiki/Repeated row bind) | [rep(..., type = row)] (https://github.com/stevencarlislewalker/lme4ord/wiki/Repeated row bind)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Repeated column bind"><img src="rmd/figure/Repeated-sparse-matrices/bindCol.png" border="0" alt="link"></a> | [Repeated column bind](https://github.com/stevencarlislewalker/lme4ord/wiki/Repeated column bind) | [rep(..., type = col)] (https://github.com/stevencarlislewalker/lme4ord/wiki/Repeated column bind)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Block diagonal bind"><img src="rmd/figure/Repeated-sparse-matrices/repDiag.png" border="0" alt="link"></a> | [Block diagonal bind](https://github.com/stevencarlislewalker/lme4ord/wiki/Block diagonal bind) | [bind(..., type = diag)] (https://github.com/stevencarlislewalker/lme4ord/wiki/Block diagonal bind)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Row bind"><img src="rmd/figure/Repeated-sparse-matrices/repRow.png" border="0" alt="link"></a> | [Row bind](https://github.com/stevencarlislewalker/lme4ord/wiki/Row bind) | [bind(..., type = row)] (https://github.com/stevencarlislewalker/lme4ord/wiki/Row bind)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/column bind"><img src="rmd/figure/Repeated-sparse-matrices/repCol.png" border="0" alt="link"></a> | [column bind](https://github.com/stevencarlislewalker/lme4ord/wiki/column bind) | [bind(..., type = col)] (https://github.com/stevencarlislewalker/lme4ord/wiki/column bind)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Expansive subsetting"><img src="rmd/figure/Repeated-sparse-matrices/subsetExample.png" border="0" alt="link"></a> | [Expansive subsetting](https://github.com/stevencarlislewalker/lme4ord/wiki/Expansive subsetting) | [subset] (https://github.com/stevencarlislewalker/lme4ord/wiki/Expansive subsetting)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Kronecker product"><img src="rmd/figure/Repeated-sparse-matrices/kronExample.png" border="0" alt="link"></a> | [Kronecker product](https://github.com/stevencarlislewalker/lme4ord/wiki/Kronecker product) | [kron] (https://github.com/stevencarlislewalker/lme4ord/wiki/Kronecker product)
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/Khatri-Rao product"><img src="rmd/figure/Repeated-sparse-matrices/krExample.png" border="0" alt="link"></a> | [Khatri-Rao product](https://github.com/stevencarlislewalker/lme4ord/wiki/Khatri-Rao product) | [kr] (https://github.com/stevencarlislewalker/lme4ord/wiki/Khatri-Rao product)

### Updating repeated sparse matrices

![plot of chunk update](rmd/figure/Repeated-sparse-matrices/update.png) 

Operation | Function
----------|---------
[Update repSparse object](https://github.com/stevencarlislewalker/lme4ord/wiki/update) | [update](https://github.com/stevencarlislewalker/lme4ord/wiki/update)
[Update sparseMatrix object](https://github.com/stevencarlislewalker/lme4ord/wiki/mkSparseTrans) | [mkSparseTrans](https://github.com/stevencarlislewalker/lme4ord/wiki/mkSparseTrans)
[Reset initial parameters](https://github.com/stevencarlislewalker/lme4ord/wiki/setInit) | [setInit](https://github.com/stevencarlislewalker/lme4ord/wiki/setInit)


The idea behind `lme4ord` is to provide a flexible platform (and maybe one day an API) for using `lme4` computational machinery to fit generalized linear mixed models to ecological community data.  The reason for this package is that I have found that (1) community data requires more flexibility than the standard `lme4` interface can provide but that (2) `lme4` can usually be hacked to fit the required model.  Although I am a community ecologist, it is likely that `lme4ord` is more broadly useful.   However, as a community ecologist am mostly interested in the following types of models:

1. Factor analytic and structural equation latent variable models.
2. Models with phylogenetic correlations
3. Models with spatial correlations

The package is currently organized around the `mkGeneralGlmerDevfun` function.

<img src="http://www.sciweavers.org/tex2img.php?eq=\int%20\sin%20\frac{1}{x}%20dx&bc=White&fc=Black&im=jpg&fs=12&ff=arev" align="center" border="0" alt="\int \sin \frac{1}{x} dx" width="86" height="46" />

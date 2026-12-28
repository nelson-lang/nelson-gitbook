# gpuArrayFunctions

Liste les fonctions prenant en charge gpuArray.

## 📝 Syntaxe

- c = gpuArrayFunctions()
- [c, onHost] = gpuArrayFunctions()
- gpuArrayFunctions()

## 📤 Argument de sortie

- c - une cellule colonne de vecteurs de caractères : les noms triés des fonctions qui acceptent un <b>gpuArray</b>.
- onHost - une colonne logique de la taille de <b>c</b> : vrai pour les fonctions qui rapatrient leurs arguments <b>gpuArray</b> et s'exécutent sur l'hôte.

## 📄 Description


<b>c = gpuArrayFunctions()</b> renvoie la liste des fonctions et opérateurs qui acceptent un <b>gpuArray</b>. Appeler <b>gpuArrayFunctions()</b> sans argument de sortie affiche la liste. 

La liste réunit les opérations enregistrées par le module <b>gpu\_engine</b> (builtins du périphérique et méthodes <b>@gpuArray</b>) et les fonctions génériques dont le code s'exécute sans changement sur des <b>gpuArray</b> ; elle suit donc la version courante. La plupart des fonctions calculent sur le périphérique ; quelques-unes, comme les tracés, les sorties texte, les valeurs propres complexes ou les résultats creux, rapatrient les données et s'exécutent sur l'hôte : la seconde sortie <b>onHost</b> les indique. Quand un tel appel déplace au moins 1 Mio entre l'hôte et le périphérique, un avertissement (<b>Nelson:gpuArray:hostFallback</b>) le signale, une fois par fonction et par session. Elle regroupe, entre autres : 

<b>Opérateurs</b> : plus, minus, times, rdivide, ldivide, power, mtimes, mldivide, mrdivide, mpower, uminus, transpose, ctranspose, eq, ne, lt, le, gt, ge, and, or, xor, not. 

<b>Mathématiques élément par élément</b> : abs, sqrt, exp, log, les fonctions trigonométriques et hyperboliques et leurs inversés, floor, ceil, round, fix, sign, mod, rem, gamma, gammaln, gammainc, gammaincinv, betainc, betaincinv, erf, erfinv, psi, expint, legendre, besselj, bessely, besseli, besselk. 

<b>Bit à bit</b> (entier) : bitand, bitor, bitxor, bitshift, bitcmp, bitget, bitset. 

<b>Réductions, balayages et statistiques</b> : sum, prod, mean, var, std, rms, median, mode, quantile, prctile, iqr, bounds, cov, corrcoef, cumsum, cumprod, cummax, cummin, les statistiques glissantes, normalize, rescale, rmse, mape. 

<b>Algèbre linéaire</b> : lu, chol, qr, svd, eig (symétrique), det, inv, pinv, rank, null, orth, linsolve, lsqminnorm, lscov, gsvd, expm, logm, sqrtm, les fonctions page par page (pagemtimes, pagemldivide, pagemrdivide, pagesvd, pagepinv, pageinv), et les solveurs itératifs pcg, gmres, bicg, bicgstab, cgs, qmr, lsqr, tfqmr. 

<b>Signal et interpolation</b> : fft, ifft, conv, conv2, convn, filter, filter2, xcorr, interp1, interp2, interp3, interpn, spline, pchip, makima, polyfit, polyval, trapz, cumtrapz. 

<b>Forme, ensembles et outils de données</b> : reshape, permute, flip, circshift, repmat, cat, sort, sortrows, unique, ismember, union, intersect, setdiff, find, trimdata, paddata, fillmissing, rmmissing, ismissing, anynan, numunique, isuniform. 

<b>Constructeurs</b> : zéros, ones, eye, nan, inf, true, false, rand, randn, createArray (via les formes <b>'gpuArray'</b> / <b>'like'</b>), et linspace / colon à partir d'une borne gpuArray. 

Les données sont transférées avec <b>gpuArray</b> et <b>gather</b> ; utilisez <b>arrayfun</b> pour exécuter une expression élément par élément fusionnée sur le périphérique.

## 💡 Exemple



```matlab
c = gpuArrayFunctions();
numel(c)
gpuArrayFunctions()
```


## 🔗 Voir aussi

[gpuArray](../gpu_engine/gpuArray.md), [gather](../gpu_engine/gather.md), [isgpuarray](../gpu_engine/isgpuarray.md), [canUseGPU](../gpu_engine/canUseGPU.md), [gpuDevice](../gpu_engine/gpuDevice.md), [plus](../operators/plus.md), [minus](../operators/minus.md), [times](../operators/times.md), [rdivide](../operators/rdivide.md), [mtimes](../operators/mtimes.md), [power](../operators/power.md), [uminus](../operators/uminus.md), [mldivide](../operators/mldivide.md), [transpose](../operators/transpose.md), [ctranspose](../operators/ctranspose.md), [horzcat](../operators/horzcat.md), [vertcat](../operators/vertcat.md), [cat](../operators/cat.md), [colon](../operators/colon.md), [eq](../operators/eq.md), [ne](../operators/ne.md), [lt](../operators/lt.md), [le](../operators/le.md), [gt](../operators/gt.md), [ge](../operators/ge.md), [and](../operators/and.md), [or](../operators/or.md), [not](../operators/not.md), [any](../operators/any.md), [all](../operators/all.md), [bitand](../operators/bitand.md), [bitor](../operators/bitor.md), [bitxor](../operators/bitxor.md), [sin](../trigonometric_functions/sin.md), [cos](../trigonometric_functions/cos.md), [tan](../trigonometric_functions/tan.md), [sinh](../trigonometric_functions/sinh.md), [cosh](../trigonometric_functions/cosh.md), [tanh](../trigonometric_functions/tanh.md), [asin](../trigonometric_functions/asin.md), [acos](../trigonometric_functions/acos.md), [atan](../trigonometric_functions/atan.md), [atan2](../trigonometric_functions/atan2.md), [sum](../data_analysis/sum.md), [prod](../data_analysis/prod.md), [max](../data_analysis/max.md), [min](../data_analysis/min.md), [cumsum](../data_analysis/cumsum.md), [cumprod](../data_analysis/cumprod.md), [cummax](../data_analysis/cummax.md), [cummin](../data_analysis/cummin.md), [sort](../data_analysis/sort.md), [dot](../special_functions/dot.md), [cross](../special_functions/cross.md), [isreal](../types/isreal.md), [xor](../logical/xor.md), [true](../logical/true.md), [false](../logical/false.md), [zeros](../constructors_functions/zeros.md), [ones](../constructors_functions/ones.md), [eye](../constructors_functions/eye.md), [rand](../random/rand.md), [randn](../random/randn.md), [fft](../fftw/fft.md), [ifft](../fftw/ifft.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |
| 2.0.0   | la liste inclut aussi les fonctions génériques qui acceptent des gpuArray |

<!--
## 👤 Auteur

Allan CORNET
-->

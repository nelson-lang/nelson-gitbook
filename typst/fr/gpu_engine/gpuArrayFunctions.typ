#import "nelson_help.typ": *

= gpuArrayFunctions <gpu_engine:gpuArrayFunctions>

Liste les fonctions prenant en charge gpuArray.

== Syntaxe

- #raw("c = gpuArrayFunctions()");
- #raw("[c, onHost] = gpuArrayFunctions()");
- #raw("gpuArrayFunctions()");

== Argument de sortie

/ c: une cellule colonne de vecteurs de caractères : les noms triés des fonctions qui acceptent un #strong[gpuArray];.
/ onHost: une colonne logique de la taille de #strong[c]; : vrai pour les fonctions qui rapatrient leurs arguments #strong[gpuArray]; et s'exécutent sur l'hôte.

== Description

#strong[c \= gpuArrayFunctions()]; renvoie la liste des fonctions et opérateurs qui acceptent un #strong[gpuArray];. Appeler #strong[gpuArrayFunctions()]; sans argument de sortie affiche la liste.

 La liste réunit les opérations enregistrées par le module #strong[gpu\_engine]; (builtins du périphérique et méthodes #strong[\@gpuArray];) et les fonctions génériques dont le code s'exécute sans changement sur des #strong[gpuArray]; ; elle suit donc la version courante. La plupart des fonctions calculent sur le périphérique ; quelques-unes, comme les tracés, les sorties texte, les valeurs propres complexes ou les résultats creux, rapatrient les données et s'exécutent sur l'hôte : la seconde sortie #strong[onHost]; les indique. Quand un tel appel déplace au moins 1 Mio entre l'hôte et le périphérique, un avertissement (#strong[Nelson:gpuArray:hostFallback];) le signale, une fois par fonction et par session. Elle regroupe, entre autres :

 #strong[Opérateurs]; : plus, minus, times, rdivide, ldivide, power, mtimes, mldivide, mrdivide, mpower, uminus, transpose, ctranspose, eq, ne, lt, le, gt, ge, and, or, xor, not.

 #strong[Mathématiques élément par élément]; : abs, sqrt, exp, log, les fonctions trigonométriques et hyperboliques et leurs inversés, floor, ceil, round, fix, sign, mod, rem, gamma, gammaln, gammainc, gammaincinv, betainc, betaincinv, erf, erfinv, psi, expint, legendre, besselj, bessely, besseli, besselk.

 #strong[Bit à bit]; (entier) : bitand, bitor, bitxor, bitshift, bitcmp, bitget, bitset.

 #strong[Réductions, balayages et statistiques]; : sum, prod, mean, var, std, rms, median, mode, quantile, prctile, iqr, bounds, cov, corrcoef, cumsum, cumprod, cummax, cummin, les statistiques glissantes, normalize, rescale, rmse, mape.

 #strong[Algèbre linéaire]; : lu, chol, qr, svd, eig (symétrique), det, inv, pinv, rank, null, orth, linsolve, lsqminnorm, lscov, gsvd, expm, logm, sqrtm, les fonctions page par page (pagemtimes, pagemldivide, pagemrdivide, pagesvd, pagepinv, pageinv), et les solveurs itératifs pcg, gmres, bicg, bicgstab, cgs, qmr, lsqr, tfqmr.

 #strong[Signal et interpolation]; : fft, ifft, conv, conv2, convn, filter, filter2, xcorr, interp1, interp2, interp3, interpn, spline, pchip, makima, polyfit, polyval, trapz, cumtrapz.

 #strong[Forme, ensembles et outils de données]; : reshape, permute, flip, circshift, repmat, cat, sort, sortrows, unique, ismember, union, intersect, setdiff, find, trimdata, paddata, fillmissing, rmmissing, ismissing, anynan, numunique, isuniform.

 #strong[Constructeurs]; : zéros, ones, eye, nan, inf, true, false, rand, randn, createArray (via les formes #strong['gpuArray']; \/ #strong['like'];), et linspace \/ colon à partir d'une borne gpuArray.

 Les données sont transférées avec #strong[gpuArray]; et #strong[gather]; ; utilisez #strong[arrayfun]; pour exécuter une expression élément par élément fusionnée sur le périphérique.


== Exemple

``````matlab
c = gpuArrayFunctions();
numel(c)
gpuArrayFunctions()
``````


== Voir aussi

#nlink(<gpu_engine:gpuArray>)[gpuArray];, #nlink(<gpu_engine:gather>)[gather];, #nlink(<gpu_engine:isgpuarray>)[isgpuarray];, #nlink(<gpu_engine:canUseGPU>)[canUseGPU];, #nlink(<gpu_engine:gpuDevice>)[gpuDevice];, #nlink(<operators:plus>)[plus];, #nlink(<operators:minus>)[minus];, #nlink(<operators:times>)[times];, #nlink(<operators:rdivide>)[rdivide];, #nlink(<operators:mtimes>)[mtimes];, #nlink(<operators:power>)[power];, #nlink(<operators:uminus>)[uminus];, #nlink(<operators:mldivide>)[mldivide];, #nlink(<operators:transpose>)[transpose];, #nlink(<operators:ctranspose>)[ctranspose];, #nlink(<operators:horzcat>)[horzcat];, #nlink(<operators:vertcat>)[vertcat];, #nlink(<operators:cat>)[cat];, #nlink(<operators:colon>)[colon];, #nlink(<operators:eq>)[eq];, #nlink(<operators:ne>)[ne];, #nlink(<operators:lt>)[lt];, #nlink(<operators:le>)[le];, #nlink(<operators:gt>)[gt];, #nlink(<operators:ge>)[ge];, #nlink(<operators:and>)[and];, #nlink(<operators:or>)[or];, #nlink(<operators:not>)[not];, #nlink(<operators:any>)[any];, #nlink(<operators:all>)[all];, #nlink(<operators:bitand>)[bitand];, #nlink(<operators:bitor>)[bitor];, #nlink(<operators:bitxor>)[bitxor];, #nlink(<trigonometric_functions:sin>)[sin];, #nlink(<trigonometric_functions:cos>)[cos];, #nlink(<trigonometric_functions:tan>)[tan];, #nlink(<trigonometric_functions:sinh>)[sinh];, #nlink(<trigonometric_functions:cosh>)[cosh];, #nlink(<trigonometric_functions:tanh>)[tanh];, #nlink(<trigonometric_functions:asin>)[asin];, #nlink(<trigonometric_functions:acos>)[acos];, #nlink(<trigonometric_functions:atan>)[atan];, #nlink(<trigonometric_functions:atan2>)[atan2];, #nlink(<data_analysis:sum>)[sum];, #nlink(<data_analysis:prod>)[prod];, #nlink(<data_analysis:max>)[max];, #nlink(<data_analysis:min>)[min];, #nlink(<data_analysis:cumsum>)[cumsum];, #nlink(<data_analysis:cumprod>)[cumprod];, #nlink(<data_analysis:cummax>)[cummax];, #nlink(<data_analysis:cummin>)[cummin];, #nlink(<data_analysis:sort>)[sort];, #nlink(<special_functions:dot>)[dot];, #nlink(<special_functions:cross>)[cross];, #nlink(<types:isreal>)[isreal];, #nlink(<logical:xor>)[xor];, #nlink(<logical:true>)[true];, #nlink(<logical:false>)[false];, #nlink(<constructors_functions:zeros>)[zeros];, #nlink(<constructors_functions:ones>)[ones];, #nlink(<constructors_functions:eye>)[eye];, #nlink(<random:rand>)[rand];, #nlink(<random:randn>)[randn];, #nlink(<fftw:fft>)[fft];, #nlink(<fftw:ifft>)[ifft];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
  [2.0.0], [la liste inclut aussi les fonctions génériques qui acceptent des gpuArray],
)

// Auteur: Allan CORNET

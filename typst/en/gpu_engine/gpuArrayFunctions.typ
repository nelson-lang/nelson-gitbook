#import "nelson_help.typ": *

= gpuArrayFunctions <gpu_engine:gpuArrayFunctions>

List the functions that support gpuArray.

== Syntax

- #raw("c = gpuArrayFunctions()");
- #raw("[c, onHost] = gpuArrayFunctions()");
- #raw("gpuArrayFunctions()");

== Output argument

/ c: a column cell of character vectors: the sorted names of the functions that accept a #strong[gpuArray];.
/ onHost: a logical column, the size of #strong[c];: true for the functions that gather their #strong[gpuArray]; arguments and run on the host.

== Description

#strong[c \= gpuArrayFunctions()]; returns the list of functions and operators that accept a #strong[gpuArray];. Calling #strong[gpuArrayFunctions()]; without an output argument displays the list.

 The list joins the operations registered by the #strong[gpu\_engine]; module (device builtins and #strong[\@gpuArray]; methods) and the generic functions whose code runs unchanged on #strong[gpuArray]; inputs, so it follows the current build. Most functions compute on the device; a few, such as plots, text output, complex eigenvalues or sparse results, gather the data and run on the host: the second output #strong[onHost]; tells them. When such a call moves at least 1 MiB between host and device, a warning (#strong[Nelson:gpuArray:hostFallback];) says so, once per function and per session. It groups, among others:

 #strong[Operators];: plus, minus, times, rdivide, ldivide, power, mtimes, mldivide, mrdivide, mpower, uminus, transpose, ctranspose, eq, ne, lt, le, gt, ge, and, or, xor, not.

 #strong[Element-wise math];: abs, sqrt, exp, log, the trigonometric and hyperbolic functions and their inverses, floor, ceil, round, fix, sign, mod, rem, gamma, gammaln, gammainc, gammaincinv, betainc, betaincinv, erf, erfinv, psi, expint, legendre, besselj, bessely, besseli, besselk.

 #strong[Bitwise]; (integer): bitand, bitor, bitxor, bitshift, bitcmp, bitget, bitset.

 #strong[Reductions, scans and statistics];: sum, prod, mean, var, std, rms, median, mode, quantile, prctile, iqr, bounds, cov, corrcoef, cumsum, cumprod, cummax, cummin, the moving statistics, normalize, rescale, rmse, mape.

 #strong[Linear algebra];: lu, chol, qr, svd, eig (symmetric), det, inv, pinv, rank, null, orth, linsolve, lsqminnorm, lscov, gsvd, expm, logm, sqrtm, the page-wise functions (pagemtimes, pagemldivide, pagemrdivide, pagesvd, pagepinv, pageinv), and the iterative solvers pcg, gmres, bicg, bicgstab, cgs, qmr, lsqr, tfqmr.

 #strong[Signal and interpolation];: fft, ifft, conv, conv2, convn, filter, filter2, xcorr, interp1, interp2, interp3, interpn, spline, pchip, makima, polyfit, polyval, trapz, cumtrapz.

 #strong[Shape, sets and data tools];: reshape, permute, flip, circshift, repmat, cat, sort, sortrows, unique, ismember, union, intersect, setdiff, find, trimdata, paddata, fillmissing, rmmissing, ismissing, anynan, numunique, isuniform.

 #strong[Constructors];: zeros, ones, eye, nan, inf, true, false, rand, randn, createArray (through the #strong['gpuArray']; \/ #strong['like']; forms), and linspace \/ colon from a gpuArray endpoint.

 Data is moved with #strong[gpuArray]; and #strong[gather];; use #strong[arrayfun]; to run a fused element-wise expression on the device.


== Example

``````matlab
c = gpuArrayFunctions();
numel(c)
gpuArrayFunctions()
``````


== See also

#nlink(<gpu_engine:gpuArray>)[gpuArray];, #nlink(<gpu_engine:gather>)[gather];, #nlink(<gpu_engine:isgpuarray>)[isgpuarray];, #nlink(<gpu_engine:canUseGPU>)[canUseGPU];, #nlink(<gpu_engine:gpuDevice>)[gpuDevice];, #nlink(<operators:plus>)[plus];, #nlink(<operators:minus>)[minus];, #nlink(<operators:times>)[times];, #nlink(<operators:rdivide>)[rdivide];, #nlink(<operators:mtimes>)[mtimes];, #nlink(<operators:power>)[power];, #nlink(<operators:uminus>)[uminus];, #nlink(<operators:mldivide>)[mldivide];, #nlink(<operators:transpose>)[transpose];, #nlink(<operators:ctranspose>)[ctranspose];, #nlink(<operators:horzcat>)[horzcat];, #nlink(<operators:vertcat>)[vertcat];, #nlink(<operators:cat>)[cat];, #nlink(<operators:colon>)[colon];, #nlink(<operators:eq>)[eq];, #nlink(<operators:ne>)[ne];, #nlink(<operators:lt>)[lt];, #nlink(<operators:le>)[le];, #nlink(<operators:gt>)[gt];, #nlink(<operators:ge>)[ge];, #nlink(<operators:and>)[and];, #nlink(<operators:or>)[or];, #nlink(<operators:not>)[not];, #nlink(<operators:any>)[any];, #nlink(<operators:all>)[all];, #nlink(<operators:bitand>)[bitand];, #nlink(<operators:bitor>)[bitor];, #nlink(<operators:bitxor>)[bitxor];, #nlink(<trigonometric_functions:sin>)[sin];, #nlink(<trigonometric_functions:cos>)[cos];, #nlink(<trigonometric_functions:tan>)[tan];, #nlink(<trigonometric_functions:sinh>)[sinh];, #nlink(<trigonometric_functions:cosh>)[cosh];, #nlink(<trigonometric_functions:tanh>)[tanh];, #nlink(<trigonometric_functions:asin>)[asin];, #nlink(<trigonometric_functions:acos>)[acos];, #nlink(<trigonometric_functions:atan>)[atan];, #nlink(<trigonometric_functions:atan2>)[atan2];, #nlink(<data_analysis:sum>)[sum];, #nlink(<data_analysis:prod>)[prod];, #nlink(<data_analysis:max>)[max];, #nlink(<data_analysis:min>)[min];, #nlink(<data_analysis:cumsum>)[cumsum];, #nlink(<data_analysis:cumprod>)[cumprod];, #nlink(<data_analysis:cummax>)[cummax];, #nlink(<data_analysis:cummin>)[cummin];, #nlink(<data_analysis:sort>)[sort];, #nlink(<special_functions:dot>)[dot];, #nlink(<special_functions:cross>)[cross];, #nlink(<types:isreal>)[isreal];, #nlink(<logical:xor>)[xor];, #nlink(<logical:true>)[true];, #nlink(<logical:false>)[false];, #nlink(<constructors_functions:zeros>)[zeros];, #nlink(<constructors_functions:ones>)[ones];, #nlink(<constructors_functions:eye>)[eye];, #nlink(<random:rand>)[rand];, #nlink(<random:randn>)[randn];, #nlink(<fftw:fft>)[fft];, #nlink(<fftw:ifft>)[ifft];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
  [2.0.0], [the list also includes generic functions that run on gpuArray inputs],
)

// Author: Allan CORNET

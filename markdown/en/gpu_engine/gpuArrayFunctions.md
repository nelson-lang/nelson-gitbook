# gpuArrayFunctions

List the functions that support gpuArray.

## 📝 Syntax

- c = gpuArrayFunctions()
- [c, onHost] = gpuArrayFunctions()
- gpuArrayFunctions()

## 📤 Output argument

- c - a column cell of character vectors: the sorted names of the functions that accept a <b>gpuArray</b>.
- onHost - a logical column, the size of <b>c</b>: true for the functions that gather their <b>gpuArray</b> arguments and run on the host.

## 📄 Description


<b>c = gpuArrayFunctions()</b> returns the list of functions and operators that accept a <b>gpuArray</b>. Calling <b>gpuArrayFunctions()</b> without an output argument displays the list. 

The list joins the operations registered by the <b>gpu\_engine</b> module (device builtins and <b>@gpuArray</b> methods) and the generic functions whose code runs unchanged on <b>gpuArray</b> inputs, so it follows the current build. Most functions compute on the device; a few, such as plots, text output, complex eigenvalues or sparse results, gather the data and run on the host: the second output <b>onHost</b> tells them. When such a call moves at least 1 MiB between host and device, a warning (<b>Nelson:gpuArray:hostFallback</b>) says so, once per function and per session. It groups, among others: 

<b>Operators</b>: plus, minus, times, rdivide, ldivide, power, mtimes, mldivide, mrdivide, mpower, uminus, transpose, ctranspose, eq, ne, lt, le, gt, ge, and, or, xor, not. 

<b>Element-wise math</b>: abs, sqrt, exp, log, the trigonometric and hyperbolic functions and their inverses, floor, ceil, round, fix, sign, mod, rem, gamma, gammaln, gammainc, gammaincinv, betainc, betaincinv, erf, erfinv, psi, expint, legendre, besselj, bessely, besseli, besselk. 

<b>Bitwise</b> (integer): bitand, bitor, bitxor, bitshift, bitcmp, bitget, bitset. 

<b>Reductions, scans and statistics</b>: sum, prod, mean, var, std, rms, median, mode, quantile, prctile, iqr, bounds, cov, corrcoef, cumsum, cumprod, cummax, cummin, the moving statistics, normalize, rescale, rmse, mape. 

<b>Linear algebra</b>: lu, chol, qr, svd, eig (symmetric), det, inv, pinv, rank, null, orth, linsolve, lsqminnorm, lscov, gsvd, expm, logm, sqrtm, the page-wise functions (pagemtimes, pagemldivide, pagemrdivide, pagesvd, pagepinv, pageinv), and the iterative solvers pcg, gmres, bicg, bicgstab, cgs, qmr, lsqr, tfqmr. 

<b>Signal and interpolation</b>: fft, ifft, conv, conv2, convn, filter, filter2, xcorr, interp1, interp2, interp3, interpn, spline, pchip, makima, polyfit, polyval, trapz, cumtrapz. 

<b>Shape, sets and data tools</b>: reshape, permute, flip, circshift, repmat, cat, sort, sortrows, unique, ismember, union, intersect, setdiff, find, trimdata, paddata, fillmissing, rmmissing, ismissing, anynan, numunique, isuniform. 

<b>Constructors</b>: zeros, ones, eye, nan, inf, true, false, rand, randn, createArray (through the <b>'gpuArray'</b> / <b>'like'</b> forms), and linspace / colon from a gpuArray endpoint. 

Data is moved with <b>gpuArray</b> and <b>gather</b>; use <b>arrayfun</b> to run a fused element-wise expression on the device.

## 💡 Example



```matlab
c = gpuArrayFunctions();
numel(c)
gpuArrayFunctions()
```


## 🔗 See also

[gpuArray](../gpu_engine/gpuArray.md), [gather](../gpu_engine/gather.md), [isgpuarray](../gpu_engine/isgpuarray.md), [canUseGPU](../gpu_engine/canUseGPU.md), [gpuDevice](../gpu_engine/gpuDevice.md), [plus](../operators/plus.md), [minus](../operators/minus.md), [times](../operators/times.md), [rdivide](../operators/rdivide.md), [mtimes](../operators/mtimes.md), [power](../operators/power.md), [uminus](../operators/uminus.md), [mldivide](../operators/mldivide.md), [transpose](../operators/transpose.md), [ctranspose](../operators/ctranspose.md), [horzcat](../operators/horzcat.md), [vertcat](../operators/vertcat.md), [cat](../operators/cat.md), [colon](../operators/colon.md), [eq](../operators/eq.md), [ne](../operators/ne.md), [lt](../operators/lt.md), [le](../operators/le.md), [gt](../operators/gt.md), [ge](../operators/ge.md), [and](../operators/and.md), [or](../operators/or.md), [not](../operators/not.md), [any](../operators/any.md), [all](../operators/all.md), [bitand](../operators/bitand.md), [bitor](../operators/bitor.md), [bitxor](../operators/bitxor.md), [sin](../trigonometric_functions/sin.md), [cos](../trigonometric_functions/cos.md), [tan](../trigonometric_functions/tan.md), [sinh](../trigonometric_functions/sinh.md), [cosh](../trigonometric_functions/cosh.md), [tanh](../trigonometric_functions/tanh.md), [asin](../trigonometric_functions/asin.md), [acos](../trigonometric_functions/acos.md), [atan](../trigonometric_functions/atan.md), [atan2](../trigonometric_functions/atan2.md), [sum](../data_analysis/sum.md), [prod](../data_analysis/prod.md), [max](../data_analysis/max.md), [min](../data_analysis/min.md), [cumsum](../data_analysis/cumsum.md), [cumprod](../data_analysis/cumprod.md), [cummax](../data_analysis/cummax.md), [cummin](../data_analysis/cummin.md), [sort](../data_analysis/sort.md), [dot](../special_functions/dot.md), [cross](../special_functions/cross.md), [isreal](../types/isreal.md), [xor](../logical/xor.md), [true](../logical/true.md), [false](../logical/false.md), [zeros](../constructors_functions/zeros.md), [ones](../constructors_functions/ones.md), [eye](../constructors_functions/eye.md), [rand](../random/rand.md), [randn](../random/randn.md), [fft](../fftw/fft.md), [ifft](../fftw/ifft.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |
| 2.0.0   | the list also includes generic functions that run on gpuArray inputs |

<!--
## 👤 Author

Allan CORNET
-->

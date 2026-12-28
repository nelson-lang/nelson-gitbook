#import "nelson_help.typ": *

= gpuArray <gpu_engine:gpuArray>

Copy an array to the GPU device.

== Syntax

- #raw("G = gpuArray(A)");

== Input argument

/ A: a real, logical, complex or small-integer numeric array.

== Output argument

/ G: a gpuArray stored on the device.

== Description

#strong[G \= gpuArray(A)]; copies the array #strong[A]; to the GPU and returns a #strong[gpuArray]; object. Operations on #strong[G]; run on the device; use #strong[gather]; to bring the result back to the host.

 The device stores data in single precision: a #strong[double]; input is downcast to #strong[single];, with a warning (#strong[Nelson:gpuArray:doubleToSingle];, once per session) when its values are not exact in single precision; #strong[warning('off', 'Nelson:gpuArray:doubleToSingle')]; turns it off. Sums, #strong[var];, #strong[std];, #strong[cumsum]; and #strong[A\\b]; keep their digits in single precision: #strong[var]; and #strong[std]; use the deviations from the mean, #strong[cumsum]; carries a running error term, and #strong[A\\b]; refines its solution with a residual computed in extended precision. Real, #strong[logical];, complex and sparse inputs are supported.

 A sparse matrix stays sparse on the device, stored by compressed rows in single precision (#strong[issparse(G)]; is true; #strong[gather]; returns the host sparse matrix). On the device: #strong[S \* X]; and #strong[X \* S]; with a dense #strong[X];, #strong[transpose]; and #strong[ctranspose];, #strong[full];, #strong[sparse(G)]; for a dense gpuArray, #strong[nnz];, #strong[nonzeros];, #strong[find];, #strong[sum];, #strong[norm(S, 1)];, #strong[norm(S, inf)];, #strong[norm(S, 'fro')];, #strong[diag];, #strong[spfun];, products and quotients by a scalar and the element-wise functions that keep zeros (#strong[abs];, #strong[sqrt];, #strong[round];, #strong[sin];...). Between two sparse matrices, on the device too: #strong[+];, #strong[-];, #strong[.\*];, #strong[max];, #strong[min];, #strong[S \* S]; (so #strong[S^k];), #strong[kron];, concatenation (#strong[\[S, T\]];, #strong[\[S; T\]];, #strong[cat];; a dense operand is made sparse first), #strong[isequal];. Also on the device: #strong[S(i, j)]; with any subscripts (colon, scalars, index vectors, logical masks), #strong[tril];, #strong[triu];, #strong[reshape];, #strong[spones];, #strong[max(S, \[\], dim)];, #strong[min];, #strong[bounds];, #strong[trace];, #strong[isdiag];, #strong[istril];, #strong[istriu];, #strong[isbanded];, #strong[issymmetric];, #strong[ishermitian];, and #strong[sparse(i, j, v, m, n)]; from gpuArray vectors (repeated entries are summed). An element-wise function that does not keep zeros (#strong[cos];, #strong[exp];, #strong[S + 1];...) works on the dense form: #strong[S + c]; and #strong[S - c]; give a dense result, the others a sparse one. #strong[pcg];, #strong[bicgstab];, #strong[cgs];, #strong[bicg];, #strong[qmr];, #strong[gmres];, #strong[minres]; #strong[lsqr]; and #strong[lsmr]; run their iterations on the device (a function handle is called with #strong['notransp']; or #strong['transp']; where the host solver does so), with a diagonal preconditioner applied there; #strong[normest]; also runs there. #strong[speye];, #strong[sprand];, #strong[sprandn]; and #strong[sprandsym]; accept #strong['like', G];. A sparse #strong[A \\ b];, #strong[svds];, assignment and the remaining functions run on the host and the result comes back to the device; a warning (#strong[Nelson:gpuArray:sparseOnHost];) says so once per function.

 A real input gives a real result, so that no value has to be read back from the device: #strong[sqrt(G)];, #strong[log(G)];, #strong[asin(G)]; or #strong[G.^y]; return #strong[NaN]; for an element outside the real domain. Call the function on #strong[complex(G)]; to get the complex result.

 The small integer classes #strong[int8];, #strong[uint8];, #strong[int16]; and #strong[uint16]; are preserved: their values are exact in single precision, arithmetic saturates to the class range and #strong[gather]; returns the original class.

 #strong[int32]; and #strong[uint32]; are also preserved (stored as raw 32-bit integer bits): round-trip, saturating #strong[+];, #strong[-];, #strong[.\*];, #strong[.\/];, #strong[.\\];, unary minus, #strong[abs];, #strong[max];\/#strong[min]; (element-wise and reductions), #strong[sum];, #strong[prod];, #strong[mean];, #strong[cumsum];, #strong[cumprod];, #strong[sort];, #strong[find];, integer power (#strong[.^]; with a non-negative exponent), relational operators and the reshaping\/indexing operations are supported. Operations that have no integer meaning (the transcendental elementwise math functions) raise a clear error. The 64-bit integer classes are not supported.

 Element-wise operators and two-input functions (#strong[+];, #strong[-];, #strong[.\*];, #strong[.\/];, #strong[.^];, relational and logical operators, #strong[max];, #strong[min];, #strong[atan2];, #strong[hypot];, #strong[mod];, #strong[rem];, bitwise functions) apply implicit expansion: a dimension of length 1 is repeated to match the other operand, for example #strong[G - mean(G)]; or a column plus a row.

 Element-wise operations are not run one by one: a chain such as #strong[sum(G .\* H + 1)]; is recorded and compiled into a single kernel when its value is needed (displayed, gathered, indexed, or used by a function that needs it in memory). Reductions and functions of several outputs that read the same inputs share one kernel too. The results are those of the separate operations.

 A square #strong[A \\ b];, #strong[b \/ A];, #strong[linsolve];, #strong[lu]; or #strong[inv]; of order 256 or more runs where it is faster on this computer: on the device, or on the host in double precision (single for #strong[lu];) with the result sent back to the device. The choice is measured once per device and kept in the disk cache (see #strong[gpuDevice];).

 #strong[single];, #strong[double];, #strong[logical];, #strong[int8];, #strong[uint8];, #strong[int16];, #strong[uint16];, #strong[int32];, #strong[uint32]; and #strong[cast]; convert a gpuArray on the device: values are rounded to the nearest integer (halves away from zero), saturated to the class range, and #strong[NaN]; becomes 0. #strong[double]; returns a single precision gpuArray, as the device has no double storage. Converting #strong[NaN]; or complex values to #strong[logical];, complex values to an integer class, and any value to a 64-bit integer class raises an error.

 #strong[arrayfun]; on a gpuArray compiles the function into one kernel. An anonymous function with an expression body is supported, and so is a function of the path given by its handle or its name: its local scalar variables, #strong[if];\/#strong[elseif];\/#strong[else];, #strong[while];, #strong[for]; over a range #strong[a:b]; or #strong[a:s:b];, #strong[break];, #strong[continue];, #strong[return];, several outputs, the constants #strong[pi];, #strong[eps];, #strong[Inf];, #strong[NaN];, and #strong[rand];\/#strong[randn]; with a stream private to each element. A construct the kernel cannot run (indexing, #strong[switch];, a call to another function...) is an error that names it. #strong[pagefun]; applies a function to every page; #strong[parallel.gpu.WGSLKernel]; runs a kernel written in WGSL.

 The constructors accept a class name before #strong['gpuArray']; (#strong[zeros(3, 'single', 'gpuArray')];) and exist as static forms: #strong[gpuArray.zeros];, #strong[ones];, #strong[eye];, #strong[rand];, #strong[randn];, #strong[randi];, #strong[randperm];, #strong[nan];, #strong[inf];, #strong[true];, #strong[false];, #strong[linspace];, #strong[logspace]; and #strong[colon];. #strong[gpurng]; controls the random stream, #strong[existsOnGPU]; tests a value and #strong[gpuDeviceTable]; lists the device.

 A compatible GPU is required (see #strong[canUseGPU];).

 A device array can also be created directly with #strong[zeros(sz, 'gpuArray')]; \/ #strong[ones(sz, 'gpuArray')];, or with the #strong['like']; form #strong[zeros(sz, 'like', G)]; where #strong[G]; is a gpuArray.


== Example

``````matlab
A = single(rand(1000));
G = gpuArray(A);
R = gather(G .* G + sqrt(G));
class(G)
``````


== See also

#nlink(<gpu_engine:gather>)[gather];, #nlink(<gpu_engine:isgpuarray>)[isgpuarray];, #nlink(<gpu_engine:canUseGPU>)[canUseGPU];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET

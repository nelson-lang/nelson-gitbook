#import "nelson_help.typ": *

= pagefun <gpu_engine:pagefun>

Apply a function to every page of gpuArray inputs.

== Syntax

- #raw("Y = pagefun(f, A)");
- #raw("Y = pagefun(f, A, B, ...)");
- #raw("[Y1, Y2] = pagefun(f, A, ...)");

== Input argument

/ f: a function handle, or its name.
/ A, B: arrays whose first two dimensions are the pages; the other dimensions count the pages and may be 1 to repeat a page.

== Output argument

/ Y: the results of f, stacked along the third and following dimensions.

== Description

#strong[pagefun]; applies #strong[f]; to every 2-D page of its inputs. The page functions (#strong[mtimes];, #strong[mldivide];, #strong[mrdivide];, #strong[inv];, #strong[transpose];, #strong[ctranspose];) and the element-wise functions (#strong[plus];, #strong[times];, #strong[abs];, #strong[exp];...) run on all the pages at once on the device. Any other handle, including an anonymous function, runs page by page.

 Pages of the solvers and of #strong[inv]; may have up to 16 rows (and 16 columns of the right-hand side) on the device; larger pages run one device call per page.


== Example

``````matlab
if canUseGPU()
  A = gpuArray(rand(3, 3, 100, 'single') + 3 * eye(3, 'single'));
  B = gpuArray(rand(3, 2, 100, 'single'));
  X = pagefun(@mldivide, A, B);
  S = pagefun(@(p) sum(p(:)), A);
end
``````


== See also

#nlink(<gpu_engine:gpuArray>)[gpuArray];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET

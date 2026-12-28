#import "nelson_help.typ": *

= createArray <constructors_functions:createArray>

Create an array filled with a value.

== Syntax

- #raw("A = createArray(n)");
- #raw("A = createArray(sz1, ..., szN)");
- #raw("A = createArray(sz)");
- #raw("A = createArray(..., classname)");
- #raw("A = createArray(..., 'like', p)");
- #raw("A = createArray(..., 'FillValue', v)");

== Input argument

/ n, sz1, ..., szN, sz: size: n gives n-by-n, a list of sizes or a size vector. Negative sizes become 0.
/ classname: class of the result: a numeric class, #strong['logical'];, #strong['char'];, #strong['string']; or #strong['cell'];.
/ p: prototype given with #strong['like'];: the result has its class, complexity and gpuArray location.
/ FillValue: value of every element. Default: 0, #strong[false];, #strong[char(0)];, a missing string or an empty cell.

== Output argument

/ A: the new array.

== Description

#strong[A \= createArray(sz)]; returns an array of zeros of size #strong[sz];.

 The class comes from #strong[classname];, from the prototype given with #strong['like'];, or else from #strong[FillValue];. When a class is given, #strong[FillValue]; is converted to it, with saturation for integer classes.


== Example

``````matlab
createArray(2, 3)
createArray(1, 3, 'int8', 'FillValue', 300)
createArray(1, 2, 'FillValue', "x")
``````


== See also

#nlink(<constructors_functions:zeros>)[zeros];, #nlink(<constructors_functions:ones>)[ones];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET

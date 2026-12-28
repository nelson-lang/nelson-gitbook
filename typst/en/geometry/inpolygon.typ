#import "nelson_help.typ": *

= inpolygon <geometry:inpolygon>

Points inside or on the edge of a polygon.

== Syntax

- #raw("in = inpolygon(xq, yq, xv, yv)");
- #raw("[in, on] = inpolygon(xq, yq, xv, yv)");

== Input argument

/ xq, yq: coordinates of the query points: arrays of the same size.
/ xv, yv: polygon vertices. #strong[NaN]; separates several loops.

== Output argument

/ in: logical array: #strong[true]; for points inside or on the edge.
/ on: logical array: #strong[true]; for points on the edge.

== Description

#strong[\[in, on\] \= inpolygon(xq, yq, xv, yv)]; tests each query point against the polygon. The polygon is closed automatically.

 Loops separated by #strong[NaN]; are combined with the even-odd rule, so a loop inside another one makes a hole.


== Example

``````matlab
xv = [0 1 1 0];
yv = [0 0 1 1];
[in, on] = inpolygon([0.5 2 1], [0.5 2 0.5], xv, yv)
``````


== See also

#nlink(<geometry:polyarea>)[polyarea];, #nlink(<geometry:polyshape>)[polyshape];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET

#import "../nelson_help.typ": *

= freqspace <signal_processing:4_digital_filters.freqspace>

Frequency spacing for frequency responses.

== Syntax

- #raw("f = freqspace(n)");
- #raw("f = freqspace(n, 'whole')");
- #raw("[f1, f2] = freqspace(n)");
- #raw("[f1, f2] = freqspace([m n])");
- #raw("[x, y] = freqspace(..., 'meshgrid')");

== Input argument

/ n: number of points: a positive scalar, or #strong[\[m n\]]; for a 2-D response.
/ 'whole': returns #strong[n]; points around the whole unit circle.
/ 'meshgrid': returns 2-D grids instead of vectors.

== Output argument

/ f: normalized frequencies, 1 being the Nyquist frequency.
/ f1, f2: frequency vectors (or grids) along columns and rows.

== Description

#strong[f \= freqspace(n)]; returns #strong[(0:floor(n\/2)) \* 2\/n];, and #strong[f \= freqspace(n, 'whole')]; returns #strong[(0:n-1) \* 2\/n];.

 #strong[\[f1, f2\] \= freqspace(n)]; returns centered frequencies #strong[((0:n-1) - floor(n\/2)) \* 2\/n]; for a 2-D response. With #strong[\[m n\]];, #strong[f1]; has #strong[n]; points and #strong[f2]; has #strong[m]; points.


== Example

``````matlab
freqspace(8)
[f1, f2] = freqspace([3 4])
``````


== See also

#nlink(<signal_processing:4_digital_filters.freqz>)[freqz];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET

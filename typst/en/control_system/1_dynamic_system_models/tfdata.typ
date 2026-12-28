#import "../nelson_help.typ": *

= tfdata <control_system:1_dynamic_system_models.tfdata>

Access transfer function model data.

== Syntax

- #raw("[numerator, denominator] = tfdata(sys)");
- #raw("[numerator, denominator, Ts] = tfdata(sys)");
- #raw("[numerator, denominator] = tfdata(sys, 'v')");
- #raw("sys = tf(numerator, denominator)");
- #raw("sys = tf(numerator, denominator, Ts)");

== Input argument

/ sys: a LTI model.

== Output argument

/ numerator: cell array of row vectors, one per channel, or a row vector with #strong['v']; and one input and one output.
/ denominator: cell array of row vectors, one per channel, or a row vector with #strong['v']; and one input and one output.
/ Ts: Sampling time Ts, default: in seconds

== Description

The function #strong[tfdata(sys)]; retrieves the matrix data #strong[numerator];,#strong[denominator]; from the transfer function model (LTI array) represented by #strong[sys];.

 If #strong[sys]; is initially in the form of a state-space model (LTI array), it is automatically converted to the transfer function representation before extracting the matrix data.

 The coefficients are cell arrays, with one row per output and one column per input. #strong[tfdata(sys, 'v')]; returns row vectors for a model with one input and one output.


== Example

``````matlab
numerator = 10;
denominator = [20, 33, 44];
sys = tf(numerator, denominator)
[num, den] = tfdata(sys)
[num, den] = tfdata(sys, 'v')
``````


== See also

#nlink(<control_system:1_dynamic_system_models.tf>)[tf];, #nlink(<control_system:1_dynamic_system_models.zpkdata>)[zpkdata];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET

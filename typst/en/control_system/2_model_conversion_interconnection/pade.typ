#import "../nelson_help.typ": *

= pade <control_system:2_model_conversion_interconnection.pade>

Rational approximation of time delays.

== Syntax

- #raw("[num, den] = pade(T, N)");
- #raw("[A, B, C, D] = pade(T, N)");
- #raw("sysx = pade(sys, N)");
- #raw("sysx = pade(sys, NU, NY, NINT)");
- #raw("pade(T, N)");

== Input argument

/ T: delay.
/ N: order of the approximation.
/ sys: continuous-time model with delays.
/ NU, NY, NINT: orders for the input, output, and channel or internal delays.

== Output argument

/ num, den: coefficients of the approximation.
/ A, B, C, D: state-space matrices of the approximation.
/ sysx: model without delays.

== Description

#strong[pade]; replaces the delay #strong[exp(-T\*s)]; with a rational function of order #strong[N];. A higher order is accurate at higher frequencies, but a very high order gives badly scaled coefficients.

 Without output arguments, the step response and the phase of the approximation are plotted.


== Example

``````matlab
[num, den] = pade(0.1, 3)
sysx = pade(tf(1, [1 1], 'InputDelay', 0.5), 2)
``````


== See also

#nlink(<control_system:2_model_conversion_interconnection.padecoef>)[padecoef];, #nlink(<control_system:2_model_conversion_interconnection.absorbDelay>)[absorbDelay];, #nlink(<control_system:1_dynamic_system_models.hasdelay>)[hasdelay];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET

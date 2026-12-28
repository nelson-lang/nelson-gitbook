#import "../nelson_help.typ": *

= c2dOptions <control_system:2_model_conversion_interconnection.c2dOptions>

Options of the conversion from continuous to discrete time.

== Syntax

- #raw("opts = c2dOptions()");
- #raw("opts = c2dOptions(name, value, ...)");

== Input argument

/ Method: 'zoh' (default), 'foh', 'impulse', 'tustin', 'matched', 'least-squares', or 'damped'. 'damped' is reserved for sparse models, which do not exist yet: c2d raises an error.
/ PrewarpFrequency: frequency where the 'tustin' method is exact, 0 (default) for no correction.
/ FitOrder: order of the model for the 'least-squares' method, 'auto' by default.
/ ThiranOrder: order of the filter that approximates the fraction of a sample time in the delays, for the 'tustin' and 'matched' methods. 0 (default) rounds the delays.
/ DelayModeling: 'delay' (default), or 'state' to represent the delays of an ss model as states.

== Output argument

/ opts: options for c2d.

== Description

The names can be abbreviated. The properties of #strong[opts]; can be changed afterwards.

 'least-squares' finds the stable discrete-time model that has the closest frequency response to the continuous-time model, up to half of the sampling frequency.


== Example

``````matlab
sys = tf([1 2], [1 3 5], 'InputDelay', 0.25);
opts = c2dOptions('Method', 'tustin', 'PrewarpFrequency', 3, 'ThiranOrder', 2);
sysd = c2d(sys, 0.1, opts)
``````


== See also

#nlink(<control_system:2_model_conversion_interconnection.c2d>)[c2d];, #nlink(<control_system:2_model_conversion_interconnection.d2c>)[d2c];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET

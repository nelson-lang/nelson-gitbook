#import "../nelson_help.typ": *

= zpkdata <control_system:1_dynamic_system_models.zpkdata>

Access zero-pole-gain model data.

== Syntax

- #raw("[z, p, k] = zpkdata(sys)");
- #raw("[z, p, k, Ts] = zpkdata(sys)");
- #raw("[z, p, k] = zpkdata(sys, 'v')");

== Input argument

/ sys: a LTI model.
/ 'v': returns the zeros and poles as column vectors for a model with one input and one output.

== Output argument

/ z: zeros: cell array of column vectors, one per channel.
/ p: poles: cell array of column vectors, one per channel.
/ k: gains: matrix with one value per channel.
/ Ts: sample time.

== Description

#strong[zpkdata(sys)]; returns the zeros, poles, and gains of the model #strong[sys];. A #strong[tf]; or #strong[ss]; model is first converted to a zero-pole-gain model.

 The outputs have one row per output of the model and one column per input.


== Example

``````matlab
sys = zpk(-1, [-2 -3], 5);
[z, p, k] = zpkdata(sys)
[z, p, k] = zpkdata(sys, 'v')
``````


== See also

#nlink(<control_system:1_dynamic_system_models.zpk>)[zpk];, #nlink(<control_system:1_dynamic_system_models.tfdata>)[tfdata];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET

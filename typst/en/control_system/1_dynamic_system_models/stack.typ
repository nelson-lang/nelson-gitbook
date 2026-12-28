#import "../nelson_help.typ": *

= stack <control_system:1_dynamic_system_models.stack>

Array of models.

== Syntax

- #raw("sysa = stack(dim, sys1, sys2, ...)");

== Input argument

/ dim: dimension of the array along which the models are placed.
/ sys1, sys2, ...: models with the same number of inputs and outputs and the same sample time.

== Output argument

/ sysa: array of models.

== Description

#strong[stack]; puts models in an array. #strong[sysa(:, :, k)]; selects the model #strong[k];, and #strong[sysa(:, :, k) \= sys]; replaces it.

 Operations such as #strong[+];, #strong[\*];, #strong[feedback];, or #strong[c2d];, and functions such as #strong[pole]; or #strong[dcgain];, are applied to each model. The results are placed after the second dimension.

 #strong[reshape]; and #strong[permute]; change the dimensions of the array. #strong[sysa.SamplingGrid]; stores the parameter values of each model in a structure.

 Plot functions such as #strong[bode]; open one figure for each model. With output arguments, they need a single model.


== Example

``````matlab
sysa = stack(1, tf(1, [1 1]), tf(1, [1 2]), tf(1, [1 3]));
size(sysa)
dcgain(sysa)
sysa(:, :, 2)
``````


== See also

#nlink(<control_system:1_dynamic_system_models.repsys>)[repsys];, #nlink(<control_system:1_dynamic_system_models.nmodels>)[nmodels];, #nlink(<control_system:1_dynamic_system_models.tf>)[tf];, #nlink(<control_system:1_dynamic_system_models.ss>)[ss];, #nlink(<control_system:1_dynamic_system_models.zpk>)[zpk];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET

#import "../nelson_help.typ": *

= getDelayModel <control_system:2_model_conversion_interconnection.getDelayModel>

Separate the internal delays of a model.

== Syntax

- #raw("[H, tau] = getDelayModel(sys)");
- #raw("[A, B1, B2, C1, C2, D11, D12, D21, D22, E, tau] = getDelayModel(sys)");

== Input argument

/ sys: a #strong[ss]; model.

== Output argument

/ H: model without delays, with one more input and output for each internal delay.
/ tau: vector of internal delays.
/ A, ..., E: matrices of the model without delays.

== Description

#strong[sys]; is #strong[H]; with its last outputs connected to its last inputs through the delays #strong[tau];.


== Example

``````matlab
sys = feedback(ss(-1, 1, 1, 0, 'InputDelay', 0.5), 1);
[H, tau] = getDelayModel(sys);
size(H)
tau
``````


== See also

#nlink(<control_system:2_model_conversion_interconnection.setDelayModel>)[setDelayModel];, #nlink(<control_system:1_dynamic_system_models.hasInternalDelay>)[hasInternalDelay];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET

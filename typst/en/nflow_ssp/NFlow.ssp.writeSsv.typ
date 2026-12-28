#import "nelson_help.typ": *

= NFlow.ssp.writeSsv <nflow_ssp:NFlow.ssp.writeSsv>

Write parameter values as a parameter set file (.ssv).

== Syntax

- #raw("NFlow.ssp.writeSsv(ssvFile, pv)");
- #raw("NFlow.ssp.writeSsv(ssvFile, pv, setName)");

== Input argument

/ ssvFile: character vector: path of the #strong[.ssv]; file to write.
/ pv: scalar structure: one field per parameter.
/ setName: character vector: name of the parameter set (default: #strong['parameters'];).

== Description

#strong[NFlow.ssp.writeSsv]; writes an SSP 1.0 #strong[ssv:ParameterSet]; file with one parameter per field of #strong[pv];: #strong[logical]; values become Boolean, integer values Integer, the other values Real (written with 15 significant digits). It is the inverse of #strong[NFlow.ssp.readSsv];.


== Bibliography

System Structure and Parameterization standard, Modelica Association Project SSP, versions 1.0 and 2.0.

== Example

Write parameter values, then read them back

``````matlab
d = tempname(); mkdir(d);
f = fullfile(d, 'p.ssv');
pv = struct('k', 2.5, 'enabled', true, 'n', int32(3));
NFlow.ssp.writeSsv(f, pv);
back = NFlow.ssp.readSsv(f)
``````


== See also

#nlink(<nflow_ssp:NFlow.ssp.readSsv>)[NFlow.ssp.readSsv];, #nlink(<nflow_ssp:NFlow.ssp.write>)[NFlow.ssp.write];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET

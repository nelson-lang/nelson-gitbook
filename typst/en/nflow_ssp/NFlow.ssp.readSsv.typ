#import "nelson_help.typ": *

= NFlow.ssp.readSsv <nflow_ssp:NFlow.ssp.readSsv>

Read the parameter values of a parameter set file (.ssv).

== Syntax

- #raw("pv = NFlow.ssp.readSsv(ssvFile)");

== Input argument

/ ssvFile: character vector or string scalar: path to a parameter set file (#strong[.ssv];, SSP 1.0 or 2.0).

== Output argument

/ pv: structure with one field per parameter.

== Description

#strong[NFlow.ssp.readSsv]; reads the parameters of an #strong[ssv:ParameterSet]; file: numeric values (Real, Float32, Float64, the integer types) become double, Boolean values logical, and the other values (String, Enumeration, Binary) are kept as written. A parameter name that is not a valid field name has its other characters replaced by #strong[\_];.

 A file that is not a parameter set is an error.


== Bibliography

System Structure and Parameterization standard, Modelica Association Project SSP, versions 1.0 and 2.0.

== Examples

Write parameter values, then read them back

``````matlab
d = tempname(); mkdir(d);
f = fullfile(d, 'p.ssv');
pv = struct('k', 2.5, 'enabled', true, 'n', int32(3));
NFlow.ssp.writeSsv(f, pv);
back = NFlow.ssp.readSsv(f)
``````

Read the parameter set shipped with the examples

``````matlab
values = NFlow.ssp.readSsv([modulepath('nflow_fmi', 'root'), '/examples/ReferenceFmus.ssv'])
``````


== See also

#nlink(<nflow_ssp:NFlow.ssp.writeSsv>)[NFlow.ssp.writeSsv];, #nlink(<nflow_ssp:NFlow.ssp.read>)[NFlow.ssp.read];, #nlink(<nflow_ssp:NFlow.ssp.info>)[NFlow.ssp.info];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET

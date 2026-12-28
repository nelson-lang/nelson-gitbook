#import "nelson_help.typ": *

= NFlow.ssp.info <nflow_ssp:NFlow.ssp.info>

Summary of an SSP package or system structure description.

== Syntax

- #raw("s = NFlow.ssp.info(sspFile)");

== Input argument

/ sspFile: character vector or string scalar: path to an SSP package (#strong[.ssp];) or system structure description (#strong[.ssd];).

== Output argument

/ s: structure: #strong[name];, #strong[components];, #strong[connections];, #strong[systemConnectors];, #strong[version];, #strong[variant];, #strong[variants];, #strong[valid];, #strong[validation];, #strong[exportableTo10];, #strong[exportIssues]; and #strong[diagnostics]; (see the description).

== Description

#strong[NFlow.ssp.info]; reads the file with #strong[NFlow.ssp.read];, without loading any component model, and summarizes it:

 

#table(
  columns: 2,
  [Field], [Content], 
  [#strong[name];], [name of the system structure.], 
  [#strong[components];], [struct array {#strong[name];, #strong[source];, #strong[type];, #strong[implementation];, #strong[parameterSources];, #strong[inlineParameters];}: the components of the root system and of its nested systems. #strong[parameterSources]; is the cell of the #strong[.ssv]; files bound to the component; #strong[inlineParameters]; holds the values written in the description (numbers as double, Boolean values as logical, the other values as written).], 
  [#strong[connections];], [struct array {#strong[startElement];, #strong[startConnector];, #strong[endElement];, #strong[endConnector];} of the root system and of its nested systems; an empty element names a connector of the system itself.], 
  [#strong[systemConnectors];], [struct array {#strong[name];, #strong[kind];}: connectors of the root system.], 
  [#strong[version];, #strong[variant];, #strong[variants];], [SSP version of the description ('1.0' or '2.0'), the description read and every description of a package.], 
  [#strong[valid];, #strong[validation];], [result and report of #strong[NFlow.ssp.validate];.], 
  [#strong[exportableTo10];, #strong[exportIssues];], [#strong[true]; when the content can be written as SSP 1.0 without loss, else the reasons it cannot.], 
  [#strong[diagnostics];], [diagnostics of #strong[NFlow.ssp.read];.], 
)

== Bibliography

System Structure and Parameterization standard, Modelica Association Project SSP, versions 1.0 and 2.0.

== Example

Inspect the bundled controlled-drivetrain composition

``````matlab
f = [modulepath('nflow_fmi', 'root'), '/examples/ControlledDrivetrain.ssp'];
s = NFlow.ssp.info(f);
disp(s.name);
disp({s.components.name});
disp(numel(s.connections));
disp(s.valid);
``````


== See also

#nlink(<nflow_ssp:NFlow.ssp.read>)[NFlow.ssp.read];, #nlink(<nflow_ssp:NFlow.ssp.validate>)[NFlow.ssp.validate];, #nlink(<nflow_ssp:NFlow.ssp.import>)[NFlow.ssp.import];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET

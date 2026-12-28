#import "nelson_help.typ": *

= NFlow.ssp.validate <nflow_ssp:NFlow.ssp.validate>

Validate an SSP file against the SSP 1.0 or 2.0 schemas and structural rules.

== Syntax

- #raw("valid = NFlow.ssp.validate(filename)");
- #raw("[valid, report] = NFlow.ssp.validate(filename)");

== Input argument

/ filename: a string scalar or character vector: an #strong[.ssp]; package, or an #strong[.ssd];, #strong[.ssv];, #strong[.ssm]; or #strong[.ssb]; file.

== Output argument

/ valid: logical: #strong[true]; when no error was found.
/ report: structure array {file, level, line, column, message, check} of the problems found.

== Description

#strong[NFlow.ssp.validate]; checks an SSP file the way a tool importing it would. For a package it checks the layout (a #strong[SystemStructure.ssd]; at the root) and every SSP document it holds, except the vendor folder #strong[extra\/];.

 Each XML document is checked in turn:

 

- #strong[xml];: the file is well-formed and its root element is an SSP root element in the right namespace;
- #strong[version];: the #strong[version]; attribute names SSP 1.0 or 2.0;
- #strong[schema];: the document matches the XML schema of its version (the schemas of the standard ship with the module);
- #strong[structure];: in a system structure, element and connector names are unique, connections refer to existing elements and connectors, and, in SSP 1.0, every component has a source. The #strong[check]; field of #strong[report]; gives the check that failed (#strong['package'];, #strong['xml'];, #strong['version'];, #strong['schema']; or #strong['structure'];), #strong[file]; the document (relative to the package), and #strong[line]; the line in that document when known.


== Bibliography

System Structure and Parameterization standard, Modelica Association Project SSP, versions 1.0 and 2.0.

== Example

A connection to a connector that does not exist

``````matlab
f = [tempname(), '.ssd'];
txt = ['<ssd:SystemStructureDescription version="1.0" name="demo"', ...
  ' xmlns:ssd="http://ssp-standard.org/SSP1/SystemStructureDescription"', ...
  ' xmlns:ssc="http://ssp-standard.org/SSP1/SystemStructureCommon">', ...
  '<ssd:System name="top"><ssd:Connectors>', ...
  '<ssd:Connector name="u" kind="input"/>', ...
  '</ssd:Connectors><ssd:Connections>', ...
  '<ssd:Connection startConnector="u" endConnector="y"/>', ...
  '</ssd:Connections></ssd:System></ssd:SystemStructureDescription>'];
fid = fopen(f, 'wt'); fwrite(fid, txt); fclose(fid);
[valid, report] = NFlow.ssp.validate(f)
report(1).message
delete(f);
``````


== See also

#nlink(<nflow_ssp:NFlow.ssp.read>)[NFlow.ssp.read];, #nlink(<nflow_ssp:NFlow.ssp.write>)[NFlow.ssp.write];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET

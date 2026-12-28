#import "nelson_help.typ": *

= NFlow.ssp.read <nflow_ssp:NFlow.ssp.read>

Read an SSP 1.0 or 2.0 package (.ssp) or system structure description (.ssd).

== Syntax

- #raw("ssp = NFlow.ssp.read(filename)");
- #raw("ssp = NFlow.ssp.read(filename, 'Variant', variantName)");

== Input argument

/ filename: a string scalar or character vector: the path of an #strong[.ssp]; package or of an #strong[.ssd]; file.
/ variantName: for a package, the name of the root #strong[.ssd]; file to read (default: #strong[SystemStructure.ssd];).

== Output argument

/ ssp: a scalar structure describing the system structure, with the fields listed below.

== Description

#strong[NFlow.ssp.read]; reads a file of the #strong[System Structure and Parameterization]; standard (SSP), versions #strong[1.0]; and #strong[2.0];. An SSP package (#strong[.ssp];) is a ZIP archive holding one or more system structure descriptions (#strong[.ssd];, the variants) at its root, the component models (usually FMUs under #strong[resources\/];) and optional parameter values (#strong[.ssv];), parameter mappings (#strong[.ssm];) and signal dictionaries (#strong[.ssb];).

 A package is extracted to a temporary folder. External parameter values, mappings and dictionaries are read, and nested system structures (components whose source is another #strong[.ssd]; or #strong[.ssp];) are loaded recursively. A missing component model or an unreadable reference is reported in #strong[diagnostics];, not as an error.

 The structure keeps the XML trees it was read from, so #strong[NFlow.ssp.write]; writes back the same content: annotations, metadata and vendor extensions included.

 

#table(
  columns: 2,
  [Field], [Details], 
  [filename], [the file read.], 
  [directory], [the folder of the description: the extraction folder for a package.], 
  [isPackage], [#strong[true]; for an #strong[.ssp]; package.], 
  [version], [SSP version of the description: #strong['1.0']; or #strong['2.0'];.], 
  [variant, variants], [the description read and every description at the root of the package.], 
  [ssd], [the description: #strong[name];, #strong[version];, #strong[system]; (connectors, elements, connections, parameter bindings, signal dictionaries, geometry), #strong[enumerations];, #strong[units]; and #strong[defaultExperiment];.], 
  [resources], [cell of the files of the package, relative to #strong[directory];.], 
  [diagnostics], [structure array {level, code, message, where} of the problems met while reading.], 
)
 Each element of #strong[ssd.system.elements]; has a #strong[kind]; (#strong['Component'];, #strong['System']; or #strong['SignalDictionaryReference'];), a #strong[name];, its #strong[connectors]; and #strong[parameterBindings];; a component also has its #strong[source];, #strong[type]; and #strong[implementation];, a nested system its #strong[system];.


== Bibliography

System Structure and Parameterization standard, Modelica Association Project SSP, versions 1.0 and 2.0.

== Example

Read a small SSP 2.0 description

``````matlab
f = [tempname(), '.ssd'];
txt = ['<ssd:SystemStructureDescription version="2.0" name="demo"', ...
  ' xmlns:ssd="http://ssp-standard.org/SSP1/SystemStructureDescription"', ...
  ' xmlns:ssc="http://ssp-standard.org/SSP1/SystemStructureCommon">', ...
  '<ssd:System name="top"><ssd:Connectors>', ...
  '<ssd:Connector name="u" kind="input"><ssc:Float64/></ssd:Connector>', ...
  '<ssd:Connector name="y" kind="output"><ssc:Float64/></ssd:Connector>', ...
  '</ssd:Connectors><ssd:Connections>', ...
  '<ssd:Connection startConnector="u" endConnector="y"/>', ...
  '</ssd:Connections></ssd:System></ssd:SystemStructureDescription>'];
fid = fopen(f, 'wt'); fwrite(fid, txt); fclose(fid);
ssp = NFlow.ssp.read(f);
ssp.version
{ssp.ssd.system.connectors.name}
delete(f);
``````


== See also

#nlink(<nflow_ssp:NFlow.ssp.write>)[NFlow.ssp.write];, #nlink(<nflow_ssp:NFlow.ssp.validate>)[NFlow.ssp.validate];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET

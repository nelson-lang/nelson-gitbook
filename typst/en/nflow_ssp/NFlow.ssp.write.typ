#import "nelson_help.typ": *

= NFlow.ssp.write <nflow_ssp:NFlow.ssp.write>

Write an SSP 1.0 or 2.0 package (.ssp) or system structure description (.ssd).

== Syntax

- #raw("NFlow.ssp.write(filename, ssp)");
- #raw("NFlow.ssp.write(filename, ssp, 'SSPVersion', version)");
- #raw("NFlow.ssp.write(filename, ssp, 'SSPVersion', '1.0', 'Tolerant', true)");
- #raw("NFlow.ssp.write(filename, ssp, 'Resources', {file, pathInPackage})");
- #raw("diagnostics = NFlow.ssp.write(filename, ssp, 'DryRun', true)");
- #raw("diagnostics = NFlow.ssp.write(...)");

== Input argument

/ filename: a string scalar or character vector: the #strong[.ssp]; package or #strong[.ssd]; file to write.
/ ssp: a structure returned by #strong[NFlow.ssp.read];, or its #strong[ssd]; field.
/ 'SSPVersion': #strong['1.0']; or #strong['2.0'];. Default: the version of #strong[ssp];, #strong['2.0']; when it is unknown.
/ 'Tolerant': #strong[false]; (default): refuse to write SSP 2.0 content that SSP 1.0 cannot represent. #strong[true];: map or drop it and record it in the file.
/ 'Validate': #strong[true]; (default): validate the written file with #strong[NFlow.ssp.validate];.
/ 'Resources': an N-by-2 cell {file, pathInPackage}: files added to the package (component models, #strong[extra\/]; content).
/ 'DryRun': #strong[false]; (default). #strong[true];: convert in memory, write nothing and return the diagnostics; conversion problems are returned as #strong['error']; entries instead of being raised.

== Output argument

/ diagnostics: structure array {level, code, message, where}: the conversions made (#strong['info'];), the content dropped in tolerant mode (#strong['warning'];) and, with #strong['DryRun'];, the content that blocks a strict conversion (#strong['error'];).

== Description

#strong[NFlow.ssp.write]; writes a structure read by #strong[NFlow.ssp.read]; as an SSP package or description. Every document of the system structure is generated in memory first: the root description, the external parameter values (#strong[.ssv];), parameter mappings (#strong[.ssm];), signal dictionaries (#strong[.ssb];) and nested descriptions. For a package, the files of the original package (component models and other resources) are copied, the generated documents are added and the whole is zipped.

 #strong[Same version.]; Written in its own version, a description keeps its content: elements, attributes, annotations, metadata and vendor extensions are written back, numbers keep their original text, and the elements come in the order of the schema.

 #strong[SSP 2.0 to SSP 1.0.]; Some SSP 2.0 constructs have an SSP 1.0 equivalent and are converted: #strong[Float64];\/#strong[Float32]; become #strong[Real];, the integer types up to 32 bits become #strong[Integer];, the connector kinds #strong[structuralParameter]; and #strong[unspecified]; become #strong[parameter]; and #strong[inout];, a single #strong[Value]; element becomes a #strong[value]; attribute. #strong[MetaData]; and #strong[Signature]; elements are moved. Other constructs have no SSP 1.0 equivalent: arrays (#strong[Dimension];), clocks, the connector kinds #strong[constant]; and #strong[local];, components without a source, indexed connections, 64-bit values outside the 32-bit range. In strict mode (the default) #strong[NFlow.ssp.write]; then raises an error and writes nothing; with #strong['Tolerant', true]; they are dropped, together with the connections that used them, and a warning lists each one.

 Everything converted, moved or dropped is recorded in an #strong[Annotation]; of type #strong[org.nelson.nflow]; at the root of the SSP 1.0 description. When that file is written as SSP 2.0 again, the record is replayed and the original SSP 2.0 content comes back.

 #strong[SSP 1.0 to SSP 2.0.]; The version attributes are updated; SSP 1.0 content is valid SSP 2.0 content.

 A referenced file outside the package (a path starting with #strong[..];) is not rewritten and is reported with a warning.


== Bibliography

System Structure and Parameterization standard, Modelica Association Project SSP, versions 1.0 and 2.0.

== Examples

Write an SSP 2.0 description as SSP 1.0, then restore it

``````matlab
f = [tempname(), '.ssd'];
txt = ['<ssd:SystemStructureDescription version="2.0" name="demo"', ...
  ' xmlns:ssd="http://ssp-standard.org/SSP1/SystemStructureDescription"', ...
  ' xmlns:ssc="http://ssp-standard.org/SSP1/SystemStructureCommon">', ...
  '<ssd:System name="top"><ssd:Connectors>', ...
  '<ssd:Connector name="u" kind="input"><ssc:Float64/></ssd:Connector>', ...
  '<ssd:Connector name="n" kind="structuralParameter"><ssc:Int16/></ssd:Connector>', ...
  '</ssd:Connectors></ssd:System></ssd:SystemStructureDescription>'];
fid = fopen(f, 'wt'); fwrite(fid, txt); fclose(fid);
f10 = [tempname(), '.ssd'];
d = NFlow.ssp.write(f10, NFlow.ssp.read(f), 'SSPVersion', '1.0');
{d.message}'
f20 = [tempname(), '.ssd'];
NFlow.ssp.write(f20, NFlow.ssp.read(f10), 'SSPVersion', '2.0');
s = NFlow.ssp.read(f20);
s.ssd.system.connectors(2).kind
delete(f); delete(f10); delete(f20);
``````

Check whether a description can be written as SSP 1.0

``````matlab
f = [tempname(), '.ssd'];
txt = ['<ssd:SystemStructureDescription version="2.0" name="demo"', ...
  ' xmlns:ssd="http://ssp-standard.org/SSP1/SystemStructureDescription"', ...
  ' xmlns:ssc="http://ssp-standard.org/SSP1/SystemStructureCommon">', ...
  '<ssd:System name="top"><ssd:Connectors>', ...
  '<ssd:Connector name="v" kind="output"><ssc:Float64/><ssc:Dimension size="3"/></ssd:Connector>', ...
  '</ssd:Connectors></ssd:System></ssd:SystemStructureDescription>'];
fid = fopen(f, 'wt'); fwrite(fid, txt); fclose(fid);
d = NFlow.ssp.write([tempname(), '.ssd'], NFlow.ssp.read(f), 'SSPVersion', '1.0', 'DryRun', true);
d(strcmp({d.level}, 'error')).message
delete(f);
``````


== See also

#nlink(<nflow_ssp:NFlow.ssp.read>)[NFlow.ssp.read];, #nlink(<nflow_ssp:NFlow.ssp.validate>)[NFlow.ssp.validate];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET

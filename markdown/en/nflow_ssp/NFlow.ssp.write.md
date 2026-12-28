# NFlow.ssp.write

Write an SSP 1.0 or 2.0 package (.ssp) or system structure description (.ssd).

## 📝 Syntax

- NFlow.ssp.write(filename, ssp)
- NFlow.ssp.write(filename, ssp, 'SSPVersion', version)
- NFlow.ssp.write(filename, ssp, 'SSPVersion', '1.0', 'Tolerant', true)
- NFlow.ssp.write(filename, ssp, 'Resources', {file, pathInPackage})
- diagnostics = NFlow.ssp.write(filename, ssp, 'DryRun', true)
- diagnostics = NFlow.ssp.write(...)

## 📥 Input argument

- filename - a string scalar or character vector: the <b>.ssp</b> package or <b>.ssd</b> file to write.
- ssp - a structure returned by <b>NFlow.ssp.read</b>, or its <b>ssd</b> field.
- 'SSPVersion' - <b>'1.0'</b> or <b>'2.0'</b>. Default: the version of <b>ssp</b>, <b>'2.0'</b> when it is unknown.
- 'Tolerant' - <b>false</b> (default): refuse to write SSP 2.0 content that SSP 1.0 cannot represent. <b>true</b>: map or drop it and record it in the file.
- 'Validate' - <b>true</b> (default): validate the written file with <b>NFlow.ssp.validate</b>.
- 'Resources' - an N-by-2 cell {file, pathInPackage}: files added to the package (component models, <b>extra/</b> content).
- 'DryRun' - <b>false</b> (default). <b>true</b>: convert in memory, write nothing and return the diagnostics; conversion problems are returned as <b>'error'</b> entries instead of being raised.

## 📤 Output argument

- diagnostics - structure array {level, code, message, where}: the conversions made (<b>'info'</b>), the content dropped in tolerant mode (<b>'warning'</b>) and, with <b>'DryRun'</b>, the content that blocks a strict conversion (<b>'error'</b>).

## 📄 Description


<b>NFlow.ssp.write</b> writes a structure read by <b>NFlow.ssp.read</b> as an SSP package or description. Every document of the system structure is generated in memory first: the root description, the external parameter values (<b>.ssv</b>), parameter mappings (<b>.ssm</b>), signal dictionaries (<b>.ssb</b>) and nested descriptions. For a package, the files of the original package (component models and other resources) are copied, the generated documents are added and the whole is zipped. 

<b>Same version.</b> Written in its own version, a description keeps its content: elements, attributes, annotations, metadata and vendor extensions are written back, numbers keep their original text, and the elements come in the order of the schema. 

<b>SSP 2.0 to SSP 1.0.</b> Some SSP 2.0 constructs have an SSP 1.0 equivalent and are converted: <b>Float64</b>/<b>Float32</b> become <b>Real</b>, the integer types up to 32 bits become <b>Integer</b>, the connector kinds <b>structuralParameter</b> and <b>unspecified</b> become <b>parameter</b> and <b>inout</b>, a single <b>Value</b> element becomes a <b>value</b> attribute. <b>MetaData</b> and <b>Signature</b> elements are moved. Other constructs have no SSP 1.0 equivalent: arrays (<b>Dimension</b>), clocks, the connector kinds <b>constant</b> and <b>local</b>, components without a source, indexed connections, 64-bit values outside the 32-bit range. In strict mode (the default) <b>NFlow.ssp.write</b> then raises an error and writes nothing; with <b>'Tolerant', true</b> they are dropped, together with the connections that used them, and a warning lists each one. 

Everything converted, moved or dropped is recorded in an <b>Annotation</b> of type <b>org.nelson.nflow</b> at the root of the SSP 1.0 description. When that file is written as SSP 2.0 again, the record is replayed and the original SSP 2.0 content comes back. 

<b>SSP 1.0 to SSP 2.0.</b> The version attributes are updated; SSP 1.0 content is valid SSP 2.0 content. 

A referenced file outside the package (a path starting with <b>..</b>) is not rewritten and is reported with a warning.

## 📚 Bibliography

System Structure and Parameterization standard, Modelica Association Project SSP, versions 1.0 and 2.0.

## 💡 Examples

Write an SSP 2.0 description as SSP 1.0, then restore it

```matlab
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
```
Check whether a description can be written as SSP 1.0

```matlab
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
```


## 🔗 See also

[NFlow.ssp.read](../nflow_ssp/NFlow.ssp.read.md), [NFlow.ssp.validate](../nflow_ssp/NFlow.ssp.validate.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

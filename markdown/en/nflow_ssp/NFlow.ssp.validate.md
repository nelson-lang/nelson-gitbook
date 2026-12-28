# NFlow.ssp.validate

Validate an SSP file against the SSP 1.0 or 2.0 schemas and structural rules.

## 📝 Syntax

- valid = NFlow.ssp.validate(filename)
- [valid, report] = NFlow.ssp.validate(filename)

## 📥 Input argument

- filename - a string scalar or character vector: an <b>.ssp</b> package, or an <b>.ssd</b>, <b>.ssv</b>, <b>.ssm</b> or <b>.ssb</b> file.

## 📤 Output argument

- valid - logical: <b>true</b> when no error was found.
- report - structure array {file, level, line, column, message, check} of the problems found.

## 📄 Description


<b>NFlow.ssp.validate</b> checks an SSP file the way a tool importing it would. For a package it checks the layout (a <b>SystemStructure.ssd</b> at the root) and every SSP document it holds, except the vendor folder <b>extra/</b>. 

Each XML document is checked in turn: 

- <b>xml</b>: the file is well-formed and its root element is an SSP root element in the right namespace; 
- <b>version</b>: the <b>version</b> attribute names SSP 1.0 or 2.0; 
- <b>schema</b>: the document matches the XML schema of its version (the schemas of the standard ship with the module); 
- <b>structure</b>: in a system structure, element and connector names are unique, connections refer to existing elements and connectors, and, in SSP 1.0, every component has a source. 

The <b>check</b> field of <b>report</b> gives the check that failed (<b>'package'</b>, <b>'xml'</b>, <b>'version'</b>, <b>'schema'</b> or <b>'structure'</b>), <b>file</b> the document (relative to the package), and <b>line</b> the line in that document when known.

## 📚 Bibliography

System Structure and Parameterization standard, Modelica Association Project SSP, versions 1.0 and 2.0.

## 💡 Example

A connection to a connector that does not exist

```matlab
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
```


## 🔗 See also

[NFlow.ssp.read](../nflow_ssp/NFlow.ssp.read.md), [NFlow.ssp.write](../nflow_ssp/NFlow.ssp.write.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

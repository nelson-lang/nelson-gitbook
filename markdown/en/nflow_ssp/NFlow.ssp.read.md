# NFlow.ssp.read

Read an SSP 1.0 or 2.0 package (.ssp) or system structure description (.ssd).

## 📝 Syntax

- ssp = NFlow.ssp.read(filename)
- ssp = NFlow.ssp.read(filename, 'Variant', variantName)

## 📥 Input argument

- filename - a string scalar or character vector: the path of an <b>.ssp</b> package or of an <b>.ssd</b> file.
- variantName - for a package, the name of the root <b>.ssd</b> file to read (default: <b>SystemStructure.ssd</b>).

## 📤 Output argument

- ssp - a scalar structure describing the system structure, with the fields listed below.

## 📄 Description


<b>NFlow.ssp.read</b> reads a file of the <b>System Structure and Parameterization</b> standard (SSP), versions <b>1.0</b> and <b>2.0</b>. An SSP package (<b>.ssp</b>) is a ZIP archive holding one or more system structure descriptions (<b>.ssd</b>, the variants) at its root, the component models (usually FMUs under <b>resources/</b>) and optional parameter values (<b>.ssv</b>), parameter mappings (<b>.ssm</b>) and signal dictionaries (<b>.ssb</b>). 

A package is extracted to a temporary folder. External parameter values, mappings and dictionaries are read, and nested system structures (components whose source is another <b>.ssd</b> or <b>.ssp</b>) are loaded recursively. A missing component model or an unreadable reference is reported in <b>diagnostics</b>, not as an error. 

The structure keeps the XML trees it was read from, so <b>NFlow.ssp.write</b> writes back the same content: annotations, metadata and vendor extensions included. 

| Field | Details | 
| --- | --- | 
| filename | the file read. | 
| directory | the folder of the description: the extraction folder for a package. | 
| isPackage | **true** for an **.ssp** package. | 
| version | SSP version of the description: **'1.0'** or **'2.0'**. | 
| variant, variants | the description read and every description at the root of the package. | 
| ssd | the description: **name**, **version**, **system** (connectors, elements, connections, parameter bindings, signal dictionaries, geometry), **enumerations**, **units** and **defaultExperiment**. | 
| resources | cell of the files of the package, relative to **directory**. | 
| diagnostics | structure array {level, code, message, where} of the problems met while reading. | 

 

Each element of <b>ssd.system.elements</b> has a <b>kind</b> (<b>'Component'</b>, <b>'System'</b> or <b>'SignalDictionaryReference'</b>), a <b>name</b>, its <b>connectors</b> and <b>parameterBindings</b>; a component also has its <b>source</b>, <b>type</b> and <b>implementation</b>, a nested system its <b>system</b>.

## 📚 Bibliography

System Structure and Parameterization standard, Modelica Association Project SSP, versions 1.0 and 2.0.

## 💡 Example

Read a small SSP 2.0 description

```matlab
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
```


## 🔗 See also

[NFlow.ssp.write](../nflow_ssp/NFlow.ssp.write.md), [NFlow.ssp.validate](../nflow_ssp/NFlow.ssp.validate.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

# NFlow.ssp.info

Summary of an SSP package or system structure description.

## 📝 Syntax

- s = NFlow.ssp.info(sspFile)

## 📥 Input argument

- sspFile - character vector or string scalar: path to an SSP package (<b>.ssp</b>) or system structure description (<b>.ssd</b>).

## 📤 Output argument

- s - structure: <b>name</b>, <b>components</b>, <b>connections</b>, <b>systemConnectors</b>, <b>version</b>, <b>variant</b>, <b>variants</b>, <b>valid</b>, <b>validation</b>, <b>exportableTo10</b>, <b>exportIssues</b> and <b>diagnostics</b> (see the description).

## 📄 Description


<b>NFlow.ssp.info</b> reads the file with <b>NFlow.ssp.read</b>, without loading any component model, and summarizes it: 

| Field | Content | 
| --- | --- | 
| **name** | name of the system structure. | 
| **components** | struct array {**name**, **source**, **type**, **implementation**, **parameterSources**, **inlineParameters**}: the components of the root system and of its nested systems. **parameterSources** is the cell of the **.ssv** files bound to the component; **inlineParameters** holds the values written in the description (numbers as double, Boolean values as logical, the other values as written). | 
| **connections** | struct array {**startElement**, **startConnector**, **endElement**, **endConnector**} of the root system and of its nested systems; an empty element names a connector of the system itself. | 
| **systemConnectors** | struct array {**name**, **kind**}: connectors of the root system. | 
| **version**, **variant**, **variants** | SSP version of the description ('1.0' or '2.0'), the description read and every description of a package. | 
| **valid**, **validation** | result and report of **NFlow.ssp.validate**. | 
| **exportableTo10**, **exportIssues** | **true** when the content can be written as SSP 1.0 without loss, else the reasons it cannot. | 
| **diagnostics** | diagnostics of **NFlow.ssp.read**. | 



## 📚 Bibliography

System Structure and Parameterization standard, Modelica Association Project SSP, versions 1.0 and 2.0.

## 💡 Example

Inspect the bundled controlled-drivetrain composition

```matlab
f = [modulepath('nflow_fmi', 'root'), '/examples/ControlledDrivetrain.ssp'];
s = NFlow.ssp.info(f);
disp(s.name);
disp({s.components.name});
disp(numel(s.connections));
disp(s.valid);
```


## 🔗 See also

[NFlow.ssp.read](../nflow_ssp/NFlow.ssp.read.md), [NFlow.ssp.validate](../nflow_ssp/NFlow.ssp.validate.md), [NFlow.ssp.import](../nflow_ssp/NFlow.ssp.import.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

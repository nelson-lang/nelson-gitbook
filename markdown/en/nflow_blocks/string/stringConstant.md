# stringConstant


<p align="center">
<img src="stringConstant.svg" width="192"/>
</p>
Outputs a constant string signal.

## 📝 Syntax

- Block type: stringConstant

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Outputs a constant string signal. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | String blocks | 
| Type | <code>stringConstant</code> | 
| Label | String Constant | 

  

<b>Description</b> 

Outputs the text of the String parameter as a string signal. A value written between double or single quotes stands for its content. 

<b>Ports</b> 

<b>Output(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | String signal holding the String parameter. | right | x=100, y=30 | 

 

<b>Parameters</b> 

| Parameter | Default value | Meaning | 
| --- | --- | --- | 
| <code>String</code> | Hello | Text of the output signal. | 

 

<b>Inspector Keys</b> 

These serialized keys are exposed by the block inspector. 

- <code>String</code> 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | stringConstant | 
| Family | String blocks | 
| Rendered size | 100 x 60 | 
| Phases | OUTPUT | 
| Direct feedthrough | no | 
| Internal state or history | none | 
| Signal data type | string | 

 

<b>Algorithms</b> 

- Source block: the output is set in the OUTPUT phase. 
- The empty string is a valid value. 

<b>Equation or Rule</b> 
$$y = \text{String}$$
 

<b>Extended Capabilities</b> 

String signals carry text between blocks. They are accepted by the string blocks, the FMU block (String and Binary variables), label and subsystem ports, display, ToWorkspace (a string array) and terminator; any other block rejects them at compile time. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/string/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/string/stringBlocks.cpp`



## 🔗 See also

[stringCompare](../../nflow_blocks/string/stringCompare.md), [stringConcatenate](../../nflow_blocks/string/stringConcatenate.md), [stringLength](../../nflow_blocks/string/stringLength.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

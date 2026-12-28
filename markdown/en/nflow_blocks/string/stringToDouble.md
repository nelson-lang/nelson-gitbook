# stringToDouble


<p align="center">
<img src="stringToDouble.svg" width="192"/>
</p>
Converts a string signal to a double.

## 📝 Syntax

- Block type: stringToDouble

## 📥 Input argument

- input ports - 1 input port(s) declared.

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Converts a string signal to a double. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | String blocks | 
| Type | <code>stringToDouble</code> | 
| Label | String to Double | 

  

<b>Description</b> 

Parses the input text as a decimal number and outputs it as a double. Leading and trailing spaces are ignored; Inf, -Inf and NaN are recognized. A text that is not a number gives NaN. 

<b>Ports</b> 

<b>Input(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | String signal. | left | x=0, y=30 | 

 

<b>Output(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Double value. | right | x=100, y=30 | 

 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | stringToDouble | 
| Family | String blocks | 
| Rendered size | 100 x 60 | 
| Phases | INIT, ALGEBRAIC | 
| Direct feedthrough | yes | 
| Internal state or history | none | 
| Signal data type | string input, double output | 

 

<b>Algorithms</b> 

- Algebraic block with direct feedthrough. 

<b>Equation or Rule</b> 
$$y = \operatorname{str2double}(u)$$
 

<b>Extended Capabilities</b> 

String signals carry text between blocks. They are accepted by the string blocks, the FMU block (String and Binary variables), label and subsystem ports, display, ToWorkspace (a string array) and terminator; any other block rejects them at compile time. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/string/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/string/stringBlocks.cpp`



## 🔗 See also

[stringConstant](../../nflow_blocks/string/stringConstant.md), [stringCompare](../../nflow_blocks/string/stringCompare.md), [stringConcatenate](../../nflow_blocks/string/stringConcatenate.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

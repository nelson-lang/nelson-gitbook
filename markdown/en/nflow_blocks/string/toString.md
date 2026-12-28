# toString


<p align="center">
<img src="toString.svg" width="192"/>
</p>
Converts a number to a string signal.

## 📝 Syntax

- Block type: toString

## 📥 Input argument

- input ports - 1 input port(s) declared.

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Converts a number to a string signal. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | String blocks | 
| Type | <code>toString</code> | 
| Label | To String | 

  

<b>Description</b> 

Formats its numeric input with the Format parameter and outputs the text as a string signal. A boolean input becomes true or false. 

<b>Ports</b> 

<b>Input(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Numeric signal. | left | x=0, y=30 | 

 

<b>Output(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | String signal. | right | x=100, y=30 | 

 

<b>Parameters</b> 

| Parameter | Default value | Meaning | 
| --- | --- | --- | 
| <code>Format</code> | %g | Format with exactly one numeric conversion (%d, %i, %u, %x, %X, %o, %f, %e, %g and their upper-case forms, with flags, width and precision). Default %g. | 

 

<b>Inspector Keys</b> 

These serialized keys are exposed by the block inspector. 

- <code>Format</code> 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | toString | 
| Family | String blocks | 
| Rendered size | 100 x 60 | 
| Phases | INIT, ALGEBRAIC | 
| Direct feedthrough | yes | 
| Internal state or history | none | 
| Signal data type | numeric input, string output | 

 

<b>Algorithms</b> 

- Algebraic block with direct feedthrough. 
- An invalid Format stops the run at initialization with a diagnostic. 
- Integer conversions round the value to the nearest integer. 

<b>Equation or Rule</b> 
$$y = \operatorname{sprintf}(\text{Format},\,u)$$
 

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

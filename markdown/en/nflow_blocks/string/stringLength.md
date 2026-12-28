# stringLength


<p align="center">
<img src="stringLength.svg" width="192"/>
</p>
Outputs the length of a string signal.

## 📝 Syntax

- Block type: stringLength

## 📥 Input argument

- input ports - 1 input port(s) declared.

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Outputs the length of a string signal. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | String blocks | 
| Type | <code>stringLength</code> | 
| Label | String Length | 

  

<b>Description</b> 

Outputs the number of characters of the input string as an int32 signal. The length counts the bytes of the UTF-8 text. 

<b>Ports</b> 

<b>Input(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | String signal. | left | x=0, y=30 | 

 

<b>Output(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | int32 length. | right | x=100, y=30 | 

 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | stringLength | 
| Family | String blocks | 
| Rendered size | 100 x 60 | 
| Phases | INIT, ALGEBRAIC | 
| Direct feedthrough | yes | 
| Internal state or history | none | 
| Signal data type | string input, int32 output | 

 

<b>Algorithms</b> 

- Algebraic block with direct feedthrough. 

<b>Equation or Rule</b> 
$$y = \operatorname{length}(u)$$
 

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

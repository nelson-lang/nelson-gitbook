# stringCompare


<p align="center">
<img src="stringCompare.svg" width="192"/>
</p>
Compares two string signals.

## 📝 Syntax

- Block type: stringCompare

## 📥 Input argument

- input ports - 2 input port(s) declared.

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Compares two string signals. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | String blocks | 
| Type | <code>stringCompare</code> | 
| Label | String Compare | 

  

<b>Description</b> 

Outputs true (1) when the two input strings are equal, otherwise false (0). CaseSensitive set to false ignores the letter case; NumCharacters greater than 0 compares only the first NumCharacters characters. 

<b>Ports</b> 

<b>Input(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | First string signal. | left | x=0, y=27 | 
| Port\_2 | Second string signal. | left | x=0, y=53 | 

 

<b>Output(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Boolean result of the comparison. | right | x=100, y=40 | 

 

<b>Parameters</b> 

| Parameter | Default value | Meaning | 
| --- | --- | --- | 
| <code>CaseSensitive</code> | true | When true (default), letter case matters. | 
| <code>NumCharacters</code> | 0 | 0 compares the whole strings; N greater than 0 compares the first N characters. | 

 

<b>Inspector Keys</b> 

These serialized keys are exposed by the block inspector. 

- <code>CaseSensitive</code> 
- <code>NumCharacters</code> 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | stringCompare | 
| Family | String blocks | 
| Rendered size | 100 x 80 | 
| Phases | INIT, ALGEBRAIC | 
| Direct feedthrough | yes | 
| Internal state or history | none | 
| Signal data type | string inputs, boolean output | 

 

<b>Algorithms</b> 

- Algebraic block with direct feedthrough. 
- A connected input that is not a string signal stops the run with a diagnostic. 

<b>Equation or Rule</b> 
$$y = (u_1 = u_2)$$
 

<b>Extended Capabilities</b> 

String signals carry text between blocks. They are accepted by the string blocks, the FMU block (String and Binary variables), label and subsystem ports, display, ToWorkspace (a string array) and terminator; any other block rejects them at compile time. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/string/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/string/stringBlocks.cpp`



## 🔗 See also

[stringConstant](../../nflow_blocks/string/stringConstant.md), [stringConcatenate](../../nflow_blocks/string/stringConcatenate.md), [stringLength](../../nflow_blocks/string/stringLength.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

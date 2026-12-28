# stringConcatenate


<p align="center">
<img src="stringConcatenate.svg" width="192"/>
</p>
Concatenates string signals.

## 📝 Syntax

- Block type: stringConcatenate

## 📥 Input argument

- input ports - 2 input port(s) declared.

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Concatenates string signals. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | String blocks | 
| Type | <code>stringConcatenate</code> | 
| Label | String Concatenate | 

  

<b>Description</b> 

Outputs the concatenation of its input strings, in port order. The Inputs parameter sets the number of input ports. 

<b>Ports</b> 

<b>Input(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | First string signal. | left | x=0, y=27 | 
| Port\_2 | Second string signal. | left | x=0, y=53 | 

 

<b>Output(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Concatenated string signal. | right | x=100, y=40 | 

 

<b>Parameters</b> 

| Parameter | Default value | Meaning | 
| --- | --- | --- | 
| <code>Inputs</code> | 2 | Number of input ports (default 2). | 

 

<b>Inspector Keys</b> 

These serialized keys are exposed by the block inspector. 

- <code>Inputs</code> 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | stringConcatenate | 
| Family | String blocks | 
| Rendered size | 100 x 80 | 
| Phases | INIT, ALGEBRAIC | 
| Direct feedthrough | yes | 
| Internal state or history | none | 
| Signal data type | string | 

 

<b>Algorithms</b> 

- Algebraic block with direct feedthrough. 
- An unconnected input contributes the empty string. 

<b>Equation or Rule</b> 
$$y = u_1 \Vert u_2 \Vert \dots \Vert u_n$$
 

<b>Extended Capabilities</b> 

String signals carry text between blocks. They are accepted by the string blocks, the FMU block (String and Binary variables), label and subsystem ports, display, ToWorkspace (a string array) and terminator; any other block rejects them at compile time. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/string/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/string/stringBlocks.cpp`



## 🔗 See also

[stringConstant](../../nflow_blocks/string/stringConstant.md), [stringCompare](../../nflow_blocks/string/stringCompare.md), [stringLength](../../nflow_blocks/string/stringLength.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

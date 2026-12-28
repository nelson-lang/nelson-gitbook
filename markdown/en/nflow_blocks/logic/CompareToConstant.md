# CompareToConstant


<p align="center">
<img src="CompareToConstant.svg" width="192"/>
</p>
Compares one input to a constant.

## 📝 Syntax

- Block type: CompareToConstant

## 📥 Input argument

- input ports - 1 input port(s) declared.

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Compares one input to a constant. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Logic blocks | 
| Type | <code>CompareToConstant</code> | 
| Label | Compare Const | 

  

<b>Description</b> 

Compares the input signal with the constant <code>const</code> and outputs 1 when <code>u relop const</code> is true, otherwise 0. 

<b>Ports</b> 

<b>Input(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Numeric signal read by the block. | left | x=0, y=40 | 

 

<b>Output(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Numeric signal produced by the block. | right | x=100, y=40 | 

 

<b>Parameters</b> 

| Parameter | Default value | 
| --- | --- | 
| <code>relop</code> | >= | 
| <code>const</code> | 0 | 

 

<b>Inspector Keys</b> 

These serialized keys are exposed by the block inspector. 

- <code>relop</code> 
- <code>const</code> 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | CompareToConstant | 
| Family | Logic blocks | 
| Rendered size | 100 x 80 | 
| Phases | ALGEBRAIC | 
| Direct feedthrough | yes | 
| Internal state or history | not observed in the documented runtime | 
| Signal data type | double numeric values | 

 

<b>Algorithms</b> 

- Algebraic block. Requires the first input port. 
- <code>relop</code> is one of <code>==</code>, <code>~=</code>, <code><</code>, <code><=</code>, <code>>=</code> and <code>></code>; <code>~=</code> is the inequality. 
- Any other value is refused before a simulation, before a code generation and by NFlow.validate, with an error that names the expected value (see block\_names). 
- <code>const</code> is resolved numerically. 

<b>Equation or Rule</b> 
$$y = \begin{cases} 1, & u \;\mathrm{relop}\; \mathrm{const} \\ 0, & \mathrm{otherwise} \end{cases} \qquad \mathrm{relop} \in \{=\!=,\; \neq,\; <,\; \le,\; \ge,\; >\}$$
 

<b>Extended Capabilities</b> 

This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block. 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/logic/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/logic/CompareToConstant.cpp`



## 🔗 See also

[CompareToZero](../../nflow_blocks/logic/CompareToZero.md), [RelationalOperator](../../nflow_blocks/logic/RelationalOperator.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | parameter values of the de facto standard: ==, ~=, <, <=, >=, > |

<!--
## 👤 Author

Allan CORNET
-->

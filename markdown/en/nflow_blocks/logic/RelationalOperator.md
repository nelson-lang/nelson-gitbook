# RelationalOperator


<p align="center">
<img src="RelationalOperator.svg" width="192"/>
</p>
Compares two input signals.

## 📝 Syntax

- Block type: RelationalOperator

## 📥 Input argument

- input ports - 2 input port(s) declared.

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Compares two input signals. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Logic blocks | 
| Type | <code>RelationalOperator</code> | 
| Label | Relational | 

  

<b>Description</b> 

Compares two input signals and outputs 1 when <code>u1 Operator u2</code> is true, otherwise 0. 

<b>Ports</b> 

<b>Input(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Numeric signal read by the block. | left | x=0, y=30 | 
| Port\_2 | Numeric signal read by the block. | left | x=0, y=50 | 

 

<b>Output(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Numeric signal produced by the block. | right | x=100, y=40 | 

 

<b>Parameters</b> 

| Parameter | Default value | 
| --- | --- | 
| <code>Operator</code> | >= | 

 

<b>Inspector Keys</b> 

These serialized keys are exposed by the block inspector. 

- <code>Operator</code> 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | RelationalOperator | 
| Family | Logic blocks | 
| Rendered size | 100 x 80 | 
| Phases | ALGEBRAIC | 
| Direct feedthrough | yes | 
| Internal state or history | not observed in the documented runtime | 
| Signal data type | double numeric values | 

 

<b>Algorithms</b> 

- Algebraic block. Requires input 1. 
- <code>Operator</code> is one of <code>==</code>, <code>~=</code>, <code><</code>, <code><=</code>, <code>>=</code> and <code>></code>; <code>~=</code> is the inequality. 
- Any other value is refused before a simulation, before a code generation and by NFlow.validate, with an error that names the expected value (see block\_names). 
- Input 2 defaults to 0 when unconnected. 

<b>Equation or Rule</b> 
$$y = \begin{cases} 1, & u_1 \;\mathrm{Operator}\; u_2 \\ 0, & \mathrm{otherwise} \end{cases} \qquad \mathrm{Operator} \in \{=\!=,\; \neq,\; <,\; \le,\; \ge,\; >\}$$
 

<b>Extended Capabilities</b> 

This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block. 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/logic/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/logic/RelationalOperator.cpp`



## 🔗 See also

[CompareToConstant](../../nflow_blocks/logic/CompareToConstant.md), [CompareToZero](../../nflow_blocks/logic/CompareToZero.md), [Switch](../../nflow_blocks/utility/Switch.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | parameter values of the de facto standard: ==, ~=, <, <=, >=, > |

<!--
## 👤 Author

Allan CORNET
-->

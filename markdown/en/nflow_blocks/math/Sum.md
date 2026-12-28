# Sum


<p align="center">
<img src="Sum.svg" width="192"/>
</p>
Adds connected inputs with configurable signs.

## 📝 Syntax

- Block type: Sum

## 📥 Input argument

- input ports - 3 input port(s) declared.

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Adds connected inputs with configurable signs. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Math blocks | 
| Type | <code>Sum</code> | 
| Label | Sum | 

  

<b>Description</b> 

Adds up several inputs with optional signs per input. The spacer <code>|</code> only places the ports on the icon: <code>"|+-"</code> is the same as <code>"+-"</code>. 

With one input (<code>Inputs</code> <code>"+"</code> or 1), the block adds the elements of that input: the output is a scalar. 

<b>Ports</b> 

<b>Input(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Numeric signal read by the block. | left | x=-30, y=10 | 
| Port\_2 | Numeric signal read by the block. | top | x=10, y=-30 | 
| Port\_3 | Numeric signal read by the block. | bottom | x=10, y=50 | 

 

<b>Output(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Numeric signal produced by the block. | right | x=50, y=10 | 

 

<b>Parameters</b> 

| Parameter | Default value | 
| --- | --- | 
| <code>Inputs</code> | +++ | 

 

<b>Inspector Keys</b> 

These serialized keys are exposed by the block inspector. 

- <code>Inputs</code> 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | Sum | 
| Family | Math blocks | 
| Rendered size | 20 x 20 | 
| Phases | ALGEBRAIC | 
| Direct feedthrough | yes | 
| Internal state or history | not observed in the documented runtime | 
| Signal data type | double numeric values | 

 

<b>Algorithms</b> 

- Algebraic block. 
- Inputs provides one sign per input; missing signs default to +1, and unconnected ports are skipped. 

<b>Equation or Rule</b> 
$$y = \sum_i sign_i\,u_i$$
 

<b>Extended Capabilities</b> 

This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block. 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/math/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/math/Sum.cpp`



## 🔗 See also

[Gain](../../nflow_blocks/math/Gain.md), [Bias](../../nflow_blocks/math/Bias.md), [UnaryMinus](../../nflow_blocks/math/UnaryMinus.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | replaces the former sum of elements block (see block_names): one input with Inputs "+" |

<!--
## 👤 Author

Allan CORNET
-->

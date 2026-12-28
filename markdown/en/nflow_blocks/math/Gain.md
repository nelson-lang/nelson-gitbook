# Gain


<p align="center">
<img src="Gain.svg" width="192"/>
</p>
Multiplies the input by a scalar or vector gain, element by element.

## 📝 Syntax

- Block type: Gain

## 📥 Input argument

- input ports - 1 input port(s) declared.

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Multiplies the input by a scalar or vector gain, element by element. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Math blocks | 
| Type | <code>Gain</code> | 
| Label | Gain | 

  

<b>Description</b> 

Multiplies the input by a constant gain, element by element: <code>y = K.*u</code>, the default element-wise multiplication of the de facto standard. 

The gain is a scalar or a vector: a number, a list such as <code>[1 -1]</code>, an expression text such as <code>"[1 -1]"</code> or <code>"2*K"</code>, or a variable holding an array. Scalar expansion applies on either side: 

- a scalar gain scales every element of the input; the output has the shape of the input; 
- a vector gain applied to a scalar input gives a vector output with one element per gain element (<code>u = 2</code>, <code>K = [1 -1]</code> gives <code>[2 -2]</code>); 
- a vector gain and a vector input of the same width are multiplied element by element (<code>u = [2 3]</code>, <code>K = [1 -1]</code> gives <code>[2 -3]</code>). 

Any other combination is an error reported before the simulation starts, naming the block and both sizes: a vector gain whose length differs from the input width (<code>u = [2 3]</code>, <code>K = [1 -1 4]</code>), a vector gain applied to a matrix input, or a matrix gain. 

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
| <code>Gain</code> | 1 | 

 

<b>Inspector Keys</b> 

These serialized keys are exposed by the block inspector. 

- <code>Gain</code> 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | Gain | 
| Family | Math blocks | 
| Rendered size | 100 x 80 | 
| Phases | ALGEBRAIC | 
| Direct feedthrough | yes | 
| Internal state or history | yes | 
| Signal data type | double numeric values | 

 

<b>Algorithms</b> 

- Algebraic block. 
- If input 1 is unconnected, the stored output is emitted; otherwise each element of the input is multiplied by the matching element of the gain, a scalar on either side being expanded. 
- The output width is the larger of the input width and the gain length; it is fixed before the run. 

<b>Equation or Rule</b> 
$$y_i = K_i\,u_i$$
 

<b>Extended Capabilities</b> 

This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block. 

Code generation: supported for C and Rust. 

In generated code a vector gain becomes one scalar multiplication per element. A gain text over an array variable (<code>"N"</code>, <code>"2*N"</code>) is read as in the simulation. A width mismatch is refused, as is a gain text that resolves to nothing, with the block and the parameter named. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/math/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/math/Gain.cpp`



## 🔗 See also

[Bias](../../nflow_blocks/math/Bias.md), [Product](../../nflow_blocks/math/Product.md), [Sum](../../nflow_blocks/math/Sum.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | vector gain: element-wise K.*u with scalar expansion on either side; a width mismatch or a matrix gain is an error (only the first element was read before) |

<!--
## 👤 Author

Allan CORNET
-->

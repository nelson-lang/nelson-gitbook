# chirp


<p align="center">
<img src="chirp.svg" width="72"/>
</p>
Generates a sine chirp from f1 to f2.

## 📝 Syntax

- Block type: chirp

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Generates a sine chirp from f1 to f2. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Source blocks | 
| Type | <code>chirp</code> | 
| Label | Chirp | 

  

<b>Description</b> 

Frequency-swept sinusoidal signal (chirp) from f1 to f2 over a duration. 

<b>Ports</b> 

<b>Input(s)</b> 

This block declares no input ports. 

<b>Output(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Numeric signal produced by the block. | right | x=80, y=40 | 

 

<b>Parameters</b> 

| Parameter | Default value | 
| --- | --- | 
| <code>Amplitude</code> | 1 | 
| <code>f1</code> | 1 | 
| <code>f2</code> | 10 | 
| <code>T</code> | 10 | 

 

<b>Inspector Keys</b> 

These serialized keys are exposed by the block inspector. 

- <code>Amplitude</code> 
- <code>f1</code> 
- <code>f2</code> 
- <code>T</code> 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | chirp | 
| Family | Source blocks | 
| Rendered size | 80 x 80 | 
| Phases | OUTPUT | 
| Direct feedthrough | see Algorithms | 
| Internal state or history | not observed in the documented runtime | 
| Signal data type | double numeric values | 

 

<b>Algorithms</b> 

- OUTPUT block with no inputs. 
- The native runtime derives k from f1, f2, and max(T, 0.001). 
- k is not a parameter: the native handler computes the sweep rate k = (f2 - f1) / T. 

<b>Equation or Rule</b> 
$$y = Amplitude\,\sin\left(2\pi\left(f_1 t + \frac{1}{2} k t^2\right)\right)$$
 

<b>Extended Capabilities</b> 

This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block. 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/source/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/source/chirp.cpp`



## 🔗 See also

[Sin](../../nflow_blocks/source/Sin.md), [UniformRandomNumber](../../nflow_blocks/source/UniformRandomNumber.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

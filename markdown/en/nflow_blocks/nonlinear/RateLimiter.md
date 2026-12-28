# RateLimiter


<p align="center">
<img src="RateLimiter.svg" width="192"/>
</p>
Limits rising and falling signal rates.

## 📝 Syntax

- Block type: RateLimiter

## 📥 Input argument

- input ports - 1 input port(s) declared.

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Limits rising and falling signal rates. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Nonlinear blocks | 
| Type | <code>RateLimiter</code> | 
| Label | Rate Lim. | 

  

<b>Description</b> 

Limits the rate of change (rise/fall) of the input signal. 

<b>Ports</b> 

<b>Input(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Numeric signal read by the block. | left | x=0, y=40 | 

 

<b>Output(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Numeric signal produced by the block. | right | x=80, y=40 | 

 

<b>Parameters</b> 

| Parameter | Default value | 
| --- | --- | 
| <code>RisingSlewLimit</code> | 1 | 
| <code>FallingSlewLimit</code> | 1 | 

 

<b>Inspector Keys</b> 

These serialized keys are exposed by the block inspector. 

- <code>RisingSlewLimit</code> 
- <code>FallingSlewLimit</code> 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | RateLimiter | 
| Family | Nonlinear blocks | 
| Rendered size | 80 x 80 | 
| Phases | INIT, OUTPUT, UPDATE | 
| Direct feedthrough | see Algorithms | 
| Internal state or history | yes | 
| Signal data type | double numeric values | 

 

<b>Algorithms</b> 

- INIT sets the stored output to 0. 
- OUTPUT emits the stored value. UPDATE clamps input between previous - FallingSlewLimit\*dt and previous + RisingSlewLimit\*dt. 
- RisingSlewLimit and FallingSlewLimit are clamped to nonnegative values. 

<b>Equation or Rule</b> 
$$y = \operatorname{clamp}(u,\,y_{prev} - FallingSlewLimit\,dt,\,y_{prev} + RisingSlewLimit\,dt)$$
 

<b>Extended Capabilities</b> 

This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block. 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/nonlinear/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/nonlinear/RateLimiter.cpp`



## 🔗 See also

[Saturate](../../nflow_blocks/nonlinear/Saturate.md), [Quantizer](../../nflow_blocks/nonlinear/Quantizer.md), [TransportDelay](../../nflow_blocks/continuous/TransportDelay.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

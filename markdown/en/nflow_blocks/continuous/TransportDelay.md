# TransportDelay


<p align="center">
<img src="TransportDelay.svg" width="192"/>
</p>
Delays a signal with a circular buffer.

## 📝 Syntax

- Block type: TransportDelay

## 📥 Input argument

- input ports - 1 input port(s) declared.

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Delays a signal with a circular buffer. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Continuous blocks | 
| Type | <code>TransportDelay</code> | 
| Label | Delay | 

  

<b>Description</b> 

Continuous-time transport delay block. Delays the input signal by a specified time. 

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
| <code>DelayTime</code> | 1 | 

 

<b>Inspector Keys</b> 

These serialized keys are exposed by the block inspector. 

- <code>DelayTime</code> 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | TransportDelay | 
| Family | Continuous blocks | 
| Rendered size | 80 x 80 | 
| Phases | INIT, OUTPUT, UPDATE | 
| Direct feedthrough | see Algorithms | 
| Internal state or history | yes | 
| Signal data type | double numeric values | 

 

<b>Algorithms</b> 

- INIT allocates a buffer from DelayTime / dt with at least one sample. 
- OUTPUT emits the current delayed buffer value. UPDATE stores the current input and advances the index. 

<b>Equation or Rule</b> 
$$y(t) \approx u(t - DelayTime)$$
 

<b>Extended Capabilities</b> 

This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block. 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/continuous/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/continuous/TransportDelay.cpp`



## 🔗 See also

[Delay](../../nflow_blocks/discrete/Delay.md), [UnitDelay](../../nflow_blocks/discrete/UnitDelay.md), [ZeroOrderHold](../../nflow_blocks/discrete/ZeroOrderHold.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

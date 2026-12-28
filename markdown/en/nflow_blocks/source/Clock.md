# Clock


<p align="center">
<img src="Clock.svg" width="192"/>
</p>
Outputs the current simulation time.

## 📝 Syntax

- Block type: Clock

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Outputs the current simulation time. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Source blocks | 
| Type | <code>Clock</code> | 
| Label | Clock | 

  

<b>Description</b> 

Outputs the current simulation time in seconds. 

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
| <code>DisplayTime</code> | false | 
| <code>Decimation</code> | 10 | 

 

<b>Inspector Keys</b> 

These serialized keys are exposed by the block inspector. 

- <code>DisplayTime</code> 
- <code>Decimation</code> 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | Clock | 
| Family | Source blocks | 
| Rendered size | 80 x 80 | 
| Phases | OUTPUT | 
| Direct feedthrough | see Algorithms | 
| Internal state or history | not observed in the documented runtime | 
| Signal data type | double numeric values | 

 

<b>Algorithms</b> 

- OUTPUT block with no inputs. 
- Writes ctx.t directly to the output. 
- DisplayTime and Decimation affect icon display only. 

<b>Equation or Rule</b> 
$$y = t$$
 

<b>Extended Capabilities</b> 

This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block. 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/source/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/source/Clock.cpp`



## 🔗 See also

[Ramp](../../nflow_blocks/source/Ramp.md), [Sin](../../nflow_blocks/source/Sin.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

# ManualSwitch


<p align="center">
<img src="ManualSwitch.svg" width="72"/>
</p>
Outputs one of two configured values from state.

## 📝 Syntax

- Block type: ManualSwitch

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Outputs one of two configured values from state. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Utility blocks | 
| Type | <code>ManualSwitch</code> | 
| Label | Toggle Switch | 

  

<b>Description</b> 

Two-state toggle source. The block has no inputs and a single output that 

<b>Ports</b> 

<b>Input(s)</b> 

This block declares no input ports. 

<b>Output(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Numeric signal produced by the block. | right | x=80, y=25 | 

 

<b>Parameters</b> 

| Parameter | Default value | 
| --- | --- | 
| <code>State</code> | 0 | 
| <code>OnLabel</code> | ON | 
| <code>OffLabel</code> | OFF | 
| <code>OnValue</code> | 1 | 
| <code>OffValue</code> | 0 | 

 

<b>Inspector Keys</b> 

These serialized keys are exposed by the block inspector. 

- <code>State</code> 
- <code>OnLabel</code> 
- <code>OffLabel</code> 
- <code>OnValue</code> 
- <code>OffValue</code> 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | ManualSwitch | 
| Family | Utility blocks | 
| Rendered size | 80 x 50 | 
| Phases | OUTPUT | 
| Direct feedthrough | see Algorithms | 
| Internal state or history | yes | 
| Signal data type | double numeric values | 

 

<b>Algorithms</b> 

- OUTPUT block with no inputs. 
- Nonzero State outputs OnValue; zero State outputs OffValue. 
- OnLabel and OffLabel affect UI labels only. 

<b>Equation or Rule</b> 
$$y = \begin{cases} OnValue, & State \ne 0 \\ OffValue, & State = 0 \end{cases}$$
 

<b>Extended Capabilities</b> 

This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block. 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/utility/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/source/ManualSwitch.cpp`



## 🔗 See also

[Switch](../../nflow_blocks/utility/Switch.md), [Constant](../../nflow_blocks/source/Constant.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

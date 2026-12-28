# Edit


<p align="center">
<img src="Edit.svg" width="72"/>
</p>
Lets you type a value that is written to a bound parameter.

## 📝 Syntax

- Block type: Edit

## 📄 Description


Lets you type a value that is written to a bound parameter. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Dashboard blocks | 
| Type | <code>Edit</code> | 
| Label | Edit | 

  

<b>Description</b> 

The Edit block provides a text field. The value you type is written to the bound parameter. It is an interactive control and takes no signal ports. 

<b>Ports</b> 

<b>Input(s)</b> 

This block declares no input ports. 

<b>Output(s)</b> 

This block declares no output ports. 

<b>Parameters</b> 

| Parameter | Default value | 
| --- | --- | 
| <code>LabelPosition</code> | Hide | 
| <code>Binding</code> |  | 
| <code>ShowInitialText</code> | on | 
| <code>Alignment</code> | Center | 
| <code>Opacity</code> | 1 | 

 

<b>Inspector Keys</b> 

These serialized keys are exposed by the block inspector. 

- <code>LabelPosition</code> 
- <code>Binding</code> 
- <code>ShowInitialText</code> 
- <code>Alignment</code> 
- <code>Opacity</code> 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | Edit | 
| Family | Dashboard blocks | 
| Rendered size | 150 x 30 | 
| Phases | none | 
| Direct feedthrough | see Algorithms | 
| Internal state or history | no | 
| Signal data type | double numeric values | 

 

<b>Algorithms</b> 

- The block declares no simulation phases; it is driven by the dashboard, not by the solver. 
- User interaction writes the selected value to the bound parameter before or during the run. 
- The block declares no input or output signal ports. 

<b>Extended Capabilities</b> 

This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block. 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/dashboard/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/DashboardHandlers.cpp`



## 🔗 See also

[Gauge](../../nflow_blocks/dashboard/Gauge.md), [HalfGauge](../../nflow_blocks/dashboard/HalfGauge.md), [Knob](../../nflow_blocks/dashboard/Knob.md), [Lamp](../../nflow_blocks/dashboard/Lamp.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

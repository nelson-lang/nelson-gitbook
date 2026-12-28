# Display


<p align="center">
<img src="Display.svg" width="192"/>
</p>
Stores the latest input value for display.

## 📝 Syntax

- Block type: Display

## 📥 Input argument

- input ports - 1 input port(s) declared.

## 📄 Description


Stores the latest input value for display. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Sink blocks | 
| Type | <code>Display</code> | 
| Label | Display | 

  

<b>Description</b> 

The Display block shows a single scalar value during simulation. It's intended for quick inspection of signals (numeric outputs) in the diagram. 

A string signal is shown as its text. 

<b>Ports</b> 

<b>Input(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Numeric signal read by the block. | left | x=0, y=30 | 

 

<b>Output(s)</b> 

This block declares no output ports. 

<b>Parameters</b> 

| Parameter | Default value | 
| --- | --- | 
| <code>Label</code> | Display | 
| <code>Format</code> | short | 
| <code>Decimation</code> | 1 | 
| <code>Floating</code> | false | 

 

<b>Inspector Keys</b> 

These serialized keys are exposed by the block inspector. 

- <code>Label</code> 
- <code>Format</code> 
- <code>Decimation</code> 
- <code>Floating</code> 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | Display | 
| Family | Sink blocks | 
| Rendered size | 120 x 60 | 
| Phases | INIT, AFTER\_STEP | 
| Direct feedthrough | see Algorithms | 
| Internal state or history | yes | 
| Signal data type | double numeric values | 

 

<b>Algorithms</b> 

- INIT clears the stored scalar. 
- AFTER\_STEP samples input 1 according to Decimation; values below 1 behave as 1. 
- The block has no output ports. 

<b>Extended Capabilities</b> 

This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block. 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/sink/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/sink/Display.cpp`



## 🔗 See also

[Scope](../../nflow_blocks/sink/Scope.md), [Terminator](../../nflow_blocks/sink/Terminator.md), [ToFile](../../nflow_blocks/sink/ToFile.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

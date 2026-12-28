# Goto


<p align="center">
<img src="Goto.svg" width="72"/>
</p>
Sends its input signal to the From blocks with the same tag.

## 📝 Syntax

- Block type: Goto

## 📄 Description


Sends its input signal to the From blocks with the same tag. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Sink blocks | 
| Type | <code>Goto</code> | 
| Label | Goto | 

  

<b>Description</b> 

The Goto block sends its input signal to every From block with the same <code>GotoTag</code> in the same diagram level. 

Two Goto blocks of one diagram level cannot share a tag: the simulation (and code generation) stops with the error <code>duplicateGotoTag</code>, which names both blocks. A model output is an [Outport](../../nflow_blocks/sink/Outport.md) block. 

<b>Ports</b> 

<b>Input(s)</b> 

| Port | Role | Side | 
| --- | --- | --- | 
| Port\_1 | Signal sent to the From blocks with the same tag. | left | 

 

<b>Output(s)</b> 

This block declares no output ports. 

<b>Parameters</b> 

| Parameter | Default value | Meaning | 
| --- | --- | --- | 
| <code>GotoTag</code> | A | Tag read by the From blocks of the same diagram level. | 
| <code>ShowNode</code> | true | Shows the tag on the block in the editor. | 

 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | Goto | 
| Family | Sink blocks | 
| Phases | - | 

 

<b>Algorithms</b> 

- No phase of its own: the From blocks read the signal that feeds it. 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/sink/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/sink/Goto.cpp`



## 🔗 See also

[From](../../nflow_blocks/source/From.md), [Outport](../../nflow_blocks/sink/Outport.md), [SubSystem](../../nflow_blocks/utility/SubSystem.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | renamed from labelSink (one type of the de facto standard); its tag is GotoTag only |

<!--
## 👤 Author

Allan CORNET
-->

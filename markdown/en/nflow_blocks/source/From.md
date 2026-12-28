# From


<p align="center">
<img src="From.svg" width="72"/>
</p>
Reads the signal of the Goto block with the same tag.

## 📝 Syntax

- Block type: From

## 📄 Description


Reads the signal of the Goto block with the same tag. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Source blocks | 
| Type | <code>From</code> | 
| Label | From | 

  

<b>Description</b> 

The From block outputs the signal that enters the Goto block with the same <code>GotoTag</code> in the same diagram level: a Goto/From pair replaces a wire. 

A From block must find its Goto block: otherwise the run stops with the error <code>unmatchedFromTag</code>, which names the block and the tag. A model input is an [Inport](../../nflow_blocks/source/Inport.md) block, not a From block without its Goto. 

<b>Ports</b> 

<b>Input(s)</b> 

This block declares no input ports. 

<b>Output(s)</b> 

| Port | Role | Side | 
| --- | --- | --- | 
| Port\_1 | Signal written by the Goto block with the same tag. | right | 

 

<b>Parameters</b> 

| Parameter | Default value | Meaning | 
| --- | --- | --- | 
| <code>GotoTag</code> | A | Tag of the Goto block to read, in the same diagram level. | 

 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | From | 
| Family | Source blocks | 
| Phases | OUTPUT | 

 

<b>Algorithms</b> 

- OUTPUT block. 
- Copies the signal feeding the Goto block with the same GotoTag (shape, type and complexity included). 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/source/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/source/From.cpp`



## 🔗 See also

[Goto](../../nflow_blocks/sink/Goto.md), [Inport](../../nflow_blocks/source/Inport.md), [SubSystem](../../nflow_blocks/utility/SubSystem.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | renamed from labelSource (one type of the de facto standard); its tag is GotoTag only |

<!--
## 👤 Author

Allan CORNET
-->

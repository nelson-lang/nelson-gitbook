# Inport


<p align="center">
<img src="Inport.svg" width="72"/>
</p>
Input port of a model or of a subsystem.

## 📝 Syntax

- Block type: Inport

## 📄 Description


Input port of a model or of a subsystem. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Source blocks | 
| Type | <code>Inport</code> | 
| Label | In | 

  

<b>Description</b> 

The Inport blocks of a diagram level are its inputs. Inside a subsystem, each Inport is one input port of the SubSystem block, in the order of the <code>Port</code> parameter; at the model level, they are the inputs of the model: the input vector u of [linmod](../../nflow_engine/linmod.md), the inputs of generated code and of an exported FMU. 

Port numbers of one level are integers from 1, each used once: otherwise the run stops with <code>duplicatePortNumber</code> or <code>invalidPortNumber</code>, which name the blocks. 

<b>Ports</b> 

<b>Input(s)</b> 

This block declares no input ports. 

<b>Output(s)</b> 

| Port | Role | Side | 
| --- | --- | --- | 
| Port\_1 | Value of the input port of the level. | right | 

 

<b>Parameters</b> 

| Parameter | Default value | Meaning | 
| --- | --- | --- | 
| <code>Port</code> | 1 | Number of the port (1..N): sets the order of the inputs of the level. A new Inport takes the next number; deleting one renumbers the others. | 
| <code>name</code> |  | Name of the port (in generated code, linmod, the ports of a subsystem); the block id when empty. | 
| <code>PortDimensions</code> | -1 | Dimensions of the signal; -1 inherits them. | 
| <code>OutDataTypeStr</code> | Inherit: auto | Data type of the signal (double, single, int8..uint64, boolean, or Inherit: auto). | 
| <code>SampleTime</code> | -1 | Sample time; -1 inherits it. | 
| <code>Unit</code> | inherit | Physical unit of the signal. | 

 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | Inport | 
| Family | Source blocks | 
| Phases | OUTPUT | 

 

<b>Algorithms</b> 

- OUTPUT block: its output carries the signal that enters the matching input port of the SubSystem block (0 at the model level unless linmod or the caller sets it). 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/source/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/source/From.cpp`



## 🔗 See also

[Outport](../../nflow_blocks/sink/Outport.md), [SubSystem](../../nflow_blocks/utility/SubSystem.md), [From](../../nflow_blocks/source/From.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | new block: the input port of a diagram level |

<!--
## 👤 Author

Allan CORNET
-->

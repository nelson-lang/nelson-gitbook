# Outport


<p align="center">
<img src="Outport.svg" width="72"/>
</p>
Output port of a model or of a subsystem.

## 📝 Syntax

- Block type: Outport

## 📄 Description


Output port of a model or of a subsystem. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Sink blocks | 
| Type | <code>Outport</code> | 
| Label | Out | 

  

<b>Description</b> 

The Outport blocks of a diagram level are its outputs. Inside a subsystem, each Outport is one output port of the SubSystem block, in the order of the <code>Port</code> parameter; at the model level, they are the outputs of the model: the output vector y of [linmod](../../nflow_engine/linmod.md), the outputs of generated code and of an exported FMU. 

Port numbers of one level are integers from 1, each used once: otherwise the run stops with <code>duplicatePortNumber</code> or <code>invalidPortNumber</code>, which name the blocks. 

<b>Ports</b> 

<b>Input(s)</b> 

| Port | Role | Side | 
| --- | --- | --- | 
| Port\_1 | Signal sent out of the level. | left | 

 

<b>Output(s)</b> 

This block declares no output ports. 

<b>Parameters</b> 

| Parameter | Default value | Meaning | 
| --- | --- | --- | 
| <code>Port</code> | 1 | Number of the port (1..N): sets the order of the outputs of the level. A new Outport takes the next number; deleting one renumbers the others. | 
| <code>name</code> |  | Name of the port; the block id when empty. | 
| <code>PortDimensions</code> | -1 | Dimensions of the signal; -1 inherits them. | 
| <code>OutDataTypeStr</code> | Inherit: auto | Data type of the signal. | 
| <code>SampleTime</code> | -1 | Sample time; -1 inherits it. | 
| <code>Unit</code> | inherit | Physical unit of the signal. | 
| <code>InitialOutput</code> | [] | Output of a conditional subsystem before its first run, and after it is disabled when OutputWhenDisabled is reset ([] gives 0). | 
| <code>OutputWhenDisabled</code> | held | held: a disabled enabled (or action) subsystem holds its last output; reset: the output goes back to InitialOutput. | 

 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | Outport | 
| Family | Sink blocks | 
| Phases | - | 

 

<b>Algorithms</b> 

- No phase of its own: the SubSystem block reads the signal that feeds it. 
- A disabled enabled or action subsystem holds the output (held), or puts it back to InitialOutput (reset). 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/sink/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/sink/Goto.cpp`



## 🔗 See also

[Inport](../../nflow_blocks/source/Inport.md), [SubSystem](../../nflow_blocks/utility/SubSystem.md), [Goto](../../nflow_blocks/sink/Goto.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | new block: the output port of a diagram level |

<!--
## 👤 Author

Allan CORNET
-->

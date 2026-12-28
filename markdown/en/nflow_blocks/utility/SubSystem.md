# SubSystem


<p align="center">
<img src="SubSystem.svg" width="72"/>
</p>
Runs a nested block diagram as a single block.

## 📝 Syntax

- Block type: SubSystem

## 📥 Input argument

- input ports - 1 input port(s) declared.

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Runs a nested block diagram as a single block. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Utility blocks | 
| Type | <code>SubSystem</code> | 
| Label | Subsystem | 

  

<b>Description</b> 

A container block that embeds another diagram as a reusable subsystem. Supports external input/output mapping. 

<b>For-each</b> 

The ports of the subsystem are the [Inport](../../nflow_blocks/source/Inport.md) and [Outport](../../nflow_blocks/sink/Outport.md) blocks of its content: an Inport for each input, an Outport for each output. Their <code>Port</code> parameter (1, 2, ...) sets the order of the ports, and their <code>name</code> parameter the name of each port; the content stores no port list. A port block without <code>Port</code> comes after the numbered ones. Two port blocks of one side cannot share a <code>Port</code>, which is an integer from 1: the simulation stops with <code>duplicatePortNumber</code> or <code>invalidPortNumber</code>. Adding an Inport or Outport gives it the next number, deleting one renumbers the others, and creating a subsystem in the editor numbers its ports from top to bottom. [From](../../nflow_blocks/source/From.md) and [Goto](../../nflow_blocks/sink/Goto.md) blocks only connect signals inside a level. 

<b>Mask.</b> A subsystem with <code>params.mask</code> is masked: its mask parameters (<code>params.mask.parameters</code>, each with a <code>name</code> and a <code>value</code>) are variables of its content, so two instances of the same subsystem can run with their own values (a gain <code>K</code> inside reads the <code>K</code> of its instance). This version runs the evaluated <code>edit</code> parameters with a numeric value; the other mask features stop the run with <code>maskFeatureUnsupported</code>. See [nflow_model_format](../../nflow_engine/nflow_model_format.md). 

With a <code>forEach</code> parameter <code>{"numIterations": N, "partition": [ports]}</code> the subsystem runs its body <code>N</code> times per step: a partitioned input of width <code>N * w</code> feeds iteration <code>i</code> its <code>i</code>-th width-<code>w</code> slice, an unpartitioned input is broadcast to every iteration, and each inner output of width <code>w_out</code> is concatenated into an outer output of width <code>N * w_out</code>. This applies one reusable sub-diagram element-wise across a vector or channel bank. The body may carry per-iteration state, discrete (a unit delay or discrete filter) or continuous (an integrator or transfer function integrated by the solver): each iteration keeps independent history / integrates its own channel. 

<b>Ports</b> 

<b>Input(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Numeric signal read by the block. | left | x=0, y=40 | 

 

<b>Output(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Numeric signal produced by the block. | right | x=120, y=40 | 

 

<b>Parameters</b> 

| Parameter | Default value | 
| --- | --- | 
| <code>name</code> | Subsystem | 
| <code>subsystem</code> |  | 
| <code>forEach</code> | [] (no iteration) | 

 

<b>Inspector Keys</b> 

These serialized keys are exposed by the block inspector. 

- <code>name</code> 
- <code>subsystem</code> 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | SubSystem | 
| Family | Utility blocks | 
| Rendered size | 120 x 80 | 
| Phases | INIT, OUTPUT, ALGEBRAIC, UPDATE | 
| Direct feedthrough | yes | 
| Internal state or history | yes | 
| Signal data type | double numeric values | 

 

<b>Algorithms</b> 

- INIT builds inner state from the subsystem specification and schedules inner blocks by phase. 
- OUTPUT routes external inputs, runs inner output blocks, and copies external outputs. 
- ALGEBRAIC evaluates inner algebraic blocks; UPDATE advances inner update blocks. 

<b>Equation or Rule</b> 

nested model execution 

<b>Extended Capabilities</b> 

This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block. 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/utility/library.json`
 

Runtime: family registry, UI path, or codegen path; no dedicated native runtime file found.


## 🔗 See also

[Mux](../../nflow_blocks/utility/Mux.md), [Demux](../../nflow_blocks/utility/Demux.md), [comment](../../nflow_blocks/utility/comment.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

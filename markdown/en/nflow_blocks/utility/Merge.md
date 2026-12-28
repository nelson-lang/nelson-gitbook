# Merge

Recombines the outputs of mutually-exclusive conditional subsystems.

## 📝 Syntax

- Block type: Merge

## 📥 Input argument

- input ports - Each input is driven by a conditional (action) subsystem.

## 📤 Output argument

- output ports - 1 output: the value of the branch that ran this step.

## 📄 Description


Recombines the outputs of mutually-exclusive conditional subsystems. 

The inputs are driven directly by conditional subsystems, only one of which executes on a given step. The output takes the value of the input whose source subsystem ran this step; when no source ran, it holds its previous value (starting from <code>InitialOutput</code>). If two sources run on the same step, the later input port wins. 

<b>Parameters</b> 

| Parameter | Default value | 
| --- | --- | 
| <code>InitialOutput</code> | 0 | 

 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | Merge | 
| Family | Utility blocks | 
| Phases | INIT, ALGEBRAIC | 

 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust.


## 🔗 See also

[If](../../nflow_blocks/logic/If.md), [SwitchCase](../../nflow_blocks/logic/SwitchCase.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

# Switch


<p align="center">
<img src="Switch.svg" width="192"/>
</p>
Passes the first or the third input, depending on the control input (Criteria, Threshold).

## 📝 Syntax

- Block type: Switch

## 📥 Input argument

- input ports - 3 input port(s) declared.

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Passes the first or the third input, depending on the control input (Criteria, Threshold). 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Utility blocks | 
| Type | <code>Switch</code> | 
| Label | Switch | 

  

<b>Description</b> 

Passes input 1 to the output when the control input u2 (input 2) satisfies <code>Criteria</code>, otherwise passes input 3. <code>Criteria</code> compares u2 with <code>Threshold</code>. 

<b>Ports</b> 

<b>Input(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | First data input, passed when the criterion holds. | left | x=0, y=0 | 
| Port\_2 | Control input u2, tested by Criteria. | left | x=0, y=40 | 
| Port\_3 | Second data input, passed otherwise. | left | x=0, y=80 | 

 

<b>Output(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Numeric signal produced by the block. | right | x=80, y=40 | 

 

<b>Parameters</b> 

| Parameter | Default value | 
| --- | --- | 
| <code>Criteria</code> | u2 >= Threshold | 
| <code>Threshold</code> | 0 | 

 

<code>Criteria</code> accepts <code>u2 >= Threshold</code> (default), <code>u2 > Threshold</code> and <code>u2 ~= 0</code>; <code>Threshold</code> is ignored by <code>u2 ~= 0</code>. 

<b>Inspector Keys</b> 

These serialized keys are exposed by the block inspector. 

- <code>Criteria</code> 
- <code>Threshold</code> 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | Switch | 
| Family | Utility blocks | 
| Rendered size | 80 x 80 | 
| Phases | ALGEBRAIC | 
| Direct feedthrough | yes | 
| Internal state or history | not observed in the documented runtime | 
| Signal data type | double numeric values | 

 

<b>Algorithms</b> 

- Algebraic block. 
- Input 1 is the first data input, input 2 the control input u2, input 3 the second data input. 
- <code>u2 >= Threshold</code> passes input 1 when u2 >= Threshold; <code>u2 > Threshold</code> passes input 1 when u2 > Threshold; <code>u2 ~= 0</code> passes input 1 when u2 is not 0. Otherwise input 3 passes. 
- Any other value of <code>Criteria</code> is refused before a simulation, before a code generation and by NFlow.validate, with an error that names the expected value (see block\_names). To replace a former inequality criterion with a nonzero Threshold, subtract Threshold from the control input first. 
- Zero crossing: the surface u2 - Threshold (u2 for <code>u2 ~= 0</code>) stops variable-step solvers at the switching instant. 
- C and Rust code generation follow <code>Criteria</code> and <code>Threshold</code>. 

<b>Equation or Rule</b> 
$$y = \begin{cases} u_1, & c(u_2) \\ u_3, & \mathrm{otherwise} \end{cases} \qquad c(u_2) \in \{\, u_2 \ge \mathrm{Threshold},\; u_2 > \mathrm{Threshold},\; u_2 \neq 0 \,\}$$
 

<b>Extended Capabilities</b> 

This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block. 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/utility/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/nonlinear/Switch.cpp`



## 🔗 See also

[CompareToConstant](../../nflow_blocks/logic/CompareToConstant.md), [RelationalOperator](../../nflow_blocks/logic/RelationalOperator.md), [ManualSwitch](../../nflow_blocks/utility/ManualSwitch.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | parameter values of the de facto standard: Criteria "u2 >= Threshold", "u2 > Threshold" or "u2 ~= 0" |

<!--
## 👤 Author

Allan CORNET
-->

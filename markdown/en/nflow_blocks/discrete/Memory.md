# Memory


<p align="center">
<img src="Memory.svg" width="192"/>
</p>
Outputs its input from the previous major step.

## 📝 Syntax

- Block type: Memory

## 📥 Input argument

- u - Numeric signal u (scalar or vector).

## 📤 Output argument

- y - The input of the previous major step.

## 📄 Description


Outputs its input from the previous major step. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Discrete blocks | 
| Type | <code>Memory</code> | 
| Label | Memory | 

  

<b>Description</b> 

The block holds its input for one major step: its output is the input of the previous major step, and InitialCondition at the first step. It has no direct feedthrough, so it breaks an algebraic loop. 

With InheritSampleTime on, the block takes the sample time of the block that drives its input when that block declares a positive SampleTime, and then delays by one sample of that rate. Only the direct driver is looked at: a driver that inherits its own rate, or a driver in another subsystem level, leaves the block running at every major step. 

<b>Parameters</b> 

| Parameter | Default value | Description | 
| --- | --- | --- | 
| <code>InitialCondition</code> | 0 | Output at the first step: a scalar, or one value per element of the signal. | 
| <code>InheritSampleTime</code> | off | off: the block runs at every major step; on: it takes the positive sample time of its driver. | 

 

<b>Algorithms</b> 

- INIT loads InitialCondition; an InitialCondition whose length is neither 1 nor the signal width is an error. 
- OUTPUT writes the stored value; UPDATE stores the current input (at each sample hit of the inherited rate when there is one). 

<b>Equation or Rule</b> 
$$y_n = u_{n-1}, \quad y_0 = InitialCondition$$
 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/discrete/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/discrete/Memory.cpp`



## 🔗 See also

[UnitDelay](../../nflow_blocks/discrete/UnitDelay.md), [Delay](../../nflow_blocks/discrete/Delay.md), [ZeroOrderHold](../../nflow_blocks/discrete/ZeroOrderHold.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

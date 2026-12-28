# DiscreteFir


<p align="center">
<img src="DiscreteFir.svg" width="192"/>
</p>
Finite impulse response filter: y(k) = h0 u(k) + h1 u(k-1) + ... + hn u(k-n).

## 📝 Syntax

- Block type: DiscreteFir

## 📥 Input argument

- input ports - 1 input port: the signal to filter (scalar or vector, element by element).

## 📤 Output argument

- output ports - 1 output port, of the width of the input.

## 📄 Description


Finite impulse response filter: y(k) = h0 u(k) + h1 u(k-1) + ... + hn u(k-n). 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Discrete blocks | 
| Type | <code>DiscreteFir</code> | 
| Label | Discrete FIR Filter | 

  

<b>Description</b> 

Coefficients are the impulse response h0, h1, ..., hn, in ascending powers of z^-1 (direct form). The block is the DiscreteFilter of numerator Coefficients and denominator 1. 

The block runs the kernel of DiscreteTransferFcn: its parameters become a transfer function in z (normalized by the leading denominator coefficient), evaluated by the direct form I recurrence at each sample hit and held between the hits. The output reads the current input (direct feedthrough when the leading numerator coefficient is nonzero). Self-scheduled: the block keeps its rate inside a subsystem. 

InitialStates are the previous inputs u(-1), u(-2), ..., u(-n): a scalar sets all of them. 

<b>Parameters</b> 

| Parameter | Default value | Description | 
| --- | --- | --- | 
| <code>Coefficients</code> | [0.5, 0.5] | Filter coefficients h0, h1, ... in ascending powers of z^-1. | 
| <code>InitialStates</code> | 0 | The previous inputs u(-1), ..., u(-n): a scalar or n values. | 
| <code>SampleTime</code> | -1 | Sample time in seconds: -1 inherits the model step, inf is a constant sample time (sampled once), a text is evaluated on the model variables. | 

 

<b>Algorithms</b> 

- INIT loads the previous inputs; empty Coefficients or an InitialStates of another length than 1 or n is an error. 
- ALGEBRAIC computes the sum at a sample hit and holds it in between; UPDATE shifts the input history. 

<b>Equation or Rule</b> 
$$y(k) = \sum_{i=0}^{n} h_i \, u(k-i)$$
 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/discrete/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/discrete/DiscreteTransferFcn.cpp`



## 🔗 See also

[DiscreteFilter](../../nflow_blocks/discrete/DiscreteFilter.md), [DiscreteTransferFcn](../../nflow_blocks/discrete/DiscreteTransferFcn.md), [Delay](../../nflow_blocks/discrete/Delay.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

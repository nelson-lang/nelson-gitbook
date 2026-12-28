# DiscreteFilter


<p align="center">
<img src="DiscreteFilter.svg" width="192"/>
</p>
Discrete filter with numerator and denominator in ascending powers of z^-1.

## 📝 Syntax

- Block type: DiscreteFilter

## 📥 Input argument

- input ports - 1 input port: the signal to filter (scalar or vector, element by element).

## 📤 Output argument

- output ports - 1 output port, of the width of the input.

## 📄 Description


Discrete filter with numerator and denominator in ascending powers of z^-1. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Discrete blocks | 
| Type | <code>DiscreteFilter</code> | 
| Label | Discrete Filter | 

  

<b>Description</b> 

Numerator and Denominator are coefficients in ascending powers of z^-1, as the de facto standard: [1 0.4] over [1 -0.5] is (1 + 0.4 z^-1) / (1 - 0.5 z^-1). The shorter list is padded with zeros on the right. DiscreteTransferFcn reads the same lists in descending powers of z. 

The block runs the kernel of DiscreteTransferFcn: its parameters become a transfer function in z (normalized by the leading denominator coefficient), evaluated by the direct form I recurrence at each sample hit and held between the hits. The output reads the current input (direct feedthrough when the leading numerator coefficient is nonzero). Self-scheduled: the block keeps its rate inside a subsystem. 

InitialStates are the states of the direct form II realization, w(k) = u(k) - a1 w(k-1) - ... - an w(k-n), y(k) = b0 w(k) + ... + bn w(k-n): x(i) = w(-i) for i = 1..n, the most recent first. A scalar sets every state. They are turned into the input and output histories of the direct form I recurrence, which gives the same output. 

<b>Parameters</b> 

| Parameter | Default value | Description | 
| --- | --- | --- | 
| <code>Numerator</code> | [1] | Numerator coefficients b0, b1, ... in ascending powers of z^-1. | 
| <code>Denominator</code> | [1, 0.5] | Denominator coefficients a0, a1, ... in ascending powers of z^-1; a0 must be nonzero. | 
| <code>InitialStates</code> | 0 | Initial states of the direct form II realization: a scalar or one value per state (n = the longer list length - 1). | 
| <code>SampleTime</code> | -1 | Sample time in seconds: -1 inherits the model step, inf is a constant sample time (sampled once), a text is evaluated on the model variables. | 

 

<b>Algorithms</b> 

- INIT pads both lists to the same length, normalizes by a0 and loads the histories given by InitialStates. A zero a0, an empty Numerator or an InitialStates of another length is an error. 
- ALGEBRAIC computes the output at a sample hit and holds it in between; UPDATE shifts the histories at the sample hit. 

<b>Equation or Rule</b> 
$$H(z) = \frac{b_0 + b_1 z^{-1} + \dots + b_n z^{-n}}{a_0 + a_1 z^{-1} + \dots + a_n z^{-n}}$$
 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/discrete/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/discrete/DiscreteTransferFcn.cpp`



## 🔗 See also

[DiscreteTransferFcn](../../nflow_blocks/discrete/DiscreteTransferFcn.md), [DiscreteFir](../../nflow_blocks/discrete/DiscreteFir.md), [DiscreteZeroPole](../../nflow_blocks/discrete/DiscreteZeroPole.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

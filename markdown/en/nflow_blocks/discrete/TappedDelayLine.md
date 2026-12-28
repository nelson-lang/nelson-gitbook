# TappedDelayLine


<p align="center">
<img src="TappedDelayLine.svg" width="72"/>
</p>
Outputs the last N samples of a scalar signal as a vector.

## 📝 Syntax

- Block type: TappedDelayLine

## 📥 Input argument

- u - Scalar numeric signal.

## 📤 Output argument

- y - Vector of N delayed samples (N + 1 with includeCurrent).

## 📄 Description


Outputs the last N samples of a scalar signal as a vector. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Discrete blocks | 
| Type | <code>TappedDelayLine</code> | 
| Label | Tapped Delay | 

  

<b>Description</b> 

The block samples its scalar input at its own period and outputs the N previous samples as one vector. Between two sample hits the output is held. 

With includeCurrent on, the current sample is added: last with Oldest, first with Newest. The block then reads its input directly; otherwise it breaks an algebraic loop. 

The output ports of the generated code are out\_<id>, out\_<id>\_p1, ... (one per element). 

<b>Parameters</b> 

| Parameter | Default value | Description | 
| --- | --- | --- | 
| <code>NumDelays</code> | 4 | Number of delays N: a positive integer (the -1 of the de facto standard, which infers N, is not supported). | 
| <code>vinit</code> | 0 | Value of the samples before the first hit (a finite scalar). | 
| <code>DelayOrder</code> | Oldest | Oldest: oldest sample first; Newest: newest sample first. | 
| <code>includeCurrent</code> | off | on: adds the current input to the output. | 
| <code>samptime</code> | -1 | Sample period in seconds; -1 takes the base step. | 

 

<b>Algorithms</b> 

- At each sample hit k, the history holds u(k-1), ..., u(k-N); the output is built from it (and from u(k) with includeCurrent), then u(k) enters the history. 
- A vector input, a NumDelays that is not a positive integer, an unknown DelayOrder or a period that is neither -1 nor positive is an error. 

<b>Equation or Rule</b> 
$$y = \left[u(k-N), \dots, u(k-1)\right] \ \text{(Oldest)}, \quad y = \left[u(k-1), \dots, u(k-N)\right] \ \text{(Newest)}$$
 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/discrete/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/discrete/TappedDelayLine.cpp`



## 🔗 See also

[Delay](../../nflow_blocks/discrete/Delay.md), [UnitDelay](../../nflow_blocks/discrete/UnitDelay.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

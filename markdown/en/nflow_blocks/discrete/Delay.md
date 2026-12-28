# Delay


<p align="center">
<img src="Delay.svg" width="72"/>
</p>
Delays a sampled signal by an integer number of samples.

## 📝 Syntax

- Block type: Delay

## 📥 Input argument

- u - Numeric signal u (scalar or vector).
- d - Delay length, when DelayLengthSource is Input port (rounded, at least 1, clipped to DelayLengthUpperLimit).
- enable - Enable line, when ShowEnablePort is on: the block runs while it is positive.
- reset - External reset line, when ExternalReset is not None.
- x0 - Initial condition, when InitialConditionSource is Input port (read at the first sample hit).

## 📤 Output argument

- y - The input delayed by the delay length.

## 📄 Description


Delays a sampled signal by an integer number of samples. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Discrete blocks | 
| Type | <code>Delay</code> | 
| Label | Discrete Delay | 

  

<b>Description</b> 

The block outputs its input delayed by DelayLength samples of SampleTime. During the first DelayLength samples the output is InitialCondition. 

The input ports follow the order u, d, enable, reset, x0; only the ports the parameters ask for are shown. 

Without any port beyond u the block answers from its buffer and breaks an algebraic loop. A length, enable, reset or initial-condition port makes the block read its current inputs (direct feedthrough on those ports). 

<b>Parameters</b> 

| Parameter | Default value | Description | 
| --- | --- | --- | 
| <code>DelayLength</code> | 1 | Delay length in samples (at least 1). | 
| <code>DelayLengthSource</code> | Dialog | Dialog: DelayLength; Input port: the d input. | 
| <code>DelayLengthUpperLimit</code> | 100 | Largest delay read from the d input (the buffer size). | 
| <code>InitialCondition</code> | 0 | Output of the first samples and value restored by a reset: a scalar, or one value per element. | 
| <code>InitialConditionSource</code> | Dialog | Dialog: InitialCondition; Input port: the x0 input. | 
| <code>ExternalReset</code> | None | None, Rising, Falling, Either (edges of the reset line), Level (while nonzero and on the return to zero) or Level hold (while nonzero). | 
| <code>ShowEnablePort</code> | off | on: adds the enable input; while it is not positive the block holds its output and its buffer. | 
| <code>SampleTime</code> | 0.1 | Sample period in seconds; -1 and 0 take the base step, inf samples once. | 

 

<b>Algorithms</b> 

- INIT fills the buffer with InitialCondition; an InitialCondition whose length is neither 1 nor the signal width is an error, and so is an unknown parameter value. 
- At each sample hit: a reset refills the buffer with the initial condition and outputs it; otherwise the output is the value stored d samples ago; then the input enters the buffer. 
- A length read from the d input is rounded to the nearest integer and clipped to DelayLengthUpperLimit; a length below 1 stops the simulation with an error. 

<b>Equation or Rule</b> 
$$y_k = u_{k-D}, \quad y_k = InitialCondition \text{ for } k < D$$
 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/discrete/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/discrete/Delay.cpp`



## 🔗 See also

[UnitDelay](../../nflow_blocks/discrete/UnitDelay.md), [Memory](../../nflow_blocks/discrete/Memory.md), [TransportDelay](../../nflow_blocks/continuous/TransportDelay.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | InitialCondition, DelayLengthSource, InitialConditionSource, ExternalReset and ShowEnablePort parameters |

<!--
## 👤 Author

Allan CORNET
-->

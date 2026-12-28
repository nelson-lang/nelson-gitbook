# Step


<p align="center">
<img src="Step.svg" width="192"/>
</p>
Steps from an initial value to a final value at a given time.

## 📝 Syntax

- Block type: Step

## 📤 Output argument

- y - Before for t < Time, After for t >= Time.

## 📄 Description


Steps from an initial value to a final value at a given time. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Source blocks | 
| Type | <code>Step</code> | 
| Label | Step | 

  

<b>Description</b> 

The block outputs Before until the step time Time, then After. With the default values (Time 0, Before 0, After 1) it is the unit step. 

SampleTime 0 (or -1) gives a continuous output that switches exactly at Time: the variable-step solvers stop on that instant. A positive SampleTime gives a sampled output: the value changes at the first sample hit at or after Time and is held between hits. SampleTime inf gives a constant output, the value at the start time. 

<b>Parameters</b> 

| Parameter | Default value | Description | 
| --- | --- | --- | 
| <code>Time</code> | 0 | Step time, in seconds. | 
| <code>Before</code> | 0 | Initial value: the output for t < Time. | 
| <code>After</code> | 1 | Final value: the output for t >= Time. | 
| <code>SampleTime</code> | 0 | 0 or -1: continuous output; positive: sampled output; inf: constant output. | 

 

<b>Algorithms</b> 

- OUTPUT writes Before or After; ZERO\_CROSSING reports the switching instant to the variable-step solvers. 
- With a positive SampleTime Ts, the last sample hit is t0 + floor((t - t0)/Ts)\*Ts (t0 the start time) and the output is After once that hit has reached Time. 
- Time, Before and After are tunable from a dashboard in the generated code. 

<b>Equation or Rule</b> 
$$y(t) = \begin{cases} Before, & t < Time \\ After, & t \ge Time \end{cases}$$
 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/source/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/source/Step.cpp`



## 🔗 See also

[Ramp](../../nflow_blocks/source/Ramp.md), [impulse](../../nflow_blocks/source/impulse.md), [Constant](../../nflow_blocks/source/Constant.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | Before, After and SampleTime parameters |

<!--
## 👤 Author

Allan CORNET
-->

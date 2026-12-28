# Sin


<p align="center">
<img src="Sin.svg" width="192"/>
</p>
Generates a sinusoidal signal.

## 📝 Syntax

- Block type: Sin

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Generates a sinusoidal signal. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Source blocks | 
| Type | <code>Sin</code> | 
| Label | Sine | 

  

<b>Description</b> 

Sinusoidal source with amplitude, frequency and phase. The Frequency is an angular frequency in rad/s and the Phase is in rad: a wave of f Hz takes a Frequency of 2\*pi\*f. 

As the de facto standard block, SineType 'Time based' (the default) gives Amplitude\*sin(Frequency\*t + Phase) + Bias; with a positive SampleTime, t is the last sample hit and the output is held between the hits. SineType 'Sample based' gives Amplitude\*sin(2\*pi\*(k + Offset)/Samples) + Bias, where k is the index of the sample hit (one sample every SampleTime, or every model step when SampleTime is 0 or -1). The block has no state: the sample clock is computed from the time, so a sampled sine keeps its rate inside a subsystem. 

<b>Ports</b> 

<b>Input(s)</b> 

This block declares no input ports. 

<b>Output(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Numeric signal produced by the block. | right | x=80, y=40 | 

 

<b>Parameters</b> 

| Parameter | Default value | Description | 
| --- | --- | --- | 
| <code>Amplitude</code> | 1 | Peak amplitude of the wave. | 
| <code>Frequency</code> | 1 | Angular frequency, in rad/s. | 
| <code>Phase</code> | 0 | Phase at t = 0, in rad. | 
| <code>Bias</code> | 0 | Value added to the output. | 
| <code>SineType</code> | 'Time based' | 'Time based': the sine of the time; 'Sample based': the sine of the sample index. | 
| <code>Samples</code> | 10 | Sample based: number of samples per period. | 
| <code>Offset</code> | 0 | Sample based: offset of the sample index, in samples. | 
| <code>SampleTime</code> | 0 | Time based: 0 (or -1) continuous, a positive period samples the wave and holds it, inf samples it once. Sample based: the period of the samples (0 or -1: the model step). | 

 

<b>Inspector Keys</b> 

These serialized keys are exposed by the block inspector. 

- <code>Amplitude</code> 
- <code>Frequency</code> 
- <code>Phase</code> 
- <code>Bias</code> 
- <code>SineType</code> 
- <code>Samples</code> 
- <code>Offset</code> 
- <code>SampleTime</code> 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | Sin | 
| Family | Source blocks | 
| Rendered size | 80 x 80 | 
| Phases | OUTPUT | 
| Direct feedthrough | see Algorithms | 
| Internal state or history | not observed in the documented runtime | 
| Signal data type | double numeric values | 

 

<b>Algorithms</b> 

- OUTPUT block with no inputs. 
- Uses Amplitude, Frequency (rad/s), Phase (rad), Bias and the simulation time, or the sample index in the sample-based mode. 
- A SineType other than 'Time based' or 'Sample based', or a Samples that is not positive, stops the run with an error. 

<b>Equation or Rule</b> 
$$y = Amplitude\,\sin(Frequency\,t + Phase) + Bias$$
 
$$y_k = Amplitude\,\sin\left(2\pi\,\frac{k + Offset}{Samples}\right) + Bias$$
 

<b>Extended Capabilities</b> 

This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block. 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/source/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/source/Sin.cpp`



## 🔗 See also

[chirp](../../nflow_blocks/source/chirp.md), [UniformRandomNumber](../../nflow_blocks/source/UniformRandomNumber.md), [Clock](../../nflow_blocks/source/Clock.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 1.1.0   | Frequency in rad/s (nflow-3). |
| 2.0.0   | Bias, SineType ('Sample based': Samples, Offset) and SampleTime. |

<!--
## 👤 Author

Allan CORNET
-->

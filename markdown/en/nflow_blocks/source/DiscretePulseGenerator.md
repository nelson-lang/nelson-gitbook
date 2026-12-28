# DiscretePulseGenerator


<p align="center">
<img src="DiscretePulseGenerator.svg" width="192"/>
</p>
Pulse Generator: a periodic pulse train (Amplitude, Period, Width, StartTime, Offset).

## 📝 Syntax

- Block type: DiscretePulseGenerator

## 📥 Input argument

- input ports - No input ports (this block has none).

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Pulse Generator: a periodic pulse train. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Source | 
| Type | <code>DiscretePulseGenerator</code> | 
| Label | Pulse Generator | 

  

<b>Description</b> 

A periodic pulse train with no input. Starting at <code>StartTime</code>, the output is <code>Offset + Amplitude</code> during the first <code>Width</code> percent of each <code>Period</code>, and <code>Offset</code> otherwise. Stateless (a pure function of time). 

As the de facto standard block, <code>PulseType</code> selects the mode. <code>'Time based'</code> (the default): <code>Period</code> and <code>PhaseDelay</code> are in seconds and <code>Width</code> is a percentage of the period; the pulses start at <code>StartTime + PhaseDelay</code> (<code>StartTime</code> is the historical NFlow name of the delay). With a positive <code>SampleTime</code>, the train is evaluated at the last sample hit and held between the hits (0 or -1: continuous; inf: sampled once). <code>'Sample based'</code>: <code>Period</code>, <code>Width</code> and <code>PhaseDelay</code> count samples of the sample clock (one sample every <code>SampleTime</code>, or every model step when it is 0 or -1): the output is <code>Offset + Amplitude</code> for the sample indices k >= PhaseDelay with mod(k - PhaseDelay, Period) < Width. <code>StartTime</code> must stay 0 in this mode. 

<b>Ports</b> 

This block has no input ports. 

<b>Output(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Numeric signal produced by the block. | right | x=80, y=40 | 

 

<b>Parameters</b> 

| Parameter | Default value | 
| --- | --- | 
| <code>Amplitude</code> | 1 | 
| <code>Period</code> | 1 | 
| <code>Width</code> | 50 | 
| <code>StartTime</code> | 0 | 
| <code>Offset</code> | 0 | 
| <code>PulseType</code> | 'Time based' | 
| <code>PhaseDelay</code> | 0 | 
| <code>SampleTime</code> | 0 | 

 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | DiscretePulseGenerator | 
| Family | Source | 
| Rendered size | 80 x 80 | 
| Phases | OUTPUT | 
| Internal state or history | no | 
| Signal data type | double numeric values | 

 

<b>Algorithms</b> 

- OUTPUT: evaluates the pulse train at the current time (time based) or at the current sample index (sample based). 
- A PulseType other than 'Time based' or 'Sample based', or a nonzero StartTime with 'Sample based', stops the run with an error. 

<b>Equation or Rule</b> 
$$y(t) = \text{Offset} + \begin{cases} A & \bmod(t-t_0, T) < \frac{W}{100} T \\ 0 & \text{otherwise} \end{cases}$$
 
$$y_k = \text{Offset} + \begin{cases} A & k \ge D \text{ and } \bmod(k-D, T) < W \\ 0 & \text{otherwise} \end{cases}$$
 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/source/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/source/periodic.cpp`


## 💡 Example

Generate a pulse train (amplitude 1, period 1, 50% duty).

```matlab
d.blocks={ struct('id','p','type','DiscretePulseGenerator','inputs',0,'outputs',1,'params',struct('Amplitude',1,'Period',1,'Width',50,'StartTime',0,'Offset',0)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','p','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.05; d.duration=2.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 See also

[SignalGenerator](../../nflow_blocks/source/SignalGenerator.md), [Step](../../nflow_blocks/source/Step.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | PulseType ('Sample based'), PhaseDelay and SampleTime. |

<!--
## 👤 Author

Allan CORNET
-->

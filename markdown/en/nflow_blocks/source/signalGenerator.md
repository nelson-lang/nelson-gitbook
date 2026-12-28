# SignalGenerator


<p align="center">
<img src="SignalGenerator.svg" width="72"/>
</p>
Configurable periodic source: sine, square or sawtooth (Amplitude, Frequency).

## 📝 Syntax

- Block type: SignalGenerator

## 📥 Input argument

- input ports - No input ports (this block has none).

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Configurable periodic source: sine, square or sawtooth (Amplitude, Frequency). 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Source | 
| Type | <code>SignalGenerator</code> | 
| Label | Signal Generator | 

  

<b>Description</b> 

A configurable periodic source with no input. <code>Waveform</code> is "sine", "square" or "sawtooth", scaled by <code>Amplitude</code>, with <code>Frequency</code> given in the unit chosen by <code>Units</code>: "rad/sec" (the default) or "Hertz". With f the frequency in Hz (Frequency/(2\*pi) in rad/sec), sine = A\*sin(2\*pi\*f\*t); square = A\*sign(sin(2\*pi\*f\*t)); sawtooth ramps linearly from -A to +A over each period. Stateless (a pure function of time). 

<b>Ports</b> 

This block has no input ports. 

<b>Output(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Numeric signal produced by the block. | right | x=80, y=40 | 

 

<b>Parameters</b> 

| Parameter | Default value | 
| --- | --- | 
| <code>Waveform</code> | sine | 
| <code>Amplitude</code> | 1 | 
| <code>Frequency</code> | 1 | 
| <code>Units</code> | rad/sec | 

 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | SignalGenerator | 
| Family | Source | 
| Rendered size | 80 x 80 | 
| Phases | OUTPUT | 
| Internal state or history | no | 
| Signal data type | double numeric values | 

 

<b>Algorithms</b> 

- OUTPUT: evaluates the selected waveform at the current time. 

<b>Equation or Rule</b> 
$$y(t) = A\,\sin(2\pi f t) \quad(\text{sine})$$
 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/source/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/source/SignalGenerator.cpp`


## 💡 Example

Generate a 1 Hz sine of amplitude 2.

```matlab
d.format='nflow-3';
d.blocks={ struct('id','g','type','SignalGenerator','inputs',0,'outputs',1,'params',struct('Waveform','sine','Amplitude',2,'Frequency',1,'Units','Hertz')), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','g','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=1.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 See also

[Sin](../../nflow_blocks/source/Sin.md), [RepeatingSequenceInterpolated](../../nflow_blocks/source/RepeatingSequenceInterpolated.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 1.1.0   | Units parameter ("rad/sec" by default, or "Hertz"). |

<!--
## 👤 Author

Allan CORNET
-->

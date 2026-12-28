# Relay


<p align="center">
<img src="Relay.svg" width="192"/>
</p>
Relay: latching two-threshold switch (OnSwitchValue, OffSwitchValue, OnOutputValue, OffOutputValue).

## 📝 Syntax

- Block type: Relay

## 📥 Input argument

- input ports - 1 input port(s) declared.

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Relay: a latching switch with two thresholds (hysteresis). 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Nonlinear | 
| Type | <code>Relay</code> | 
| Label | Relay | 

  

<b>Description</b> 

The output latches: it switches to <code>OnOutputValue</code> when the input u is greater than or equal to <code>OnSwitchValue</code>, to <code>OffOutputValue</code> when u is less than or equal to <code>OffSwitchValue</code>, and holds its previous value in between. It starts off (<code>OffOutputValue</code>). This two-threshold behaviour is the classic relay with hysteresis. Stateful (latched output). 

<b>Ports</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Control input compared against the thresholds. | left | x=0, y=40 | 

 

<b>Output(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Latched relay output (OnOutputValue or OffOutputValue). | right | x=80, y=40 | 

 

<b>Parameters</b> 

| Parameter | Default value | 
| --- | --- | 
| <code>OnSwitchValue</code> | eps | 
| <code>OffSwitchValue</code> | eps | 
| <code>OnOutputValue</code> | 1 | 
| <code>OffOutputValue</code> | 0 | 

 

The parameters are expressions (<code>eps</code> is resolved). <code>OnSwitchValue</code> must be greater than or equal to <code>OffSwitchValue</code>, otherwise the block is refused with an error. The former parameter names are refused with an error that names the new one (see block\_names). 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | Relay | 
| Family | Nonlinear | 
| Rendered size | 80 x 80 | 
| Phases | INIT, OUTPUT, UPDATE | 
| Internal state or history | yes (latched output) | 
| Signal data type | double numeric values | 

 

<b>Algorithms</b> 

- INIT: start off, at OffOutputValue. 
- OUTPUT: emit the latched value. 
- UPDATE: switch to OnOutputValue when u >= OnSwitchValue, to OffOutputValue when u <= OffSwitchValue, otherwise hold. 

<b>Equation or Rule</b> 
$$y \leftarrow \begin{cases} \mathrm{OnOutputValue} & u \ge \mathrm{OnSwitchValue} \\ \mathrm{OffOutputValue} & u \le \mathrm{OffSwitchValue} \\ y & \text{otherwise} \end{cases}$$
 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/nonlinear/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/nonlinear/Relay.cpp`


## 💡 Example

Relay driven by a sine crossing both thresholds.

```matlab
d.format='nflow-3';
d.blocks={ struct('id','s','type','Sin','inputs',0,'outputs',1,'params',struct('Amplitude',2,'Frequency',2*pi)), struct('id','r','type','Relay','inputs',1,'outputs',1,'params',struct('OnSwitchValue',1,'OffSwitchValue',-1,'OnOutputValue',1,'OffOutputValue',0)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','s','to','r','fromIndex',0,'toIndex',0), struct('from','r','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.02; d.duration=2.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 See also

[Saturate](../../nflow_blocks/nonlinear/Saturate.md), [DeadZone](../../nflow_blocks/nonlinear/DeadZone.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | parameters OnSwitchValue, OffSwitchValue, OnOutputValue and OffOutputValue of the de facto standard |

<!--
## 👤 Author

Allan CORNET
-->

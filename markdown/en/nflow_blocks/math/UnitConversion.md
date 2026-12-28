# UnitConversion


<p align="center">
<img src="UnitConversion.svg" width="72"/>
</p>
Converts a signal from one unit to another.

## 📝 Syntax

- Block type: UnitConversion

## 📥 Input argument

- input ports - 1 input port(s) declared.

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Converts a signal from one unit to another. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Math blocks | 
| Type | <code>UnitConversion</code> | 
| Label | Unit Conversion | 

  

<b>Description</b> 

Gives the input, expressed in <b>InputUnit</b>, in <b>OutputUnit</b>. Each unit is resolved to a factor and an offset with respect to the SI base units (kg, m, s, A, K, mol, cd) and the radian; the two units must have the same dimensions. 

<b>Ports</b> 

<b>Input(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Numeric signal read by the block. | left | x=0, y=40 | 

 

<b>Output(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Numeric signal produced by the block. | right | x=80, y=40 | 

 

<b>Parameters</b> 

| Parameter | Default value | 
| --- | --- | 
| <code>InputUnit</code> | m | 
| <code>OutputUnit</code> | mm | 

 

<b>Inspector Keys</b> 

These serialized keys are exposed by the block inspector. 

- <code>InputUnit</code> 
- <code>OutputUnit</code> 

<b>Units</b> 

A unit is a product of factors separated by <b>.</b> or <b>\*</b>; the factors after <b>/</b> are in the denominator, and an integer exponent follows a factor (<code>m/s2</code>, <code>kg.m2/s2</code>, <code>s^-1</code>, <code>km/h</code>). A factor is a symbol, optionally preceded by an SI prefix (Y Z E P T G M k h da d c m u n p f a z y). 

Symbols: <code>1</code>, <code>%</code>, <code>g</code>, <code>t</code>, <code>lb</code>, <code>m</code>, <code>in</code>, <code>ft</code>, <code>mi</code>, <code>s</code>, <code>min</code>, <code>h</code>, <code>d</code>, <code>A</code>, <code>K</code>, <code>degC</code>, <code>degF</code>, <code>degR</code>, <code>mol</code>, <code>cd</code>, <code>rad</code>, <code>sr</code>, <code>deg</code>, <code>rev</code>, <code>rpm</code>, <code>Hz</code>, <code>N</code>, <code>lbf</code>, <code>Pa</code>, <code>bar</code>, <code>atm</code>, <code>psi</code>, <code>J</code>, <code>Wh</code>, <code>eV</code>, <code>W</code>, <code>C</code>, <code>V</code>, <code>F</code>, <code>Ohm</code>, <code>S</code>, <code>Wb</code>, <code>T</code>, <code>H</code>, <code>l</code>, <code>L</code>. 

The offsets of <code>degC</code> and <code>degF</code> apply to an absolute temperature written alone; in a compound unit (<code>degC/s</code>) the unit is a difference and has no offset. Incompatible or unknown units stop the simulation at initialization. 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | UnitConversion | 
| Family | Math blocks | 
| Rendered size | 80 x 80 | 
| Phases | INIT, ALGEBRAIC | 
| Direct feedthrough | yes | 
| Internal state or history | not observed in the documented runtime | 
| Signal data type | double numeric values | 

 

<b>Algorithms</b> 

- INIT resolves both units and stops the simulation when a unit is unknown or the units are not compatible. 
- Algebraic block, element-wise. Requires the first input port. 
- NFlow.ssp.import inserts this block for the unit conversions of SSP connections; NFlow.ssp.export writes it back as a unit conversion of the connection. 

<b>Equation or Rule</b> 
$$y = \frac{f_{in}}{f_{out}} u + \frac{o_{in} - o_{out}}{f_{out}}$$
 

<b>Extended Capabilities</b> 

This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/math/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/math/UnitConversion.cpp`



## 🔗 See also

[Gain](../../nflow_blocks/math/Gain.md), [Bias](../../nflow_blocks/math/Bias.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.1.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

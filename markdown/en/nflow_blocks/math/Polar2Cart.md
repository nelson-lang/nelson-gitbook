# Polar2Cart


<p align="center">
<img src="Polar2Cart.svg" width="72"/>
</p>
Converts polar coordinates to Cartesian coordinates.

## 📝 Syntax

- Block type: Polar2Cart

## 📥 Input argument

- r - Radius.
- theta - Angle in radians.

## 📤 Output argument

- x - x = r cos(theta).
- y - y = r sin(theta).

## 📄 Description


Converts polar coordinates to Cartesian coordinates. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Math blocks | 
| Type | <code>Polar2Cart</code> | 
| Label | Polar to Cartesian | 

  

<b>Description</b> 

Element-wise conversion; a scalar input is broadcast to the width of the other one. No parameter, no state. 

<b>Parameters</b> 

This block has no parameter. 

<b>Algorithms</b> 

- x = r cos(theta), y = r sin(theta), element by element. 

<b>Equation or Rule</b> 
$$x = r\cos\theta, \quad y = r\sin\theta$$
 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/math/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/math/Polar2Cart.cpp`



## 🔗 See also

[Cart2Polar](../../nflow_blocks/math/Cart2Polar.md), [Trigonometry](../../nflow_blocks/math/Trigonometry.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

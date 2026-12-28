# Cart2Polar


<p align="center">
<img src="Cart2Polar.svg" width="72"/>
</p>
Converts Cartesian coordinates to polar coordinates.

## 📝 Syntax

- Block type: Cart2Polar

## 📥 Input argument

- x - x coordinate.
- y - y coordinate.

## 📤 Output argument

- r - Radius sqrt(x^2 + y^2).
- theta - Angle atan2(y, x) in radians, in [-pi, pi].

## 📄 Description


Converts Cartesian coordinates to polar coordinates. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Math blocks | 
| Type | <code>Cart2Polar</code> | 
| Label | Cartesian to Polar | 

  

<b>Description</b> 

Element-wise conversion; a scalar input is broadcast to the width of the other one. No parameter, no state. 

<b>Parameters</b> 

This block has no parameter. 

<b>Algorithms</b> 

- r = sqrt(x^2 + y^2), theta = atan2(y, x), element by element. 

<b>Equation or Rule</b> 
$$r = \sqrt{x^2 + y^2}, \quad \theta = \operatorname{atan2}(y, x)$$
 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/math/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/math/Cart2Polar.cpp`



## 🔗 See also

[Polar2Cart](../../nflow_blocks/math/Polar2Cart.md), [Trigonometry](../../nflow_blocks/math/Trigonometry.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

# DeadZoneDynamic


<p align="center">
<img src="DeadZoneDynamic.svg" width="72"/>
</p>
Zero output inside a zone given by two input signals.

## 📝 Syntax

- Block type: DeadZoneDynamic

## 📥 Input argument

- up - Upper limit (signal), broadcast when scalar.
- u - Numeric signal u (scalar or vector).
- lo - Lower limit (signal), broadcast when scalar.

## 📤 Output argument

- y - Output, with the shape of the widest input.

## 📄 Description


Zero output inside a zone given by two input signals. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Nonlinear blocks | 
| Type | <code>DeadZoneDynamic</code> | 
| Label | Dead Zone Dynamic | 

  

<b>Description</b> 

The output is zero while u lies in [lo, up]; outside, it is the distance from u to the nearest bound. The input ports follow the order up, u, lo of the de facto standard block. 

The block has no parameter and no state; its output depends directly on its three inputs. 

<b>Parameters</b> 

This block has no parameter. 

<b>Algorithms</b> 

- y = u - up when u > up, y = u - lo when u < lo, y = 0 otherwise, element by element. 

<b>Equation or Rule</b> 
$$y = \begin{cases} u - up & u > up \\ u - lo & u < lo \\ 0 & \text{otherwise} \end{cases}$$
 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/nonlinear/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/nonlinear/DeadZoneDynamic.cpp`



## 🔗 See also

[DeadZone](../../nflow_blocks/nonlinear/DeadZone.md), [SaturationDynamic](../../nflow_blocks/nonlinear/SaturationDynamic.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

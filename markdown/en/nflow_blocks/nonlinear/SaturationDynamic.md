# SaturationDynamic


<p align="center">
<img src="SaturationDynamic.svg" width="72"/>
</p>
Bounds a signal to limits given by two input signals.

## 📝 Syntax

- Block type: SaturationDynamic

## 📥 Input argument

- up - Upper limit (signal), broadcast when scalar.
- u - Numeric signal u (scalar or vector).
- lo - Lower limit (signal), broadcast when scalar.

## 📤 Output argument

- y - Bounded signal, with the shape of the widest input.

## 📄 Description


Bounds a signal to limits given by two input signals. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Nonlinear blocks | 
| Type | <code>SaturationDynamic</code> | 
| Label | Saturation Dynamic | 

  

<b>Description</b> 

The output is the input u bounded by the signals up and lo. The input ports follow the order up, u, lo of the de facto standard block. 

The block has no parameter and no state; its output depends directly on its three inputs. 

<b>Parameters</b> 

This block has no parameter. 

<b>Algorithms</b> 

- y = up when u > up, y = lo when u < lo, y = u otherwise (up is tested first when lo > up), element by element. 

<b>Equation or Rule</b> 
$$y = \begin{cases} up & u > up \\ lo & u < lo \\ u & \text{otherwise} \end{cases}$$
 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/nonlinear/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/nonlinear/SaturationDynamic.cpp`



## 🔗 See also

[Saturate](../../nflow_blocks/nonlinear/Saturate.md), [DeadZoneDynamic](../../nflow_blocks/nonlinear/DeadZoneDynamic.md), [RateLimiterDynamic](../../nflow_blocks/nonlinear/RateLimiterDynamic.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

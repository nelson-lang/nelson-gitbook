# Math

Mathematical function of the input.

## 📝 Syntax

- Block type: Math

## 📥 Input argument

- input ports - 1 input port(s) declared.

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Mathematical function of the input. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Math blocks | 
| Type | <code>Math</code> | 
| Label | Math Function | 

 

<b>Description</b> 

Applies the mathematical function selected by the <code>Function</code> parameter, element-wise, with scalar expansion for vector signals. 

<b>Function</b> 

Single-input values: <code>exp</code> (default), <code>log</code>, <code>10^u</code> (10 raised to the input), <code>log10</code>, <code>magnitude^2</code> (\|u\|^2), <code>square</code> (u\*u), <code>conj</code> (complex conjugate), <code>reciprocal</code> (1/u). 

Two-input values (u1 on port 1, u2 on port 2): <code>pow</code> (u1^u2), <code>hypot</code> (sqrt(u1^2+u2^2)), <code>rem</code> (remainder with the sign of u1), <code>mod</code> (modulo with the sign of u2, mod(u1,0)=u1). 

Only these 12 values are accepted. The trigonometric and hyperbolic functions (<code>sin</code>, <code>cos</code>, <code>tan</code>, <code>asin</code>, <code>acos</code>, <code>atan</code>, <code>sinh</code>, <code>cosh</code>, <code>tanh</code>) are values of the [Trigonometry](../../nflow_blocks/math/Trigonometry.md) block (same <code>Function</code>), the square root is the [Sqrt](../../nflow_blocks/math/Sqrt.md) block and the sign is the [Signum](../../nflow_blocks/math/Signum.md) block. A Math block with one of these functions, or with another value, is refused before a simulation, before a code generation and by NFlow.validate, with an error that names the block or the value to use. 

This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block. 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/math/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/math/Math.cpp`



## 🔗 See also

[Trigonometry](../../nflow_blocks/math/Trigonometry.md), [Sqrt](../../nflow_blocks/math/Sqrt.md), [Signum](../../nflow_blocks/math/Signum.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | replaces the former complex conjugate block (see block_names): Function "conj"; parameter values of the de facto standard (trigonometric functions in Trigonometry, sqrt in Sqrt, sign in Signum) |

<!--
## 👤 Author

Allan CORNET
-->

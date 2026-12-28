# RealImagToComplex

Builds a complex signal from real and imaginary inputs.

## 📝 Syntax

- Block type: RealImagToComplex

## 📥 Input argument

- input ports - 2 input port(s) declared.

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Builds a complex signal from real and imaginary inputs. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Math blocks | 
| Type | <code>RealImagToComplex</code> | 
| Label | Re-Im to Complex | 

 

<b>Description</b> 

Combines input port 1 (real part) and input port 2 (imaginary part) into one complex output signal. 

Complexity is a per-port attribute orthogonal to the numeric type: the complex signal flows through the complex-aware math blocks (Gain, Sum, Product, UnaryMinus, Math with Function "conj") and the routing blocks, and back to real signals through <code>ComplexToRealImag</code>, <code>ComplexToMagnitudeAngle</code> or <code>Abs</code> (magnitude). 

This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block. 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/math/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/math/complexOps.cpp`



## 🔗 See also

[ComplexToRealImag](../../nflow_blocks/math/ComplexToRealImag.md), [MagnitudeAngleToComplex](../../nflow_blocks/math/MagnitudeAngleToComplex.md), [Math](../../nflow_blocks/math/Math.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

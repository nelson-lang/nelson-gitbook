# Product


<p align="center">
<img src="Product.svg" width="192"/>
</p>
Multiplies connected inputs.

## 📝 Syntax

- Block type: Product

## 📥 Input argument

- input ports - The number of input ports is configurable.

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Multiplies connected inputs. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Math blocks | 
| Type | <code>Product</code> | 
| Label | Mult | 

  

<b>Description</b> 

Multiplies or divides connected inputs in element-wise or matrix mode. The Inputs parameter specifies the operation for each port. The spacer <code>|</code> only places the ports on the icon: <code>"*|/"</code> is the same as <code>"*/"</code>. 

In matrix mode, a nonscalar divisor must be square and use single or double precision. Convert integer inputs before matrix division. 

With one input in element-wise mode (<code>Inputs</code> <code>"*"</code> or 1), the block multiplies the elements of that input: the output is a scalar. <code>Multiplication</code> <code>"Matrix(*)"</code> with <code>Inputs</code> <code>"**"</code> gives the matrix product of two inputs; <code>"*/"</code> divides input 1 by input 2. 

A singular matrix divisor stops simulation with a diagnostic. Generated C and Rust models signal a singular divisor with NaN output values; their step function has no error return. 

<b>Ports</b> 

Input ports are arranged according to the configured operations. 

<b>Output(s)</b> 

One output carries the result. 

<b>Parameters</b> 

Inputs selects multiplication or division for each port. Multiplication selects element-wise or matrix operations. 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | Product | 
| Family | Math blocks | 
| Rendered size | Depends on the configuration and can be resized. | 
| Phases | ALGEBRAIC | 
| Direct feedthrough | yes | 
| Internal state or history | not observed in the documented runtime | 
| Signal data type | Numeric signals; supported types depend on the operation. | 

 

<b>Algorithms</b> 

- Algebraic block. 
- Applies the configured multiplication or division to each connected input in order; unconnected ports are skipped. 

<b>Equation or Rule</b> 

Each input is multiplied or divided into the result in port order. 

<b>Extended Capabilities</b> 

This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block. 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/math/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/math/Product.cpp`



## 🔗 See also

[Sum](../../nflow_blocks/math/Sum.md), [Gain](../../nflow_blocks/math/Gain.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | replaces the former division, element product and matrix product blocks (see block_names): Inputs "*/", one input with Inputs "*", Multiplication "Matrix(*)" |

<!--
## 👤 Author

Allan CORNET
-->

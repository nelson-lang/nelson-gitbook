# ZeroPole


<p align="center">
<img src="ZeroPole.svg" width="192"/>
</p>
Continuous transfer function given by its zeros, poles and gain.

## 📝 Syntax

- Block type: ZeroPole

## 📥 Input argument

- input ports - 1 input port (scalar or vector, element by element).

## 📤 Output argument

- output ports - 1 output port, of the width of the input.

## 📄 Description


Continuous transfer function given by its zeros, poles and gain. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Continuous blocks | 
| Type | <code>ZeroPole</code> | 
| Label | Zero-Pole | 

  

<b>Description</b> 

The transfer function is Gain (s - z1)...(s - zm) / ((s - p1)...(s - pn)). Zeros and Poles are real or complex values: a number, a vector, or a text such as [-1+2i, -1-2i] (i or j, after a number or alone, also with variables: -a + w\*1i). Complex values come in conjugate pairs, so that the polynomials are real. There are at most as many zeros as poles. 

Before a simulation, a linearization or a code generation, the engine expands the block into the TransferFcn of these polynomials (same block id): it then behaves exactly as that TransferFcn, with its continuous states. 

<b>Parameters</b> 

| Parameter | Default value | Description | 
| --- | --- | --- | 
| <code>Zeros</code> | [1] | Zeros z1, ..., zm (real or complex in conjugate pairs). | 
| <code>Poles</code> | [0, -1] | Poles p1, ..., pn (real or complex in conjugate pairs), n >= m. | 
| <code>Gain</code> | 1 | Gain K, a real scalar. | 

 

<b>Algorithms</b> 

- The structural pass of the engine replaces the block by a TransferFcn with Numerator = Gain \* poly(Zeros) and Denominator = poly(Poles); more zeros than poles, complex values without their conjugate or a non-scalar Gain stops the run with an error naming the block. 
- The TransferFcn then runs its usual phases (INIT, OUTPUT, ALGEBRAIC, UPDATE, DERIVATIVE). 

<b>Equation or Rule</b> 
$$H(s) = K \frac{(s - z_1) \cdots (s - z_m)}{(s - p_1) \cdots (s - p_n)}$$
 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/continuous/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/continuous/ZeroPole.cpp`



## 🔗 See also

[TransferFcn](../../nflow_blocks/continuous/TransferFcn.md), [DiscreteZeroPole](../../nflow_blocks/discrete/DiscreteZeroPole.md), [StateSpace](../../nflow_blocks/continuous/StateSpace.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

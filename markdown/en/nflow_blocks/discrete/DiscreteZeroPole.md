# DiscreteZeroPole


<p align="center">
<img src="DiscreteZeroPole.svg" width="192"/>
</p>
Discrete transfer function given by its zeros, poles and gain.

## 📝 Syntax

- Block type: DiscreteZeroPole

## 📥 Input argument

- input ports - 1 input port: the signal to filter (scalar or vector, element by element).

## 📤 Output argument

- output ports - 1 output port, of the width of the input.

## 📄 Description


Discrete transfer function given by its zeros, poles and gain. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Discrete blocks | 
| Type | <code>DiscreteZeroPole</code> | 
| Label | Discrete Zero-Pole | 

  

<b>Description</b> 

The transfer function is Gain (z - z1)...(z - zm) / ((z - p1)...(z - pn)). Zeros and Poles are real or complex values: a number, a vector, or a text such as [0.3+0.4i, 0.3-0.4i] (i or j, after a number or alone, also with variables: a + w\*1i). Complex values come in conjugate pairs, so that the polynomials are real. There are at most as many zeros as poles. 

At initialization the zeros and poles are expanded into the polynomials in z of a DiscreteTransferFcn. The block runs the kernel of DiscreteTransferFcn: its parameters become a transfer function in z (normalized by the leading denominator coefficient), evaluated by the direct form I recurrence at each sample hit and held between the hits. The output reads the current input (direct feedthrough when the leading numerator coefficient is nonzero). Self-scheduled: the block keeps its rate inside a subsystem. 

<b>Parameters</b> 

| Parameter | Default value | Description | 
| --- | --- | --- | 
| <code>Zeros</code> | [1] | Zeros z1, ..., zm (real or complex in conjugate pairs). | 
| <code>Poles</code> | [0, 0.5] | Poles p1, ..., pn (real or complex in conjugate pairs), n >= m. | 
| <code>Gain</code> | 1 | Gain K, a real scalar. | 
| <code>SampleTime</code> | -1 | Sample time in seconds: -1 inherits the model step, inf is a constant sample time (sampled once), a text is evaluated on the model variables. | 

 

<b>Algorithms</b> 

- INIT expands the zeros and poles into polynomials in z; more zeros than poles, complex values without their conjugate or a non-scalar Gain is an error. 
- ALGEBRAIC and UPDATE run the DiscreteTransferFcn recurrence at the sample hits. 

<b>Equation or Rule</b> 
$$H(z) = K \frac{(z - z_1) \cdots (z - z_m)}{(z - p_1) \cdots (z - p_n)}$$
 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/discrete/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/discrete/DiscreteTransferFcn.cpp`



## 🔗 See also

[ZeroPole](../../nflow_blocks/continuous/ZeroPole.md), [DiscreteTransferFcn](../../nflow_blocks/discrete/DiscreteTransferFcn.md), [DiscreteFilter](../../nflow_blocks/discrete/DiscreteFilter.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

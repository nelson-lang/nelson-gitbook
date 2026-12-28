# DiscreteDerivative


<p align="center">
<img src="DiscreteDerivative.svg" width="192"/>
</p>
Discrete-time derivative: y(k) = K u(k)/Ts - K u(k-1)/Ts.

## 📝 Syntax

- Block type: DiscreteDerivative

## 📥 Input argument

- input ports - 1 input port: the signal to filter (scalar or vector, element by element).

## 📤 Output argument

- output ports - 1 output port, of the width of the input.

## 📄 Description


Discrete-time derivative: y(k) = K u(k)/Ts - K u(k-1)/Ts. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Discrete blocks | 
| Type | <code>DiscreteDerivative</code> | 
| Label | Discrete Derivative | 

  

<b>Description</b> 

The block follows the equation of the de facto standard block: at each sample hit, y(k) = K u(k)/Ts - x(k) and x(k+1) = K u(k)/Ts, where x is the previous weighted input K u/Ts and ICPrevScaledInput its initial value. After the first sample, y(k) = K (u(k) - u(k-1)) / Ts. 

The output reads the current input (direct feedthrough) and is held between the sample hits. Self-scheduled: the block keeps its rate inside a subsystem. 

<b>Parameters</b> 

| Parameter | Default value | Description | 
| --- | --- | --- | 
| <code>gainval</code> | 1 | Gain K. | 
| <code>ICPrevScaledInput</code> | 0 | Initial value of the previous weighted input K u/Ts: a scalar, or one value per element. | 
| <code>SampleTime</code> | -1 | Sample time Ts in seconds: -1 inherits the model step; it must be a finite period. | 

 

<b>Algorithms</b> 

- INIT loads ICPrevScaledInput; a length other than 1 or the signal width, or an infinite SampleTime, is an error. 
- ALGEBRAIC computes y at a sample hit and holds it in between; UPDATE stores K u/Ts at the sample hit. 

<b>Equation or Rule</b> 
$$y(k) = \frac{K\,u(k)}{T_s} - x(k), \quad x(k+1) = \frac{K\,u(k)}{T_s}, \quad x(0) = ICPrevScaledInput$$
 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/discrete/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/discrete/DiscreteDerivative.cpp`



## 🔗 See also

[Derivative](../../nflow_blocks/continuous/Derivative.md), [Difference](../../nflow_blocks/discrete/Difference.md), [DiscreteFilter](../../nflow_blocks/discrete/DiscreteFilter.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

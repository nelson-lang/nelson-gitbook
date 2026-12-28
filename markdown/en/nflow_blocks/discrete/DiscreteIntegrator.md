# DiscreteIntegrator


<p align="center">
<img src="DiscreteIntegrator.svg" width="72"/>
</p>
Integrates or accumulates a signal in discrete time.

## 📝 Syntax

- Block type: DiscreteIntegrator

## 📥 Input argument

- u - Numeric signal u (scalar or vector).
- reset - External reset line, when ExternalReset is not none.
- x0 - Initial condition, when InitialConditionSource is external.

## 📤 Output argument

- y - Numeric signal y.
- sat - Saturation port, when ShowSaturationPort is on: 1 at the upper limit, -1 at the lower limit, 0 otherwise.
- state - State port, when ShowStatePort is on: the state before a reset.

## 📄 Description


Integrates or accumulates a signal in discrete time. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Discrete blocks | 
| Type | <code>DiscreteIntegrator</code> | 
| Label | Discrete-Time Integrator | 

  

<b>Description</b> 

The block integrates (Integration methods, step T = SampleTime) or accumulates (Accumulation methods, step 1) its input, scaled by gainval, at each sample hit. Between hits the outputs are held. 

The input ports follow the order u, reset, x0 and the output ports y, sat, state; only the ports the parameters ask for are shown. 

A Forward Euler method without reset or external initial condition answers from its state and breaks an algebraic loop; the other configurations read their current inputs. 

<b>Parameters</b> 

| Parameter | Default value | Description | 
| --- | --- | --- | 
| <code>IntegratorMethod</code> | Integration: Forward Euler | Integration: or Accumulation: followed by Forward Euler, Backward Euler or Trapezoidal. | 
| <code>gainval</code> | 1 | Gain K applied to the input. | 
| <code>InitialCondition</code> | 0 | Initial state: a scalar, or one value per element. | 
| <code>InitialConditionSource</code> | internal | internal: InitialCondition; external: the x0 input, read at the first hit and at each reset. | 
| <code>ExternalReset</code> | none | none, rising, falling, either (edges of the reset line), level (while nonzero, output held at the initial condition) or sampled level (while nonzero, the state restarts from the initial condition). | 
| <code>LimitOutput</code> | off | on: limits the output and the state to [LowerSaturationLimit, UpperSaturationLimit]. | 
| <code>UpperSaturationLimit</code> | inf | Upper limit. | 
| <code>LowerSaturationLimit</code> | -inf | Lower limit (not above the upper limit). | 
| <code>ShowSaturationPort</code> | off | on: adds the sat output. | 
| <code>ShowStatePort</code> | off | on: adds the state output. | 
| <code>SampleTime</code> | 1 | Sample period in seconds; -1 and 0 take the base step; inf only with an Accumulation method. | 

 

<b>Algorithms</b> 

- With h = K\*T (Integration) or h = K (Accumulation): Forward Euler y(n) = x(n), x(n+1) = x(n) + h\*u(n); Backward Euler y(n) = x(n) + h\*u(n), x(n+1) = y(n); Trapezoidal y(n) = x(n) + h/2\*u(n), x(n+1) = y(n) + h/2\*u(n). 
- A reset sets x(n) to the initial condition before the output is computed. 
- An unknown method, reset mode or boolean value, a lower limit above the upper limit, or an InitialCondition whose length is neither 1 nor the signal width is an error. 

<b>Equation or Rule</b> 
$$x(n+1) = x(n) + K\,T\,u(n), \quad y(n) = x(n) \quad \text{(Forward Euler)}$$
 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/discrete/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/discrete/DiscreteIntegrator.cpp`



## 🔗 See also

[Integrator](../../nflow_blocks/continuous/Integrator.md), [UnitDelay](../../nflow_blocks/discrete/UnitDelay.md), [DiscreteTransferFcn](../../nflow_blocks/discrete/DiscreteTransferFcn.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

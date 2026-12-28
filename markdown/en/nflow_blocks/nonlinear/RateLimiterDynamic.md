# RateLimiterDynamic


<p align="center">
<img src="RateLimiterDynamic.svg" width="72"/>
</p>
Limits the rising and falling rates of a signal to slopes given by two input signals.

## 📝 Syntax

- Block type: RateLimiterDynamic

## 📥 Input argument

- up - Rising rate limit in units per second (signal), broadcast when scalar.
- u - Numeric signal u (scalar or vector).
- lo - Falling rate limit in units per second (signal, usually negative), broadcast when scalar.

## 📤 Output argument

- y - Rate-limited signal.

## 📄 Description


Limits the rising and falling rates of a signal to slopes given by two input signals. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Nonlinear blocks | 
| Type | <code>RateLimiterDynamic</code> | 
| Label | Rate Limiter Dynamic | 

  

<b>Description</b> 

The block bounds the change of its output over one step of the run: it rises by at most up\*dt and falls by at most -lo\*dt, dt being the base step. The input ports follow the order up, u, lo of the de facto standard block. 

The first output is the first input: y(0) = u(0) (no ramp from 0 at the start). 

The block works in discrete time on the base step: a variable-step run uses the step taken. 

<b>Parameters</b> 

This block has no parameter. 

<b>Algorithms</b> 

- y(k) = u(k) clamped to [y(k-1) + lo\*dt, y(k-1) + up\*dt]; the upper bound wins when the two bounds cross. 
- The previous output is committed once per major step (UPDATE). 

<b>Equation or Rule</b> 
$$y(k) = \min\left(\max\left(u(k),\ y(k-1) + lo\,\Delta t\right),\ y(k-1) + up\,\Delta t\right), \quad y(0) = u(0)$$
 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/nonlinear/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/nonlinear/RateLimiterDynamic.cpp`



## 🔗 See also

[RateLimiter](../../nflow_blocks/nonlinear/RateLimiter.md), [SaturationDynamic](../../nflow_blocks/nonlinear/SaturationDynamic.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

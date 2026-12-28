# c2d

Convert model from continuous to discrete time.

## 📝 Syntax

- [P, G] = c2d(A, B, Ts)
- sysd = c2d(sysc, Ts)
- sysd = c2d(sysc, Ts, method)
- sysd = c2d(sysc, Ts, 'prewarp', w0)
- sysd = c2d(sysc, Ts, opts)

## 📥 Input argument

- A - State matrix: Nx-by-Nx matrix.
- B - Input-to-state matrix: Nx-by-Nu matrix.
- Ts - Sample time: positive scalar.
- sysc - Continuous-time dynamic system: LTI model.
- method - Discretization method: 'zoh', 'foh', 'impulse', 'tustin', 'prewarp', 'matched', 'least-squares'
- w0 - prewarp frequency.
- opts - options created by c2dOptions.

## 📤 Output argument

- P - phi
- G - gamma
- sysd - Discrete-time model

## 📄 Description


The function <b>sysd = c2d(sysc, Ts)</b> discretizes the continuous-time dynamic system model <b>sysc</b> using a zero-order hold on the inputs with a sample time of <b>Ts</b>. 

For instance, you can use <b>sysd = c2d(sysc, Ts, method)</b> to explicitly specify the discretization method. 

<b>'zoh'</b> assumes that the inputs are constant between two samples, and <b>'foh'</b> that they are linear. <b>'impulse'</b> keeps the impulse response at the sample times. <b>'matched'</b> maps the poles and zeros of a model with one input and one output. 

<b>'least-squares'</b> finds a stable model with a close frequency response. Use <b>c2dOptions</b> for the other settings.

## 💡 Example



```matlab
A = [1  0.5; 0.5  1 ];
B = [0 -1; 1  0 ];
C = [ -1  0; 0  1 ];
D = [  1  0; 0 -1 ];
sys = ss(A, B, C, D);
Ts = 2;
sysd = c2d(sys, Ts, 'zoh')

```


## 🔗 See also

[c2dOptions](../../control_system/2_model_conversion_interconnection/c2dOptions.md), [d2c](../../control_system/2_model_conversion_interconnection/d2c.md), [ss](../../control_system/1_dynamic_system_models/ss.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

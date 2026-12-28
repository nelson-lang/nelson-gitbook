# d2c

Convert model from discrete to continuous time.

## 📝 Syntax

- sysc = d2c(sysd)
- sysc = d2c(sysd, method)
- sysc = d2c(sysd, 'prewarp', w0)

## 📥 Input argument

- sysd - Discrete-time dynamic system: LTI model.
- method - Discretization method: 'zoh', 'foh', 'tustin', 'prewarp', 'matched'
- w0 - prewarp frequency.

## 📤 Output argument

- sysc - continuous-time model

## 📄 Description


The function <b>sysc = d2c(sysd)</b> transforms a discrete-time dynamic system model <b>sysd</b> into a continuous-time model, employing zero-order hold on the inputs. 

For instance, you can use <b>sysc = d2c(sysd, method)</b> to explicitly define the conversion method. 

<b>'matched'</b> needs a model with one input and one output.

## 💡 Example



```matlab
A = [0.25, 0.5; 0, 0.1];
B = [1; 0];
C = [-1, 0];
sys = ss(A, B, C, 0, 0.2);
sysc = d2c(sys, 'zoh')

```


## 🔗 See also

[c2d](../../control_system/2_model_conversion_interconnection/c2d.md), [ss](../../control_system/1_dynamic_system_models/ss.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

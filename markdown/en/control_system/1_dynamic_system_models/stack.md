# stack

Array of models.

## 📝 Syntax

- sysa = stack(dim, sys1, sys2, ...)

## 📥 Input argument

- dim - dimension of the array along which the models are placed.
- sys1, sys2, ... - models with the same number of inputs and outputs and the same sample time.

## 📤 Output argument

- sysa - array of models.

## 📄 Description


<b>stack</b> puts models in an array. <b>sysa(:, :, k)</b> selects the model <b>k</b>, and <b>sysa(:, :, k) = sys</b> replaces it. 

Operations such as <b>+</b>, <b>\*</b>, <b>feedback</b>, or <b>c2d</b>, and functions such as <b>pole</b> or <b>dcgain</b>, are applied to each model. The results are placed after the second dimension. 

<b>reshape</b> and <b>permute</b> change the dimensions of the array. <b>sysa.SamplingGrid</b> stores the parameter values of each model in a structure. 

Plot functions such as <b>bode</b> open one figure for each model. With output arguments, they need a single model.

## 💡 Example



```matlab
sysa = stack(1, tf(1, [1 1]), tf(1, [1 2]), tf(1, [1 3]));
size(sysa)
dcgain(sysa)
sysa(:, :, 2)
```


## 🔗 See also

[repsys](../../control_system/1_dynamic_system_models/repsys.md), [nmodels](../../control_system/1_dynamic_system_models/nmodels.md), [tf](../../control_system/1_dynamic_system_models/tf.md), [ss](../../control_system/1_dynamic_system_models/ss.md), [zpk](../../control_system/1_dynamic_system_models/zpk.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

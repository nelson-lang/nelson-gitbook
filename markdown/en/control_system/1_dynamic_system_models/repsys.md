# repsys

Repeat a model.

## 📝 Syntax

- rsys = repsys(sys, [M, N])
- rsys = repsys(sys, N)
- rsys = repsys(sys, [M, N, S1, S2, ...])

## 📥 Input argument

- sys - a LTI model.
- M, N - numbers of copies along the outputs and the inputs.
- S1, S2, ... - numbers of copies along the dimensions of the model array.

## 📤 Output argument

- rsys - repeated model.

## 📄 Description


<b>repsys(sys, [M, N])</b> creates a model with <b>M x N</b> copies of <b>sys</b>. <b>repsys(sys, N)</b> is the same as <b>repsys(sys, [N, N])</b>.

## 💡 Example



```matlab
size(repsys(tf(1, [1 1]), [2 3]))
```


## 🔗 See also

[stack](../../control_system/1_dynamic_system_models/stack.md), [append](../../control_system/2_model_conversion_interconnection/append.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

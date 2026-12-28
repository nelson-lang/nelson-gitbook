# tfdata

Access transfer function model data.

## 📝 Syntax

- [numerator, denominator] = tfdata(sys)
- [numerator, denominator, Ts] = tfdata(sys)
- [numerator, denominator] = tfdata(sys, 'v')
- sys = tf(numerator, denominator)
- sys = tf(numerator, denominator, Ts)

## 📥 Input argument

- sys - a LTI model.

## 📤 Output argument

- numerator - cell array of row vectors, one per channel, or a row vector with <b>'v'</b> and one input and one output.
- denominator - cell array of row vectors, one per channel, or a row vector with <b>'v'</b> and one input and one output.
- Ts - Sampling time Ts, default: in seconds

## 📄 Description


The function <b>tfdata(sys)</b> retrieves the matrix data <b>numerator</b>,<b>denominator</b> from the transfer function model (LTI array) represented by <b>sys</b>. 

If <b>sys</b> is initially in the form of a state-space model (LTI array), it is automatically converted to the transfer function representation before extracting the matrix data. 

The coefficients are cell arrays, with one row per output and one column per input. <b>tfdata(sys, 'v')</b> returns row vectors for a model with one input and one output.

## 💡 Example



```matlab
numerator = 10;
denominator = [20, 33, 44];
sys = tf(numerator, denominator)
[num, den] = tfdata(sys)
[num, den] = tfdata(sys, 'v')
```


## 🔗 See also

[tf](../../control_system/1_dynamic_system_models/tf.md), [zpkdata](../../control_system/1_dynamic_system_models/zpkdata.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

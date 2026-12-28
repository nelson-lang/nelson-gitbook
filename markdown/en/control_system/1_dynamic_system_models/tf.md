# tf

Constructs a transfer function model.

## 📝 Syntax

- sys = tf()
- sys = tf('s')
- sys = tf(numerator, denominator)
- sys = tf(numerator, denominator, Ts)

## 📥 Input argument

- numerator - polynomial coefficients: a row vector or as a cell array of row vectors.
- denominator - polynomial coefficients: a row vector or as a cell array of row vectors.
- Ts - Sampling time Ts, default: in seconds
- sysIn - LTI model.

## 📤 Output argument

- sys - Output transfer function system model.

## 📄 Description


<b>sys = tf(numerator, denominator)</b> is used to create a continuous-time transfer function model. 

It is defined by specifying <b>numerator</b> and <b>denominator</b> of the transfer function. 

When you include the <b>Ts</b> parameter, it allows you to create a discrete-time transfer function. 

Setting <b>Ts</b> to -1 indicates an unspecified sampling time, and, in this scenario, the input arguments are treated as if they pertain to a continuous-time system. 

<b>sys(:, j) = []</b> removes the inputs <b>j</b> and <b>sys(i, :) = []</b> removes the outputs <b>i</b>. An index is a number, a logical array, or a channel name. The right side must be written <b>[]</b>: an empty variable raises an error.

## 💡 Examples



```matlab
numerator = 10;
denominator = [20, 33, 44];
sys = tf(numerator, denominator)
```


```matlab
numerator = 10;
denominator = [20, 33, 44];
Ts = 1.5;
sys = tf(numerator, denominator, Ts)
```


## 🔗 See also

[ss](../../control_system/1_dynamic_system_models/ss.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

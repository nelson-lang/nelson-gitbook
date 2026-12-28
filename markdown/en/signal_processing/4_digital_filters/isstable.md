# isstable

Determine whether a digital filter or a model is stable.

## 📝 Syntax

- tf = isstable(B, A)
- tf = isstable(SOS)
- tf = isstable(sys)
- tf = isstable(sys, 'elem')

## 📥 Input argument

- B, A - numerator and denominator coefficients of a digital filter: numeric vectors.
- SOS - second-order sections of a digital filter: matrix with six columns.
- sys - tf, ss, or zpk model, or an array of models.
- 'elem' - returns one value for each model of an array.

## 📤 Output argument

- tf - logical value: true when the filter or the model is stable. With 'elem', a logical array with the size of the model array.

## 📄 Description


<b>tf = isstable(B, A)</b> and <b>tf = isstable(SOS)</b> return true when all the poles of the digital filter are strictly inside the unit circle. A filter without poles is stable. 

<b>tf = isstable(sys)</b> returns true when all the poles of a continuous-time model have a negative real part, or when all the poles of a discrete-time model have a modulus lower than 1. 

For an array of models, <b>isstable(sys)</b> is true when all the models are stable, and <b>isstable(sys, 'elem')</b> tests each model. 

A model with internal delays raises an error.

## 💡 Examples

Digital filters

```matlab
% pole at 0.5
isstable(1, [1, -0.5])
% pole at 1.5
isstable(1, [1, -1.5])

```
Second-order sections

```matlab
isstable([1, 2, 1, 1, -0.5, 0.2; 1, 0, 0, 1, 0.3, 0])

```
Array of models

```matlab
sys = stack(1, zpk([], -2, 1), zpk([], 2, 1));
isstable(sys)
isstable(sys, 'elem')

```


## 🔗 See also

[pole](../../control_system/1_dynamic_system_models/pole.md), [tf](../../control_system/1_dynamic_system_models/tf.md), [ss](../../control_system/1_dynamic_system_models/ss.md), [zpk](../../control_system/1_dynamic_system_models/zpk.md), [tf2zp](../../signal_processing/4_digital_filters/tf2zp.md), [isfir](../../signal_processing/4_digital_filters/isfir.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

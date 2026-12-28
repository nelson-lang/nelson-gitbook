# pade

Rational approximation of time delays.

## 📝 Syntax

- [num, den] = pade(T, N)
- [A, B, C, D] = pade(T, N)
- sysx = pade(sys, N)
- sysx = pade(sys, NU, NY, NINT)
- pade(T, N)

## 📥 Input argument

- T - delay.
- N - order of the approximation.
- sys - continuous-time model with delays.
- NU, NY, NINT - orders for the input, output, and channel or internal delays.

## 📤 Output argument

- num, den - coefficients of the approximation.
- A, B, C, D - state-space matrices of the approximation.
- sysx - model without delays.

## 📄 Description


<b>pade</b> replaces the delay <b>exp(-T\*s)</b> with a rational function of order <b>N</b>. A higher order is accurate at higher frequencies, but a very high order gives badly scaled coefficients. 

Without output arguments, the step response and the phase of the approximation are plotted.

## 💡 Example



```matlab
[num, den] = pade(0.1, 3)
sysx = pade(tf(1, [1 1], 'InputDelay', 0.5), 2)
```


## 🔗 See also

[padecoef](../../control_system/2_model_conversion_interconnection/padecoef.md), [absorbDelay](../../control_system/2_model_conversion_interconnection/absorbDelay.md), [hasdelay](../../control_system/1_dynamic_system_models/hasdelay.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

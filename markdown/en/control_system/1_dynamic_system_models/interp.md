# interp

Estimates a frequency response at other frequencies.

## 📝 Syntax

- g = interp(f, frequency)

## 📥 Input argument

- f - frd model.
- frequency - vector of frequencies, in the unit of the model.

## 📤 Output argument

- g - frd model.

## 📄 Description


Between two known frequencies, the logarithm of the magnitude and the phase vary linearly with the logarithm of the frequency. 

The response is NaN outside of the range of known frequencies.

## 💡 Example



```matlab
f = frd([1 4 9], [1 2 3]);
g = interp(f, [1.5 2.5]);
g.ResponseData
```


## 🔗 See also

[frd](../../control_system/1_dynamic_system_models/frd.md), [freqresp](../../control_system/3_linear_analysis/freqresp.md), [fselect](../../control_system/1_dynamic_system_models/fselect.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

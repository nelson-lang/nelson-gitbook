# chgFreqUnit

Changes the frequency unit of a frequency response.

## 📝 Syntax

- g = chgFreqUnit(f, unit)

## 📥 Input argument

- f - frd model.
- unit - 'rad/TimeUnit', 'cycles/TimeUnit', 'rad/s', 'Hz', 'kHz', 'MHz', 'GHz', or 'rpm'.

## 📤 Output argument

- g - frd model.

## 📄 Description


<b>chgFreqUnit</b> converts the frequencies: the model is the same. Assigning the property <b>FrequencyUnit</b> keeps the numbers instead, and changes the model.

## 💡 Example



```matlab
f = frd([1 2 3], [1 2 3], 'FrequencyUnit', 'Hz');
g = chgFreqUnit(f, 'rad/s');
g.Frequency
```


## 🔗 See also

[frd](../../control_system/1_dynamic_system_models/frd.md), [interp](../../control_system/1_dynamic_system_models/interp.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

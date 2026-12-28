# fselect

Keeps some frequencies of a frequency response.

## 📝 Syntax

- g = fselect(f, index)
- g = fselect(f, fmin, fmax)

## 📥 Input argument

- f - frd model.
- index - positions of the kept frequencies.
- fmin, fmax - bounds of the kept interval, in the unit of the model.

## 📤 Output argument

- g - frd model.

## 📄 Description


<b>fselect</b> keeps the frequencies with the given positions, or those of an interval, bounds included.

## 💡 Example



```matlab
f = frd(1:5, 1:5);
g = fselect(f, 2, 4);
g.Frequency
h = fselect(f, [1 5]);
h.Frequency
```


## 🔗 See also

[frd](../../control_system/1_dynamic_system_models/frd.md), [fdel](../../control_system/1_dynamic_system_models/fdel.md), [fcat](../../control_system/1_dynamic_system_models/fcat.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

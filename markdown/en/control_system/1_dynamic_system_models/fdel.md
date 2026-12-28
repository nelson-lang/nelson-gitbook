# fdel

Removes frequencies from a frequency response.

## 📝 Syntax

- g = fdel(f, frequency)

## 📥 Input argument

- f - frd model.
- frequency - frequencies to remove, in the unit of the model.

## 📤 Output argument

- g - frd model.

## 📄 Description


For each value, <b>fdel</b> removes the closest frequency of the model.

## 💡 Example



```matlab
f = frd(1:5, 1:5);
g = fdel(f, [2 4]);
g.Frequency
```


## 🔗 See also

[frd](../../control_system/1_dynamic_system_models/frd.md), [fselect](../../control_system/1_dynamic_system_models/fselect.md), [fcat](../../control_system/1_dynamic_system_models/fcat.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

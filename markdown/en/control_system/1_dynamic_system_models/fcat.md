# fcat

Puts together the frequencies of several responses.

## 📝 Syntax

- g = fcat(f1, f2, ...)

## 📥 Input argument

- f1, f2 - frd models with the same channels and the same sample time.

## 📤 Output argument

- g - frd model.

## 📄 Description


The result has all the frequencies of the models, sorted, in the unit of the first model. The same frequency in two models raises an error.

## 💡 Example



```matlab
f1 = frd([1 2], [1 2]);
f2 = frd([3 4], [3 4]);
g = fcat(f1, f2)
```


## 🔗 See also

[frd](../../control_system/1_dynamic_system_models/frd.md), [fselect](../../control_system/1_dynamic_system_models/fselect.md), [fdel](../../control_system/1_dynamic_system_models/fdel.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

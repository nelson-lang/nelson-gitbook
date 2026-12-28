# nmodels

Number of models.

## 📝 Syntax

- n = nmodels(sys)

## 📥 Input argument

- sys - a LTI model.

## 📤 Output argument

- n - number of models.

## 📄 Description


<b>nmodels(sys)</b> returns the number of models of the array <b>sys</b>, or 1 for a single model.

## 💡 Example



```matlab
n = nmodels(stack(1, tf(1, [1 1]), tf(2, [1 2])))
```


## 🔗 See also

[order](../../control_system/1_dynamic_system_models/order.md), [islti](../../control_system/1_dynamic_system_models/islti.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

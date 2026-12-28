# isproper

Check if a model is proper.

## 📝 Syntax

- res = isproper(sys)
- [res, sysr] = isproper(sys)

## 📥 Input argument

- sys - a LTI model.

## 📤 Output argument

- res - true if the model is proper.
- sysr - same model, without the algebraic states of a descriptor model.

## 📄 Description


A model is proper when no numerator has a higher degree than its denominator.

## 💡 Example



```matlab
isproper(tf([1 2], [1 3]))
isproper(tf([1 2 3], [1 3]))
```


## 🔗 See also

[dss](../../control_system/1_dynamic_system_models/dss.md), [order](../../control_system/1_dynamic_system_models/order.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

# hasdelay

Check if a model has time delays.

## 📝 Syntax

- res = hasdelay(sys)

## 📥 Input argument

- sys - a LTI model.

## 📤 Output argument

- res - true if the model has an input, output, channel, or internal delay.

## 📄 Description


For an array of models, <b>res</b> is true if at least one model has a delay.

## 💡 Example



```matlab
hasdelay(tf(1, [1 1], 'InputDelay', 2))
hasdelay(tf(1, [1 1]))
```


## 🔗 See also

[hasInternalDelay](../../control_system/1_dynamic_system_models/hasInternalDelay.md), [totaldelay](../../control_system/1_dynamic_system_models/totaldelay.md), [absorbDelay](../../control_system/2_model_conversion_interconnection/absorbDelay.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

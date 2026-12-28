# hasInternalDelay

Check if a model has internal delays.

## 📝 Syntax

- res = hasInternalDelay(sys)

## 📥 Input argument

- sys - a LTI model.

## 📤 Output argument

- res - true if the model has internal delays.

## 📄 Description


Internal delays appear in <b>ss</b> models, for example when a loop with a delay is closed.

## 💡 Example



```matlab
sys = feedback(ss(-1, 1, 1, 0, 'InputDelay', 1), 1);
hasInternalDelay(sys)
```


## 🔗 See also

[hasdelay](../../control_system/1_dynamic_system_models/hasdelay.md), [getDelayModel](../../control_system/2_model_conversion_interconnection/getDelayModel.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

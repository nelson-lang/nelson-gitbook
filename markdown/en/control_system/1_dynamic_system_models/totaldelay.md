# totaldelay

Total delay between each input and each output.

## 📝 Syntax

- td = totaldelay(sys)

## 📥 Input argument

- sys - a LTI model.

## 📤 Output argument

- td - matrix of delays, with one row for each output and one column for each input.

## 📄 Description


<b>td</b> is the sum of the input, output, and channel delays. It is in the time unit of the model in continuous time, and in samples in discrete time.

## 💡 Example



```matlab
sys = tf(1, [1 1], 'InputDelay', 2, 'OutputDelay', 1.5);
td = totaldelay(sys)
```


## 🔗 See also

[hasdelay](../../control_system/1_dynamic_system_models/hasdelay.md), [absorbDelay](../../control_system/2_model_conversion_interconnection/absorbDelay.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

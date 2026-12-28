# drss

Random stable discrete-time state-space model.

## 📝 Syntax

- sys = drss(n)
- sys = drss(n, p, m)
- sys = drss(n, p, m, s1, s2, ...)

## 📥 Input argument

- n - number of states, random by default.
- p - number of outputs, 1 by default.
- m - number of inputs, 1 by default.
- s1, s2 - sizes of an array of models.

## 📤 Output argument

- sys - ss model, or array of ss models.

## 📄 Description


<b>drss</b> creates a stable model with random values. Some elements of <b>B</b>, <b>C</b>, and <b>D</b> are zero. The sample time is not specified (-1). 

Use <b>rng</b> to get the same model again.

## 💡 Example



```matlab
sys = drss(3, 2, 1)
isstable(sys)
```


## 🔗 See also

[rss](../../control_system/1_dynamic_system_models/rss.md), [ss](../../control_system/1_dynamic_system_models/ss.md), [isstable](../../signal_processing/4_digital_filters/isstable.md), [stack](../../control_system/1_dynamic_system_models/stack.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

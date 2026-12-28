# absorbDelay

Replace time delays.

## 📝 Syntax

- sysnd = absorbDelay(sysd)
- [sysnd, G] = absorbDelay(sysd)

## 📥 Input argument

- sysd - model with delays.

## 📤 Output argument

- sysnd - equivalent model.
- G - matrix that gives the initial states of <b>sysnd</b> from those of <b>sysd</b>, for a <b>ss</b> model.

## 📄 Description


In discrete time, the delays become poles at <b>z = 0</b>. In continuous time, the delays of a <b>ss</b> model become internal delays.

## 💡 Example



```matlab
sys = tf(1, [1 0.5], 0.1, 'InputDelay', 2);
absorbDelay(sys)
```


## 🔗 See also

[hasdelay](../../control_system/1_dynamic_system_models/hasdelay.md), [totaldelay](../../control_system/1_dynamic_system_models/totaldelay.md), [pade](../../control_system/2_model_conversion_interconnection/pade.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

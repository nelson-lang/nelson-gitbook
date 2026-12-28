# order

Number of states of a model.

## 📝 Syntax

- n = order(sys)

## 📥 Input argument

- sys - a LTI model.

## 📤 Output argument

- n - number of states.

## 📄 Description


<b>order(sys)</b> returns the number of states of the model <b>sys</b>. For a <b>tf</b> or <b>zpk</b> model, it is the number of states after conversion with <b>ss</b>. 

Time delays are not counted.

## 💡 Example



```matlab
sys = tf(1, [1 2 3]);
n = order(sys)
```


## 🔗 See also

[ss](../../control_system/1_dynamic_system_models/ss.md), [minreal](../../control_system/1_dynamic_system_models/minreal.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

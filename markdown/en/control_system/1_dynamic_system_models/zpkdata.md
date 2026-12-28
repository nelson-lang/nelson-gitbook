# zpkdata

Access zero-pole-gain model data.

## 📝 Syntax

- [z, p, k] = zpkdata(sys)
- [z, p, k, Ts] = zpkdata(sys)
- [z, p, k] = zpkdata(sys, 'v')

## 📥 Input argument

- sys - a LTI model.
- 'v' - returns the zeros and poles as column vectors for a model with one input and one output.

## 📤 Output argument

- z - zeros: cell array of column vectors, one per channel.
- p - poles: cell array of column vectors, one per channel.
- k - gains: matrix with one value per channel.
- Ts - sample time.

## 📄 Description


<b>zpkdata(sys)</b> returns the zeros, poles, and gains of the model <b>sys</b>. A <b>tf</b> or <b>ss</b> model is first converted to a zero-pole-gain model. 

The outputs have one row per output of the model and one column per input.

## 💡 Example



```matlab
sys = zpk(-1, [-2 -3], 5);
[z, p, k] = zpkdata(sys)
[z, p, k] = zpkdata(sys, 'v')
```


## 🔗 See also

[zpk](../../control_system/1_dynamic_system_models/zpk.md), [tfdata](../../control_system/1_dynamic_system_models/tfdata.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

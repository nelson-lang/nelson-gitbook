# gpurng

Control the random numbers drawn on the GPU.

## 📝 Syntax

- gpurng(seed)
- gpurng('default')
- gpurng('shuffle')
- gpurng(settings)
- settings = gpurng
- previous = gpurng(seed)

## 📥 Input argument

- seed - a non-negative integer below 2^32.
- settings - a structure returned by gpurng: its Seed and State fields restore the stream.

## 📤 Output argument

- settings - a structure with the fields Type ('CounterHash'), Seed and State.

## 📄 Description


<b>rand</b> and <b>randn</b> called with <b>'gpuArray'</b> draw their numbers from a counter-based generator: the value of an element depends only on the seed, the call number and the position of the element, never on the size of the array or on how the work is shared between threads. 

<b>gpurng(seed)</b> starts the stream of a seed; the same seed gives the same numbers. <b>gpurng('default')</b> is <b>gpurng(0)</b>, the stream the module starts from. <b>gpurng('shuffle')</b> seeds from the clock. <b>settings = gpurng</b> saves the stream and <b>gpurng(settings)</b> restores it. 

The stream is not the one of the host <b>rand</b>: the numbers differ from the host ones for the same seed.

## 💡 Example



```matlab
if canUseGPU()
  gpurng(7);
  a = gather(rand(3, 1, 'gpuArray'));
  gpurng(7);
  b = gather(rand(3, 1, 'gpuArray'));
  isequal(a, b)
end
```


## 🔗 See also

[gpuArray](../gpu_engine/gpuArray.md), [gpuDevice](../gpu_engine/gpuDevice.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

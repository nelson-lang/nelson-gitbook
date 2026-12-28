# switch

switch statement.

## 📝 Syntax

- switch(expression), case test\_expression\_1, statements, case test\_expression\_2, statements, otherwise statements, end

## 📄 Description


<b>switch</b> statement is used to selective execute code based on the value of either scalar value or a string. 

<b>otherwise</b> clause is optional. 

A case matches text when both are text with the same characters, and a one-element value when both are equal, compared exactly whatever their classes: <b>int8(3)</b> does not match <b>3.4</b>, <b>'a'</b> matches <b>97</b>, NaN matches nothing. A cell case matches when one of its elements matches. Comparing a string with a value that is not text is an error.

## 💡 Examples

demo_switch.m

```matlab
function c = demo_switch(a)
 switch(a)
    case {'hello', 'world'}
      c = 'message';
    case {'red', 'green', 'blue'}
      c = 'color';
    otherwise
      c = 'not sure';
  end
end

```


```matlab
demo_switch('hello')
demo_switch('red')
demo_switch('?')

```


## 🔗 See also

[for](../interpreter/for.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | Exact comparison across classes; a string compared with a value that is not text is an error. |

<!--
## 👤 Author

Allan CORNET
-->

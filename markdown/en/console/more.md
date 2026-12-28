# more

Display long output one page at a time.

## 📝 Syntax

- more on
- more off
- more(n)
- more

## 📥 Input argument

- n - a positive integer: number of lines per page

## 📄 Description


<b>more on</b> displays output one page at a time in an interactive terminal. The page follows the height of the terminal. 

<b>more off</b> displays output without interruption. This is the default. 

<b>more(n)</b> enables paging with <b>n</b> lines per page. 

<b>more</b> without argument switches between the two states. 

When a page is full, Nelson displays <b>-- more --</b> and waits for a key: 

- Enter: display the next line 
- q: skip the output until the next prompt 
- Ctrl+C: skip the output and interrupt the execution 
- any other key: display the next page 

Paging has no effect when the input or the output is redirected, or in the graphical interface, where the output can be scrolled. Error messages are never paged.

## 💡 Example

Display a long vector by pages of 10 lines

```matlab
more(10)
disp((1:30)')
more off
```


## 🔗 See also

[terminal_size](../console/terminal_size.md), [clc](../console/clc.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

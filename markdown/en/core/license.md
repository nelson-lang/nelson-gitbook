# license

Get license information for Nelson.

## 📝 Syntax

- license
- r = license
- [r, txt] = license
- tf = license('test', feature)
- [tf, msg] = license('checkout', feature)

## 📤 Output argument

- r - a string: minimal string description about license
- txt - a string: complete license text.
- tf - 1 if <b>feature</b> is Nelson or a module loaded in this session, 0 otherwise.

## 📄 Description


<b>license</b> get license information for Nelson. 

<b>license('test', feature)</b> tells whether a feature is available: <b>feature</b> is <b>'nelson'</b> or the name of a module. <b>[tf, msg] = license('checkout', feature)</b> does the same and also returns a message when it is not available.

## 💡 Example



```matlab
license()
r = license()
[r,txt] = license()
```


## 🔗 See also

[banner](../core/banner.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

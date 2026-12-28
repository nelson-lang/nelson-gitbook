# mexCallMATLAB

Call a NELSON function

## 📝 Syntax

- #include "mex.h"
- int mexCallMATLAB(int nlhs, mxArray \*plhs[], int nrhs, mxArray \*prhs[], const char \*command\_name);

## 📥 Input argument

- nlhs - number of desired output arguments.
- plhs - pointer to an array of mxArray (output).
- nrhs - number of desired input arguments.
- prhs - pointer to an array of mxArray (input).
- command\_name - character string containing the name of the Nelson function called.

## 📤 Output argument

- returned value - 0 if successful, and a nonzero value if unsuccessful.

## 📄 Description


<b>mexCallMATLAB</b> calls an NELSON function. 

By default, an error in the called function stops the MEX function and returns control to Nelson. 

After <b>mexSetTrapFlag(1)</b>, mexCallMATLAB returns a nonzero value instead. This setting lasts until the end of the MEX function call.

## 💡 Example



```matlab
edit([modulepath('mex', 'tests'), '/test_mexCallMATLAB.m'])
```


## 🔗 See also

[eval](../core/eval.md), [mexCallMATLABWithTrap](../mex/mexCallMATLABWithTrap.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

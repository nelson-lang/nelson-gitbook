# pathdef

Search path saved by savepath.

## 📝 Syntax

- p = pathdef()
- p = pathdef(first, last)

## 📥 Input argument

- first - a cell array of character vectors: folders to place before the folders of the modules.
- last - a cell array of character vectors: folders to place after the folders of the modules.

## 📤 Output argument

- p - a character vector: folders separated by <b>pathsep</b>.

## 📄 Description


<b>pathdef</b> returns the search path made of the <b>userpath</b> folder, the folders saved by <b>savepath</b> and the folders of the modules of the current session. 

If no search path was saved, the result contains only the <b>userpath</b> folder and the folders of the modules. 

<b>pathdef</b> does not change the search path. Use <b>path(pathdef())</b> to return to the saved search path. 

<b>pathdef(first, last)</b> uses the two given lists instead of the saved folders. The files written by <b>savepath(filename)</b> use this syntax.

## 💡 Example

Number of folders of the saved search path

```matlab
p = pathdef();
folders = strsplit(p, pathsep());
numel(folders)

```


## 🔗 See also

[savepath](../functions_manager/savepath.md), [path](../functions_manager/path.md), [addpath](../functions_manager/addpath.md), [restoredefaultpath](../functions_manager/restoredefaultpath.md), [userpath](../functions_manager/userpath.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

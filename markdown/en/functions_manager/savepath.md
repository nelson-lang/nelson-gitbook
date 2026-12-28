# savepath

Save the search path for the next sessions.

## 📝 Syntax

- savepath
- savepath(filename)
- status = savepath()
- status = savepath(filename)

## 📥 Input argument

- filename - a string: name of the file to write. A relative name is relative to the current folder.

## 📤 Output argument

- status - a double: 0 if the search path is saved, 1 if the file cannot be written.

## 📄 Description


<b>savepath</b> saves the folders that you added to the search path. Nelson adds them again at the next startup. 

<b>savepath</b> without file name writes the file <b>searchpath.conf</b> in the folder returned by <b>prefdir</b>. This file replaces the one saved before. 

Only your folders are saved, in their order: the ones placed before the folders of the Nelson modules, then the ones placed after. The folders of the modules are not saved because they depend on the installation. The <b>userpath</b> folder is not saved either, because it has its own setting. 

Nelson loads the saved folders before it runs the <b>startup.m</b> files. A saved folder that no longer exists is skipped with a warning. If a saved folder contains a file <b>startup.m</b>, this file is executed too. 

The options <b>--no-user-startup</b> and <b>--no-startup</b> of the executable disable the loading of the saved folders. 

<b>savepath(filename)</b> writes a function file that returns the search path as a string. Nelson does not read this file at startup. Call the function and give its result to <b>path</b> to apply it. 

When the file cannot be written, <b>savepath</b> displays a warning if <b>status</b> is not requested. 

To go back to the default search path in the next sessions, call <b>restoredefaultpath</b> and then <b>savepath</b>.

## 💡 Examples

Save the search path in a file and display this file

```matlab
folder = [tempdir(), 'my_functions'];
mkdir(folder);
addpath(folder);
filename = [tempdir(), 'my_saved_path.m'];
status = savepath(filename)
rmpath(folder);
disp(fileread(filename))
delete(filename);
rmdir(folder);

```
Read the search path again from a file

```matlab
previous = path();
folder = [tempdir(), 'my_functions'];
mkdir(folder);
addpath(folder);
filename = [tempdir(), 'my_saved_path.m'];
savepath(filename);
path(previous);
run_folder = cd(tempdir());
p = my_saved_path();
cd(run_folder);
contains(p, 'my_functions')
delete(filename);
rmdir(folder);

```


## 🔗 See also

[pathdef](../functions_manager/pathdef.md), [addpath](../functions_manager/addpath.md), [rmpath](../functions_manager/rmpath.md), [path](../functions_manager/path.md), [userpath](../functions_manager/userpath.md), [restoredefaultpath](../functions_manager/restoredefaultpath.md), [startup](../engine/startup.md), [prefdir](../core/prefdir.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

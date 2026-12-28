#import "nelson_help.typ": *

= savepath <functions_manager:savepath>

Save the search path for the next sessions.

== Syntax

- #raw("savepath");
- #raw("savepath(filename)");
- #raw("status = savepath()");
- #raw("status = savepath(filename)");

== Input argument

/ filename: a string: name of the file to write. A relative name is relative to the current folder.

== Output argument

/ status: a double: 0 if the search path is saved, 1 if the file cannot be written.

== Description

#strong[savepath]; saves the folders that you added to the search path. Nelson adds them again at the next startup.

 #strong[savepath]; without file name writes the file #strong[searchpath.conf]; in the folder returned by #strong[prefdir];. This file replaces the one saved before.

 Only your folders are saved, in their order: the ones placed before the folders of the Nelson modules, then the ones placed after. The folders of the modules are not saved because they depend on the installation. The #strong[userpath]; folder is not saved either, because it has its own setting.

 Nelson loads the saved folders before it runs the #strong[startup.m]; files. A saved folder that no longer exists is skipped with a warning. If a saved folder contains a file #strong[startup.m];, this file is executed too.

 The options #strong[--no-user-startup]; and #strong[--no-startup]; of the executable disable the loading of the saved folders.

 #strong[savepath(filename)]; writes a function file that returns the search path as a string. Nelson does not read this file at startup. Call the function and give its result to #strong[path]; to apply it.

 When the file cannot be written, #strong[savepath]; displays a warning if #strong[status]; is not requested.

 To go back to the default search path in the next sessions, call #strong[restoredefaultpath]; and then #strong[savepath];.


== Examples

Save the search path in a file and display this file

``````matlab
folder = [tempdir(), 'my_functions'];
mkdir(folder);
addpath(folder);
filename = [tempdir(), 'my_saved_path.m'];
status = savepath(filename)
rmpath(folder);
disp(fileread(filename))
delete(filename);
rmdir(folder);

``````

Read the search path again from a file

``````matlab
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

``````


== See also

#nlink(<functions_manager:pathdef>)[pathdef];, #nlink(<functions_manager:addpath>)[addpath];, #nlink(<functions_manager:rmpath>)[rmpath];, #nlink(<functions_manager:path>)[path];, #nlink(<functions_manager:userpath>)[userpath];, #nlink(<functions_manager:restoredefaultpath>)[restoredefaultpath];, #nlink(<engine:startup>)[startup];, #nlink(<core:prefdir>)[prefdir];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET

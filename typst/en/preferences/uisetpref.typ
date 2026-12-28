#import "nelson_help.typ": *

= uisetpref <preferences:uisetpref>

Resets the answers saved by uigetpref dialogs.

== Syntax

- #raw("uisetpref('clearall')");
- #raw("s = uisetpref('clearall')");

== Input argument

/ 'clearall': a character vector or scalar string: the only supported command (case insensitive).

== Output argument

/ s: a struct with all the stored preferences after the reset, organized by group as returned by getpref().

== Description

#strong[uisetpref('clearall')]; sets back to #strong['ask']; every preference that has been used by a #strong[uigetpref]; dialog. The next call to #strong[uigetpref]; for these preferences shows the dialog again.

 Preferences created only with #strong[setpref]; or #strong[addpref]; are not changed. Any other command raises an error.

 #strong[uisetpref]; does not open a dialog and also works without the graphical interface.


== Example

Reset the saved dialog answers so that the questions are asked again.

``````matlab
answer = uigetpref('myToolboxDemo', 'saveOnExit', 'Exit', ...
  'Save the workspace before exiting?', {'Yes', 'No'})
uisetpref('clearall');
getpref('myToolboxDemo', 'saveOnExit')
rmpref('myToolboxDemo');
``````


== See also

#nlink(<preferences:uigetpref>)[uigetpref];, #nlink(<preferences:getpref>)[getpref];, #nlink(<preferences:setpref>)[setpref];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET

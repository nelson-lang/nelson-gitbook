#import "nelson_help.typ": *

= pathdef <functions_manager:pathdef>

Search path saved by savepath.

== Syntax

- #raw("p = pathdef()");
- #raw("p = pathdef(first, last)");

== Input argument

/ first: a cell array of character vectors: folders to place before the folders of the modules.
/ last: a cell array of character vectors: folders to place after the folders of the modules.

== Output argument

/ p: a character vector: folders separated by #strong[pathsep];.

== Description

#strong[pathdef]; returns the search path made of the #strong[userpath]; folder, the folders saved by #strong[savepath]; and the folders of the modules of the current session.

 If no search path was saved, the result contains only the #strong[userpath]; folder and the folders of the modules.

 #strong[pathdef]; does not change the search path. Use #strong[path(pathdef())]; to return to the saved search path.

 #strong[pathdef(first, last)]; uses the two given lists instead of the saved folders. The files written by #strong[savepath(filename)]; use this syntax.


== Example

Number of folders of the saved search path

``````matlab
p = pathdef();
folders = strsplit(p, pathsep());
numel(folders)

``````


== See also

#nlink(<functions_manager:savepath>)[savepath];, #nlink(<functions_manager:path>)[path];, #nlink(<functions_manager:addpath>)[addpath];, #nlink(<functions_manager:restoredefaultpath>)[restoredefaultpath];, #nlink(<functions_manager:userpath>)[userpath];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET

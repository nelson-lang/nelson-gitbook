#import "nelson_help.typ": *

= preferences <preferences:preferences>

Opens the Preferences dialog box.

== Syntax

- #raw("preferences()");
- #raw("preferences(page)");

== Input argument

/ page: a character vector or scalar string: the name of the page to show first, for example 'General', 'Fonts', 'Command Window' or 'Editor'.

== Description

#strong[preferences()]; opens the Preferences dialog box of the Nelson desktop. It lets you change the theme, the look and feel, the fonts, the Command Window options and the editor settings. The dialog is modal: Nelson waits until it is closed.

 #strong[preferences(page)]; opens the dialog on the given page. The page name is compared with the page titles shown in the dialog (in the current language), ignoring case, spaces, underscores and hyphens. When no page matches, the first page is shown.

 These settings are the desktop settings. They are not the values handled by #strong[getpref]; and #strong[setpref];.

 The dialog requires the graphical interface. In a build without it, an error is raised; in a Nelson session without a desktop application, the call does nothing.


== Example

Open the Preferences dialog on the editor page.

``````matlab
preferences('Editor')
``````


== See also

#nlink(<core:prefdir>)[prefdir];, #nlink(<gui:lookandfeel>)[lookandfeel];, #nlink(<preferences:getpref>)[getpref];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET

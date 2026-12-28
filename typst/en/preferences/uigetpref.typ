#import "nelson_help.typ": *

= uigetpref <preferences:uigetpref>

Asks a question in a dialog box that can remember the answer.

== Syntax

- #raw("pval = uigetpref(group, pref, title, question, pref_choices)");
- #raw("pval = uigetpref(group, pref, title, question, pref_choices, Name, Value)");
- #raw("[pval, tf] = uigetpref(...)");

== Input argument

/ group: a character vector or scalar string: the group name. It must be a valid variable name.
/ pref: a character vector or scalar string: the preference name. It must be a valid variable name.
/ title: a character vector or scalar string: the title of the dialog box.
/ question: a character vector, a string array or a cell array of character vectors: the question text. Several elements are shown on separate lines, and a '|' character also starts a new line.
/ pref\_choices: the buttons that answer the question. Either a string array or a cell array of character vectors with the button labels, a character vector with labels separated by '|' (for example 'Yes|No'), or a 2-by-N cell or string array whose first row holds the values to store and whose second row holds the matching button labels. Without a second row, the value of each button is its label.
/ 'CheckboxState': initial state of the check box: a logical or numeric scalar, or 'on'\/'off', 'true'\/'false'. Default: unchecked.
/ 'CheckboxString': a character vector: the check box label. Default: 'Do not show this dialog again.'
/ 'ExtraOptions': a character vector, string array or cell array of character vectors: labels of additional buttons. Their answer is returned but never saved.
/ 'DefaultButton': a character vector: the label of the default button, returned in lower case when the dialog is closed without a button. Default: the label of the first button.
/ 'HelpString': a character vector: label of a help button. No help button is shown when it is empty (default).
/ 'HelpFcn': the help button callback: a character vector evaluated as a command, a function handle called without input, or a cell array {fcn, arg1, ...}. Default: doc on 'HelpTopic'. Errors of the callback are ignored.
/ 'HelpTopic': a character vector: the topic opened by the default help callback. Default: 'uigetpref'.
/ 'DialogProps': a struct of figure properties for the dialog: accepted for compatibility, not used.

== Output argument

/ pval: the answer in lower case: the stored preference value, the value of the button clicked, or the label of the extra button clicked. A stored value that is not text is returned as it is.
/ tf: a logical: true when the dialog box was shown, false when the stored value was returned without asking.

== Description

#strong[uigetpref]; shows a question dialog with a set of buttons and a check box. When the user clicks one of the #strong[pref\_choices]; buttons with the check box selected, the value of that button is saved in the preference #strong[pref]; of #strong[group];. The next calls then return this value directly, without showing the dialog, and #strong[tf]; is #strong[false];.

 The value is saved as given in #strong[pref\_choices];, and #strong[pval]; is always returned in lower case, also when it comes from a saved answer.

 The dialog is shown when the preference does not exist, or when its value is exactly the character vector #strong['ask']; (another case such as #strong['ASK']; is returned as a saved answer). A missing preference is first created with the value #strong['ask'];. Before the dialog opens, the preference is registered, so that #strong[uisetpref('clearall')]; can later reset it.

 When the dialog is closed without clicking a button, #strong[pval]; is the default button label in lower case, and the initial check box state decides whether it is saved. Clicking an #strong[ExtraOptions]; button returns its label in lower case and saves nothing, even with the check box selected.

 When #strong[HelpString]; is not empty, a help button is shown. Clicking it closes the dialog, runs #strong[HelpFcn];, then shows the dialog again with the same check box state.

 All inputs are checked before the saved answer is read, so an invalid call raises an error even when the dialog would not be shown, and leaves the preferences unchanged. Name-value arguments are case insensitive and must be given in pairs. An unknown name raises an error.

 The dialog requires the graphical interface. In a build without it, an error is raised when the dialog must be shown. Use #strong[getpref]; or #strong[setpref]; to read or change the saved answer without a dialog.


== Example

Ask before closing, and let the user keep the answer.

``````matlab
[answer, shown] = uigetpref('myToolboxDemo', 'closeConfirm', ...
  'Close', {'Do you want to close the session?', 'Unsaved data will be lost.'}, ...
  {'close', 'keep'; 'Close', 'Keep open'}, ...
  'DefaultButton', 'Keep open', 'ExtraOptions', 'Cancel', ...
  'HelpString', 'Help', 'HelpFcn', @() doc('uigetpref'))
% Ask again on the next call
setpref('myToolboxDemo', 'closeConfirm', 'ask');
rmpref('myToolboxDemo');
``````


== See also

#nlink(<preferences:uisetpref>)[uisetpref];, #nlink(<preferences:getpref>)[getpref];, #nlink(<preferences:setpref>)[setpref];, #nlink(<gui:questdlg>)[questdlg];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET

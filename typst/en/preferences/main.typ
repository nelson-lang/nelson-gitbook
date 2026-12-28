#import "nelson_help.typ": *

= Preferences

The Preferences module stores named values that persist between Nelson sessions. Values are organized in groups, kept in the preferences.nh5 file of the preferences directory (prefdir), and can be read, changed or removed from any session. The module also provides a preference dialog that remembers the user's answer, and opens the desktop Preferences window.

== Functions

- #nlink(<preferences:addpref>)[addpref]: Adds new persistent preferences.
- #nlink(<preferences:getpref>)[getpref]: Gets the value of persistent preferences.
- #nlink(<preferences:ispref>)[ispref]: Checks whether a preference group or preferences exist.
- #nlink(<preferences:preferences>)[preferences]: Opens the Preferences dialog box.
- #nlink(<preferences:rmpref>)[rmpref]: Removes a preference group or preferences.
- #nlink(<preferences:setpref>)[setpref]: Sets the value of persistent preferences.
- #nlink(<preferences:uigetpref>)[uigetpref]: Asks a question in a dialog box that can remember the answer.
- #nlink(<preferences:uisetpref>)[uisetpref]: Resets the answers saved by uigetpref dialogs.


#nested[
#pagebreak(weak: true)
#include "addpref.typ"
#pagebreak(weak: true)
#include "getpref.typ"
#pagebreak(weak: true)
#include "ispref.typ"
#pagebreak(weak: true)
#include "preferences.typ"
#pagebreak(weak: true)
#include "rmpref.typ"
#pagebreak(weak: true)
#include "setpref.typ"
#pagebreak(weak: true)
#include "uigetpref.typ"
#pagebreak(weak: true)
#include "uisetpref.typ"
]

#import "nelson_help.typ": *

= nelson.ai.marketplace.remove <ai:nelson.ai.marketplace.remove>

Remove an installed assistant skill package.

== Syntax

- #raw("nelson.ai.marketplace.remove(name)");

== Input argument

/ name: a string: the name of an installed package, as listed by #strong[nelson.ai.marketplace.installed];.

== Description

#strong[nelson.ai.marketplace.remove]; deletes an installed assistant skill package from the user skills directory.

 When no package of that name is installed, an error is raised.


== Example

Remove an installed package.

``````matlab

nelson.ai.marketplace.remove('nelson-plotting')

``````


== See also

#nlink(<ai:nelson.ai.marketplace.installed>)[nelson.ai.marketplace.installed];, #nlink(<ai:nelson.ai.marketplace.install>)[nelson.ai.marketplace.install];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

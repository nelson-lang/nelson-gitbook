#import "nelson_help.typ": *

= nelson.ai.marketplace.installed <ai:nelson.ai.marketplace.installed>

List the installed assistant skill packages.

== Syntax

- #raw("result = nelson.ai.marketplace.installed()");

== Output argument

/ result: a struct array, one entry per installed package, with the fields #strong[name]; and #strong[path];.

== Description

#strong[nelson.ai.marketplace.installed]; lists the assistant skill packages installed in the user skills directory, under the preferences directory.

 Each entry gives the package #strong[name]; and the #strong[path]; of its installed folder. Use #strong[nelson.ai.marketplace.remove]; to uninstall one by name.


== Example

List the installed packages.

``````matlab

result = nelson.ai.marketplace.installed()

``````


== See also

#nlink(<ai:nelson.ai.marketplace.install>)[nelson.ai.marketplace.install];, #nlink(<ai:nelson.ai.marketplace.remove>)[nelson.ai.marketplace.remove];, #nlink(<ai:nelson.ai.marketplace.search>)[nelson.ai.marketplace.search];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

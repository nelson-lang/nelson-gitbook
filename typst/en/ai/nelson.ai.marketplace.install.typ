#import "nelson_help.typ": *

= nelson.ai.marketplace.install <ai:nelson.ai.marketplace.install>

Install an assistant skill package.

== Syntax

- #raw("nelson.ai.marketplace.install(source)");

== Input argument

/ source: a string: a local #strong[.nmz]; or #strong[.zip]; file, or the name of a package in the catalog, which is then downloaded first.

== Description

#strong[nelson.ai.marketplace.install]; installs an assistant skill package into the user skills directory, under the preferences directory.

 A #strong[.nmz]; package is a zip archive that contains a #strong[SKILL.md]; file. When #strong[source]; is a catalog name, the package is downloaded with #strong[nelson.ai.marketplace.search]; before being installed; an unknown name raises an error.

 An already installed package with the same base name is replaced. After installation, the skill appears in #strong[nelson.ai.skills]; with the source #strong[user];.


== Examples

Install a package by catalog name.

``````matlab

nelson.ai.marketplace.install('nelson-plotting')

``````

Install a local package file.

``````matlab

nelson.ai.marketplace.install([tempdir(), '/my-skill.nmz'])

``````


== See also

#nlink(<ai:nelson.ai.marketplace.search>)[nelson.ai.marketplace.search];, #nlink(<ai:nelson.ai.marketplace.installed>)[nelson.ai.marketplace.installed];, #nlink(<ai:nelson.ai.marketplace.remove>)[nelson.ai.marketplace.remove];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

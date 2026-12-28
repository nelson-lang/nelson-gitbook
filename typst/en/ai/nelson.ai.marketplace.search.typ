#import "nelson_help.typ": *

= nelson.ai.marketplace.search <ai:nelson.ai.marketplace.search>

Search the assistant skill marketplace catalog.

== Syntax

- #raw("result = nelson.ai.marketplace.search()");
- #raw("result = nelson.ai.marketplace.search(query)");

== Input argument

/ query: a string: filter text matched against each entry name and description. When omitted or empty, the whole catalog is returned.

== Output argument

/ result: a struct array, one entry per package, with the fields #strong[name];, #strong[description]; and #strong[url];.

== Description

#strong[nelson.ai.marketplace.search]; queries the online skill catalog and returns the matching packages.

 When the catalog cannot be reached, an empty result is returned rather than raising an error.

 Pass a returned package #strong[name]; to #strong[nelson.ai.marketplace.install]; to install it.


== Examples

List the whole catalog.

``````matlab

result = nelson.ai.marketplace.search()

``````

Search for a topic.

``````matlab

result = nelson.ai.marketplace.search('plot')

``````


== See also

#nlink(<ai:nelson.ai.marketplace.install>)[nelson.ai.marketplace.install];, #nlink(<ai:nelson.ai.marketplace.installed>)[nelson.ai.marketplace.installed];, #nlink(<ai:nelson.ai.skills>)[nelson.ai.skills];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

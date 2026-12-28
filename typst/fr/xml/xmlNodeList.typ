#import "nelson_help.typ": *

= xmlNodeList <xml:xmlNodeList>

Liste d'éléments XML retournée par getElementsByTagName.

== Syntaxe

- #raw("nodes = xmlNodeList(elements)");
- #raw("n = nodes.getLength()");
- #raw("element = nodes.item(index)");

== Argument d'entrée

/ elements: un tableau de cellules d'objets xmlElement.
/ index: un entier scalaire : position de l'élément dans la liste, en partant de zéro.

== Argument de sortie

/ nodes: un objet xmlNodeList.
/ n: un double : nombre d'éléments de la liste.
/ element: un objet xmlElement, ou \[\] lorsque index est hors limites.

== Description

#strong[xmlNodeList]; est la classe de l'objet retourné par la méthode #strong[getElementsByTagName]; de #strong[xmlDocument]; et de #strong[xmlElement];. Les éléments sont conservés dans la propriété cachée #strong[Nodes];, dans l'ordre du document.

 Méthodes :

 

- #strong[getLength]; retourne le nombre d'éléments.
- #strong[item]; retourne l'élément situé à une position comptée à partir de zéro : #strong[item(0)]; est le premier élément. Un index négatif, non entier ou trop grand retourne \[\] au lieu de provoquer une erreur.
- #strong[disp]; et #strong[display]; affichent 'xmlNodeList with n nodes'.
== Exemple

``````matlab
xml_filename = [tempdir(), 'xmlNodeList_example.xml'];
filewrite(xml_filename, '<list><item>one</item><item>two</item><item>three</item></list>');
doc = xmlread(xml_filename);
nodes = doc.getElementsByTagName('item')
for k = 0:nodes.getLength() - 1
  disp(nodes.item(k).getTextContent());
end
isempty(nodes.item(3))
delete(xml_filename);
``````


== Voir aussi

#nlink(<xml:xmlDocument>)[xmlDocument];, #nlink(<xml:xmlElement>)[xmlElement];, #nlink(<xml:xmlread>)[xmlread];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

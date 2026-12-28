#import "nelson_help.typ": *

= xmlElement <xml:xmlElement>

Objet élément XML d'un xmlDocument.

== Syntaxe

- #raw("element = xmlElement(text, name)");
- #raw("name = element.getTagName()");
- #raw("name = element.getNodeName()");
- #raw("value = element.getAttribute(attributeName)");
- #raw("tf = element.hasAttribute(attributeName)");
- #raw("txt = element.getTextContent()");
- #raw("nodes = element.getElementsByTagName(tagName)");

== Argument d'entrée

/ text: un vecteur de caractères : le contenu XML de l'élément, ses propres balises comprises.
/ name: une chaîne : le nom de l'élément.
/ attributeName: une chaîne : un nom d'attribut.
/ tagName: une chaîne : nom d'élément à rechercher, ou '\*' pour tous les éléments.

== Argument de sortie

/ element: un objet xmlElement.
/ name: une chaîne : le nom de l'élément.
/ value: un vecteur de caractères : la valeur de l'attribut, ou un char vide si l'attribut n'existe pas.
/ tf: un logique : vrai si l'élément possède l'attribut.
/ txt: un vecteur de caractères : tout le texte de l'élément et de ses descendants, mis bout à bout.
/ nodes: un objet xmlNodeList : les éléments descendants trouvés, dans l'ordre du document.

== Description

#strong[xmlElement]; est la classe des éléments retournés par #strong[getDocumentElement];, #strong[getElementsByTagName]; et la méthode #strong[item]; d'un #strong[xmlNodeList];.

 Un élément est une copie en lecture seule d'une partie du document : son texte XML est stocké dans la propriété cachée #strong[Text]; et son nom dans la propriété cachée #strong[Name];. Le constructeur enregistre ces deux valeurs sans les vérifier.

 Méthodes :

 

- #strong[getTagName]; et #strong[getNodeName]; retournent le nom de l'élément.
- #strong[getAttribute]; retourne la valeur d'un attribut de l'élément.
- #strong[hasAttribute]; indique si l'élément possède un attribut.
- #strong[getTextContent]; retourne le texte de l'élément, sans les balises.
- #strong[getElementsByTagName]; recherche parmi les descendants de l'élément ; l'élément lui-même ne fait pas partie du résultat.
- #strong[disp]; et #strong[display]; affichent '\[nom: null\]'.
== Exemple

``````matlab
xml_filename = [tempdir(), 'xmlElement_example.xml'];
filewrite(xml_filename, '<catalog><book id="b1"><title>Algebra</title></book></catalog>');
doc = xmlread(xml_filename);
book = doc.getElementsByTagName('book').item(0)
name = book.getTagName()
id = book.getAttribute('id')
has_year = book.hasAttribute('year')
title = book.getElementsByTagName('title').item(0).getTextContent()
delete(xml_filename);
``````


== Voir aussi

#nlink(<xml:xmlDocument>)[xmlDocument];, #nlink(<xml:xmlNodeList>)[xmlNodeList];, #nlink(<xml:xmlread>)[xmlread];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

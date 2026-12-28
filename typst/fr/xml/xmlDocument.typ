#import "nelson_help.typ": *

= xmlDocument <xml:xmlDocument>

Objet document XML retourné par xmlread.

== Syntaxe

- #raw("doc = xmlDocument(text)");
- #raw("root = doc.getDocumentElement()");
- #raw("nodes = doc.getElementsByTagName(tagName)");
- #raw("txt = doc.getTextContent()");

== Argument d'entrée

/ text: un vecteur de caractères : le contenu XML du document.
/ tagName: une chaîne : nom d'élément à rechercher, ou '\*' pour tous les éléments.

== Argument de sortie

/ doc: un objet xmlDocument.
/ root: un objet xmlElement : l'élément racine, ou \[\] si le document n'en a pas.
/ nodes: un objet xmlNodeList : les éléments trouvés, dans l'ordre du document.
/ txt: un vecteur de caractères : tout le texte de l'élément racine et de ses descendants, mis bout à bout.

== Description

#strong[xmlDocument]; est la classe de l'objet retourné par #strong[xmlread];. Il peut être passé à #strong[xmlwrite]; et à #strong[xslt];, et il offre un petit accès en lecture seule au contenu, à la manière d'un document DOM.

 L'objet conserve le contenu XML sous forme de texte dans sa propriété cachée #strong[Text];. Le constructeur enregistré #strong[text]; sans le vérifier : un contenu XML mal formé ne provoque une erreur qu'à l'appel d'une méthode.

 Méthodes :

 

- #strong[getDocumentElement]; retourne l'élément racine sous forme d'#strong[xmlElement];.
- #strong[getElementsByTagName]; retourne un #strong[xmlNodeList]; de tous les éléments portant le nom donné, élément racine compris.
- #strong[getTextContent]; retourne le texte de tout le document, sans les balises. Comme #strong[xmlread]; enregistre le document indenté, ce texte peut contenir les sauts de ligne et les espaces situés entre les éléments.
- #strong[disp]; et #strong[display]; affichent '\[\#document: null\]'. Les éléments retournés sont des copies du contenu : ils ne modifient pas le document, et le document ne peut pas être modifié par leur intermédiaire.


== Exemple

``````matlab
xml_filename = [tempdir(), 'xmlDocument_example.xml'];
filewrite(xml_filename, '<catalog><book id="b1">Algebra</book><book id="b2">Geometry</book></catalog>');
doc = xmlread(xml_filename)
root = doc.getDocumentElement()
books = doc.getElementsByTagName('book')
txt = doc.getTextContent()
delete(xml_filename);
``````


== Voir aussi

#nlink(<xml:xmlElement>)[xmlElement];, #nlink(<xml:xmlNodeList>)[xmlNodeList];, #nlink(<xml:xmlread>)[xmlread];, #nlink(<xml:xmlwrite>)[xmlwrite];, #nlink(<xml:xslt>)[xslt];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

# xmlElement

Objet élément XML d'un xmlDocument.

## 📝 Syntaxe

- element = xmlElement(text, name)
- name = element.getTagName()
- name = element.getNodeName()
- value = element.getAttribute(attributeName)
- tf = element.hasAttribute(attributeName)
- txt = element.getTextContent()
- nodes = element.getElementsByTagName(tagName)

## 📥 Argument d'entrée

- text - un vecteur de caractères : le contenu XML de l'élément, ses propres balises comprises.
- name - une chaîne : le nom de l'élément.
- attributeName - une chaîne : un nom d'attribut.
- tagName - une chaîne : nom d'élément à rechercher, ou '\*' pour tous les éléments.

## 📤 Argument de sortie

- element - un objet xmlElement.
- name - une chaîne : le nom de l'élément.
- value - un vecteur de caractères : la valeur de l'attribut, ou un char vide si l'attribut n'existe pas.
- tf - un logique : vrai si l'élément possède l'attribut.
- txt - un vecteur de caractères : tout le texte de l'élément et de ses descendants, mis bout à bout.
- nodes - un objet xmlNodeList : les éléments descendants trouvés, dans l'ordre du document.

## 📄 Description


<b>xmlElement</b> est la classe des éléments retournés par <b>getDocumentElement</b>, <b>getElementsByTagName</b> et la méthode <b>item</b> d'un <b>xmlNodeList</b>. 

Un élément est une copie en lecture seule d'une partie du document : son texte XML est stocké dans la propriété cachée <b>Text</b> et son nom dans la propriété cachée <b>Name</b>. Le constructeur enregistre ces deux valeurs sans les vérifier. 

Méthodes : 

- <b>getTagName</b> et <b>getNodeName</b> retournent le nom de l'élément. 
- <b>getAttribute</b> retourne la valeur d'un attribut de l'élément. 
- <b>hasAttribute</b> indique si l'élément possède un attribut. 
- <b>getTextContent</b> retourne le texte de l'élément, sans les balises. 
- <b>getElementsByTagName</b> recherche parmi les descendants de l'élément ; l'élément lui-même ne fait pas partie du résultat. 
- <b>disp</b> et <b>display</b> affichent '[nom: null]'.

## 💡 Exemple



```matlab
xml_filename = [tempdir(), 'xmlElement_example.xml'];
filewrite(xml_filename, '<catalog><book id="b1"><title>Algebra</title></book></catalog>');
doc = xmlread(xml_filename);
book = doc.getElementsByTagName('book').item(0)
name = book.getTagName()
id = book.getAttribute('id')
has_year = book.hasAttribute('year')
title = book.getElementsByTagName('title').item(0).getTextContent()
delete(xml_filename);
```


## 🔗 Voir aussi

[xmlDocument](../xml/xmlDocument.md), [xmlNodeList](../xml/xmlNodeList.md), [xmlread](../xml/xmlread.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

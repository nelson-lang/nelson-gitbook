# NFlow.ssp.validate

Valide un fichier SSP selon les schémas SSP 1.0 ou 2.0 et les règles de structure.

## 📝 Syntaxe

- valid = NFlow.ssp.validate(filename)
- [valid, report] = NFlow.ssp.validate(filename)

## 📥 Argument d'entrée

- filename - une chaîne scalaire ou un vecteur de caractères : un paquet <b>.ssp</b>, ou un fichier <b>.ssd</b>, <b>.ssv</b>, <b>.ssm</b> ou <b>.ssb</b>.

## 📤 Argument de sortie

- valid - logique : <b>true</b> si aucune erreur n'a été trouvée.
- report - tableau de structures {file, level, line, column, message, check} des problèmes trouvés.

## 📄 Description


<b>NFlow.ssp.validate</b> vérifie un fichier SSP comme le ferait un outil qui l'importe. Pour un paquet, il vérifie l'organisation (un <b>SystemStructure.ssd</b> à la racine) et chaque document SSP qu'il contient, sauf le dossier propriétaire <b>extra/</b>. 

Chaque document XML est vérifié tour à tour : 

- <b>xml</b> : le fichier est bien formé et son élément racine est un élément racine SSP dans le bon espace de noms ; 
- <b>version</b> : l'attribut <b>version</b> désigne SSP 1.0 ou 2.0 ; 
- <b>schema</b> : le document respecte le schéma XML de sa version (les schémas du standard sont fournis avec le module) ; 
- <b>structure</b> : dans une structure de système, les noms d'éléments et de connecteurs sont uniques, les connexions désignent des éléments et connecteurs existants et, en SSP 1.0, chaque composant a une source. 

Le champ <b>check</b> de <b>report</b> donne la vérification en échec (<b>'package'</b>, <b>'xml'</b>, <b>'version'</b>, <b>'schema'</b> ou <b>'structure'</b>), <b>file</b> le document (relatif au paquet) et <b>line</b> la ligne dans ce document lorsqu'elle est connue.

## 📚 Bibliographie

Standard System Structure and Parameterization, projet SSP de la Modelica Association, versions 1.0 et 2.0.

## 💡 Exemple

Une connexion vers un connecteur inexistant

```matlab
f = [tempname(), '.ssd'];
txt = ['<ssd:SystemStructureDescription version="1.0" name="demo"', ...
  ' xmlns:ssd="http://ssp-standard.org/SSP1/SystemStructureDescription"', ...
  ' xmlns:ssc="http://ssp-standard.org/SSP1/SystemStructureCommon">', ...
  '<ssd:System name="top"><ssd:Connectors>', ...
  '<ssd:Connector name="u" kind="input"/>', ...
  '</ssd:Connectors><ssd:Connections>', ...
  '<ssd:Connection startConnector="u" endConnector="y"/>', ...
  '</ssd:Connections></ssd:System></ssd:SystemStructureDescription>'];
fid = fopen(f, 'wt'); fwrite(fid, txt); fclose(fid);
[valid, report] = NFlow.ssp.validate(f)
report(1).message
delete(f);
```


## 🔗 Voir aussi

[NFlow.ssp.read](../nflow_ssp/NFlow.ssp.read.md), [NFlow.ssp.write](../nflow_ssp/NFlow.ssp.write.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

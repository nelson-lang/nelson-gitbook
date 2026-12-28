#import "nelson_help.typ": *

= NFlow.ssp.validate <nflow_ssp:NFlow.ssp.validate>

Valide un fichier SSP selon les schémas SSP 1.0 ou 2.0 et les règles de structure.

== Syntaxe

- #raw("valid = NFlow.ssp.validate(filename)");
- #raw("[valid, report] = NFlow.ssp.validate(filename)");

== Argument d'entrée

/ filename: une chaîne scalaire ou un vecteur de caractères : un paquet #strong[.ssp];, ou un fichier #strong[.ssd];, #strong[.ssv];, #strong[.ssm]; ou #strong[.ssb];.

== Argument de sortie

/ valid: logique : #strong[true]; si aucune erreur n'a été trouvée.
/ report: tableau de structures {file, level, line, column, message, check} des problèmes trouvés.

== Description

#strong[NFlow.ssp.validate]; vérifie un fichier SSP comme le ferait un outil qui l'importe. Pour un paquet, il vérifie l'organisation (un #strong[SystemStructure.ssd]; à la racine) et chaque document SSP qu'il contient, sauf le dossier propriétaire #strong[extra\/];.

 Chaque document XML est vérifié tour à tour :

 

- #strong[xml]; : le fichier est bien formé et son élément racine est un élément racine SSP dans le bon espace de noms ;
- #strong[version]; : l'attribut #strong[version]; désigne SSP 1.0 ou 2.0 ;
- #strong[schema]; : le document respecte le schéma XML de sa version (les schémas du standard sont fournis avec le module) ;
- #strong[structure]; : dans une structure de système, les noms d'éléments et de connecteurs sont uniques, les connexions désignent des éléments et connecteurs existants et, en SSP 1.0, chaque composant a une source. Le champ #strong[check]; de #strong[report]; donne la vérification en échec (#strong['package'];, #strong['xml'];, #strong['version'];, #strong['schema']; ou #strong['structure'];), #strong[file]; le document (relatif au paquet) et #strong[line]; la ligne dans ce document lorsqu'elle est connue.


== Bibliographie

Standard System Structure and Parameterization, projet SSP de la Modelica Association, versions 1.0 et 2.0.

== Exemple

Une connexion vers un connecteur inexistant

``````matlab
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
``````


== Voir aussi

#nlink(<nflow_ssp:NFlow.ssp.read>)[NFlow.ssp.read];, #nlink(<nflow_ssp:NFlow.ssp.write>)[NFlow.ssp.write];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET

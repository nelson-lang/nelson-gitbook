#import "nelson_help.typ": *

= NFlow.ssp.read <nflow_ssp:NFlow.ssp.read>

Lit un paquet SSP 1.0 ou 2.0 (.ssp) ou une description de structure de système (.ssd).

== Syntaxe

- #raw("ssp = NFlow.ssp.read(filename)");
- #raw("ssp = NFlow.ssp.read(filename, 'Variant', variantName)");

== Argument d'entrée

/ filename: une chaîne scalaire ou un vecteur de caractères : le chemin d'un paquet #strong[.ssp]; ou d'un fichier #strong[.ssd];.
/ variantName: pour un paquet, le nom du fichier #strong[.ssd]; racine à lire (par défaut : #strong[SystemStructure.ssd];).

== Argument de sortie

/ ssp: une structure scalaire décrivant la structure du système, avec les champs listés ci-dessous.

== Description

#strong[NFlow.ssp.read]; lit un fichier du standard #strong[System Structure and Parameterization]; (SSP), versions #strong[1.0]; et #strong[2.0];. Un paquet SSP (#strong[.ssp];) est une archive ZIP qui contient à sa racine une ou plusieurs descriptions de structure de système (#strong[.ssd];, les variantes), les modèles des composants (en général des FMU sous #strong[resources\/];) et, en option, des valeurs de paramètres (#strong[.ssv];), des correspondances de paramètres (#strong[.ssm];) et des dictionnaires de signaux (#strong[.ssb];).

 Un paquet est extrait dans un dossier temporaire. Les valeurs de paramètres, correspondances et dictionnaires externes sont lus, et les structures de système imbriquées (composants dont la source est un autre #strong[.ssd]; ou #strong[.ssp];) sont chargées récursivement. Un modèle de composant absent ou une référence illisible est signalé dans #strong[diagnostics];, et non par une erreur.

 La structure conserve les arbres XML lus, de sorte que #strong[NFlow.ssp.write]; réécrit le même contenu, annotations, métadonnées et extensions propriétaires comprises.

 

#table(
  columns: 2,
  [Champ], [Détails], 
  [filename], [le fichier lu.], 
  [directory], [le dossier de la description : le dossier d'extraction pour un paquet.], 
  [isPackage], [#strong[true]; pour un paquet #strong[.ssp];.], 
  [version], [version SSP de la description : #strong['1.0']; ou #strong['2.0'];.], 
  [variant, variants], [la description lue et toutes les descriptions à la racine du paquet.], 
  [ssd], [la description : #strong[name];, #strong[version];, #strong[system]; (connecteurs, éléments, connexions, liaisons de paramètres, dictionnaires de signaux, géométrie), #strong[enumerations];, #strong[units]; et #strong[defaultExperiment];.], 
  [resources], [cellule des fichiers du paquet, relatifs à #strong[directory];.], 
  [diagnostics], [tableau de structures {level, code, message, where} des problèmes rencontrés pendant la lecture.], 
)
 Chaque élément de #strong[ssd.system.elements]; a un #strong[kind]; (#strong['Component'];, #strong['System']; ou #strong['SignalDictionaryReference'];), un #strong[name];, ses #strong[connectors]; et #strong[parameterBindings]; ; un composant a aussi sa #strong[source];, son #strong[type]; et son #strong[implementation];, un système imbriqué son #strong[system];.


== Bibliographie

Standard System Structure and Parameterization, projet SSP de la Modelica Association, versions 1.0 et 2.0.

== Exemple

Lire une petite description SSP 2.0

``````matlab
f = [tempname(), '.ssd'];
txt = ['<ssd:SystemStructureDescription version="2.0" name="demo"', ...
  ' xmlns:ssd="http://ssp-standard.org/SSP1/SystemStructureDescription"', ...
  ' xmlns:ssc="http://ssp-standard.org/SSP1/SystemStructureCommon">', ...
  '<ssd:System name="top"><ssd:Connectors>', ...
  '<ssd:Connector name="u" kind="input"><ssc:Float64/></ssd:Connector>', ...
  '<ssd:Connector name="y" kind="output"><ssc:Float64/></ssd:Connector>', ...
  '</ssd:Connectors><ssd:Connections>', ...
  '<ssd:Connection startConnector="u" endConnector="y"/>', ...
  '</ssd:Connections></ssd:System></ssd:SystemStructureDescription>'];
fid = fopen(f, 'wt'); fwrite(fid, txt); fclose(fid);
ssp = NFlow.ssp.read(f);
ssp.version
{ssp.ssd.system.connectors.name}
delete(f);
``````


== Voir aussi

#nlink(<nflow_ssp:NFlow.ssp.write>)[NFlow.ssp.write];, #nlink(<nflow_ssp:NFlow.ssp.validate>)[NFlow.ssp.validate];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET

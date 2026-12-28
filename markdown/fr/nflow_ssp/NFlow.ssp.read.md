# NFlow.ssp.read

Lit un paquet SSP 1.0 ou 2.0 (.ssp) ou une description de structure de système (.ssd).

## 📝 Syntaxe

- ssp = NFlow.ssp.read(filename)
- ssp = NFlow.ssp.read(filename, 'Variant', variantName)

## 📥 Argument d'entrée

- filename - une chaîne scalaire ou un vecteur de caractères : le chemin d'un paquet <b>.ssp</b> ou d'un fichier <b>.ssd</b>.
- variantName - pour un paquet, le nom du fichier <b>.ssd</b> racine à lire (par défaut : <b>SystemStructure.ssd</b>).

## 📤 Argument de sortie

- ssp - une structure scalaire décrivant la structure du système, avec les champs listés ci-dessous.

## 📄 Description


<b>NFlow.ssp.read</b> lit un fichier du standard <b>System Structure and Parameterization</b> (SSP), versions <b>1.0</b> et <b>2.0</b>. Un paquet SSP (<b>.ssp</b>) est une archive ZIP qui contient à sa racine une ou plusieurs descriptions de structure de système (<b>.ssd</b>, les variantes), les modèles des composants (en général des FMU sous <b>resources/</b>) et, en option, des valeurs de paramètres (<b>.ssv</b>), des correspondances de paramètres (<b>.ssm</b>) et des dictionnaires de signaux (<b>.ssb</b>). 

Un paquet est extrait dans un dossier temporaire. Les valeurs de paramètres, correspondances et dictionnaires externes sont lus, et les structures de système imbriquées (composants dont la source est un autre <b>.ssd</b> ou <b>.ssp</b>) sont chargées récursivement. Un modèle de composant absent ou une référence illisible est signalé dans <b>diagnostics</b>, et non par une erreur. 

La structure conserve les arbres XML lus, de sorte que <b>NFlow.ssp.write</b> réécrit le même contenu, annotations, métadonnées et extensions propriétaires comprises. 

| Champ | Détails | 
| --- | --- | 
| filename | le fichier lu. | 
| directory | le dossier de la description : le dossier d'extraction pour un paquet. | 
| isPackage | **true** pour un paquet **.ssp**. | 
| version | version SSP de la description : **'1.0'** ou **'2.0'**. | 
| variant, variants | la description lue et toutes les descriptions à la racine du paquet. | 
| ssd | la description : **name**, **version**, **system** (connecteurs, éléments, connexions, liaisons de paramètres, dictionnaires de signaux, géométrie), **enumerations**, **units** et **defaultExperiment**. | 
| resources | cellule des fichiers du paquet, relatifs à **directory**. | 
| diagnostics | tableau de structures {level, code, message, where} des problèmes rencontrés pendant la lecture. | 

 

Chaque élément de <b>ssd.system.elements</b> a un <b>kind</b> (<b>'Component'</b>, <b>'System'</b> ou <b>'SignalDictionaryReference'</b>), un <b>name</b>, ses <b>connectors</b> et <b>parameterBindings</b> ; un composant a aussi sa <b>source</b>, son <b>type</b> et son <b>implementation</b>, un système imbriqué son <b>system</b>.

## 📚 Bibliographie

Standard System Structure and Parameterization, projet SSP de la Modelica Association, versions 1.0 et 2.0.

## 💡 Exemple

Lire une petite description SSP 2.0

```matlab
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
```


## 🔗 Voir aussi

[NFlow.ssp.write](../nflow_ssp/NFlow.ssp.write.md), [NFlow.ssp.validate](../nflow_ssp/NFlow.ssp.validate.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

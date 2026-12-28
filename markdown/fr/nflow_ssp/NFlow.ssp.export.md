# NFlow.ssp.export

Exporte un modèle NFlow en paquet ou description SSP 1.0 ou 2.0.

## 📝 Syntaxe

- NFlow.ssp.export(model, filename)
- NFlow.ssp.export(model, filename, name, value, ...)
- sspPath = NFlow.ssp.export(...)
- [sspPath, report] = NFlow.ssp.export(...)

## 📥 Argument d'entrée

- model - une chaîne ou un vecteur de caractères : un fichier <b>.nflow</b> ou le nom d'un modèle chargé.
- filename - une chaîne ou un vecteur de caractères : le paquet SSP (<b>.ssp</b>) ou la description de structure (<b>.ssd</b>) à écrire.
- 'SSPVersion' - <b>'1.0'</b> ou <b>'2.0'</b>. Par défaut : la version du fichier SSP dont le modèle a été importé, sinon <b>'2.0'</b>.
- 'Tolerant' - <b>false</b> (défaut) : un contenu que SSP 1.0 ne peut pas représenter provoque une erreur et rien n'est écrit. <b>true</b> : ce contenu est remplacé par la construction SSP 1.0 la plus proche ou supprimé, et signalé.
- 'Embed' - <b>true</b> (défaut) : un paquet contient aussi le modèle sous <b>extra/org.nelson.nflow/</b>. <b>false</b> : il ne le contient pas.
- 'Validate' - <b>true</b> (défaut) : les fichiers écrits sont vérifiés par <b>NFlow.ssp.validate</b>, et un résultat invalide provoque une erreur.
- 'Name' - le nom du système racine. Par défaut : le nom du système du fichier SSP importé, sinon le nom du modèle, sinon le nom du fichier du modèle.

## 📤 Argument de sortie

- sspPath - un vecteur de caractères : le chemin complet du fichier écrit.
- report - tableau de structures {level, code, message, where} : ce qui a été converti (<b>'info'</b>) et ce qui a été approché ou non exporté (<b>'warning'</b>). Sans cette sortie, les avertissements sont affichés.

## 📄 Description


<b>NFlow.ssp.export</b> écrit la structure d'un modèle NFlow dans un fichier SSP. C'est l'inverse de <b>NFlow.ssp.import</b> : un modèle importé d'un fichier SSP est réécrit avec les mêmes systèmes, composants, connecteurs, connexions, paramètres et réglages. 

<b>Systèmes et ports.</b> Le modèle est le système racine et chaque sous-système qui contient des blocs FMU ou d'autres sous-systèmes est un système imbriqué. Les blocs Inport et Outport sont les connecteurs d'entrée et de sortie de leur système, dans l'ordre de <b>Port</b> et nommés par leur paramètre <b>name</b> (sinon l'identifiant du bloc), avec le type de données (<b>double</b> donne Float64, <b>single</b> Float32, <b>intN</b> et <b>uintN</b> IntN et UIntN, <b>boolean</b> Boolean, <b>string</b> String), les dimensions, la description et l'unité du port ; une unité est écrite lorsque le modèle la définit. À la racine, un bloc To Workspace alimenté par un composant est un connecteur de sortie nommé d'après sa variable. 

<b>Composants.</b> Un bloc FMU est un composant qui référence sa FMU, copiée une seule fois dans <b>resources/</b> ; un bloc FMU de type Model Exchange a l'implémentation <b>ModelExchange</b>. Les connecteurs d'un composant sont les entrées, sorties et paramètres de la FMU, avec leurs types exacts ; quand le bloc nomme ses ports avec des variables de la FMU (un composant importé ne déclare que les connecteurs qu'il utilise), seules ces entrées et sorties sont écrites, afin que le bloc garde ses ports quand le fichier est de nouveau importé. Un bloc FMU d'<b>interfaceType</b> <b>'scheduledExecution'</b> a l'implémentation <b>ScheduledExecution</b>. Une variable horloge est un connecteur Clock avec son intervalle, et une variable cadencée nomme ses horloges (éléments <b>Clock</b> du connecteur). Les valeurs de paramètres du bloc sont écrites dans <b>resources/<composant>.ssv</b>. Un bloc <b>modelica</b> est un composant de type <b>text/x-modelica; path=<modèle></b> dont la source est son fichier Modelica (son texte en ligne est écrit dans un fichier), avec ses ports nommés et ses valeurs de paramètres. Un sous-système importé d'un composant sans modèle est un composant sans source. Tout autre sous-système est compilé en composant FMU FMI 3.0. Un modèle composé uniquement de blocs NFlow est un seul composant FMI 3.0 dont les connecteurs sont les Inports et Outports du modèle. Un bloc Model Reference (<b>ModelReference</b>) est un composant de type application/x-ssp-package : le modèle référencé est exporté comme paquet à part sous resources, et ses arguments de modèle forment la liaison de paramètres du composant. Un Variant Subsystem dont les choix forment toute la racine du modèle (avec ses ports) donne un fichier .ssd de variante par choix, le choix actif étant SystemStructure.ssd ; ailleurs seul le choix actif est exporté (diagnostic <b>variantResolved</b>). 

<b>Connexions.</b> Les liaisons entre composants et ports sont des connexions. Les blocs Gain et Bias d'une transformation linéaire, les tables d'une correspondance et les conversions d'unités créés par <b>NFlow.ssp.import</b> sont réécrits comme transformations, de même qu'un bloc Unit Conversion ; une conversion d'unités est déduite des unités des deux connecteurs lorsque les deux sont définies, et ne demande pas de transformation. Les étiquettes Goto et From internes à un système sont suivies, y compris celles des entrées de dictionnaires de signaux et des connecteurs locaux créées par <b>NFlow.ssp.import</b> : elles deviennent des connexions directes. Les paramètres typés du modèle (avec leur type de données, leur unité et leur description) et les variables du modèle de valeur numérique sont les connecteurs de paramètres du système racine, avec leurs valeurs dans sa liaison de paramètres. Les liens de paramètres calculés des blocs FMU (<b>parameterSources</b>) sont écrits comme connexions de paramètres, et les connecteurs des FMU gardent leur genre (<b>calculatedParameter</b> compris). 

<b>Réglages.</b> Les instants de début et de fin du modèle forment l'expérience par défaut. Le solveur, le pas d'échantillonnage, les tolérances et les réglages du couplage itératif sont écrits dans une annotation de type <b>org.nelson.nflow</b>, que <b>NFlow.ssp.import</b> relit ; de même pour le <b>SampleTime</b> d'un bloc FMU, dans l'annotation de son composant. Les attributs, unités, énumérations et annotations d'un autre outil conservés à l'import sont réécrits, ainsi que les éléments <b>MetaData</b> et <b>Signature</b> de la description et de son système racine, avec les fichiers qu'ils référencent. 

<b>Modèle embarqué.</b> Un paquet contient le modèle sous <b>extra/org.nelson.nflow/</b> avec un fichier <b>manifest.json</b> qui enregistre la signature de la structure écrite. <b>NFlow.ssp.import</b> avec <b>'Embedded'</b> à <b>true</b> restitue ce modèle tant que la structure du paquet est inchangée ; les chemins des FMU désignent la copie du paquet. 

Le fichier est d'abord écrit en SSP 2.0, puis converti dans la version demandée par <b>NFlow.ssp.write</b> : SSP 1.0 n'a ni composant sans source, ni connecteur tableau, ni horloge, ni valeur 64 bits hors de l'intervalle 32 bits. Les connexions vers les connecteurs d'un système lui-même sont conservées. 

<b>Interopérabilité.</b> Les paquets écrits en SSP 1.0 et 2.0 sont vérifiés avec deux autres outils SSP : ils sont conformes à leurs schémas, ils sont lus par eux et donnent les mêmes trajectoires. Un système de FMU FMI 3.0 qu'aucun des deux ne simule en entier est vérifié en exécutant ses FMU dans l'un d'eux sous un maître qui applique les connexions du paquet, conversions d'unités et transformations linéaires comprises (test test\_ssp\_crossvalidation du module nflow\_ssp, exécuté quand ces outils sont installés).

## 📚 Bibliographie

Norme System Structure and Parameterization, Modelica Association Project SSP, versions 1.0 et 2.0.

## 💡 Exemples

Importer une description, puis l'exporter en SSP 2.0 et en SSP 1.0

```matlab
d = tempname(); mkdir(d);
f = fullfile(d, 'demo.ssd');
txt = ['<ssd:SystemStructureDescription version="1.0" name="demo"', ...
  ' xmlns:ssd="http://ssp-standard.org/SSP1/SystemStructureDescription"', ...
  ' xmlns:ssc="http://ssp-standard.org/SSP1/SystemStructureCommon">', ...
  '<ssd:System name="demo"><ssd:Connectors>', ...
  '<ssd:Connector name="u" kind="input"><ssc:Real unit="degC"/></ssd:Connector>', ...
  '<ssd:Connector name="T" kind="output"><ssc:Real unit="K"/></ssd:Connector>', ...
  '<ssd:Connector name="y" kind="output"><ssc:Real/></ssd:Connector>', ...
  '</ssd:Connectors><ssd:Connections>', ...
  '<ssd:Connection startConnector="u" endConnector="T"/>', ...
  '<ssd:Connection startConnector="u" endConnector="y"><ssc:LinearTransformation factor="2" offset="1"/></ssd:Connection>', ...
  '</ssd:Connections></ssd:System>', ...
  '<ssd:Units><ssc:Unit name="K"><ssc:BaseUnit K="1"/></ssc:Unit>', ...
  '<ssc:Unit name="degC"><ssc:BaseUnit K="1" offset="273.15"/></ssc:Unit></ssd:Units>', ...
  '<ssd:DefaultExperiment startTime="0" stopTime="1"/>', ...
  '</ssd:SystemStructureDescription>'];
fid = fopen(f, 'wt'); fwrite(fid, txt); fclose(fid);
[p, ~] = NFlow.ssp.import(f);
s2 = NFlow.ssp.export(p, fullfile(d, 'demo2.ssp'), 'SSPVersion', '2.0');
info = NFlow.ssp.read(s2);
info.version
info.resources
s1 = NFlow.ssp.export(p, fullfile(d, 'demo1.ssp'), 'SSPVersion', '1.0', 'Embed', false);
NFlow.ssp.validate(s1)
rmdir(d, 's');
```
Restituer le modèle embarqué d'un paquet exporté

```matlab
d = tempname(); mkdir(d);
f = fullfile(d, 'gain.ssd');
txt = ['<ssd:SystemStructureDescription version="2.0" name="gain"', ...
  ' xmlns:ssd="http://ssp-standard.org/SSP1/SystemStructureDescription"', ...
  ' xmlns:ssc="http://ssp-standard.org/SSP1/SystemStructureCommon">', ...
  '<ssd:System name="gain"><ssd:Connectors>', ...
  '<ssd:Connector name="u" kind="input"><ssc:Float64/></ssd:Connector>', ...
  '<ssd:Connector name="y" kind="output"><ssc:Float64/></ssd:Connector>', ...
  '</ssd:Connectors><ssd:Connections>', ...
  '<ssd:Connection startConnector="u" endConnector="y"><ssc:LinearTransformation factor="3"/></ssd:Connection>', ...
  '</ssd:Connections></ssd:System></ssd:SystemStructureDescription>'];
fid = fopen(f, 'wt'); fwrite(fid, txt); fclose(fid);
[p, ~] = NFlow.ssp.import(f);
e = NFlow.ssp.export(p, fullfile(d, 'gain.ssp'));
[q, report] = NFlow.ssp.import(e, d, 'Name', 'gain_back', 'Embedded', true);
report(end).code
rmdir(d, 's');
```


## 🔗 Voir aussi

[NFlow.ssp.import](../nflow_ssp/NFlow.ssp.import.md), [NFlow.ssp.write](../nflow_ssp/NFlow.ssp.write.md), [NFlow.ssp.validate](../nflow_ssp/NFlow.ssp.validate.md), [NFlow.ssp.compose](../nflow_ssp/NFlow.ssp.compose.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

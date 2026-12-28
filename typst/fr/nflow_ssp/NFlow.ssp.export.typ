#import "nelson_help.typ": *

= NFlow.ssp.export <nflow_ssp:NFlow.ssp.export>

Exporte un modèle NFlow en paquet ou description SSP 1.0 ou 2.0.

== Syntaxe

- #raw("NFlow.ssp.export(model, filename)");
- #raw("NFlow.ssp.export(model, filename, name, value, ...)");
- #raw("sspPath = NFlow.ssp.export(...)");
- #raw("[sspPath, report] = NFlow.ssp.export(...)");

== Argument d'entrée

/ model: une chaîne ou un vecteur de caractères : un fichier #strong[.nflow]; ou le nom d'un modèle chargé.
/ filename: une chaîne ou un vecteur de caractères : le paquet SSP (#strong[.ssp];) ou la description de structure (#strong[.ssd];) à écrire.
/ 'SSPVersion': #strong['1.0']; ou #strong['2.0'];. Par défaut : la version du fichier SSP dont le modèle a été importé, sinon #strong['2.0'];.
/ 'Tolerant': #strong[false]; (défaut) : un contenu que SSP 1.0 ne peut pas représenter provoque une erreur et rien n'est écrit. #strong[true]; : ce contenu est remplacé par la construction SSP 1.0 la plus proche ou supprimé, et signalé.
/ 'Embed': #strong[true]; (défaut) : un paquet contient aussi le modèle sous #strong[extra\/org.nelson.nflow\/];. #strong[false]; : il ne le contient pas.
/ 'Validate': #strong[true]; (défaut) : les fichiers écrits sont vérifiés par #strong[NFlow.ssp.validate];, et un résultat invalide provoque une erreur.
/ 'Name': le nom du système racine. Par défaut : le nom du système du fichier SSP importé, sinon le nom du modèle, sinon le nom du fichier du modèle.

== Argument de sortie

/ sspPath: un vecteur de caractères : le chemin complet du fichier écrit.
/ report: tableau de structures {level, code, message, where} : ce qui a été converti (#strong['info'];) et ce qui a été approché ou non exporté (#strong['warning'];). Sans cette sortie, les avertissements sont affichés.

== Description

#strong[NFlow.ssp.export]; écrit la structure d'un modèle NFlow dans un fichier SSP. C'est l'inverse de #strong[NFlow.ssp.import]; : un modèle importé d'un fichier SSP est réécrit avec les mêmes systèmes, composants, connecteurs, connexions, paramètres et réglages.

 #strong[Systèmes et ports.]; Le modèle est le système racine et chaque sous-système qui contient des blocs FMU ou d'autres sous-systèmes est un système imbriqué. Les blocs Inport et Outport sont les connecteurs d'entrée et de sortie de leur système, dans l'ordre de #strong[Port]; et nommés par leur paramètre #strong[name]; (sinon l'identifiant du bloc), avec le type de données (#strong[double]; donne Float64, #strong[single]; Float32, #strong[intN]; et #strong[uintN]; IntN et UIntN, #strong[boolean]; Boolean, #strong[string]; String), les dimensions, la description et l'unité du port ; une unité est écrite lorsque le modèle la définit. À la racine, un bloc To Workspace alimenté par un composant est un connecteur de sortie nommé d'après sa variable.

 #strong[Composants.]; Un bloc FMU est un composant qui référence sa FMU, copiée une seule fois dans #strong[resources\/]; ; un bloc FMU de type Model Exchange a l'implémentation #strong[ModelExchange];. Les connecteurs d'un composant sont les entrées, sorties et paramètres de la FMU, avec leurs types exacts ; quand le bloc nomme ses ports avec des variables de la FMU (un composant importé ne déclare que les connecteurs qu'il utilise), seules ces entrées et sorties sont écrites, afin que le bloc garde ses ports quand le fichier est de nouveau importé. Un bloc FMU d'#strong[interfaceType]; #strong['scheduledExecution']; a l'implémentation #strong[ScheduledExecution];. Une variable horloge est un connecteur Clock avec son intervalle, et une variable cadencée nomme ses horloges (éléments #strong[Clock]; du connecteur). Les valeurs de paramètres du bloc sont écrites dans #strong[resources\/\<composant\>.ssv];. Un bloc #strong[modelica]; est un composant de type #strong[text\/x-modelica; path\=\<modèle\>]; dont la source est son fichier Modelica (son texte en ligne est écrit dans un fichier), avec ses ports nommés et ses valeurs de paramètres. Un sous-système importé d'un composant sans modèle est un composant sans source. Tout autre sous-système est compilé en composant FMU FMI 3.0. Un modèle composé uniquement de blocs NFlow est un seul composant FMI 3.0 dont les connecteurs sont les Inports et Outports du modèle. Un bloc Model Reference (#strong[ModelReference];) est un composant de type application\/x-ssp-package : le modèle référencé est exporté comme paquet à part sous resources, et ses arguments de modèle forment la liaison de paramètres du composant. Un Variant Subsystem dont les choix forment toute la racine du modèle (avec ses ports) donne un fichier .ssd de variante par choix, le choix actif étant SystemStructure.ssd ; ailleurs seul le choix actif est exporté (diagnostic #strong[variantResolved];).

 #strong[Connexions.]; Les liaisons entre composants et ports sont des connexions. Les blocs Gain et Bias d'une transformation linéaire, les tables d'une correspondance et les conversions d'unités créés par #strong[NFlow.ssp.import]; sont réécrits comme transformations, de même qu'un bloc Unit Conversion ; une conversion d'unités est déduite des unités des deux connecteurs lorsque les deux sont définies, et ne demande pas de transformation. Les étiquettes Goto et From internes à un système sont suivies, y compris celles des entrées de dictionnaires de signaux et des connecteurs locaux créées par #strong[NFlow.ssp.import]; : elles deviennent des connexions directes. Les paramètres typés du modèle (avec leur type de données, leur unité et leur description) et les variables du modèle de valeur numérique sont les connecteurs de paramètres du système racine, avec leurs valeurs dans sa liaison de paramètres. Les liens de paramètres calculés des blocs FMU (#strong[parameterSources];) sont écrits comme connexions de paramètres, et les connecteurs des FMU gardent leur genre (#strong[calculatedParameter]; compris).

 #strong[Réglages.]; Les instants de début et de fin du modèle forment l'expérience par défaut. Le solveur, le pas d'échantillonnage, les tolérances et les réglages du couplage itératif sont écrits dans une annotation de type #strong[org.nelson.nflow];, que #strong[NFlow.ssp.import]; relit ; de même pour le #strong[SampleTime]; d'un bloc FMU, dans l'annotation de son composant. Les attributs, unités, énumérations et annotations d'un autre outil conservés à l'import sont réécrits, ainsi que les éléments #strong[MetaData]; et #strong[Signature]; de la description et de son système racine, avec les fichiers qu'ils référencent.

 #strong[Modèle embarqué.]; Un paquet contient le modèle sous #strong[extra\/org.nelson.nflow\/]; avec un fichier #strong[manifest.json]; qui enregistre la signature de la structure écrite. #strong[NFlow.ssp.import]; avec #strong['Embedded']; à #strong[true]; restitue ce modèle tant que la structure du paquet est inchangée ; les chemins des FMU désignent la copie du paquet.

 Le fichier est d'abord écrit en SSP 2.0, puis converti dans la version demandée par #strong[NFlow.ssp.write]; : SSP 1.0 n'a ni composant sans source, ni connecteur tableau, ni horloge, ni valeur 64 bits hors de l'intervalle 32 bits. Les connexions vers les connecteurs d'un système lui-même sont conservées.

 #strong[Interopérabilité.]; Les paquets écrits en SSP 1.0 et 2.0 sont vérifiés avec deux autres outils SSP : ils sont conformes à leurs schémas, ils sont lus par eux et donnent les mêmes trajectoires. Un système de FMU FMI 3.0 qu'aucun des deux ne simule en entier est vérifié en exécutant ses FMU dans l'un d'eux sous un maître qui applique les connexions du paquet, conversions d'unités et transformations linéaires comprises (test test\_ssp\_crossvalidation du module nflow\_ssp, exécuté quand ces outils sont installés).


== Bibliographie

Norme System Structure and Parameterization, Modelica Association Project SSP, versions 1.0 et 2.0.

== Exemples

Importer une description, puis l'exporter en SSP 2.0 et en SSP 1.0

``````matlab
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
``````

Restituer le modèle embarqué d'un paquet exporté

``````matlab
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
``````


== Voir aussi

#nlink(<nflow_ssp:NFlow.ssp.import>)[NFlow.ssp.import];, #nlink(<nflow_ssp:NFlow.ssp.write>)[NFlow.ssp.write];, #nlink(<nflow_ssp:NFlow.ssp.validate>)[NFlow.ssp.validate];, #nlink(<nflow_ssp:NFlow.ssp.compose>)[NFlow.ssp.compose];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET

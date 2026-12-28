#import "nelson_help.typ": *

= NFlow.ssp.import <nflow_ssp:NFlow.ssp.import>

Importe un paquet ou une description SSP 1.0 ou 2.0 comme modèle NFlow.

== Syntaxe

- #raw("nflowPath = NFlow.ssp.import(filename)");
- #raw("nflowPath = NFlow.ssp.import(filename, destination)");
- #raw("nflowPath = NFlow.ssp.import(filename, destination, name, value, ...)");
- #raw("[nflowPath, report] = NFlow.ssp.import(...)");

== Argument d'entrée

/ filename: une chaîne ou un vecteur de caractères : un paquet SSP (#strong[.ssp];) ou une description de structure de système (#strong[.ssd];).
/ destination: une chaîne ou un vecteur de caractères : le dossier du modèle produit. Par défaut : le dossier de #strong[filename];.
/ 'Variant': la description racine du paquet à importer (par défaut : #strong[SystemStructure.ssd];).
/ 'Strict': #strong[false]; (par défaut). #strong[true]; : tout avertissement ou erreur du rapport lève une erreur et aucun modèle n'est écrit.
/ 'Implementation': #strong['CoSimulation']; (par défaut) ou #strong['ModelExchange']; : l'interface FMU utilisée pour un composant qui n'en choisit pas.
/ 'Name': le nom du fichier #strong[.nflow]; (par défaut : le nom de #strong[filename];).
/ 'Embedded': #strong[false]; (défaut). #strong[true]; : un paquet écrit par #strong[NFlow.ssp.export]; dont la structure est inchangée restitue le modèle dont il a été exporté.
/ 'AllVariants': #strong[false]; (défaut). #strong[true]; : chaque variante (fichier .ssd racine) d'un paquet devient un choix d'un unique bloc Variant Subsystem, la variante lue par défaut étant le choix actif (mode étiquette). Les variantes doivent déclarer les mêmes entrées et sorties.
/ 'ModelReferences': #strong[false]; (défaut) : un composant qui est un paquet .ssp est recopié dans le modèle comme sous-système. #strong[true]; : il est importé comme fichier de modèle à part (nommé d'après le modèle et le composant) et exécuté par un bloc Model Reference ; les valeurs de paramètres du composant deviennent ses arguments de modèle.

== Argument de sortie

/ nflowPath: un vecteur de caractères : le chemin complet du modèle #strong[.nflow]; produit.
/ report: tableau de structures {level, code, message, where} : ce qui a été converti (#strong['info'];), approché ou non importé (#strong['warning'];), et ce qui manque (#strong['error'];). #strong[where]; est le chemin pointé du système, de l'élément ou du connecteur. Sans cette sortie, les avertissements et erreurs sont affichés.

== Description

#strong[NFlow.ssp.import]; convertit la structure de système d'un fichier SSP en un modèle NFlow exécutable (format #strong[nflow-3];).

 #strong[Systèmes et ports.]; Le système racine devient le modèle ; chaque système imbriqué, et chaque composant dont la source est une autre description, devient un sous-système. Les connecteurs d'entrée d'un système deviennent des blocs Inport et ses connecteurs de sortie des blocs Outport, numérotés par #strong[Port]; dans l'ordre des connecteurs et nommés comme eux (#strong[name];), avec le type de données, les dimensions, l'unité et la description du connecteur. Les sorties du système racine sont aussi enregistrées par des blocs To Workspace nommés comme le connecteur ; lorsque le système racine n'a pas de sortie, ce sont les sorties de ses éléments qui sont enregistrées.

 #strong[Composants.]; Un composant dont la source est un FMU (FMI 2.0 ou 3.0) devient un bloc FMU dont les ports sont les entrées et sorties du FMU que le composant déclare comme connecteurs (toutes s'il n'en déclare aucune) : une entrée qu'il ne déclare pas n'a pas de port et garde sa valeur de départ ; son interface est celle que déclare le composant, sinon l'option #strong['Implementation'];, sinon celle que fournit le FMU. Un composant Model Exchange fixe le solveur du modèle à #strong[ode45];. Un composant Modelica (type #strong[text\/x-modelica];, dont le modèle est nommé par son paramètre #strong[path]; ou par le nom du fichier) devient un bloc #strong[modelica]; avec les ports et les valeurs de paramètres déclarés : le modèle est compilé en FMU lors de l'exécution du modèle. Un composant sans source, d'un autre type, ou dont le modèle est absent devient un sous-système vide avec les ports déclarés, et il est signalé. Les sorties Int64 et UInt64 d’un FMU de co-simulation deviennent des signaux entiers 64 bits exacts (#strong[outputDataTypes];). Un composant ScheduledExecution devient un bloc FMU d'#strong[interfaceType]; #strong['scheduledExecution']; ; une horloge d'entrée périodique d'un FMU n'a pas de port. Un composant qui est un paquet .ssp est un sous-système, ou un bloc Model Reference avec #strong['ModelReferences']; (diagnostic #strong[ModelReference];).

 #strong[Paramètres.]; Les liaisons de paramètres (en ligne ou dans des fichiers #strong[.ssv];, avec leurs correspondances #strong[.ssm]; et leurs préfixes) fixent les valeurs des paramètres des blocs FMU ; une liaison de système avec un #strong[prefix]; comme #strong['Source.']; ne fixe que les paramètres de l'élément de ce nom ; une liaison d'un système englobant l'emporte sur une liaison interne. Les paramètres du système racine deviennent des paramètres typés du modèle (#strong[parameters]; : nom, valeur, type de données, unité et description). Une connexion de paramètre copie sa valeur ; un paramètre qui pilote un signal devient un bloc Constant. Une connexion de paramètre entre deux composants FMU (en général depuis un #strong[calculatedParameter];) devient un lien du bloc cible (#strong[parameterSources];, diagnostic #strong[parameterLink];) : la valeur est lue dans la FMU source et fixée sur la cible pendant que les deux sont en mode initialisation.

 #strong[Connexions.]; Une transformation linéaire devient des blocs Gain et Bias, une correspondance booléenne, entière ou d'énumération une table d'interpolation (valeur la plus proche, saturée), et la conversion entre deux unités un bloc Unit Conversion lorsque les deux unités lui sont connues avec le sens que leur donne la description, sinon des blocs Gain et Bias ; ces blocs portent un paramètre #strong[sspRole];. Un connecteur de sortie que rien ne pilote vaut 0 (#strong['undrivenOutput'];), et les connexions indexées et les connexions vers des éléments ou des connecteurs inconnus ne sont pas importées et sont signalées (#strong['invalidConnection'];). Le rapport contient une entrée #strong['linearTransformation']; ou #strong['UnitConversion']; pour chaque bloc inséré.

 #strong[Dictionnaires de signaux.]; Les entrées d'un dictionnaire de signaux sont des signaux nommés : une connexion vers une référence de dictionnaire devient un bloc Goto, une connexion depuis celle-ci un bloc From, d'étiquette #strong[\<dictionnaire\>.\<entrée\>];. Une entrée d'un dictionnaire défini à un niveau englobant passe par un port d'entrée ou de sortie du système imbriqué ; une entrée que rien n'écrit vaut 0 et elle est signalée. Un connecteur #strong[local]; d'un système est de la même façon un signal nommé de ce système.

 #strong[Réglages du modèle.]; Les temps de début et de fin viennent de l'expérience par défaut (0 à 10 s sans elle). Le solveur et la période d'échantillonnage (ainsi que les réglages du pas variable #strong[relTol];, #strong[absTol];, #strong[maxStep];, #strong[minStep];, #strong[initialStep];, #strong[zeroCrossControl];) sont ceux écrits par NFlow dans une annotation #strong[org.nelson.nflow];, sinon un solveur discret avec une période de 0,01 s ; la même annotation porte les réglages du couplage itératif (#strong[iterativeCoupling];, #strong[couplingMethod];, #strong[couplingMaxIter];, #strong[couplingTol];), et la période d'échantillonnage d'un bloc FMU est lue dans l'annotation #strong[org.nelson.nflow]; de son composant. Lorsque des composants FMU forment une boucle algébrique sans réglage de couplage, le couplage itératif est activé et signalé. Les métadonnées du modèle (#strong[metadata.ssp];) conservent le fichier source, sa version, la variante et le nom de chaque élément SSP importé.

 Les fichiers d'un paquet sont copiés dans le dossier #strong[\<name\>\_resources]; à côté du modèle, et les blocs FMU y font référence ; les composants d'une description sont utilisés sur place. Un modèle de composant d'un paquet qui livre ses sources C sans binaire pour cette plateforme est compilé dans cette copie avec #strong[NFlow.fmi.build];, et le rapport contient une entrée #strong['fmuBuilt']; ; s'il ne peut pas être compilé, un avertissement #strong['fmuBuildFailed']; est émis.

 #strong[Modèle embarqué.]; Avec #strong['Embedded']; à #strong[true];, un paquet qui contient un modèle sous #strong[extra\/org.nelson.nflow\/]; restitue ce modèle lorsque la signature enregistrée dans son #strong[manifest.json]; correspond à la structure du paquet ; le rapport contient alors une entrée #strong['embeddedModel'];. Sinon la description est importée et le rapport contient une entrée #strong['embeddedModelOutdated'];.

 #strong[Fichiers d'exemple.]; Le dossier #strong[examples]; du module #strong[nflow\_fmi]; contient deux descriptions SSP 2.0 qui s'importent et se simulent : #strong[ReferenceFmus.ssd];, trois composants FMI 3.0 dont les valeurs de paramètres viennent de #strong[ReferenceFmus.ssv]; (démo #strong[ssp2\_reference\_fmus.m];), et #strong[SignalConditioning.ssd];, dont les connexions convertissent des mètres en millimètres et appliquent une transformation linéaire à un composant qui ne déclare que les ports qu'il utilise (démo #strong[ssp2\_signal\_conditioning.m];).


== Bibliographie

System Structure and Parameterization standard, Modelica Association Project SSP, versions 1.0 et 2.0.

== Exemples

Importer une description avec une conversion d'unité et une transformation linéaire, puis la simuler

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
[p, report] = NFlow.ssp.import(f);
{report.message}'
out = sim(p);
[{out.logsout.name}; arrayfun(@(s) s.values(end), out.logsout, 'UniformOutput', false)]
rmdir(d, 's');
``````

Refuser un import qui n'est pas exact

``````matlab
d = tempname(); mkdir(d);
f = fullfile(d, 'open.ssd');
txt = ['<ssd:SystemStructureDescription version="1.0" name="open"', ...
  ' xmlns:ssd="http://ssp-standard.org/SSP1/SystemStructureDescription"', ...
  ' xmlns:ssc="http://ssp-standard.org/SSP1/SystemStructureCommon">', ...
  '<ssd:System name="open"><ssd:Connectors>', ...
  '<ssd:Connector name="y" kind="output"><ssc:Real/></ssd:Connector>', ...
  '</ssd:Connectors></ssd:System></ssd:SystemStructureDescription>'];
fid = fopen(f, 'wt'); fwrite(fid, txt); fclose(fid);
try
  NFlow.ssp.import(f, d, 'Strict', true);
catch e
  disp(e.message)
end
rmdir(d, 's');
``````

Importer la description SSP 2.0 fournie avec les exemples, avec son jeu de paramètres, et tracer les sorties

``````matlab
d = tempname(); mkdir(d);
examples = [modulepath('nflow_fmi', 'root'), '/examples'];
[p, report] = NFlow.ssp.import([examples, '/ReferenceFmus.ssd'], d);
m = jsondecode(fileread(p));
ids = {m.blocks.id}
out = sim(p);
plot(out.tout, [out.vdp_x0, out.ball_h, out.decay_x]);
legend({'Van der Pol x0', 'ball height', 'decay x'});
``````


== Voir aussi

#nlink(<nflow_ssp:NFlow.ssp.export>)[NFlow.ssp.export];, #nlink(<nflow_fmi:NFlow.fmi.build>)[NFlow.fmi.build];, #nlink(<nflow_ssp:NFlow.ssp.read>)[NFlow.ssp.read];, #nlink(<nflow_ssp:NFlow.ssp.validate>)[NFlow.ssp.validate];, #nlink(<nflow_engine:sim>)[sim];, #nlink(<nflow_ssp:NFlow.ssp.info>)[NFlow.ssp.info];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET

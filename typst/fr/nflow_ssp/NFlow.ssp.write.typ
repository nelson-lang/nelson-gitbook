#import "nelson_help.typ": *

= NFlow.ssp.write <nflow_ssp:NFlow.ssp.write>

Écrit un paquet SSP 1.0 ou 2.0 (.ssp) ou une description de structure de système (.ssd).

== Syntaxe

- #raw("NFlow.ssp.write(filename, ssp)");
- #raw("NFlow.ssp.write(filename, ssp, 'SSPVersion', version)");
- #raw("NFlow.ssp.write(filename, ssp, 'SSPVersion', '1.0', 'Tolerant', true)");
- #raw("NFlow.ssp.write(filename, ssp, 'Resources', {file, pathInPackage})");
- #raw("diagnostics = NFlow.ssp.write(filename, ssp, 'DryRun', true)");
- #raw("diagnostics = NFlow.ssp.write(...)");

== Argument d'entrée

/ filename: une chaîne scalaire ou un vecteur de caractères : le paquet #strong[.ssp]; ou le fichier #strong[.ssd]; à écrire.
/ ssp: une structure retournée par #strong[NFlow.ssp.read];, ou son champ #strong[ssd];.
/ 'SSPVersion': #strong['1.0']; ou #strong['2.0'];. Par défaut : la version de #strong[ssp];, #strong['2.0']; si elle est inconnue.
/ 'Tolerant': #strong[false]; (par défaut) : refuse d'écrire un contenu SSP 2.0 que SSP 1.0 ne sait pas représenter. #strong[true]; : le convertit ou l'abandonne et l'enregistre dans le fichier.
/ 'Validate': #strong[true]; (par défaut) : valide le fichier écrit avec #strong[NFlow.ssp.validate];.
/ 'Resources': une cellule N-par-2 {fichier, cheminDansLePaquet} : fichiers ajoutés au paquet (modèles des composants, contenu de #strong[extra\/];).
/ 'DryRun': #strong[false]; (par défaut). #strong[true]; : convertit en mémoire, n'écrit rien et retourne les diagnostics ; les problèmes de conversion sont retournés comme entrées #strong['error']; au lieu de lever une erreur.

== Argument de sortie

/ diagnostics: tableau de structures {level, code, message, where} : les conversions faites (#strong['info'];), le contenu abandonné en mode tolérant (#strong['warning'];) et, avec #strong['DryRun'];, le contenu qui bloque une conversion stricte (#strong['error'];).

== Description

#strong[NFlow.ssp.write]; écrit une structure lue par #strong[NFlow.ssp.read]; sous forme de paquet ou de description SSP. Chaque document de la structure de système est d'abord généré en mémoire : la description racine, les valeurs de paramètres externes (#strong[.ssv];), les correspondances de paramètres (#strong[.ssm];), les dictionnaires de signaux (#strong[.ssb];) et les descriptions imbriquées. Pour un paquet, les fichiers du paquet d'origine (modèles des composants et autres ressources) sont copiés, les documents générés sont ajoutés et l'ensemble est compressé.

 #strong[Même version.]; Écrite dans sa propre version, une description garde son contenu : éléments, attributs, annotations, métadonnées et extensions propriétaires sont réécrits, les nombres gardent leur texte d'origine et les éléments suivent l'ordre du schéma.

 #strong[De SSP 2.0 vers SSP 1.0.]; Certaines constructions SSP 2.0 ont un équivalent SSP 1.0 et sont converties : #strong[Float64];\/#strong[Float32]; deviennent #strong[Real];, les types entiers jusqu'à 32 bits deviennent #strong[Integer];, les natures de connecteur #strong[structuralParameter]; et #strong[unspecified]; deviennent #strong[parameter]; et #strong[inout];, un unique élément #strong[Value]; devient un attribut #strong[value];. Les éléments #strong[MetaData]; et #strong[Signature]; sont déplacés. D'autres constructions n'ont pas d'équivalent SSP 1.0 : tableaux (#strong[Dimension];), horloges, natures de connecteur #strong[constant]; et #strong[local];, composants sans source, connexions indexées, valeurs 64 bits hors de la plage 32 bits. En mode strict (par défaut), #strong[NFlow.ssp.write]; lève alors une erreur et n'écrit rien ; avec #strong['Tolerant', true];, elles sont abandonnées, avec les connexions qui les utilisaient, et un avertissement liste chacune d'elles.

 Tout ce qui est converti, déplacé ou abandonné est enregistré dans une #strong[Annotation]; de type #strong[org.nelson.nflow]; à la racine de la description SSP 1.0. Quand ce fichier est réécrit en SSP 2.0, l'enregistrement est rejoué et le contenu SSP 2.0 d'origine revient.

 #strong[De SSP 1.0 vers SSP 2.0.]; Les attributs de version sont mis à jour ; un contenu SSP 1.0 est un contenu SSP 2.0 valide.

 Un fichier référencé hors du paquet (chemin commençant par #strong[..];) n'est pas réécrit et est signalé par un avertissement.


== Bibliographie

Standard System Structure and Parameterization, projet SSP de la Modelica Association, versions 1.0 et 2.0.

== Exemples

Écrire une description SSP 2.0 en SSP 1.0, puis la restaurer

``````matlab
f = [tempname(), '.ssd'];
txt = ['<ssd:SystemStructureDescription version="2.0" name="demo"', ...
  ' xmlns:ssd="http://ssp-standard.org/SSP1/SystemStructureDescription"', ...
  ' xmlns:ssc="http://ssp-standard.org/SSP1/SystemStructureCommon">', ...
  '<ssd:System name="top"><ssd:Connectors>', ...
  '<ssd:Connector name="u" kind="input"><ssc:Float64/></ssd:Connector>', ...
  '<ssd:Connector name="n" kind="structuralParameter"><ssc:Int16/></ssd:Connector>', ...
  '</ssd:Connectors></ssd:System></ssd:SystemStructureDescription>'];
fid = fopen(f, 'wt'); fwrite(fid, txt); fclose(fid);
f10 = [tempname(), '.ssd'];
d = NFlow.ssp.write(f10, NFlow.ssp.read(f), 'SSPVersion', '1.0');
{d.message}'
f20 = [tempname(), '.ssd'];
NFlow.ssp.write(f20, NFlow.ssp.read(f10), 'SSPVersion', '2.0');
s = NFlow.ssp.read(f20);
s.ssd.system.connectors(2).kind
delete(f); delete(f10); delete(f20);
``````

Vérifier si une description peut être écrite en SSP 1.0

``````matlab
f = [tempname(), '.ssd'];
txt = ['<ssd:SystemStructureDescription version="2.0" name="demo"', ...
  ' xmlns:ssd="http://ssp-standard.org/SSP1/SystemStructureDescription"', ...
  ' xmlns:ssc="http://ssp-standard.org/SSP1/SystemStructureCommon">', ...
  '<ssd:System name="top"><ssd:Connectors>', ...
  '<ssd:Connector name="v" kind="output"><ssc:Float64/><ssc:Dimension size="3"/></ssd:Connector>', ...
  '</ssd:Connectors></ssd:System></ssd:SystemStructureDescription>'];
fid = fopen(f, 'wt'); fwrite(fid, txt); fclose(fid);
d = NFlow.ssp.write([tempname(), '.ssd'], NFlow.ssp.read(f), 'SSPVersion', '1.0', 'DryRun', true);
d(strcmp({d.level}, 'error')).message
delete(f);
``````


== Voir aussi

#nlink(<nflow_ssp:NFlow.ssp.read>)[NFlow.ssp.read];, #nlink(<nflow_ssp:NFlow.ssp.validate>)[NFlow.ssp.validate];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET

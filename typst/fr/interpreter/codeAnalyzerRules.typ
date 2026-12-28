#import "nelson_help.typ": *

= codeAnalyzerRules <interpreter:codeAnalyzerRules>

Identifiants des diagnostics de l'analyseur de code.

== Description

Cette page liste les identifiants de diagnostics signalés par #strong[checkcode];, #strong[codeIssues]; et #strong[nelson-lint];.

 Chaque identifiant est stable et peut être utilisé dans les fichiers de configuration ou dans les suppressions locales comme #strong[%\#ok\<NLS0004\>];.

 

#table(
  columns: 4,
  [ID], [Niveau par défaut], [Catégorie], [Description], 
  [NLS0001], [error], [Syntax], [Erreur de syntaxe, lexique, entrée ou lecture. Le fichier source ne peut pas être analysé ou ne peut pas être lu.], 
  [NLS0002], [warning], [Naming], [Le nom de la fonction principale ou de la classe diffère du nom du fichier source.], 
  [NLS0003], [warning], [Flow], [Du code ne peut jamais s'exécuter : après #strong[return];, #strong[break];, #strong[continue];, #strong[error(id, message)];, #strong[rethrow]; ou #strong[throw]; dans le bloc courant, dans une branche sous une condition constante #strong[false]; ou après une branche #strong[if true];, et après une boucle #strong[while true]; sans #strong[break];.], 
  [NLS0004], [info], [Dataflow], [Une variable locale est assignée mais n'est jamais réutilisée ensuite, ou une valeur qui lui est assignée est écrasée ou jamais lue sur tous les chemins qui suivent, boucles et blocs try\/catch compris. Une affectation de champ n'est pas signalée car elle peut modifier un objet handle. L'analyseur ignore le texte dans les commentaires et les chaînes de caractères, ne compte pas la partie gauche d'une affectation comme une utilisation, et ignore cette règle lorsque des affectations dynamiques rendent le flux local ambigu.], 
  [NLS0005], [warning], [Dataflow], [Une variable locale est utilisée avant sa première affectation locale dans un cas simple et conservateur.], 
  [NLS0006], [warning], [Dataflow], [Un argument de sortie déclare n'est pas assigné par le corps de la fonction.], 
  [NLS0007], [info], [Dataflow], [Un argument d'entrée n'est jamais utilisé par le corps de la fonction.], 
  [NLS0008], [warning], [Flow], [Un bloc vide semble probablement involontaire.], 
  [NLS0009], [warning], [Flow], [Une condition est une valeur constante triviale comme #strong[true];, #strong[false];, #strong[1]; ou #strong[0];.], 
  [NLS0010], [warning], [Style], [Une ligne se termine par des espaces inutiles. Ce diagnostic est corrigeable trivialement.], 
  [NLS0011], [warning], [Style], [Le fichier ne se termine pas par une nouvelle ligne. Ce diagnostic est corrigeable trivialement.], 
  [NLS0012], [warning], [Style], [Une ligne dépasse la longueur maximale configurée.], 
  [NLS0013], [error], [Repository], [Un terme interdit par les règles du dépôt apparaît dans le code source ou l'aide.], 
  [NLS0014], [warning ou error], [Metrics], [La complexité cyclomatique dépasse le seuil configuré.], 
  [NLS0015], [warning ou error], [Metrics], [La complexité cyclomatique modifiée dépasse le seuil configuré.], 
  [NLS0016], [error], [Security], [La ligne source contient un caractère de formatage directionnel invisible.], 
  [NLS0017], [info], [Readability], [Un appel d'affichage encapsulé #strong[sprintf];. Preferer une sortie formatée directe pour un code plus clair.], 
  [NLS0018], [info], [Readability], [Un appel de diagnostic encapsulé #strong[sprintf];. Preferer le passage direct des arguments formatés.], 
  [NLS0019], [error], [Config], [Le fichier de configuration de l'analyseur de code est invalide.], 
  [NLS0020], [warning], [Metrics], [Un fichier dépasse le nombre maximal de lignes configuré.], 
  [NLS0021], [warning], [Metrics], [Une fonction dépasse le nombre maximal de lignes configuré.], 
  [NLS0022], [warning], [Security], [Un appel dynamique de code ou une mutation de workspace dangereuse est utilisé. Les appels #strong[load]; simples en forme commande peuvent proposer une suggestion non sure pour capturer les données chargées dans une structure.], 
  [NLS0023], [info], [Dataflow], [Une fonction locale n'est jamais appelée dans son fichier.], 
  [NLS0024], [warning], [Dataflow], [Une variable locale masque une fonction locale du même fichier.], 
  [NLS0025], [warning], [Numeric], [Un littéral flottant est comparé avec une égalité exacte.], 
  [NLS0026], [warning ou error], [Metrics], [La complexité cognitive dépasse le seuil configuré.], 
  [NLS0027], [allow par défaut], [Documentation], [Une fonction publique ou une classe n'a pas de commentaire d'aide. Ce diagnostic peut insérer un squelette de commentaire d'aide.], 
  [NLS0028], [warning], [Dataflow], [Une variable de fonction imbriquée masque un symbole d'une portée parente.], 
  [NLS0029], [warning], [Dataflow], [Une variable locale masque un symbole importé.], 
  [NLS0030], [info], [Dataflow], [Un symbole importe n'est jamais utilisé.], 
  [NLS0031], [warning], [Classdef], [Une propriété de classe est déclarée plusieurs fois dans la même classe.], 
  [NLS0032], [warning], [Classdef], [Une méthode de classe est déclarée plusieurs fois dans la même classe.], 
  [NLS0033], [warning], [Classdef], [Un événement de classe est déclaré plusieurs fois dans la même classe.], 
  [NLS0034], [warning], [Dataflow], [Une variable locale ou un argument masque un nom de fonction builtin.], 
  [NLS0035], [warning], [Classdef], [Une variable ou un argument de méthode masque un nom de propriété de classe.], 
  [NLS0036], [info], [Dataflow], [Une affectation locale masque un nom d'argument d'entrée.], 
  [NLS0037], [warning], [Classdef], [Une superclasse est listée plusieurs fois dans la même classe.], 
  [NLS0038], [warning], [Classdef], [Un attribut de classe est listé plusieurs fois dans la même classe.], 
  [NLS0039], [info], [Performance], [Une variable grandit à chaque itération d'une boucle : #strong[x(end + 1) \= v];, #strong[x \= \[x, v\]];, ou #strong[x(k) \= v]; avec #strong[k]; l'indice de boucle et #strong[x]; vide ou non défini avant la boucle. Il vaut mieux la préallouer, par exemple avec #strong[zeros]; ou #strong[cell];.], 
  [NLS0040], [info], [Readability], [#strong[isempty(strfind(str, pattern))]; est utilisé : #strong[\~contains(str, pattern)]; est plus lisible, et #strong[contains(str, pattern)]; remplace #strong[\~isempty(strfind(str, pattern))];.], 
)
 Les niveaux des règles peuvent être changes avec l'objet #strong[rules]; de #strong[nelson-lint.json];. Les fichiers de configuration version 2 doivent déclarer #strong["version": 2];. Les niveaux acceptés sont #strong[allow];, #strong[info];, #strong[warning]; et #strong[error];.


== Fonction(s) utilisée(s)

checkcode, codeIssues, nelson-lint

== Exemple

Supprimer un diagnostic de variable locale volontairement inutilisée.

``````matlab
%#ok<NLS0004>
temporaryValue = computeExpensiveValue();
``````


== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

#import "nelson_help.typ": *

= inputParser <validators:inputParser>

Analyse et vérifie les entrées de fonction.

== Syntaxe

- #raw("p = inputParser()");
- #raw("addRequired(p, name)");
- #raw("addRequired(p, name, validator)");
- #raw("addOptional(p, name, defaultValue)");
- #raw("addOptional(p, name, defaultValue, validator)");
- #raw("addParameter(p, name, defaultValue)");
- #raw("addParameter(p, name, defaultValue, validator)");
- #raw("addParamValue(p, name, defaultValue)");
- #raw("addParamValue(p, name, defaultValue, validator)");
- #raw("parse(p, varargin{:})");

== Argument d'entrée

/ name: identifiant valide utilisé comme nom de champ dans les résultats de l'analyseur.
/ defaultValue: valeur utilisée lorsqu'une entrée optionnelle ou un paramètre est absent.
/ validator: fonction appelée avec la valeur candidate. Elle peut renvoyer un scalaire logique ou émettre une erreur.
/ varargin: entrées à analyser. Les entrées positionnelles sont associées d'abord, puis les entrées nom-valeur.

== Argument de sortie

/ p: objet handle qui stocke le schéma d'entrées et le résultat de l'analyse.

== Description

#strong[inputParser]; définit des entrées requises, optionnelles et nom-valeur, puis stocke les valeurs analysées dans #strong[Results];.

 Le schéma est défini avec #strong[addRequired];, #strong[addOptional];, #strong[addParameter]; et #strong[addParamValue];. #strong[addParamValue]; est accepté comme alias de compatibilité pour #strong[addParameter];.

 Le schéma peut être construit dans n'importe quel ordre, mais #strong[parse]; consomme d'abord les entrées positionnelles requises, ensuite les entrées positionnelles optionnelles, puis les entrées nom-valeur.

 Une entrée requise doit être présenté. Une entrée optionnelle est consommée lorsque la prochaine valeur positionnelle satisfait son validateur et n'est pas reconnue comme nom de paramètre. Les paramètres sont fournis sous forme de paires nom-valeur.

 Si un paramètre nom-valeur est fourni plusieurs fois, la dernière valeur fournie est conservée dans #strong[Results];.

 Les propriétés modifiables sont :

 #strong[FunctionName]; : texte ajoute au début des messages d'erreur de l'analyseur.

 #strong[CaseSensitive]; : si cette propriété vaut false, les noms de paramètres sont comparés sans tenir compte de la casse. La valeur par défaut est false.

 #strong[KeepUnmatched]; : si cette propriété vaut true, les paires nom-valeur non reconnues sont stockées dans #strong[Unmatched];. La valeur par défaut est false.

 #strong[PartialMatching]; : si cette propriété vaut true, un préfixe unique de nom de paramètre est accepté. La valeur par défaut est true.

 #strong[StructExpand]; : si cette propriété vaut true et que #strong[parse]; reçoit une seule structure scalaire, les champs de la structure sont traités comme des paires nom-valeur. La valeur par défaut est true.

 Les propriétés en lecture seule sont :

 #strong[Parameters]; : noms ajoutés à l'analyseur dans l'ordre de déclaration.

 #strong[Results]; : structure scalaire contenant les valeurs analysées et les valeurs par défaut.

 #strong[Unmatched]; : structure scalaire contenant les paires nom-valeur non reconnues lorsque #strong[KeepUnmatched]; vaut true.

 #strong[UsingDefaults]; : cellule de noms d'entrées optionnelles et de paramètres pour lesquels la valeur par défaut a été utilisée.


== Exemples

Entrée requise et paramètre nom-valeur.

``````matlab
p = inputParser();
addRequired(p, 'width', @(x) isnumeric(x) && isscalar(x));
addParameter(p, 'units', 'm', @(x) ischar(x) || isstring(x));
parse(p, 10, 'units', 'cm');
p.Results
``````

Entrée optionnelle, valeurs par défaut et dernière valeur nom-valeur prioritaire.

``````matlab
p = inputParser();
addRequired(p, 'name', @(x) ischar(x) || isstring(x));
addOptional(p, 'count', 1, @(x) isnumeric(x) && isscalar(x) && x > 0);
addParameter(p, 'mode', 'fast', @(x) validatestring(x, {'fast', 'slow'}));
parse(p, 'job', 'mode', 'slow', 'mode', 'fast');
p.Results
p.UsingDefaults
``````

Expansion de structure avec champs non reconnus conservés.

``````matlab
p = inputParser();
p.KeepUnmatched = true;
addParameter(p, 'width', 1, @(x) isnumeric(x) && isscalar(x));
addParameter(p, 'height', 1, @(x) isnumeric(x) && isscalar(x));
opts.width = 10;
opts.height = 5;
opts.color = 'blue';
parse(p, opts);
p.Results
p.Unmatched
``````


== Voir aussi

#nlink(<validators:validateattributes>)[validateattributes];, #nlink(<validators:validatestring>)[validatestring];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET

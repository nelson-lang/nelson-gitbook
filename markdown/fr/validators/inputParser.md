# inputParser

Analyse et vérifie les entrées de fonction.

## 📝 Syntaxe

- p = inputParser()
- addRequired(p, name)
- addRequired(p, name, validator)
- addOptional(p, name, defaultValue)
- addOptional(p, name, defaultValue, validator)
- addParameter(p, name, defaultValue)
- addParameter(p, name, defaultValue, validator)
- addParamValue(p, name, defaultValue)
- addParamValue(p, name, defaultValue, validator)
- parse(p, varargin{:})

## 📥 Argument d'entrée

- name - identifiant valide utilisé comme nom de champ dans les résultats de l'analyseur.
- defaultValue - valeur utilisée lorsqu'une entrée optionnelle ou un paramètre est absent.
- validator - fonction appelée avec la valeur candidate. Elle peut renvoyer un scalaire logique ou émettre une erreur.
- varargin - entrées à analyser. Les entrées positionnelles sont associées d'abord, puis les entrées nom-valeur.

## 📤 Argument de sortie

- p - objet handle qui stocke le schéma d'entrées et le résultat de l'analyse.

## 📄 Description


<b>inputParser</b> définit des entrées requises, optionnelles et nom-valeur, puis stocke les valeurs analysées dans <b>Results</b>. 

Le schéma est défini avec <b>addRequired</b>, <b>addOptional</b>, <b>addParameter</b> et <b>addParamValue</b>. <b>addParamValue</b> est accepté comme alias de compatibilité pour <b>addParameter</b>. 

Le schéma peut être construit dans n'importe quel ordre, mais <b>parse</b> consomme d'abord les entrées positionnelles requises, ensuite les entrées positionnelles optionnelles, puis les entrées nom-valeur. 

Une entrée requise doit être présenté. Une entrée optionnelle est consommée lorsque la prochaine valeur positionnelle satisfait son validateur et n'est pas reconnue comme nom de paramètre. Les paramètres sont fournis sous forme de paires nom-valeur. 

Si un paramètre nom-valeur est fourni plusieurs fois, la dernière valeur fournie est conservée dans <b>Results</b>. 

Les propriétés modifiables sont : 

<b>FunctionName</b> : texte ajoute au début des messages d'erreur de l'analyseur. 

<b>CaseSensitive</b> : si cette propriété vaut false, les noms de paramètres sont comparés sans tenir compte de la casse. La valeur par défaut est false. 

<b>KeepUnmatched</b> : si cette propriété vaut true, les paires nom-valeur non reconnues sont stockées dans <b>Unmatched</b>. La valeur par défaut est false. 

<b>PartialMatching</b> : si cette propriété vaut true, un préfixe unique de nom de paramètre est accepté. La valeur par défaut est true. 

<b>StructExpand</b> : si cette propriété vaut true et que <b>parse</b> reçoit une seule structure scalaire, les champs de la structure sont traités comme des paires nom-valeur. La valeur par défaut est true. 

Les propriétés en lecture seule sont : 

<b>Parameters</b> : noms ajoutés à l'analyseur dans l'ordre de déclaration. 

<b>Results</b> : structure scalaire contenant les valeurs analysées et les valeurs par défaut. 

<b>Unmatched</b> : structure scalaire contenant les paires nom-valeur non reconnues lorsque <b>KeepUnmatched</b> vaut true. 

<b>UsingDefaults</b> : cellule de noms d'entrées optionnelles et de paramètres pour lesquels la valeur par défaut a été utilisée.

## 💡 Exemples

Entrée requise et paramètre nom-valeur.

```matlab
p = inputParser();
addRequired(p, 'width', @(x) isnumeric(x) && isscalar(x));
addParameter(p, 'units', 'm', @(x) ischar(x) || isstring(x));
parse(p, 10, 'units', 'cm');
p.Results
```
Entrée optionnelle, valeurs par défaut et dernière valeur nom-valeur prioritaire.

```matlab
p = inputParser();
addRequired(p, 'name', @(x) ischar(x) || isstring(x));
addOptional(p, 'count', 1, @(x) isnumeric(x) && isscalar(x) && x > 0);
addParameter(p, 'mode', 'fast', @(x) validatestring(x, {'fast', 'slow'}));
parse(p, 'job', 'mode', 'slow', 'mode', 'fast');
p.Results
p.UsingDefaults
```
Expansion de structure avec champs non reconnus conservés.

```matlab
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
```


## 🔗 Voir aussi

[validateattributes](../validators/validateattributes.md), [validatestring](../validators/validatestring.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

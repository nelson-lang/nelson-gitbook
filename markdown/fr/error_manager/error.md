# error

Lever une erreur.

## 📝 Syntaxe

- error(id, msg)
- error(id, msg, A, ...)
- error(msg)
- error(msg, A, ...)
- error(error\_structure)
- error(correction, ...)

## 📥 Argument d'entrée

- id - une chaîne : identifiant d'erreur.
- msg - une chaîne : message ou format.
- A - valeurs utilisées pour formater le message.
- error\_structure - structure scalaire avec les champs message, identifier ou stack.
- correction - un objet nelson.lang.correction.

## 📄 Description


<b>error</b> arrête l'exécution du script en cours. 

<b>error('')</b> sera ignorée et le script continuera a s'exécuter. 

<b>error(msg, A, ...)</b> et <b>error(id, msg, A, ...)</b> formatent le message avec les mêmes règles que <b>sprintf</b>. 

<b>error(error\_structure)</b> accepte une structure scalaire. Les champs absents sont traités comme des valeurs vides, et les champs supplémentaires sont ignorés. 

Quand <b>error\_structure.stack</b> est fourni, seuls les champs <b>file</b>, <b>name</b> et <b>line</b> sont utilisés. Les champs supplémentaires de stack sont ignorés. Les valeurs non entières de <b>line</b> utilisent leur partie réelle entière ; les valeurs numériques invalides utilisent <b>0</b>. 

<b>error(correction, ...)</b> conserve l'objet de correction dans la MException levée. 

L'identifiant inclut un ou plusieurs champs composants et un champ mnémonique (exemple : 'nelson:matrix:empty'). 

<b>Comment construire un identifiant d'erreur.</b> Un identifiant s'écrit <b>composant:mnemonique</b>, avec un ou plusieurs champs composants suivis d'un mnémonique, chaque champ commençant par une lettre et ne contenant que des lettres, des chiffres ou des tirets bas, séparés par des deux-points (exemple : 'Nelson:elementary\_functions:notFinite'). Les identifiants levés par Nelson lui-même utilisent <b>Nelson</b> comme premier composant ; dans votre propre code, utilisez un composant de votre choix (par exemple le nom de votre module ou de votre boîte a outils). 

Quelques règles gardent les identifiants utiles : 

- Le composant devrait pointer vers la zone qui lève l'erreur (un module, une classe ou un nom de fonction) ; le mnémonique devrait nommer la vérification précise en camelCase (exemple : 'mustBeFinite', 'tooManyInputs'). 

- Pour les erreurs qui peuvent survenir partout (nombre d'arguments, indexation, forme de valeur attendue), un identifiant court a deux champs suffit (exemple : 'Nelson:tooManyInputs', 'Nelson:badsubscript'). 

- Donnez a un identifiant un seul texte de message : un identifiant réutilise avec plusieurs messages différents ne peut pas être traduit et est retiré du catalogue de messages. 

- Réutilisez un identifiant existant pour la même condition plutôt que de créer un quasi-doublon, et gardez le mnémonique stable et descriptif (n'y encodez pas une valeur d'exécution).

## 💡 Exemples



```matlab
error('your error message.')
error('nelson:identifier', 'your error message.')
error('Value %d', 7)
error('')
```


```matlab
1 / [1 2 3]
a = lasterror()
lasterror('reset')
b = lasterror()
error(a)
c = lasterror()
```


## 🔗 Voir aussi

[MException](../error_manager/MException.md), [lasterror](../error_manager/lasterror.md), [warning](../error_manager/warning.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

#import "nelson_help.typ": *

= error <error_manager:error>

Lever une erreur.

== Syntaxe

- #raw("error(id, msg)");
- #raw("error(id, msg, A, ...)");
- #raw("error(msg)");
- #raw("error(msg, A, ...)");
- #raw("error(error_structure)");
- #raw("error(correction, ...)");

== Argument d'entrée

/ id: une chaîne : identifiant d'erreur.
/ msg: une chaîne : message ou format.
/ A: valeurs utilisées pour formater le message.
/ error\_structure: structure scalaire avec les champs message, identifier ou stack.
/ correction: un objet nelson.lang.correction.

== Description

#strong[error]; arrête l'exécution du script en cours.

 #strong[error('')]; sera ignorée et le script continuera a s'exécuter.

 #strong[error(msg, A, ...)]; et #strong[error(id, msg, A, ...)]; formatent le message avec les mêmes règles que #strong[sprintf];.

 #strong[error(error\_structure)]; accepte une structure scalaire. Les champs absents sont traités comme des valeurs vides, et les champs supplémentaires sont ignorés.

 Quand #strong[error\_structure.stack]; est fourni, seuls les champs #strong[file];, #strong[name]; et #strong[line]; sont utilisés. Les champs supplémentaires de stack sont ignorés. Les valeurs non entières de #strong[line]; utilisent leur partie réelle entière ; les valeurs numériques invalides utilisent #strong[0];.

 #strong[error(correction, ...)]; conserve l'objet de correction dans la MException levée.

 L'identifiant inclut un ou plusieurs champs composants et un champ mnémonique (exemple : 'nelson:matrix:empty').

 #strong[Comment construire un identifiant d'erreur.]; Un identifiant s'écrit #strong[composant:mnemonique];, avec un ou plusieurs champs composants suivis d'un mnémonique, chaque champ commençant par une lettre et ne contenant que des lettres, des chiffres ou des tirets bas, séparés par des deux-points (exemple : 'Nelson:elementary\_functions:notFinite'). Les identifiants levés par Nelson lui-même utilisent #strong[Nelson]; comme premier composant ; dans votre propre code, utilisez un composant de votre choix (par exemple le nom de votre module ou de votre boîte a outils).

 Quelques règles gardent les identifiants utiles :

 - Le composant devrait pointer vers la zone qui lève l'erreur (un module, une classe ou un nom de fonction) ; le mnémonique devrait nommer la vérification précise en camelCase (exemple : 'mustBeFinite', 'tooManyInputs').

 - Pour les erreurs qui peuvent survenir partout (nombre d'arguments, indexation, forme de valeur attendue), un identifiant court a deux champs suffit (exemple : 'Nelson:tooManyInputs', 'Nelson:badsubscript').

 - Donnez a un identifiant un seul texte de message : un identifiant réutilise avec plusieurs messages différents ne peut pas être traduit et est retiré du catalogue de messages.

 - Réutilisez un identifiant existant pour la même condition plutôt que de créer un quasi-doublon, et gardez le mnémonique stable et descriptif (n'y encodez pas une valeur d'exécution).


== Exemples

``````matlab
error('your error message.')
error('nelson:identifier', 'your error message.')
error('Value %d', 7)
error('')
``````

``````matlab
1 / [1 2 3]
a = lasterror()
lasterror('reset')
b = lasterror()
error(a)
c = lasterror()
``````


== Voir aussi

#nlink(<error_manager:MException>)[MException];, #nlink(<error_manager:lasterror>)[lasterror];, #nlink(<error_manager:warning>)[warning];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET

#import "nelson_help.typ": *

= switch <interpreter:switch>

instruction switch.

== Syntaxe

- #raw("switch(expression), case test_expression_1, statements, case test_expression_2, statements, otherwise statements, end");

== Description

L'instruction #strong[switch]; est utilisée pour exécuter sélectivement du code en fonction de la valeur d'un scalaire ou d'une chaîne.

 La clause #strong[otherwise]; est optionnelle.

 Un cas correspond à un texte quand les deux sont du texte avec les mêmes caractères, et à une valeur à un élément quand les deux sont égales, comparées exactement quelles que soient leurs classes : #strong[int8(3)]; ne correspond pas à #strong[3.4];, #strong['a']; correspond à #strong[97];, NaN ne correspond à rien. Un cas cellule correspond quand l'un de ses éléments correspond. Comparer une chaîne (string) à une valeur qui n'est pas du texte est une erreur.


== Exemples

demo\_switch.m

``````matlab
function c = demo_switch(a)
 switch(a)
    case {'hello', 'world'}
      c = 'message';
    case {'red', 'green', 'blue'}
      c = 'color';
    otherwise
      c = 'not sure';
  end
end

``````

``````matlab
demo_switch('hello')
demo_switch('red')
demo_switch('?')

``````


== Voir aussi

#nlink(<interpreter:for>)[for];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [Comparaison exacte entre classes ; comparer une chaîne (string) à une valeur qui n'est pas du texte est une erreur.],
)

// Auteur: Allan CORNET

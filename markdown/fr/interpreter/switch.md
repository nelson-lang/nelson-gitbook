# switch

instruction switch.

## 📝 Syntaxe

- switch(expression), case test\_expression\_1, statements, case test\_expression\_2, statements, otherwise statements, end

## 📄 Description


L'instruction <b>switch</b> est utilisée pour exécuter sélectivement du code en fonction de la valeur d'un scalaire ou d'une chaîne. 

La clause <b>otherwise</b> est optionnelle. 

Un cas correspond à un texte quand les deux sont du texte avec les mêmes caractères, et à une valeur à un élément quand les deux sont égales, comparées exactement quelles que soient leurs classes : <b>int8(3)</b> ne correspond pas à <b>3.4</b>, <b>'a'</b> correspond à <b>97</b>, NaN ne correspond à rien. Un cas cellule correspond quand l'un de ses éléments correspond. Comparer une chaîne (string) à une valeur qui n'est pas du texte est une erreur.

## 💡 Exemples

demo_switch.m

```matlab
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

```


```matlab
demo_switch('hello')
demo_switch('red')
demo_switch('?')

```


## 🔗 Voir aussi

[for](../interpreter/for.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | Comparaison exacte entre classes ; comparer une chaîne (string) à une valeur qui n'est pas du texte est une erreur. |

<!--
## 👤 Auteur

Allan CORNET
-->

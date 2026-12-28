# more

Afficher les longues sorties page par page.

## 📝 Syntaxe

- more on
- more off
- more(n)
- more

## 📥 Argument d'entrée

- n - un entier positif : nombre de lignes par page

## 📄 Description


<b>more on</b> affiche les sorties page par page dans un terminal interactif. La page suit la hauteur du terminal. 

<b>more off</b> affiche les sorties sans interruption. C'est l'état par défaut. 

<b>more(n)</b> active la pagination avec <b>n</b> lignes par page. 

<b>more</b> sans argument passe d'un état à l'autre. 

Quand une page est pleine, Nelson affiche <b>-- more --</b> et attend une touche : 

- Entrée : afficher la ligne suivante 
- q : ignorer la sortie jusqu'à la prochaine invite 
- Ctrl+C : ignorer la sortie et interrompre l'exécution 
- toute autre touche : afficher la page suivante 

La pagination n'a pas d'effet si l'entrée ou la sortie est redirigée, ni dans l'interface graphique, où la sortie peut défiler. Les messages d'erreur ne sont jamais paginés.

## 💡 Exemple

Afficher un long vecteur par pages de 10 lignes

```matlab
more(10)
disp((1:30)')
more off
```


## 🔗 Voir aussi

[terminal_size](../console/terminal_size.md), [clc](../console/clc.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

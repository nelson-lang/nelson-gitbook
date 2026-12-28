# eps

Crée un epsilon (précision machine)

## 📝 Syntaxe

- d = eps
- d = eps(X)
- d = eps('double')
- d = eps('single')
- d = eps('like', p)

## 📥 Argument d'entrée

- X - un tableau double ou single (réel ou complexe, plein ou creux).
- p - un tableau dont la classe, la complexité et le caractère creux sont repris par le résultat.

## 📤 Argument de sortie

- d - un double ou single : l'écart entre nombres flottants.

## 📄 Description


<b>eps</b> retourne la précision machine 2^(-52) pour double et 2^(-23) pour single. 

eps(Inf), eps(-Inf) et eps(NaN) retournent NaN. 

<b>eps(X)</b> renvoie, élément par élément, la distance entre <b>abs(X)</b> et le nombre suivant de même classe ; le résultat est réel et plein, de la taille de <b>X</b>. 

<b>eps('like', p)</b> renvoie la valeur pour la classe de <b>p</b> ; un <b>p</b> complexe ou creux donne un résultat complexe ou creux.

## 💡 Exemples



```matlab
eps
```


```matlab
eps('double')
```


```matlab
eps('single')
```


## 🔗 Voir aussi

[double](../double/double.md), [single](../single/single.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | eps(X) sur les tableaux et forme 'like' ajoutés. |

<!--
## 👤 Auteur

Allan CORNET
-->

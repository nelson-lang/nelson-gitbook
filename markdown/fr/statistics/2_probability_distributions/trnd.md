# trnd

Nombres aléatoires Student t

## 📝 Syntaxe

- r = trnd(nu)
- r = trnd(nu, sz)
- r = trnd(nu, sz1, ..., szN)

## 📥 Argument d'entrée

- nu - scalaire positif ou tableau : degrés de liberté.
- sz - scalaire, vecteur ou dimensions séparées par des virgules : taille de la sortie.

## 📤 Argument de sortie

- r - tableau : valeurs aléatoires.

## 📄 Description


<b>trnd</b> génère des valeurs aléatoires de loi Student t.

## 💡 Exemple



```matlab
rng(0);
r = trnd(5, 2, 3);
```


## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

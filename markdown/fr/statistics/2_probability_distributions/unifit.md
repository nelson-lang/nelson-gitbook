# unifit

Estimations des paramètres uniformes continus

## 📝 Syntaxe

- [aHat, bHat] = unifit(x)
- [aHat, bHat, aCI, bCI] = unifit(x)
- [aHat, bHat, aCI, bCI] = unifit(x, alpha)

## 📥 Argument d'entrée

- x - vecteur ou matrice réel : données échantillon.
- alpha - scalaire dans [0, 1] : niveau de signification. La valeur par défaut est 0.05.

## 📤 Argument de sortie

- aHat - vecteur ligne : estimations des bornes inférieures.
- bHat - vecteur ligne : estimations des bornes supérieures.
- aCI - tableau 2 par n : intervalles de confiance pour les bornes inférieures.
- bCI - tableau 2 par n : intervalles de confiance pour les bornes supérieures.

## 📄 Description


<b>unifit</b> renvoie les estimations du maximum de vraisemblance pour les paramètres de bornes uniformes continues. 

Les vecteurs sont traités comme un seul échantillon. Les matrices sont traitées colonne par colonne.

## 💡 Exemple



```matlab
x = [2 5 3 4];
[aHat, bHat, aCI, bCI] = unifit(x);
[aHat2, bHat2] = unifit([1 2; 3 4; 4 9]);
```


## 🔗 Voir aussi

[uniflike](../../statistics/2_probability_distributions/uniflike.md), [unifpdf](../../statistics/2_probability_distributions/unifpdf.md), [unifcdf](../../statistics/2_probability_distributions/unifcdf.md), [unifinv](../../statistics/2_probability_distributions/unifinv.md), [unifstat](../../statistics/2_probability_distributions/unifstat.md), [unifrnd](../../statistics/2_probability_distributions/unifrnd.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

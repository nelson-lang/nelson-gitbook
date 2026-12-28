# quadgk

Évalue numériquement une intégrale par quadrature Gauss-Kronrod.

## 📝 Syntaxe

- q = quadgk(fun, a, b)
- [q, errbnd] = quadgk(fun, a, b)
- [...] = quadgk(fun, a, b, name, value)

## 📥 Argument d'entrée

- fun - Integrande : handle de fonction.
- a, b - Bornes d'intégration. Les bornes complexes finies sont intégrées sur des segments droits.
- name, value - Options : 'RelTol', 'AbsTol', 'Waypoints' et 'MaxIntervalCount'.

## 📤 Argument de sortie

- q - Intégrale calculée.
- errbnd - Borne approximative de l'erreur absolue.

## 📄 Description


<b>quadgk</b> intègre une integrande scalaire vectorisée avec une quadrature Gauss-Kronrod adaptive. 

<b>Waypoints</b> découpe l'intégrale en sous-intervalles. Des points complexes définissent un contour polygonal.

## 💡 Exemple



```matlab
[q, errbnd] = quadgk(@(x) exp(-x.^2), 0, Inf)
```


## 🔗 Voir aussi

[integral](../special_functions/integral.md), [integral2](../special_functions/integral2.md), [integral3](../special_functions/integral3.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->

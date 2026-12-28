# deval

Évaluer une solution EDO.

## 📝 Syntaxe

- y = deval(sol, t)
- [y, yp] = deval(sol, t)

## 📄 Description


<b>deval</b> interpole une structure de solution ou un objet résultat retourné par un solveur EDO. 

| Élément | Détails | 
| --- | --- | 
| Solution en entrée | Structure ou objet résultat retourné par les solveurs ODE, DDE ou BVP. | 
| Points d'évaluation | Valeurs **t** ou **x** dans l'intervalle calculé. | 
| Sorties | Valeurs **y** et dérivées optionnelles **yp**, une colonne par point d'évaluation. | 
| Usage | Sortie dense, trace, post-traitement et comparaison de solutions. | 

 

Le résultat contient une ligne par variable d'état et une colonne par point d'évaluation. Cette forme est utilisée pour les vecteurs ligne et colonne de temps d'évaluation. Les points d'évaluation doivent rester dans l'intervalle de la solution. La seconde sortie optionnelle retourne la dérivée aux mêmes points.

## 💡 Exemple


```matlab
sol = ode45(@(t,y) -y, [0 1], 1);
[y, yp] = deval(sol, [0; 0.5; 1])
```


## 🔗 Voir aussi

[odextend](../ode_solvers/odextend.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

# ddesd

Résout des équations a temps retardes dépendants de l'état.

## 📝 Syntaxe

- sol = ddesd(ddefun, delays, history, tspan)
- sol = ddesd(ddefun, delays, history, tspan, options)

## 📄 Description


<b>ddesd</b> résout des équations a retard ou <b>delays(t,y)</b> retourne des temps retardes. Les vecteurs constants sont interprétés comme des lags positifs. 

| Élément | Détails | 
| --- | --- | 
| Type de retard | Temps retardes dépendants de **t** et **y**. | 
| Callback | **f(t,y,z)** | 
| Historique | Scalaire, vecteur, structure de solution ou fonction selon la forme appelée. | 
| Solution | Structure **sol** avec **x**, **y**, **yp**, **solver** et interpolation par **deval**. | 



## 💡 Exemple

Exemple complet des fonctionnalités DDE et BVP ajoutées.

```matlab
rootPath = modulepath('ode_solvers', 'root');
run([rootPath, '/examples/dde_bvp_added_features_example.m'])
```


## 🔗 Voir aussi

[dde23](../ode_solvers/dde23.md), [ddensd](../ode_solvers/ddensd.md), [deval](../ode_solvers/deval.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

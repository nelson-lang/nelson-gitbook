# dde23

Résout des équations a retard constant.

## 📝 Syntaxe

- sol = dde23(ddefun, delays, history, tspan)
- sol = dde23(ddefun, delays, history, tspan, options)

## 📄 Description


<b>dde23</b> résout des équations a retard ou chaque retard est un lag positif constant. La fonction dérivée est appelée comme <b>f(t,y,z)</b>, avec les états retardes en colonnes de <b>z</b>. 

| Élément | Détails | 
| --- | --- | 
| Type de retard | Retards constants positifs. | 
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

[ddesd](../ode_solvers/ddesd.md), [ddensd](../ode_solvers/ddensd.md), [ddeset](../ode_solvers/ddeset.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

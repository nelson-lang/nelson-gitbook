# ddensd

Résout des équations a retard neutres.

## 📝 Syntaxe

- sol = ddensd(ddefun, dely, delyp, history, tspan)
- sol = ddensd(ddefun, dely, delyp, history, tspan, options)

## 📄 Description


<b>ddensd</b> résout des équations a retard neutres. La fonction dérivée est appelée comme <b>f(t,y,z,zp)</b>, avec les états et pentes retardes. 

| Élément | Détails | 
| --- | --- | 
| Type de retard | Retards neutres avec états et pentes retardes. | 
| Callback | **f(t,y,z,zp)** | 
| Historique | Scalaire, vecteur, structure de solution ou fonction selon la forme appelée. | 
| Solution | Structure **sol** avec **x**, **y**, **yp**, **solver** et interpolation par **deval**. | 



## 💡 Exemple

Exemple complet des fonctionnalités DDE et BVP ajoutées.

```matlab
rootPath = modulepath('ode_solvers', 'root');
run([rootPath, '/examples/dde_bvp_added_features_example.m'])
```


## 🔗 Voir aussi

[dde23](../ode_solvers/dde23.md), [ddesd](../ode_solvers/ddesd.md), [ddeset](../ode_solvers/ddeset.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

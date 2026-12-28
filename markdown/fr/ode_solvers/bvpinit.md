# bvpinit

Crée une estimation initiale BVP.

## 📝 Syntaxe

- solinit = bvpinit(xinit, yinit)
- solinit = bvpinit(xinit, yinit, parameters)

## 📄 Description


<b>bvpinit</b> crée le maillage initial, l'estimation d'état et les paramètres inconnus optionnels utilisés par les solveurs BVP. 

| Entrée | Forme acceptée | Rôle | 
| --- | --- | --- | 
| **xinit** | Vecteur de maillage croissant. | Définit le premier maillage BVP. | 
| **yinit** | Vecteur constant, tableau sur le maillage ou handle de fonction. | Définit l'estimation initiale de la solution. | 
| **parameters** | Vecteur optionnel. | Estimation initiale des paramètres inconnus. | 
| **solinit** | Structure. | Entrée pour **bvp4c** et **bvp5c**. | 



## 💡 Exemple

Exemple complet des fonctionnalités DDE et BVP ajoutées.

```matlab
rootPath = modulepath('ode_solvers', 'root');
run([rootPath, '/examples/dde_bvp_added_features_example.m'])
```


## 🔗 Voir aussi

[bvp4c](../ode_solvers/bvp4c.md), [bvp5c](../ode_solvers/bvp5c.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

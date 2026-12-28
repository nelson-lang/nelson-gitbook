# bvpset

Crée ou met à jour des options BVP.

## 📝 Syntaxe

- options = bvpset()
- options = bvpset(name, value)

## 📄 Description


<b>bvpset</b> crée des options pour les solveurs de problèmes aux limites. 

| Option | Rôle | 
| --- | --- | 
| **RelTol**, **AbsTol** | Tolérances de résolution. | 
| **NMax** | Nombre maximal de points de maillage. | 
| **FJacobian**, **BCJacobian** | Jacobiens analytiques pour l équation et les conditions aux limites. | 
| **Vectorized**, **SingularTerm**, **Stats** | Vectorisation, terme singulier et affichage des statistiques. | 

 

Les noms pris en charge incluent <b>AbsTol</b>, <b>RelTol</b>, <b>NMax</b>, <b>Stats</b>, <b>Vectorized</b>, <b>FJacobian</b>, <b>BCJacobian</b> et <b>SingularTerm</b>. <b>FJacobian</b> et <b>BCJacobian</b> sont utilisés ensemble par l'itération de Newton quand les deux callbacks sont présents.

## 💡 Exemple

Exemple complet des fonctionnalités DDE et BVP ajoutées.

```matlab
rootPath = modulepath('ode_solvers', 'root');
run([rootPath, '/examples/dde_bvp_added_features_example.m'])
```


## 🔗 Voir aussi

[bvpget](../ode_solvers/bvpget.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

# bvp4c

Résout des problèmes aux limites par collocation d'ordre quatre.

## 📝 Syntaxe

- sol = bvp4c(odefun, bcfun, solinit)
- sol = bvp4c(odefun, bcfun, solinit, options)

## 📄 Description


<b>bvp4c</b> résout des problèmes aux limites du premier ordre depuis un maillage et une estimation initiale produits par <b>bvpinit</b>. 

| Élément | Détails | 
| --- | --- | 
| Forme du problème | Système du premier ordre **y' = f(x,y)** avec conditions aux limites **bcfun(ya,yb)**. | 
| Initialisation | **bvpinit** fournit le maillage initial, l estimation de solution et les paramètres inconnus optionnels. | 
| Méthode | Collocation d ordre quatre. | 
| Solution | Structure **sol** avec **x**, **y**, **yp**, **parameters** et **stats**. | 

 

Les options créées avec <b>bvpset</b> peuvent fournir <b>FJacobian</b>, <b>BCJacobian</b>, <b>Vectorized</b> et <b>SingularTerm</b>. Quand les deux callbacks de jacobien sont fournis, l'itération de Newton les utilise à la place des différences finies. Les stats de solution incluent <b>niterations</b>, <b>nmeshpoints</b>, <b>residualNorm</b>, <b>residualRms</b>, <b>nrefinements</b>, <b>maxDefect</b>, <b>rmsDefect</b> et, quand disponible, <b>nfevals</b>.

## 💡 Exemple

Exemple complet des fonctionnalités DDE et BVP ajoutées.

```matlab
rootPath = modulepath('ode_solvers', 'root');
run([rootPath, '/examples/dde_bvp_added_features_example.m'])
```


## 🔗 Voir aussi

[bvp5c](../ode_solvers/bvp5c.md), [bvpinit](../ode_solvers/bvpinit.md), [bvpset](../ode_solvers/bvpset.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

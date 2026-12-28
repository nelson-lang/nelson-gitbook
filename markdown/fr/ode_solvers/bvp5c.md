# bvp5c

Résout des problèmes aux limites avec raffinement de maillage.

## 📝 Syntaxe

- sol = bvp5c(odefun, bcfun, solinit)
- sol = bvp5c(odefun, bcfun, solinit, options)

## 📄 Description


<b>bvp5c</b> résout des problèmes aux limites du premier ordre avec le moteur BVP et une passe de raffinement de maillage. 

| Élément | Détails | 
| --- | --- | 
| Forme du problème | Système du premier ordre **y' = f(x,y)** avec conditions aux limites **bcfun(ya,yb)**. | 
| Initialisation | **bvpinit** fournit le maillage initial, l estimation de solution et les paramètres inconnus optionnels. | 
| Méthode | Collocation avec raffinement supplémentaire. | 
| Solution | Structure **sol** avec **x**, **y**, **yp**, **parameters** et **stats**. | 

 

Les options créées avec <b>bvpset</b> peuvent fournir <b>FJacobian</b>, <b>BCJacobian</b>, <b>Vectorized</b> et <b>SingularTerm</b>. Quand les deux callbacks de jacobien sont fournis, l'itération de Newton les utilise à la place des différences finies. Les stats de solution incluent <b>niterations</b>, <b>nmeshpoints</b>, <b>residualNorm</b>, <b>residualRms</b>, <b>nrefinements</b>, <b>maxDefect</b>, <b>rmsDefect</b> et, quand disponible, <b>nfevals</b>.

## 💡 Exemple

Exemple complet des fonctionnalités DDE et BVP ajoutées.

```matlab
rootPath = modulepath('ode_solvers', 'root');
run([rootPath, '/examples/dde_bvp_added_features_example.m'])
```


## 🔗 Voir aussi

[bvp4c](../ode_solvers/bvp4c.md), [bvpinit](../ode_solvers/bvpinit.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

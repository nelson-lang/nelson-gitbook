# bvpget

Récupère une option BVP.

## 📝 Syntaxe

- value = bvpget(options, name)
- value = bvpget(options, name, defaultValue)

## 📄 Description


<b>bvpget</b> récupère une valeur d'une structure d'options BVP et retourne la valeur par défaut quand l'option est vide. 

| Appel | Rôle | 
| --- | --- | 
| **value = \*get(options,name)** | Retourne la valeur stockée pour **name**. | 
| **value = \*get(options,name,default)** | Retourne **default** si l option est absente ou vide. | 



## 💡 Exemple

Exemple complet des fonctionnalités DDE et BVP ajoutées.

```matlab
rootPath = modulepath('ode_solvers', 'root');
run([rootPath, '/examples/dde_bvp_added_features_example.m'])
```


## 🔗 Voir aussi

[bvpset](../ode_solvers/bvpset.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

# ddeget

Récupère une option DDE.

## 📝 Syntaxe

- value = ddeget(options, name)
- value = ddeget(options, name, defaultValue)

## 📄 Description


<b>ddeget</b> récupère une valeur d'une structure d'options DDE et retourne la valeur par défaut quand l'option est vide. 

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

[ddeset](../ode_solvers/ddeset.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

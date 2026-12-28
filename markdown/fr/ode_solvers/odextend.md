# odextend

Prolonger une solution EDO.

## 📝 Syntaxe

- solout = odextend(sol, odefun, tfinal)
- solout = odextend(sol, odefun, tfinal, options)

## 📄 Description


<b>odextend</b> continue une solution depuis son dernier point calcule jusqu'a un nouveau temps final. 

| Élément | Détails | 
| --- | --- | 
| Solution en entrée | Structure **sol** existante retournée par un solveur ODE. | 
| Continuation | Étend la solution vers un nouveau temps final avec la même définition du problème. | 
| Options | Les options peuvent ajuster tolérances, événements, callbacks de sortie et limites de pas. | 
| Résultat | Nouvelle structure **sol** compatible avec **deval**. | 

 

Quand <b>odefun</b> est vide, la fonction stockée dans la solution d'entrée est réutilisée. Si le temps final demande est déjà couvert par l'intervalle de solution, la solution d'entrée est retournée. Prolonger dans la direction opposée est une erreur. Les champs d'événements sont conservés et prolonges quand des données d'événements existent. Les solutions sans données d'événements ne reçoivent pas de champs <b>xe</b>, <b>ye</b> ou <b>ie</b> vides.

## 💡 Exemple


```matlab
sol = ode45(@(t,y) -y, [0 0.5], 1);
sol = odextend(sol, [], 1)
```


## 🔗 Voir aussi

[deval](../ode_solvers/deval.md), [odeset](../ode_solvers/odeset.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

# ode89

Solveur EDO non raide haut ordre.

## 📝 Syntaxe

- [t, y] = ode89(odefun, tspan, y0)

## 📄 Description


<b>ode89</b> expose une entrée de solveur non raide avec le moteur adaptatif partagé. 

| Élément | Détails | 
| --- | --- | 
| Forme du problème | **y' = f(t,y)**, avec valeur initiale **y0**. | 
| Entrées | **odefun**, **tspan**, **y0**, et options créées avec **odeset**. | 
| Sorties | **[t,y]** pour les tableaux ou **sol** pour une structure compatible avec **deval** et **odextend**. | 
| Événements | Les options **Events** renseignent **te**, **ye** et **ie** ou les champs **xe**, **ye** et **ie** de la structure. | 



## 💡 Exemple


```matlab
[t, y] = ode89(@(t,y) -y, [0 1], 1)
```


## 🔗 Voir aussi

[ode78](../ode_solvers/ode78.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

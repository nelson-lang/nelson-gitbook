# ode15s

Entrée de solveur EDO raide.

## 📝 Syntaxe

- [t, y] = ode15s(odefun, tspan, y0)

## 📄 Description


<b>ode15s</b> fournit l'interface pour problèmes raides avec le moteur interne partagé. 

| Élément | Détails | 
| --- | --- | 
| Forme du problème | **y' = f(t,y)**, avec valeur initiale **y0**. | 
| Entrées | **odefun**, **tspan**, **y0**, et options créées avec **odeset**. | 
| Sorties | **[t,y]** pour les tableaux ou **sol** pour une structure compatible avec **deval** et **odextend**. | 
| Événements | Les options **Events** renseignent **te**, **ye** et **ie** ou les champs **xe**, **ye** et **ie** de la structure. | 



## 💡 Exemple


```matlab
[t, y] = ode15s(@(t,y) -20*y, [0 1], 1)
```


## 🔗 Voir aussi

[ode15i](../ode_solvers/ode15i.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

# ode15i

Entrée de solveur EDO implicite.

## 📝 Syntaxe

- [t, y] = ode15i(odefun, tspan, y0, yp0)

## 📄 Description


<b>ode15i</b> résout les problèmes résiduels de la forme <b>F(t,y,yp)=0</b>. 

| Élément | Détails | 
| --- | --- | 
| Forme du problème | Résidu implicite **F(t,y,yp)=0**. | 
| Entrées | **odefun**, **tspan**, **y0**, **yp0**, et options créées avec **odeset**. | 
| Sorties | Tableaux **[t,y]** ou structure **sol** avec pentes disponibles pour **deval**. | 
| Initialisation | Utilisez **decic** pour ajuster des conditions initiales cohérentes. | 



## 💡 Exemple


```matlab
[t, y] = ode15i(@(t,y,yp) yp + y, [0 1], 1, -1)
```


## 🔗 Voir aussi

[ode15s](../ode_solvers/ode15s.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

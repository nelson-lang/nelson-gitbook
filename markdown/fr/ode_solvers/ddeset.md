# ddeset

Crée ou met à jour des options DDE.

## 📝 Syntaxe

- options = ddeset()
- options = ddeset(name, value)

## 📄 Description


<b>ddeset</b> crée une structure d'options pour les solveurs d'équations a retard. Elle accepte les options ODE communes ainsi que <b>InitialY</b> et <b>Jumps</b>. 

| Option | Rôle | 
| --- | --- | 
| **InitialY** | Valeur d historique initiale utilisée quand un historique structure n est pas fourni. | 
| **Jumps** | Instants de discontinuité connus. | 
| Options EDO communes | Tolérances, pas, événements et sorties partagés avec **odeset**. | 



## 💡 Exemple

Exemple complet des fonctionnalités DDE et BVP ajoutées.

```matlab
rootPath = modulepath('ode_solvers', 'root');
run([rootPath, '/examples/dde_bvp_added_features_example.m'])
```


## 🔗 Voir aussi

[ddeget](../ode_solvers/ddeget.md), [dde23](../ode_solvers/dde23.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

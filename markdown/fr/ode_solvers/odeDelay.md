# odeDelay

Objet de définition des délais pour les workflows EDO.

## 📝 Syntaxe

- D = odeDelay()
- D = odeDelay(name, value)

## 📄 Description


<b>odeDelay</b> stocke les réglages liés aux équations avec retard résolues par l'objet <b>ode</b>. 

| Objet | Rôle | Utilisé par | 
| --- | --- | --- | 
| **odeDelay** | Stocke une définition reutilisable pour le workflow objet **ode**. | La propriété correspondante de **ode** et **solve**. | 
| Validation | Vérifie les noms et formes supportés au moment de la construction. | Les tests et erreurs restent explicites avant intégration. | 

 

Le périmètre actuel prend en charge les entrées <b>ValueDelay</b> et <b>SlopeDelay</b> constantes positives ou fonctions, avec un <b>History</b> numérique ou fonction. Les fonctions de retard sont évaluées comme <b>d(t,y)</b> ou <b>d(t,y,p)</b> et doivent référencer un état passe déjà connu. La fonction EDO reçoit les valeurs retardées avec <b>f(t, y, z)</b>. Quand des retards de pente sont présents, elle reçoit <b>f(t, y, z, zp)</b>, ou les colonnes de <b>zp</b> contiennent les pentes retardées. 

Les événements, matrices de masse et sensibilités directes sont pris en charge pour les équations avec retard explicites ou linéairement implicites. Les sensibilités adjointes, parties complexes séparées et équations avec retard pleinement implicites ne sont pas encore prises en charge et signalent des erreurs explicites.


## 🔗 Voir aussi

[ode](../ode_solvers/ode.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

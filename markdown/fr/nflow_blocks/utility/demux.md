# Demux


<p align="center">
<img src="Demux.svg" width="192"/>
</p>
Route une entrée vers plusieurs ports de sortie.

## 📝 Syntaxe

- Block type: Demux

## 📥 Argument d'entrée

- input ports - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 2 port(s) de sortie déclare(s).

## 📄 Description


Route une entrée vers plusieurs ports de sortie. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs utilitaires | 
| Type | <code>Demux</code> | 
| Libellé | Demux | 

  

<b>Description</b> 

Route une entrée vers plusieurs ports de sortie. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | left | x=0, y=20 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | right | x=8, y=10 | 
| Port\_2 | Signal numérique produit par le bloc. | right | x=8, y=30 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>Outputs</code> | 2 | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>Outputs</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Demux | 
| Famille | Blocs utilitaires | 
| Taille graphique | 8 x 40 | 
| Phases | OUTPUT | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | non observé dans le code documente | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- Le manifest contrôle le nombre de sorties. 
- Le bloc est un utilitaire de routage de graphe plutôt qu une transformation numérique avec état. 

<b>Équation ou règle</b> 
$$y_i = u$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/utility/library.json`
 

Runtime: registre de famille, chemin UI ou codegen; aucun fichier runtime natif dédie trouvé.


## 🔗 Voir aussi

[Mux](../../nflow_blocks/utility/Mux.md), [SubSystem](../../nflow_blocks/utility/SubSystem.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->

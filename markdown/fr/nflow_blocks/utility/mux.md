# Mux


<p align="center">
<img src="Mux.svg" width="192"/>
</p>
Regroupe plusieurs routes d entrée vers une route de sortie.

## 📝 Syntaxe

- Block type: Mux

## 📥 Argument d'entrée

- input ports - 2 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Regroupe plusieurs routes d entrée vers une route de sortie. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs utilitaires | 
| Type | <code>Mux</code> | 
| Libellé | Mux | 

  

<b>Description</b> 

Regroupe plusieurs routes d entrée vers une route de sortie. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | left | x=0, y=10 | 
| Port\_2 | Signal numérique lu par le bloc. | left | x=0, y=30 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | right | x=8, y=20 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>Inputs</code> | 2 | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>Inputs</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Mux | 
| Famille | Blocs utilitaires | 
| Taille graphique | 8 x 40 | 
| Phases | OUTPUT | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | non observé dans le code documente | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- Le paramètre Inputs contrôle le nombre d entrées exposées. 
- Utilise comme utilitaire de routage de graphe plutôt que comme transformation numérique avec état. 

<b>Équation ou règle</b> 

output route carries configured inputs 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/utility/library.json`
 

Runtime: registre de famille, chemin UI ou codegen; aucun fichier runtime natif dédie trouvé.


## 🔗 Voir aussi

[Demux](../../nflow_blocks/utility/Demux.md), [SubSystem](../../nflow_blocks/utility/SubSystem.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->

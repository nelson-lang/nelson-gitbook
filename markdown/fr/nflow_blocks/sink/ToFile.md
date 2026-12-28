# ToFile


<p align="center">
<img src="ToFile.svg" width="72"/>
</p>
Représente un recepteur de sortie fichier.

## 📝 Syntaxe

- Block type: ToFile

## 📥 Argument d'entrée

- input ports - 1 port(s) d entrée déclare(s).

## 📄 Description


Représente un recepteur de sortie fichier. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs puits | 
| Type | <code>ToFile</code> | 
| Libellé | Output File | 

  

<b>Description</b> 

Représente un recepteur de sortie fichier. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | left | x=0, y=40 | 

 

<b>Sortie(s)</b> 

Ce bloc ne déclare aucune sortie. 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>FileName</code> | output.csv | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>FileName</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | ToFile | 
| Famille | Blocs puits | 
| Taille graphique | 80 x 80 | 
| Phases | none | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | non observé dans le code documente | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- INIT : tronque le fichier CSV (paramètre FileName) et écrit l en-tête "t,<id>" (une colonne par élément pour un signal vectoriel). 
- AFTER\_STEP : ajoute une ligne par échantillon (temps puis valeurs) ; le fichier est ouvert et ferme à chaque phase, une exécution annulée garde les lignes déjà écrites. 
- Le code génère ne fait aucune E/S fichier : le bloc devient une colonne de sortie du CSV du programme génère (étiquetée avec l identifiant du bloc). 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/sink/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/sink/ToFile.cpp`



## 🔗 Voir aussi

[Scope](../../nflow_blocks/sink/Scope.md), [Display](../../nflow_blocks/sink/Display.md), [FromFile](../../nflow_blocks/source/FromFile.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->

# Display


<p align="center">
<img src="Display.svg" width="192"/>
</p>
Stocke la dernière valeur d entrée pour affichage.

## 📝 Syntaxe

- Block type: Display

## 📥 Argument d'entrée

- input ports - 1 port(s) d entrée déclare(s).

## 📄 Description


Stocke la dernière valeur d entrée pour affichage. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs puits | 
| Type | <code>Display</code> | 
| Libellé | Display | 

  

<b>Description</b> 

Stocke la dernière valeur d entrée pour affichage. 

Un signal chaîne est affiché sous forme de texte. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | left | x=0, y=30 | 

 

<b>Sortie(s)</b> 

Ce bloc ne déclare aucune sortie. 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>Label</code> | Display | 
| <code>Format</code> | short | 
| <code>Decimation</code> | 1 | 
| <code>Floating</code> | false | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>Label</code> 
- <code>Format</code> 
- <code>Decimation</code> 
- <code>Floating</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Display | 
| Famille | Blocs puits | 
| Taille graphique | 120 x 60 | 
| Phases | INIT, AFTER\_STEP | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | oui | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- INIT efface le scalaire mémorise. 
- AFTER\_STEP échantillonne l entrée 1 selon décimation; les valeurs sous 1 valent 1. 
- Le bloc n a pas de port de sortie. 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/sink/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/sink/Display.cpp`



## 🔗 Voir aussi

[Scope](../../nflow_blocks/sink/Scope.md), [Terminator](../../nflow_blocks/sink/Terminator.md), [ToFile](../../nflow_blocks/sink/ToFile.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->

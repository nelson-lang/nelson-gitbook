# Terminator


<p align="center">
<img src="Terminator.svg" width="72"/>
</p>
Consomme un signal intentionnellement inutilise.

## 📝 Syntaxe

- Block type: Terminator

## 📥 Argument d'entrée

- input ports - 1 port(s) d entrée déclare(s).

## 📄 Description


Consomme un signal intentionnellement inutilise. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs puits | 
| Type | <code>Terminator</code> | 
| Libellé | Terminator | 

  

<b>Description</b> 

Consomme un signal intentionnellement inutilise. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | left | x=0, y=20 | 

 

<b>Sortie(s)</b> 

Ce bloc ne déclare aucune sortie. 

<b>Paramètres</b> 

Aucun paramètre de bloc n est déclaré dans le manifest. 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Terminator | 
| Famille | Blocs puits | 
| Taille graphique | 40 x 40 | 
| Phases | none | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | non observé dans le code documente | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- Aucun calcul et aucun port de sortie. 
- Utilise pour rendre explicites les fins de signaux inutilisées. 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/sink/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/sink/Terminator.cpp`



## 🔗 Voir aussi

[Display](../../nflow_blocks/sink/Display.md), [Scope](../../nflow_blocks/sink/Scope.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->

# Goto


<p align="center">
<img src="Goto.svg" width="72"/>
</p>
Envoie son signal d'entrée aux blocs From de même étiquette.

## 📝 Syntaxe

- Block type: Goto

## 📄 Description


Envoie son signal d'entrée aux blocs From de même étiquette. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs puits | 
| Type | <code>Goto</code> | 
| Libellé | Goto | 

  

<b>Description</b> 

Le bloc Goto envoie son signal d'entrée à chaque bloc From de même <code>GotoTag</code>, dans le même niveau de diagramme. 

Deux blocs Goto d'un même niveau de diagramme ne peuvent pas partager une étiquette : la simulation (et la génération de code) s'arrête sur l'erreur <code>duplicateGotoTag</code>, qui nomme les deux blocs. Une sortie de modèle est un bloc [Outport](../../nflow_blocks/sink/Outport.md). 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Côté | 
| --- | --- | --- | 
| Port\_1 | Signal envoyé aux blocs From de même étiquette. | left | 

 

<b>Sortie(s)</b> 

Ce bloc ne déclare aucun port de sortie. 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | Signification | 
| --- | --- | --- | 
| <code>GotoTag</code> | A | Étiquette lue par les blocs From du même niveau de diagramme. | 
| <code>ShowNode</code> | true | Affiche l'étiquette sur le bloc dans l'éditeur. | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Goto | 
| Famille | Blocs puits | 
| Phases | - | 

 

<b>Algorithmes</b> 

- Aucune phase propre : les blocs From lisent le signal qui l'alimente. 

<b>Capacités étendues</b> 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d'implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/sink/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/sink/Goto.cpp`



## 🔗 Voir aussi

[From](../../nflow_blocks/source/From.md), [Outport](../../nflow_blocks/sink/Outport.md), [SubSystem](../../nflow_blocks/utility/SubSystem.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | renommé depuis labelSink (un type du standard de fait) ; son étiquette est GotoTag seulement |

<!--
## 👤 Auteur

Allan CORNET
-->

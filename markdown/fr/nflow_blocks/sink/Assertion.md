# Assertion


<p align="center">
<img src="Assertion.svg" width="72"/>
</p>
Vérifie que son entrée est non nulle à chaque pas.

## 📝 Syntaxe

- Block type: Assertion

## 📥 Argument d'entrée

- u - Signal à vérifier (scalaire ou vecteur, numérique ou booléen).

## 📤 Argument de sortie

- output ports - Aucun port de sortie (ce bloc n’en a pas).

## 📄 Description


Vérifie que son entrée est non nulle à chaque pas. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs récepteurs | 
| Type | <code>Assertion</code> | 
| Libellé | Assertion | 

  

<b>Description</b> 

Après chaque pas majeur, le bloc vérifie chaque élément de son entrée. Un élément nul est une assertion en échec, signalée avec le bloc et l’instant du pas. 

Avec StopWhenAssertionFail activé (par défaut), la simulation s’arrête à ce pas et sim lève une erreur qui nomme le bloc et l’instant. Désactivé, la simulation continue et sim émet un avertissement (un par bloc, pour le premier échec). 

Le code généré met à 1 l’indicateur nflow\_assertion\_failed de l’état, et avec StopWhenAssertionFail activé aussi nflow\_stop\_requested, qui termine la boucle du main généré. 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | Description | 
| --- | --- | --- | 
| <code>Enabled</code> | on | off : le bloc ne vérifie rien. | 
| <code>StopWhenAssertionFail</code> | on | on : une assertion en échec arrête la simulation avec une erreur ; off : un avertissement. | 
| <code>AssertionFailFcn</code> | (vide) | Non pris en charge : une fonction de rappel non vide est une erreur. | 
| <code>SampleTime</code> | -1 | Seul -1 (hérité) est pris en charge. | 

 

<b>Algorithmes</b> 

- AFTER\_STEP : si Enabled et any(u == 0), l’assertion échoue à l’instant t. 

<b>Capacités étendues</b> 

Génération de code : prise en charge pour C et Rust. 

<b>Sources de l’implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/sink/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/sink/Assertion.cpp`



## 🔗 Voir aussi

[Stop](../../nflow_blocks/sink/Stop.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

# Product


<p align="center">
<img src="Product.svg" width="192"/>
</p>
Multiplie les entrées connectées.

## 📝 Syntaxe

- Block type: Product

## 📥 Argument d'entrée

- input ports - Le nombre de ports d'entrée est configurable.

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Multiplie les entrées connectées. 

Le paramètre Inputs choisit la multiplication ou la division pour chaque entrée, en mode élément par élément ou matriciel. Le séparateur <code>|</code> ne fait que placer les ports sur l'icône : <code>"*|/"</code> équivaut à <code>"*/"</code>. 

En mode matriciel, un diviseur non scalaire doit être carré et de type single ou double. Convertissez les entrées entières avant la division matricielle. 

Avec une seule entrée en mode élément par élément (<code>Inputs</code> <code>"*"</code> ou 1), le bloc multiplie les éléments de cette entrée : la sortie est un scalaire. <code>Multiplication</code> <code>"Matrix(*)"</code> avec <code>Inputs</code> <code>"**"</code> donne le produit matriciel de deux entrées ; <code>"*/"</code> divise l'entrée 1 par l'entrée 2. 

Un diviseur matriciel singulier arrête la simulation avec un diagnostic. Les modèles générés en C et Rust signalent ce cas par des sorties NaN ; leur fonction de calcul ne renvoie pas de code d'erreur. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs mathématiques | 
| Type | <code>Product</code> | 
| Libellé | Mult | 

  

<b>Description</b> 

Multiplie les entrées connectées. 

<b>Ports</b> 

Les ports d'entrée sont disposés selon les opérations configurées. 

<b>Sortie(s)</b> 

Une sortie transmet le résultat. 

<b>Paramètres</b> 

Inputs choisit les opérations et Multiplication sélectionne le mode élément par élément ou matriciel. 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Product | 
| Famille | Blocs mathématiques | 
| Taille graphique | Dépend de la configuration et peut être redimensionnée. | 
| Phases | ALGEBRAIC | 
| Traversée directe | oui | 
| État ou historique interne | non observé dans le code documente | 
| Type de données signaux | Signaux numériques ; les types pris en charge dépendent de l'opération. | 

 

<b>Algorithmes</b> 

- Bloc algébrique. 
- Applique dans l'ordre la multiplication ou la division configurée à chaque entrée connectée ; les ports déconnectés sont ignorés. 

<b>Équation ou règle</b> 

Chaque entrée est multipliée ou divisée dans l'ordre des ports. 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/math/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/math/Product.cpp`



## 🔗 Voir aussi

[Sum](../../nflow_blocks/math/Sum.md), [Gain](../../nflow_blocks/math/Gain.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | remplace les anciens blocs de division, de produit des éléments et de produit matriciel (voir block_names) : Inputs "*/", une entrée avec Inputs "*", Multiplication "Matrix(*)" |

<!--
## 👤 Auteur

Allan CORNET
-->

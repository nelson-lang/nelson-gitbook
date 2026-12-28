# Interpolation\_n-D


<p align="center">
<img src="Interpolation_n-D.svg" width="72"/>
</p>
Interpole une Table statique à partir du couple [k, f] issu d'un PreLookup.

## 📝 Syntaxe

- Type de bloc : Interpolation\_n-D

## 📥 Argument d'entrée

- ports d'entrée - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Interpole une Table statique à partir du couple [k, f] issu d'un PreLookup. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Tables de correspondance | 
| Type | <code>Interpolation_n-D</code> | 
| Libellé | Interpolation Using Prelookup | 

  

<b>Description</b> 

Interpole la <code>Table</code> statique à l'aide du couple indice/fraction produit par un bloc <code>PreLookup</code>. Le port d'entrée 0 est le vecteur a 2 éléments <code>[k, f]</code> ; la sortie est <code>tbl[k] + f * (tbl[k+1] - tbl[k])</code>, soit une interpolation linéaire a l'intervalle partagé. k est borné a un indice de table valide. Partager un seul <code>PreLookup</code> entre plusieurs de ces blocs évite de refaire la recherche d'intervalle par table. 

Exécution native (l'entrée a 2 éléments sera générée en code ultérieurement). 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | gauche | x=0, y=40 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | droite | x=90, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>Table</code> | [0 1 4 9 16] | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Interpolation\_n-D | 
| Famille | Tables de correspondance | 
| Taille rendue | 90 x 80 | 
| Phases | ALGEBRAIC | 
| État interne ou historique | non | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- ALGEBRAIC : out = tbl[k] + f \* (tbl[k+1] - tbl[k]). 

<b>Équation ou règle</b> 
$$y = t_k + f\,(t_{k+1} - t_k)$$
 

<b>Capacités étendues</b> 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/lookup/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/lookup/Interpolation_n-D.cpp`


## 💡 Exemple

Voir l'exemple PreLookup, qui câble PreLookup vers ce bloc.

```matlab
% See the PreLookup example for a complete PreLookup -> Interpolation_n-D wiring.
```


## 🔗 Voir aussi

[PreLookup](../../nflow_blocks/lookup/PreLookup.md), [Lookup_n-D](../../nflow_blocks/lookup/Lookup_n-D.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->

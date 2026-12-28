# impulse


<p align="center">
<img src="impulse.svg" width="72"/>
</p>
Produit une impulsion a un instant configuré.

## 📝 Syntaxe

- Block type: impulse

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Produit une impulsion a un instant configuré. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs sources | 
| Type | <code>impulse</code> | 
| Libellé | Impulse | 

  

<b>Description</b> 

Produit une impulsion a un instant configuré. 

<b>Ports</b> 

<b>Entrée(s)</b> 

Ce bloc ne déclare aucune entrée. 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | right | x=80, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>Time</code> | 0 | 
| <code>Amplitude</code> | 1 | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>Time</code> 
- <code>Amplitude</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | impulse | 
| Famille | Blocs sources | 
| Taille graphique | 80 x 80 | 
| Phases | OUTPUT | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | non observé dans le code documente | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- Bloc OUTPUT sans entrée. 
- La sortie vaut Amplitude lorsque abs(t - Time) <= dt / 2, sinon 0. 

<b>Équation ou règle</b> 
$$y = \begin{cases} Amplitude, & t \approx Time \\ 0, & \mathrm{otherwise} \end{cases}$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/source/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/source/impulse.cpp`



## 🔗 Voir aussi

[Step](../../nflow_blocks/source/Step.md), [Constant](../../nflow_blocks/source/Constant.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->

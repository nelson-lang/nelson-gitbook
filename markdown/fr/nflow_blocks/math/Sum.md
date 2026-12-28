# Sum


<p align="center">
<img src="Sum.svg" width="192"/>
</p>
Additionne les entrées connectées avec des signes configurables.

## 📝 Syntaxe

- Block type: Sum

## 📥 Argument d'entrée

- input ports - 3 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Additionne les entrées connectées avec des signes configurables. Le séparateur <code>|</code> ne fait que placer les ports sur l'icône : <code>"|+-"</code> équivaut à <code>"+-"</code>. 

Avec une seule entrée (<code>Inputs</code> <code>"+"</code> ou 1), le bloc additionne les éléments de cette entrée : la sortie est un scalaire. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs mathématiques | 
| Type | <code>Sum</code> | 
| Libellé | Sum | 

  

<b>Description</b> 

Additionne les entrées connectées avec des signes configurables. Le séparateur <code>|</code> ne fait que placer les ports sur l'icône : <code>"|+-"</code> équivaut à <code>"+-"</code>. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | left | x=-30, y=10 | 
| Port\_2 | Signal numérique lu par le bloc. | top | x=10, y=-30 | 
| Port\_3 | Signal numérique lu par le bloc. | bottom | x=10, y=50 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | right | x=50, y=10 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>Inputs</code> | +++ | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>Inputs</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Sum | 
| Famille | Blocs mathématiques | 
| Taille graphique | 20 x 20 | 
| Phases | ALGEBRAIC | 
| Traversée directe | oui | 
| État ou historique interne | non observé dans le code documente | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- Bloc algébrique. 
- Inputs fournit un signe par entrée; les signes manquants valent +1 et les ports déconnectés sont ignorés. 

<b>Équation ou règle</b> 
$$y = \sum_i sign_i\,u_i$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/math/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/math/Sum.cpp`



## 🔗 Voir aussi

[Gain](../../nflow_blocks/math/Gain.md), [Bias](../../nflow_blocks/math/Bias.md), [UnaryMinus](../../nflow_blocks/math/UnaryMinus.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | remplace l'ancien bloc de somme des éléments (voir block_names) : une entrée avec Inputs "+" |

<!--
## 👤 Auteur

Allan CORNET
-->

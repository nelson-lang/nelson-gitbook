# Gain


<p align="center">
<img src="Gain.svg" width="192"/>
</p>
Multiplie l entrée par un gain scalaire ou vectoriel, élément par élément.

## 📝 Syntaxe

- Block type: Gain

## 📥 Argument d'entrée

- input ports - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Multiplie l entrée par un gain scalaire ou vectoriel, élément par élément. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs mathématiques | 
| Type | <code>Gain</code> | 
| Libellé | Gain | 

  

<b>Description</b> 

Multiplie l entrée par un gain constant, élément par élément : <code>y = K.*u</code>, la multiplication élément par élément par défaut du standard de fait. 

Le gain est un scalaire ou un vecteur : un nombre, une liste comme <code>[1 -1]</code>, un texte d expression comme <code>"[1 -1]"</code> ou <code>"2*K"</code>, ou une variable contenant un tableau. L expansion scalaire s applique des deux côtés : 

- un gain scalaire multiplie chaque élément de l entrée ; la sortie a la forme de l entrée ; 
- un gain vectoriel appliqué à une entrée scalaire donne une sortie vectorielle avec un élément par élément du gain (<code>u = 2</code>, <code>K = [1 -1]</code> donne <code>[2 -2]</code>) ; 
- un gain vectoriel et une entrée vectorielle de même largeur sont multipliés élément par élément (<code>u = [2 3]</code>, <code>K = [1 -1]</code> donne <code>[2 -3]</code>). 

Toute autre combinaison est une erreur signalée avant le début de la simulation, qui nomme le bloc et les deux tailles : un gain vectoriel dont la longueur diffère de la largeur de l entrée (<code>u = [2 3]</code>, <code>K = [1 -1 4]</code>), un gain vectoriel appliqué à une entrée matricielle, ou un gain matriciel. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | left | x=0, y=40 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | right | x=100, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>Gain</code> | 1 | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>Gain</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Gain | 
| Famille | Blocs mathématiques | 
| Taille graphique | 100 x 80 | 
| Phases | ALGEBRAIC | 
| Traversée directe | oui | 
| État ou historique interne | oui | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- Bloc algébrique. 
- Si l entrée 1 est déconnectée, la sortie mémorisée est émise ; sinon chaque élément de l entrée est multiplié par l élément correspondant du gain, un scalaire d un côté ou de l autre étant étendu. 
- La largeur de sortie est la plus grande entre la largeur de l entrée et la longueur du gain ; elle est fixée avant l exécution. 

<b>Équation ou règle</b> 
$$y_i = K_i\,u_i$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

Dans le code généré, un gain vectoriel devient une multiplication scalaire par élément. Un texte de gain portant sur une variable tableau (<code>"N"</code>, <code>"2*N"</code>) est lu comme dans la simulation. Une incohérence de largeur est refusée, de même qu un texte de gain qui ne se résout pas, en nommant le bloc et le paramètre. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/math/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/math/Gain.cpp`



## 🔗 Voir aussi

[Bias](../../nflow_blocks/math/Bias.md), [Product](../../nflow_blocks/math/Product.md), [Sum](../../nflow_blocks/math/Sum.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | gain vectoriel : K.*u élément par élément avec expansion scalaire des deux côtés ; une incohérence de largeur ou un gain matriciel est une erreur (seul le premier élément était lu auparavant) |

<!--
## 👤 Auteur

Allan CORNET
-->

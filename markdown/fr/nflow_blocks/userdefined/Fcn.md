# Fcn


<p align="center">
<img src="Fcn.svg" width="192"/>
</p>
Évalue une expression mathématique restreinte de u, en simulation et dans le code généré.

## 📝 Syntaxe

- Type de bloc : Fcn

## 📥 Argument d'entrée

- ports d'entrée - 1 port d'entrée (u, double scalaire).

## 📤 Argument de sortie

- ports de sortie - 1 port de sortie (double scalaire).

## 📄 Description


Évalue l'expression mathématique <code>Expr</code> avec <code>u</code> (entrée du bloc), <code>t</code> (temps courant), <code>dt</code> (pas) et les variables du diagramme. Le même moteur d'expression sert à la simulation et à la génération de code C/Rust : les comportements simulé et généré coïncident.  

Grammaire supportée, celle de tous les paramètres de blocs : constantes <code>pi</code>, <code>e</code>, <code>inf</code>, <code>nan</code>, <code>eps</code>, <code>true</code>, <code>false</code> ; fonctions élément par élément <code>abs, ceil, floor, round, fix, sign, sqrt, exp, log, log10, log2, acos, asin, atan, cos, cosh, sin, sinh, tan, tanh, sinc</code> ; fonctions à deux arguments <code>pow, atan2, min, max, mod, rem, hypot</code> ; <code>clamp(x, lo, hi)</code> ; opérateurs <code>+ - * / \ ^</code> et leurs formes élément par élément <code>.* ./ .\ .^</code>, avec la priorité du langage standard (<code>2^3^2</code> vaut 64, <code>-2^2</code> vaut -4) ; comparaisons <code>== ~= < <= > >=</code> et opérateurs logiques <code>~ & | && ||</code>, qui donnent 1 ou 0. 

Valeurs tableaux : matrices littérales <code>[1 2; 3 4]</code>, plages <code>a:b</code> et <code>a:s:b</code>, transposée <code>'</code>, et indexation des variables du diagramme <code>K(i)</code>, <code>K(i,j)</code>, <code>K(:,j)</code>, <code>K(end)</code> (indexation linéaire dans l'ordre des colonnes). Une variable utilisée par son nom seul garde sa forme. La valeur de l'expression doit être un scalaire. 

Le texte est vérifié strictement : <code>%</code> commence un commentaire et <code>...</code> continue une ligne, comme dans le langage standard, et tout autre caractère hors de la grammaire (<code>#</code>, <code>$</code>, une chaîne, <code>=</code>...) est une erreur qui donne sa position. La génération de code accepte la partie scalaire de la grammaire (ni matrice littérale, ni plage, ni indexation, ni transposée). 

Pour du code Nelson arbitraire (toute fonction, handles), utilisez le bloc <code>nelsonFunction</code> (simulation uniquement). 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>Expr</code> | u | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Fcn | 
| Famille | Blocs fonctions utilisateur | 
| Phases | INIT, ALGEBRAIC | 
| Transfert direct | oui | 
| Type de signal | double, scalaire | 
| Génération de code | oui (C et Rust) | 

 

Génération de code : prise en charge pour C et Rust. 

**Manifeste:** `modules/nflow_blocks/libraries/userdefined/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/userdefined/Fcn.cpp`


## 💡 Exemple

Ouvrir la démo des blocs fonction utilisateur (Expression + Nelson Function)

```matlab
open_system([modulepath('nflow_blocks'), '/examples/workspace/Nelson_Function_Demo.nflow']);
```


## 🔗 Voir aussi

[nelsonFunction](../../nflow_blocks/userdefined/nelsonFunction.md), [Gain](../../nflow_blocks/math/Gain.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale (remplace l'ancien bloc de fonction utilisateur, limité à la génération de code ; Fcn simule aussi) |
| 2.0.0   | expressions strictes (un caractère inconnu est une erreur) ; matrices littérales, plages, indexation, transposée, comparaisons et opérateurs logiques ; % commence un commentaire |

<!--
## 👤 Auteur

Allan CORNET
-->

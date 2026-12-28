# Math

Fonction mathématique de l’entrée.

## 📝 Syntaxe

- Block type: Math

## 📥 Argument d'entrée

- input ports - 1 input port(s) declared.

## 📤 Argument de sortie

- output ports - 1 output port(s) declared.

## 📄 Description


Fonction mathématique de l’entrée. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Blocs math | 
| Type | <code>Math</code> | 
| Label | Math Function | 

 

<b>Description</b> 

Applique la fonction mathématique sélectionnée par le paramètre <code>Function</code>, élément par élément, avec expansion scalaire pour les signaux vectoriels. 

<b>Function</b> 

Valeurs à une entrée : <code>exp</code> (par défaut), <code>log</code>, <code>10^u</code> (10 puissance l’entrée), <code>log10</code>, <code>magnitude^2</code> (\|u\|^2), <code>square</code> (u\*u), <code>conj</code> (conjugué complexe), <code>reciprocal</code> (1/u). 

Valeurs à deux entrées (u1 sur le port 1, u2 sur le port 2) : <code>pow</code> (u1^u2), <code>hypot</code> (sqrt(u1^2+u2^2)), <code>rem</code> (reste du signe de u1), <code>mod</code> (modulo du signe de u2, mod(u1,0)=u1). 

Seules ces 12 valeurs sont acceptées. Les fonctions trigonométriques et hyperboliques (<code>sin</code>, <code>cos</code>, <code>tan</code>, <code>asin</code>, <code>acos</code>, <code>atan</code>, <code>sinh</code>, <code>cosh</code>, <code>tanh</code>) sont des valeurs du bloc [Trigonometry](../../nflow_blocks/math/Trigonometry.md) (même <code>Function</code>), la racine carrée est le bloc [Sqrt](../../nflow_blocks/math/Sqrt.md) et le signe est le bloc [Signum](../../nflow_blocks/math/Signum.md). Un bloc Math avec l’une de ces fonctions, ou avec une autre valeur, est refusé avant une simulation, avant une génération de code et par NFlow.validate, avec une erreur qui nomme le bloc ou la valeur à utiliser. 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

<b>Sources d’implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/math/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/math/Math.cpp`



## 🔗 Voir aussi

[Trigonometry](../../nflow_blocks/math/Trigonometry.md), [Sqrt](../../nflow_blocks/math/Sqrt.md), [Signum](../../nflow_blocks/math/Signum.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | remplace l'ancien bloc de conjugué complexe (voir block_names) : Function "conj" ; valeurs de paramètres du standard de fait (fonctions trigonométriques dans Trigonometry, sqrt dans Sqrt, sign dans Signum) |

<!--
## 👤 Auteur

Allan CORNET
-->

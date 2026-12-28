# DiscreteZeroPole


<p align="center">
<img src="DiscreteZeroPole.svg" width="192"/>
</p>
Fonction de transfert discrète donnée par ses zéros, ses pôles et son gain.

## 📝 Syntaxe

- Type de bloc: DiscreteZeroPole

## 📥 Argument d'entrée

- ports d'entrée - 1 port d'entrée : le signal à filtrer (scalaire ou vecteur, élément par élément).

## 📤 Argument de sortie

- ports de sortie - 1 port de sortie, de la largeur de l'entrée.

## 📄 Description


Fonction de transfert discrète donnée par ses zéros, ses pôles et son gain. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs discrets | 
| Type | <code>DiscreteZeroPole</code> | 
| Libellé | Discrete Zero-Pole | 

  

<b>Description</b> 

La fonction de transfert vaut Gain (z - z1)...(z - zm) / ((z - p1)...(z - pn)). Zeros et Poles sont des valeurs réelles ou complexes : un nombre, un vecteur, ou un texte comme [0.3+0.4i, 0.3-0.4i] (i ou j, après un nombre ou seul, aussi avec des variables : a + w\*1i). Les valeurs complexes vont par paires conjuguées, pour que les polynômes soient réels. Il y a au plus autant de zéros que de pôles. 

À l'initialisation, les zéros et les pôles sont développés en polynômes en z d'un DiscreteTransferFcn. Le bloc exécute le noyau de DiscreteTransferFcn : ses paramètres deviennent une fonction de transfert en z (normalisée par le premier coefficient du dénominateur), évaluée par la récurrence en forme directe I à chaque instant d'échantillonnage et maintenue entre deux instants. La sortie lit l'entrée courante (transmission directe quand le premier coefficient du numérateur est non nul). Auto-cadencé : le bloc garde sa période dans un sous-système. 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | Description | 
| --- | --- | --- | 
| <code>Zeros</code> | [1] | Zéros z1, ..., zm (réels, ou complexes par paires conjuguées). | 
| <code>Poles</code> | [0, 0.5] | Pôles p1, ..., pn (réels, ou complexes par paires conjuguées), n >= m. | 
| <code>Gain</code> | 1 | Gain K, un scalaire réel. | 
| <code>SampleTime</code> | -1 | Période d'échantillonnage en secondes : -1 hérite du pas du modèle, inf est une période constante (un seul échantillon), un texte est évalué sur les variables du modèle. | 

 

<b>Algorithmes</b> 

- INIT développe les zéros et les pôles en polynômes en z ; plus de zéros que de pôles, des valeurs complexes sans leur conjuguée ou un Gain non scalaire est une erreur. 
- ALGEBRAIC et UPDATE exécutent la récurrence de DiscreteTransferFcn aux instants d'échantillonnage. 

<b>Équation ou règle</b> 
$$H(z) = K \frac{(z - z_1) \cdots (z - z_m)}{(z - p_1) \cdots (z - p_n)}$$
 

<b>Capacités étendues</b> 

Génération de code : prise en charge pour C et Rust. 

<b>Sources de l'implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/discrete/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/discrete/DiscreteTransferFcn.cpp`



## 🔗 Voir aussi

[ZeroPole](../../nflow_blocks/continuous/ZeroPole.md), [DiscreteTransferFcn](../../nflow_blocks/discrete/DiscreteTransferFcn.md), [DiscreteFilter](../../nflow_blocks/discrete/DiscreteFilter.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

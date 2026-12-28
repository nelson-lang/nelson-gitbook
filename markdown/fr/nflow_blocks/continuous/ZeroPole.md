# ZeroPole


<p align="center">
<img src="ZeroPole.svg" width="192"/>
</p>
Fonction de transfert continue donnée par ses zéros, ses pôles et son gain.

## 📝 Syntaxe

- Type de bloc: ZeroPole

## 📥 Argument d'entrée

- ports d'entrée - 1 port d'entrée (scalaire ou vecteur, élément par élément).

## 📤 Argument de sortie

- ports de sortie - 1 port de sortie, de la largeur de l'entrée.

## 📄 Description


Fonction de transfert continue donnée par ses zéros, ses pôles et son gain. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs continus | 
| Type | <code>ZeroPole</code> | 
| Libellé | Zero-Pole | 

  

<b>Description</b> 

La fonction de transfert vaut Gain (s - z1)...(s - zm) / ((s - p1)...(s - pn)). Zeros et Poles sont des valeurs réelles ou complexes : un nombre, un vecteur, ou un texte comme [-1+2i, -1-2i] (i ou j, après un nombre ou seul, aussi avec des variables : -a + w\*1i). Les valeurs complexes vont par paires conjuguées, pour que les polynômes soient réels. Il y a au plus autant de zéros que de pôles. 

Avant une simulation, une linéarisation ou une génération de code, le moteur développe le bloc en TransferFcn de ces polynômes (même identifiant de bloc) : il se comporte alors exactement comme ce TransferFcn, avec ses états continus. 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | Description | 
| --- | --- | --- | 
| <code>Zeros</code> | [1] | Zéros z1, ..., zm (réels, ou complexes par paires conjuguées). | 
| <code>Poles</code> | [0, -1] | Pôles p1, ..., pn (réels, ou complexes par paires conjuguées), n >= m. | 
| <code>Gain</code> | 1 | Gain K, un scalaire réel. | 

 

<b>Algorithmes</b> 

- La passe structurelle du moteur remplace le bloc par un TransferFcn de Numerator = Gain \* poly(Zeros) et Denominator = poly(Poles) ; plus de zéros que de pôles, des valeurs complexes sans leur conjuguée ou un Gain non scalaire arrête l'exécution avec une erreur qui nomme le bloc. 
- Le TransferFcn exécute ensuite ses phases habituelles (INIT, OUTPUT, ALGEBRAIC, UPDATE, DERIVATIVE). 

<b>Équation ou règle</b> 
$$H(s) = K \frac{(s - z_1) \cdots (s - z_m)}{(s - p_1) \cdots (s - p_n)}$$
 

<b>Capacités étendues</b> 

Génération de code : prise en charge pour C et Rust. 

<b>Sources de l'implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/continuous/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/continuous/ZeroPole.cpp`



## 🔗 Voir aussi

[TransferFcn](../../nflow_blocks/continuous/TransferFcn.md), [DiscreteZeroPole](../../nflow_blocks/discrete/DiscreteZeroPole.md), [StateSpace](../../nflow_blocks/continuous/StateSpace.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

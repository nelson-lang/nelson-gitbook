# IdealDiode


<p align="center">
<img src="IdealDiode.svg" width="192"/>
</p>
Diode idéale commutant a la tension de coude Vknee : bloquée en dessous (conductance de fuite Goff), passante au-dessus (résistance Ron en série avec Vknee) ; le changement de mode est un événement.

## 📝 Syntaxe

- Type de bloc : IdealDiode

## 📥 Argument d'entrée

- broches physiques - 2 broche(s) physique(s) non orientée(s) ; 0 entrée(s) de signal.

## 📤 Argument de sortie

- ports de signal - 0 sortie(s) de signal (lectures de capteur).

## 📄 Description


Composant acausal (Électrique (acausal)). Diode idéale commutant a la tension de coude Vknee : bloquée en dessous (conductance de fuite Goff), passante au-dessus (résistance Ron en série avec Vknee) ; le changement de mode est un événement. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Électrique (acausal) | 
| Type | <code>IdealDiode</code> | 
| Libellé | IdealDiode | 
| Solveur | Abaisse vers <code>physicalIsland</code>. Solveur de référence <code>dae</code> (différentiel-algébrique) ; la boucle à pas fixe et les solveurs explicites natifs (<code>ode1</code>/<code>ode4</code>/<code>ode45</code>) sont également pris en charge (un îlot multicorps articulé nécessite <code>dae</code>). | 

  

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/acausal_electrical/library.json`
 

<details>
<summary>Catalog: <code>modules/nflow_blocks/functions/+NFlow/+internal/acausalCatalog.m</code></summary>

```matlab
  c{end + 1} = entry('IdealDiode', 'Electrical', 'electrical', 'physicalIsland', ...
    'idealDiode', {{'p', 'a'}, {'n', 'b'}}, ...
    {{'Ron', 'Ron', 1e-3, 'ohm'}, {'Goff', 'Goff', 1e-6, 'S'}, {'Vknee', 'Vknee', 0, 'V'}}, '', '', ...
    'Ideal diode switching at the knee voltage Vknee: off below it (leak conductance Goff), on above it (on-resistance Ron in series with Vknee); the mode flip is an event.');
```

</details>



## 🔗 Voir aussi

[Ground](../../nflow_blocks/acausal_electrical/Ground.md), [Resistor](../../nflow_blocks/acausal_electrical/Resistor.md), [HeatingResistor](../../nflow_blocks/acausal_electrical/HeatingResistor.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->

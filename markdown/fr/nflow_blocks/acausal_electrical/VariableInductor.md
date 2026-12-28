# VariableInductor


<p align="center">
<img src="VariableInductor.svg" width="192"/>
</p>
Bobine dont l inductance L est définie par un signal (formulation exacte en flux phi).

## 📝 Syntaxe

- Type de bloc : VariableInductor

## 📥 Argument d'entrée

- broches physiques - 2 broche(s) physique(s) non orientée(s) ; 1 entrée(s) signal.

## 📤 Argument de sortie

- ports signal - 0 sortie(s) signal (lectures de capteur).

## 📄 Description


Composant acausal (Électrique (acausal)). Bobine dont l inductance L est définie par un signal (formulation exacte en flux phi). 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Électrique (acausal) | 
| Type | <code>VariableInductor</code> | 
| Libellé | VariableInductor | 
| Solveur | Abaisse vers <code>physicalIsland</code>. Solveur de référence <code>dae</code> (différentiel-algébrique) ; la boucle à pas fixe et les solveurs explicites natifs (<code>ode1</code>/<code>ode4</code>/<code>ode45</code>) sont également pris en charge (un îlot multicorps articulé nécessite <code>dae</code>). | 

  

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/acausal_electrical/library.json`
 

<details>
<summary>Catalog: <code>modules/nflow_blocks/functions/+NFlow/+internal/acausalCatalog.m</code></summary>

```matlab
  c{end + 1} = entry('VariableInductor', 'Electrical', 'electrical', 'physicalIsland', ...
    'variableInductor', {{'p', 'a'}, {'n', 'b'}}, {{'phi0', 'ic', 0, 'Wb'}}, 'L', '', ...
    'Inductor whose inductance L is set by a signal (exact flux phi formulation).');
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

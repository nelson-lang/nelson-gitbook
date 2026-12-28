#import "../nelson_help.typ": *

= PreLookup <nflow_blocks:lookup.PreLookup>


#block-icon(image("PreLookup.svg"))

Calcule l indice d intervalle k et la fraction f pour une recherche de breakpoints partagée.

== Syntaxe

- #raw("Type de bloc : PreLookup");

== Argument d'entrée

/ ports d'entrée: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ ports de sortie: 1 port(s) de sortie déclare(s).

== Description

Calcule l indice d intervalle k et la fraction f pour une recherche de breakpoints partagée.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Tables de correspondance], 
  [Type], [#raw("PreLookup");], 
  [Libellé], [Prelookup], 
)
  #strong[Description];

 Pour une entrée scalaire #raw("u"); et le vecteur strictement croissant #raw("BreakpointsForDimension1");, calcule l'indice d'intervalle k tel que bp\[k\] \<\= u \< bp\[k+1\] et la fraction f \= (u - bp\[k\]) \/ (bp\[k+1\] - bp\[k\]). La sortie est le vecteur a 2 éléments #raw("[k, f]");, qu'un ou plusieurs blocs #raw("Interpolation_n-D"); reutilisent pour interpoler plusieurs tables sans refaire la recherche d'intervalle.

 Les entrées hors plage sont bornées : sous le premier breakpoint donne \[0, 0\] ; au niveau ou au-dessus du dernier donne \[N-2, 1\]. La génération de code C et Rust est supportée (la passe d'expansion vectorielle abaisse le bloc en aides scalaires).

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique lu par le bloc.], [gauche], [x\=0, y\=40], 
)
 #strong[Sortie(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique produit par le bloc.], [droite], [x\=90, y\=40], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("BreakpointsForDimension1");], [\[0 1 2 3 4\]], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [PreLookup], 
  [Famille], [Tables de correspondance], 
  [Taille rendue], [90 x 80], 
  [Phases], [ALGEBRAIC], 
  [État interne ou historique], [non], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- ALGEBRAIC : localise k, calcule f, sort \[k, f\]. #strong[Équation ou règle];

 #latex("k : b_k \\le u < b_{k+1},\\quad f = \\frac{u - b_k}{b_{k+1} - b_k}"); #strong[Capacités étendues];

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/lookup/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/lookup/PreLookup.cpp", title: "Runtime")


== Exemple

Prelookup u \= 2.5 sur \[0 1 2 3 4\], puis interpoler la table \[0 1 4 9 16\] -\> 6.5.

``````matlab
d.blocks={ struct('id','c','type','Constant','inputs',0,'outputs',1,'params',struct('Value',2.5)), struct('id','pl','type','PreLookup','inputs',1,'outputs',1,'params',struct('BreakpointsForDimension1',[0 1 2 3 4])), struct('id','ip','type','Interpolation_n-D','inputs',1,'outputs',1,'params',struct('Table',[0 1 4 9 16])), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','pl','fromIndex',0,'toIndex',0), struct('from','pl','to','ip','fromIndex',0,'toIndex',0), struct('from','ip','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:lookup.Interpolation_n-D>)[Interpolation\_n-D];, #nlink(<nflow_blocks:lookup.Lookup_n-D>)[Lookup\_n-D];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET

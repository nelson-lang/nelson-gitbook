#import "../nelson_help.typ": *

= SignalGenerator <nflow_blocks:source.SignalGenerator>


#block-icon(image("SignalGenerator.svg"))

Source périodique configurable : sinus, carré ou dent de scie (Amplitude, Frequency).

== Syntaxe

- #raw("Type de bloc : SignalGenerator");

== Argument d'entrée

/ ports d'entrée: Aucun port d entrée (ce bloc n en a aucun).

== Argument de sortie

/ ports de sortie: 1 port(s) de sortie déclare(s).

== Description

Source périodique configurable : sinus, carré ou dent de scie (Amplitude, Frequency).

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Source], 
  [Type], [#raw("SignalGenerator");], 
  [Libellé], [Signal Generator], 
)
  #strong[Description];

 Une source périodique configurable sans entrée. #raw("Waveform"); vaut "sine", "square" ou "sawtooth", mise à l'échelle par #raw("Amplitude");, avec #raw("Frequency"); donnée dans l'unité choisie par #raw("Units"); : "rad\/sec" (par défaut) ou "Hertz". Avec f la fréquence en Hz (Frequency\/(2\*pi) en rad\/sec), sine \= A\*sin(2\*pi\*f\*t) ; square \= A\*signe(sin(2\*pi\*f\*t)) ; sawtooth monte linéairement de -A a +A sur chaque période. Sans état (fonction pure du temps).

 #strong[Ports];

 Ce bloc n'a aucun port d'entrée.

 #strong[Sortie(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique produit par le bloc.], [droite], [x\=80, y\=40], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("Waveform");], [sine], 
  [#raw("Amplitude");], [1], 
  [#raw("Frequency");], [1], 
  [#raw("Units");], [rad\/sec], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [SignalGenerator], 
  [Famille], [Source], 
  [Taille rendue], [80 x 80], 
  [Phases], [OUTPUT], 
  [État interne ou historique], [non], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- OUTPUT : évalue la forme d'onde choisie au temps courant. #strong[Équation ou règle];

 #latex("y(t) = A\\,\\sin(2\\pi f t) \\quad(\\text{sine})"); #strong[Capacités étendues];

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/source/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/source/SignalGenerator.cpp", title: "Runtime")


== Exemple

Générer un sinus 1 Hz d'amplitude 2.

``````matlab
d.format='nflow-3';
d.blocks={ struct('id','g','type','SignalGenerator','inputs',0,'outputs',1,'params',struct('Waveform','sine','Amplitude',2,'Frequency',1,'Units','Hertz')), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','g','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=1.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:source.Sin>)[Sin];, #nlink(<nflow_blocks:source.RepeatingSequenceInterpolated>)[RepeatingSequenceInterpolated];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [1.1.0], [Paramètre Units ("rad\/sec" par défaut, ou "Hertz").],
)

// Auteur: Allan CORNET

#import "../nelson_help.typ": *

= DiscretePulseGenerator <nflow_blocks:source.DiscretePulseGenerator>


#block-icon(image("DiscretePulseGenerator.svg"))

Générateur d'impulsions : train d'impulsions périodique (Amplitude, Period, Width, StartTime, Offset).

== Syntaxe

- #raw("Type de bloc : DiscretePulseGenerator");

== Argument d'entrée

/ ports d'entrée: Aucun port d'entrée (ce bloc n'en a pas).

== Argument de sortie

/ ports de sortie: 1 port de sortie déclaré.

== Description

Générateur d'impulsions : un train d'impulsions périodique.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Source], 
  [Type], [#raw("DiscretePulseGenerator");], 
  [Libellé], [Pulse Generator], 
)
  #strong[Description];

 Un train d'impulsions périodique sans entrée. À partir de #raw("StartTime");, la sortie vaut #raw("Offset + Amplitude"); pendant les premiers #raw("Width"); pour cent de chaque #raw("Period");, et #raw("Offset"); sinon. Sans état (fonction pure du temps).

 Comme le bloc du standard de fait, #raw("PulseType"); choisit le mode. #raw("'Time based'"); (par défaut) : #raw("Period"); et #raw("PhaseDelay"); sont en secondes et #raw("Width"); est un pourcentage de la période ; les impulsions commencent à #raw("StartTime + PhaseDelay"); (#raw("StartTime"); est le nom historique NFlow du retard). Avec une #raw("SampleTime"); positive, le train est évalué au dernier instant d'échantillonnage et maintenu entre deux instants (0 ou -1 : continu ; inf : un seul échantillon). #raw("'Sample based'"); : #raw("Period");, #raw("Width"); et #raw("PhaseDelay"); comptent des échantillons de l'horloge d'échantillonnage (un échantillon toutes les #raw("SampleTime");, ou à chaque pas du modèle quand elle vaut 0 ou -1) : la sortie vaut #raw("Offset + Amplitude"); pour les indices d'échantillon k \>\= PhaseDelay tels que mod(k - PhaseDelay, Period) \< Width. #raw("StartTime"); doit rester à 0 dans ce mode.

 #strong[Ports];

 Ce bloc n'a pas de port d'entrée.

 #strong[Sortie(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Côté], [Position], ),
  [Port\_1], [Signal numérique produit par le bloc.], [droite], [x\=80, y\=40], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("Amplitude");], [1], 
  [#raw("Period");], [1], 
  [#raw("Width");], [50], 
  [#raw("StartTime");], [0], 
  [#raw("Offset");], [0], 
  [#raw("PulseType");], ['Time based'], 
  [#raw("PhaseDelay");], [0], 
  [#raw("SampleTime");], [0], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [DiscretePulseGenerator], 
  [Famille], [Source], 
  [Taille de rendu], [80 x 80], 
  [Phases], [OUTPUT], 
  [État interne ou historique], [non], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- OUTPUT : évalue le train d'impulsions à l'instant courant (mode temps) ou à l'indice d'échantillon courant (mode échantillons).
- Un PulseType autre que 'Time based' ou 'Sample based', ou un StartTime non nul avec 'Sample based', arrête l'exécution avec une erreur. #strong[Équation ou règle];

 #latex("y(t) = \\text{Offset} + \\begin{cases} A & \\bmod(t-t_0, T) < \\frac{W}{100} T \\\\ 0 & \\text{sinon} \\end{cases}"); #latex("y_k = \\text{Offset} + \\begin{cases} A & k \\ge D \\text{ et } \\bmod(k-D, T) < W \\\\ 0 & \\text{sinon} \\end{cases}"); #strong[Capacités étendues];

 Génération de code : supportée pour C et Rust.

 #strong[Sources d'implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/source/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/source/periodic.cpp", title: "Runtime")


== Exemple

Générer un train d'impulsions (amplitude 1, période 1, rapport cyclique 50%).

``````matlab
d.blocks={ struct('id','p','type','DiscretePulseGenerator','inputs',0,'outputs',1,'params',struct('Amplitude',1,'Period',1,'Width',50,'StartTime',0,'Offset',0)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','p','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.05; d.duration=2.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:source.SignalGenerator>)[SignalGenerator];, #nlink(<nflow_blocks:source.Step>)[Step];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [PulseType ('Sample based'), PhaseDelay et SampleTime.],
)

// Auteur: Allan CORNET

#import "../nelson_help.typ": *

= Sin <nflow_blocks:source.Sin>


#block-icon(image("Sin.svg"))

Génère un signal sinusoidal.

== Syntaxe

- #raw("Block type: Sin");

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Génère un signal sinusoidal.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs sources], 
  [Type], [#raw("Sin");], 
  [Libellé], [Sine], 
)
  #strong[Description];

 Source sinusoïdale définie par une amplitude, une fréquence et une phase. Frequency est une pulsation en rad\/s et Phase est en rad : une onde de f Hz prend Frequency \= 2\*pi\*f.

 Comme le bloc du standard de fait, SineType 'Time based' (par défaut) donne Amplitude\*sin(Frequency\*t + Phase) + Bias ; avec une SampleTime positive, t est le dernier instant d'échantillonnage et la sortie est maintenue entre deux instants. SineType 'Sample based' donne Amplitude\*sin(2\*pi\*(k + Offset)\/Samples) + Bias, où k est l'indice de l'instant d'échantillonnage (un échantillon toutes les SampleTime, ou à chaque pas du modèle quand SampleTime vaut 0 ou -1). Le bloc n'a pas d'état : l'horloge d'échantillonnage est calculée à partir du temps, si bien qu'un sinus échantillonné garde sa période dans un sous-système.

 #strong[Ports];

 #strong[Entrée(s)];

 Ce bloc ne déclare aucune entrée.

 #strong[Sortie(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique produit par le bloc.], [right], [x\=80, y\=40], 
)
 #strong[Paramètres];

 

#table(
  columns: 3,
  table.header([Paramètre], [Valeur par défaut], [Description], ),
  [#raw("Amplitude");], [1], [Amplitude crête de l'onde.], 
  [#raw("Frequency");], [1], [Pulsation, en rad\/s.], 
  [#raw("Phase");], [0], [Phase à t \= 0, en rad.], 
  [#raw("Bias");], [0], [Valeur ajoutée à la sortie.], 
  [#raw("SineType");], ['Time based'], ['Time based' : le sinus du temps ; 'Sample based' : le sinus de l'indice d'échantillon.], 
  [#raw("Samples");], [10], [Sample based : nombre d'échantillons par période.], 
  [#raw("Offset");], [0], [Sample based : décalage de l'indice d'échantillon, en échantillons.], 
  [#raw("SampleTime");], [0], [Time based : 0 (ou -1) continu, une période positive échantillonne l'onde et la maintient, inf l'échantillonne une fois. Sample based : la période des échantillons (0 ou -1 : le pas du modèle).], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("Amplitude");
- #raw("Frequency");
- #raw("Phase");
- #raw("Bias");
- #raw("SineType");
- #raw("Samples");
- #raw("Offset");
- #raw("SampleTime"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Sin], 
  [Famille], [Blocs sources], 
  [Taille graphique], [80 x 80], 
  [Phases], [OUTPUT], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [non observé dans le code documente], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- Bloc OUTPUT sans entrée.
- Utilise Amplitude, Frequency (rad\/s), Phase (rad), Bias et le temps de simulation, ou l'indice d'échantillon en mode échantillons.
- Un SineType autre que 'Time based' ou 'Sample based', ou un Samples non positif, arrête l'exécution avec une erreur. #strong[Équation ou règle];

 #latex("y = Amplitude\\,\\sin(Frequency\\,t + Phase) + Bias"); #latex("y_k = Amplitude\\,\\sin\\left(2\\pi\\,\\frac{k + Offset}{Samples}\\right) + Bias"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/source/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/source/Sin.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:source.chirp>)[chirp];, #nlink(<nflow_blocks:source.UniformRandomNumber>)[UniformRandomNumber];, #nlink(<nflow_blocks:source.Clock>)[Clock];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [1.1.0], [Frequency en rad\/s (nflow-3).],
  [2.0.0], [Bias, SineType ('Sample based' : Samples, Offset) et SampleTime.],
)

// Auteur: Allan CORNET

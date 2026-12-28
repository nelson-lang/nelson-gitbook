#import "nelson_help.typ": *

= Blocs NFlow

Le module nflow\_blocks fournit les blocs de simulation utilisés par NFlow, avec leurs ports, paramètres, phases et comportements à l'exécution.

 NFlow est actuellement publié en version #strong[1.0.0-beta.1]; : fonctionnel et testé, mais les détails de ses interfaces et de son format de fichier peuvent encore évoluer selon les retours.

== Functions

- #nlink(<nflow_blocks:block_names>)[block\_names]: Correspondance entre les anciens et les nouveaux noms de types de blocs.

== Electrical (acausal)

Blocs acausals (physiques) a broches non dirigées, simules nativement par le moteur différentiel-algébrique.

=== Functions

- #nlink(<nflow_blocks:acausal_electrical.CCC>)[CCC]: Source de courant commandée en courant : i\_pn \= gain i\_cp (la branche de mesure cp-cn est un court-circuit).
- #nlink(<nflow_blocks:acausal_electrical.CCV>)[CCV]: Source de tension commandée en courant : v\_pn \= gain i\_cp (la branche de mesure cp-cn est un court-circuit).
- #nlink(<nflow_blocks:acausal_electrical.Capacitor>)[Capacitor]: Condensateur linéaire idéal : i \= C dv\/dt.
- #nlink(<nflow_blocks:acausal_electrical.Conductor>)[Conductor]: Conducteur linéaire idéal : i \= G (v\_p - v\_n).
- #nlink(<nflow_blocks:acausal_electrical.ConstantCurrent>)[ConstantCurrent]: Source de courant constant : le courant I circule de p vers n.
- #nlink(<nflow_blocks:acausal_electrical.ConstantVoltage>)[ConstantVoltage]: Source de tension constante : v\_p - v\_n \= V.
- #nlink(<nflow_blocks:acausal_electrical.CurrentSensor>)[CurrentSensor]: Mesure le courant de branche de p vers n (amperemetre idéal).
- #nlink(<nflow_blocks:acausal_electrical.Diode>)[Diode]: Diode exponentielle (Shockley) : i \= Is (exp(vd\/Vt) - 1).
- #nlink(<nflow_blocks:acausal_electrical.ExpSineCurrent>)[ExpSineCurrent]: Source de courant sinusoidal amorti exponentiellement.
- #nlink(<nflow_blocks:acausal_electrical.ExpSineVoltage>)[ExpSineVoltage]: Source de tension sinusoidale amortie exponentiellement.
- #nlink(<nflow_blocks:acausal_electrical.Ground>)[Ground]: Noeud de référence (0 V) pour un îlot électrique.
- #nlink(<nflow_blocks:acausal_electrical.Gyrator>)[Gyrator]: Gyrateur : i1 \= G2 v2, i2 \= -G1 v1 (transducteur across\<-\>through).
- #nlink(<nflow_blocks:acausal_electrical.HeatingResistor>)[HeatingResistor]: Résistance qui dissipe sa puissance P \= v^2 \/ R sous forme de chaleur dans un port thermique.
- #nlink(<nflow_blocks:acausal_electrical.IdealDiode>)[IdealDiode]: Diode idéale commutant a la tension de coude Vknee : bloquée en dessous (conductance de fuite Goff), passante au-dessus (résistance Ron en série avec Vknee) ; le changement de mode est un événement.
- #nlink(<nflow_blocks:acausal_electrical.IdealOpAmp>)[IdealOpAmp]: Amplificateur operationnel idéal (nullor) : court-circuit virtuel e\_+ \= e\_-, courant de sortie libre.
- #nlink(<nflow_blocks:acausal_electrical.IdealSwitch>)[IdealSwitch]: Interrupteur idéal : commande \> 0.5 -\> court-circuit fermé, sinon ouvert (i \= 0).
- #nlink(<nflow_blocks:acausal_electrical.IdealTransformer>)[IdealTransformer]: Transformateur idéal : v1 \= n v2, i2 \= -n i1 (structurel, sans stockage d état).
- #nlink(<nflow_blocks:acausal_electrical.Idle>)[Idle]: Branche ouverte idéale : i \= 0 (tension de branche libre).
- #nlink(<nflow_blocks:acausal_electrical.Inductor>)[Inductor]: Inductance linéaire idéale : v \= L di\/dt.
- #nlink(<nflow_blocks:acausal_electrical.NMOS>)[NMOS]: MOSFET a canal N (loi quadratique) : broches de drain, de grille et de source.
- #nlink(<nflow_blocks:acausal_electrical.NPN>)[NPN]: Transistor bipolaire NPN (Ebers-Moll) : broches de collecteur, de base et d emetteur.
- #nlink(<nflow_blocks:acausal_electrical.PMOS>)[PMOS]: MOSFET a canal P (loi quadratique) : broches drain, grille et source.
- #nlink(<nflow_blocks:acausal_electrical.PNP>)[PNP]: Transistor bipolaire PNP (Ebers-Moll) : broches collecteur, base et emetteur.
- #nlink(<nflow_blocks:acausal_electrical.PotentialSensor>)[PotentialSensor]: Mesure le potentiel absolu du noeud.
- #nlink(<nflow_blocks:acausal_electrical.RampCurrent>)[RampCurrent]: Source de courant en rampe : i \= Slope (t - StartTime) pour t \>\= StartTime, sinon 0.
- #nlink(<nflow_blocks:acausal_electrical.RampVoltage>)[RampVoltage]: Source de tension en rampe : v \= Slope (t - StartTime) pour t \>\= StartTime, sinon 0.
- #nlink(<nflow_blocks:acausal_electrical.Resistor>)[Resistor]: Résistance linéaire idéale : i \= (v\_p - v\_n) \/ R.
- #nlink(<nflow_blocks:acausal_electrical.Short>)[Short]: Court-circuit idéal : e\_p \= e\_n (courant de branche libre).
- #nlink(<nflow_blocks:acausal_electrical.SignalCurrent>)[SignalCurrent]: Source de courant pilotée par le signal d entrée.
- #nlink(<nflow_blocks:acausal_electrical.SignalVoltage>)[SignalVoltage]: Source de tension pilotée par le signal d entrée.
- #nlink(<nflow_blocks:acausal_electrical.SineCurrent>)[SineCurrent]: Source de courant sinusoidale : i \= Amplitude sin(2 pi Frequency t + Phase).
- #nlink(<nflow_blocks:acausal_electrical.SineVoltage>)[SineVoltage]: Source de tension sinusoidale : v \= Amplitude sin(2 pi Frequency t + Phase).
- #nlink(<nflow_blocks:acausal_electrical.TrapezoidCurrent>)[TrapezoidCurrent]: Source de courant trapézoïdale (montée \/ maintien \/ descente continus).
- #nlink(<nflow_blocks:acausal_electrical.TrapezoidVoltage>)[TrapezoidVoltage]: Source de tension trapézoïdale (montée \/ maintien \/ descente continus).
- #nlink(<nflow_blocks:acausal_electrical.VCC>)[VCC]: Source de courant commandée en tension : i \= gain (v\_cp - v\_cn).
- #nlink(<nflow_blocks:acausal_electrical.VCV>)[VCV]: Source de tension commandée en tension : v\_pn \= gain (v\_cp - v\_cn).
- #nlink(<nflow_blocks:acausal_electrical.VariableCapacitor>)[VariableCapacitor]: Condensateur dont la capacité C est définie par un signal (formulation exacte en charge Q).
- #nlink(<nflow_blocks:acausal_electrical.VariableConductor>)[VariableConductor]: Conducteur dont la conductance G est définie par le signal d entrée.
- #nlink(<nflow_blocks:acausal_electrical.VariableInductor>)[VariableInductor]: Bobine dont l inductance L est définie par un signal (formulation exacte en flux phi).
- #nlink(<nflow_blocks:acausal_electrical.VariableResistor>)[VariableResistor]: Résistance dont la résistance R est définie par le signal d entrée.
- #nlink(<nflow_blocks:acausal_electrical.VoltageSensor>)[VoltageSensor]: Mesure la tension v\_p - v\_n (idéale, sans charge).
- #nlink(<nflow_blocks:acausal_electrical.ZDiode>)[ZDiode]: Diode Zener : conduction directe de Shockley plus claquage inverse a -Vz.

== Planar (acausal)

Blocs acausals (physiques) a broches non dirigées, simules nativement par le moteur différentiel-algébrique.

=== Functions

- #nlink(<nflow_blocks:acausal_planar.PlanarAccelerationSensor>)[PlanarAccelerationSensor]: Accélération absolue du corps au repère a selon l axe choisi (x, y) ou l accélération angulaire (alpha).
- #nlink(<nflow_blocks:acausal_planar.PlanarBody>)[PlanarBody]: Corps rigide : masse m, inertie centrale I ; six états (xc, yc, phi, vx, vy, w). Les reperes nommés sont des décalages fixes au corps par rapport au centre de masse.
- #nlink(<nflow_blocks:acausal_planar.PlanarDamper>)[PlanarDamper]: Amortisseur linéaire 2D entre les points aux reperes a et b : F \= -d dv.
- #nlink(<nflow_blocks:acausal_planar.PlanarDistance>)[PlanarDistance]: Tige rigide : maintient une distance fixe L entre les points aux reperes a et b.
- #nlink(<nflow_blocks:acausal_planar.PlanarDistanceSensor>)[PlanarDistanceSensor]: Distance entre les points aux reperes a et b.
- #nlink(<nflow_blocks:acausal_planar.PlanarFixed>)[PlanarFixed]: Repère rigidement fixe au point monde (x, y).
- #nlink(<nflow_blocks:acausal_planar.PlanarForce>)[PlanarForce]: Force externe du monde (fx, fy) appliquée au point du repère a (ajoute un couple lorsqu elle est décalée du centre de masse).
- #nlink(<nflow_blocks:acausal_planar.PlanarPointMass>)[PlanarPointMass]: Masse ponctuelle (sans orientation) : quatre états (xc, yc, vx, vy) ; attachez les liaisons a son point.
- #nlink(<nflow_blocks:acausal_planar.PlanarPositionSensor>)[PlanarPositionSensor]: Position absolue du point du repère a selon l axe choisi (x, y) ou l angle du corps (phi).
- #nlink(<nflow_blocks:acausal_planar.PlanarPrismatic>)[PlanarPrismatic]: Liaison prismatique : le repère b glisse selon l axe monde (dx, dy) passant par le repère a, rotation relative bloquée.
- #nlink(<nflow_blocks:acausal_planar.PlanarRelPositionSensor>)[PlanarRelPositionSensor]: Position relative du point du repère à moins le point du repère b selon l axe choisi (x, y).
- #nlink(<nflow_blocks:acausal_planar.PlanarRelativeTorque>)[PlanarRelativeTorque]: Couple d actionneur : +tau sur le corps au repère a, -tau sur le corps au repère b (entraîne une liaison).
- #nlink(<nflow_blocks:acausal_planar.PlanarRevolute>)[PlanarRevolute]: Liaison pivot (rotoide) : les reperes a et b partagent la position, rotation relative libre.
- #nlink(<nflow_blocks:acausal_planar.PlanarRollingWheel>)[PlanarRollingWheel]: La roue au repère a roule sans glisser sur la ligne de surface fixe (px,py)+(dx,dy), en restant a la hauteur radius.
- #nlink(<nflow_blocks:acausal_planar.PlanarSpring>)[PlanarSpring]: Ressort linéaire 2D entre les points aux reperes a et b : F \= -c dr.
- #nlink(<nflow_blocks:acausal_planar.PlanarSpringDamper>)[PlanarSpringDamper]: Ressort-amortisseur linéaire 2D entre les points aux reperes a et b : F \= -(c dr + d dv).
- #nlink(<nflow_blocks:acausal_planar.PlanarTorque>)[PlanarTorque]: Couple externe tau applique au corps au repère a.
- #nlink(<nflow_blocks:acausal_planar.PlanarVelocitySensor>)[PlanarVelocitySensor]: Vitesse absolue du point du repère a selon l axe choisi (x, y) ou la vitesse angulaire (omega).
- #nlink(<nflow_blocks:acausal_planar.PlanarWorld>)[PlanarWorld]: Monde inertiel avec gravité uniforme (bas \= -y) ; fournit un repère fixe a l origine.

== Rotational (acausal)

Blocs acausals (physiques) a broches non dirigées, simules nativement par le moteur différentiel-algébrique.

=== Functions

- #nlink(<nflow_blocks:acausal_rotational.AngleSensor>)[AngleSensor]: Mesure l angle absolu d une bride.
- #nlink(<nflow_blocks:acausal_rotational.BearingFriction>)[BearingFriction]: Frottement de palier regularise (sans événement) : tau \= -tau\_c tanh(w \/ w\_eps).
- #nlink(<nflow_blocks:acausal_rotational.Clutch>)[Clutch]: Embrayage rotatif (adherence-glissement sans événement) : tau \= tau\_max tanh((w\_a - w\_b) \/ w\_eps) réduit le glissement vers une vitesse commune.
- #nlink(<nflow_blocks:acausal_rotational.ConstantRotSpeed>)[ConstantRotSpeed]: Mouvement impose : la bride tourne a une vitesse angulaire constante w.
- #nlink(<nflow_blocks:acausal_rotational.ConstantTorque>)[ConstantTorque]: Couple constant sur une bride.
- #nlink(<nflow_blocks:acausal_rotational.EMF>)[EMF]: Convertisseur électromécanique (moteur\/générateur) : force contre-électromotrice v \= k w, couple tau \= k i.
- #nlink(<nflow_blocks:acausal_rotational.ElastoBacklash>)[ElastoBacklash]: Jeu rotatif : couple élastique avec une zone morte de jeu total b.
- #nlink(<nflow_blocks:acausal_rotational.ExpSineTorque>)[ExpSineTorque]: Couple sinusoidal amorti exponentiellement sur une bride.
- #nlink(<nflow_blocks:acausal_rotational.Freewheel>)[Freewheel]: Embrayage unidirectionnel : accouple la bride a a b uniquement tant que a dépasse b (roue libre sinon).
- #nlink(<nflow_blocks:acausal_rotational.IdealGear>)[IdealGear]: Engrenage idéal phi\_a \= ratio phi\_b (fusion structurelle de noeuds, inertie repliée).
- #nlink(<nflow_blocks:acausal_rotational.Inertia>)[Inertia]: Inertie en rotation : J dw\/dt \= tau\_net.
- #nlink(<nflow_blocks:acausal_rotational.LinearSpeedDependentTorque>)[LinearSpeedDependentTorque]: Résistance proportionnelle à la vitesse par rapport au bâti : tau \= -d w.
- #nlink(<nflow_blocks:acausal_rotational.QuadraticSpeedDependentTorque>)[QuadraticSpeedDependentTorque]: Résistance quadratique (traînée) par rapport au bâti : tau \= -d w |w|.
- #nlink(<nflow_blocks:acausal_rotational.RampTorque>)[RampTorque]: Couple en rampe sur une bride : tau \= Slope (t - StartTime) pour t \>\= StartTime, sinon 0.
- #nlink(<nflow_blocks:acausal_rotational.RelAngleSensor>)[RelAngleSensor]: Mesure l angle relatif phi\_a - phi\_b entre deux brides.
- #nlink(<nflow_blocks:acausal_rotational.RelRotSpeedSensor>)[RelRotSpeedSensor]: Mesure la vitesse angulaire relative w\_a - w\_b entre deux brides.
- #nlink(<nflow_blocks:acausal_rotational.RotAccelerate>)[RotAccelerate]: Mouvement impose : l accélération angulaire de la bride suit le signal d entrée.
- #nlink(<nflow_blocks:acausal_rotational.RotBrake>)[RotBrake]: Frein rotatif actionne par signal par rapport au bâti : l entrée fixe le couple de freinage maximal.
- #nlink(<nflow_blocks:acausal_rotational.RotDamper>)[RotDamper]: Amortisseur en rotation : tau \= d (w\_a - w\_b).
- #nlink(<nflow_blocks:acausal_rotational.RotFixed>)[RotFixed]: Bride fixée a un angle impose phi0.
- #nlink(<nflow_blocks:acausal_rotational.RotSpeed>)[RotSpeed]: Mouvement impose : la vitesse angulaire de la bride suit le signal d entrée.
- #nlink(<nflow_blocks:acausal_rotational.RotSpeedSensor>)[RotSpeedSensor]: Mesure la vitesse angulaire absolue d une bride.
- #nlink(<nflow_blocks:acausal_rotational.RotSpring>)[RotSpring]: Ressort en rotation : tau \= c (phi\_a - phi\_b).
- #nlink(<nflow_blocks:acausal_rotational.RotSpringDamper>)[RotSpringDamper]: Ressort et amortisseur en rotation en parallèle : tau \= c (phi\_a - phi\_b) + d (w\_a - w\_b).
- #nlink(<nflow_blocks:acausal_rotational.SineTorque>)[SineTorque]: Couple sinusoidal sur une bride : tau \= Amplitude sin(2 pi Frequency t + Phase).
- #nlink(<nflow_blocks:acausal_rotational.Torque>)[Torque]: Couple externe sur une bride, piloté par le signal d entrée.
- #nlink(<nflow_blocks:acausal_rotational.Torque2>)[Torque2]: Couple égal et oppose entre deux brides : +tau sur a, -tau sur b (piloté par signal).
- #nlink(<nflow_blocks:acausal_rotational.TrapezoidTorque>)[TrapezoidTorque]: Couple trapezoidal sur une bride (montée \/ maintien \/ descente continues).

== Thermal (acausal)

Blocs acausals (physiques) a broches non dirigées, simules nativement par le moteur différentiel-algébrique.

=== Functions

- #nlink(<nflow_blocks:acausal_thermal.BodyRadiation>)[BodyRadiation]: Rayonnement (Stefan-Boltzmann) : Q\_flow \= Gr (T\_a^4 - T\_b^4).
- #nlink(<nflow_blocks:acausal_thermal.Convection>)[Convection]: Convection : Q\_flow \= Gc (T\_a - T\_b) avec un coefficient Gc piloté par signal.
- #nlink(<nflow_blocks:acausal_thermal.ConvectiveResistor>)[ConvectiveResistor]: Résistance convective : Q\_flow \= (T\_a - T\_b) \/ Rc avec un Rc piloté par signal.
- #nlink(<nflow_blocks:acausal_thermal.FixedHeatFlow>)[FixedHeatFlow]: Flux thermique constant Q dans le port connecté.
- #nlink(<nflow_blocks:acausal_thermal.FixedTemperature>)[FixedTemperature]: Frontière a une température fixe T.
- #nlink(<nflow_blocks:acausal_thermal.HeatCapacitor>)[HeatCapacitor]: Capacité thermique concentrée : C dT\/dt \= Q\_flow (port référence a 0).
- #nlink(<nflow_blocks:acausal_thermal.HeatFlowSensor>)[HeatFlowSensor]: Mesure le flux thermique à travers la connexion.
- #nlink(<nflow_blocks:acausal_thermal.PrescribedHeatFlow>)[PrescribedHeatFlow]: Flux thermique dans le port piloté par le signal d entrée.
- #nlink(<nflow_blocks:acausal_thermal.PrescribedTemperature>)[PrescribedTemperature]: Frontière de température pilotée par le signal d entrée.
- #nlink(<nflow_blocks:acausal_thermal.RelTemperatureSensor>)[RelTemperatureSensor]: Mesure la différence de température T\_a - T\_b.
- #nlink(<nflow_blocks:acausal_thermal.TemperatureSensor>)[TemperatureSensor]: Mesure la température absolue d un port.
- #nlink(<nflow_blocks:acausal_thermal.ThermalConductor>)[ThermalConductor]: Conducteur thermique : Q\_flow \= G (T\_a - T\_b).
- #nlink(<nflow_blocks:acausal_thermal.ThermalResistor>)[ThermalResistor]: Résistance thermique : Q\_flow \= (T\_a - T\_b) \/ R.

== Translational (acausal)

Blocs acausals (physiques) a broches non dirigées, simules nativement par le moteur différentiel-algébrique.

=== Functions

- #nlink(<nflow_blocks:acausal_translational.Accelerate>)[Accelerate]: Mouvement impose : l accélération de la bride suit le signal d entrée.
- #nlink(<nflow_blocks:acausal_translational.Brake>)[Brake]: Frein a friction actionne par signal vers la masse : l entrée fixe la force de freinage maximale.
- #nlink(<nflow_blocks:acausal_translational.ConstantForce>)[ConstantForce]: Force constante sur une bride.
- #nlink(<nflow_blocks:acausal_translational.ConstantSpeed>)[ConstantSpeed]: Mouvement impose : la bride se déplace a une vitesse constante v.
- #nlink(<nflow_blocks:acausal_translational.Damper>)[Damper]: Amortisseur linéaire en translation : F \= d (v\_a - v\_b).
- #nlink(<nflow_blocks:acausal_translational.ElastoGap>)[ElastoGap]: Ressort-amortisseur de contact unilateral : agit uniquement lorsque le jeu est fermé (s\_rel \< s\_rel0).
- #nlink(<nflow_blocks:acausal_translational.ExpSineForce>)[ExpSineForce]: Force sinusoidale amortie exponentiellement sur une bride.
- #nlink(<nflow_blocks:acausal_translational.Fixed>)[Fixed]: Bride fixée a une position imposée s0.
- #nlink(<nflow_blocks:acausal_translational.Force>)[Force]: Force externe sur une bride, pilotée par le signal d entrée.
- #nlink(<nflow_blocks:acausal_translational.Force2>)[Force2]: Force égale et opposée entre deux brides : +F sur a, -F sur b (pilotée par signal).
- #nlink(<nflow_blocks:acausal_translational.Friction>)[Friction]: Frottement de Coulomb regularise (sans événement) : F \= -Fc tanh(v \/ vEps).
- #nlink(<nflow_blocks:acausal_translational.Lever>)[Lever]: Levier (petit angle) : s\_a \= ratio s\_b, le rapport de bras (fusion structurelle).
- #nlink(<nflow_blocks:acausal_translational.LinearSpeedDependentForce>)[LinearSpeedDependentForce]: Résistance proportionnelle à la vitesse vers la masse : F \= -d v.
- #nlink(<nflow_blocks:acausal_translational.Mass>)[Mass]: Masse coulissante avec inertie : m dv\/dt \= F\_net.
- #nlink(<nflow_blocks:acausal_translational.MassWithWeight>)[MassWithWeight]: Masse coulissante sous gravité : m dv\/dt \= F\_net - m g (se developpe en Mass + ConstantForce).
- #nlink(<nflow_blocks:acausal_translational.PositionSensor>)[PositionSensor]: Mesure la position absolue d une bride.
- #nlink(<nflow_blocks:acausal_translational.Pulley>)[Pulley]: Poulie idéale : s\_a \= ratio s\_b (fusion structurelle ; ratio \= rapport des rayons).
- #nlink(<nflow_blocks:acausal_translational.QuadraticSpeedDependentForce>)[QuadraticSpeedDependentForce]: Résistance quadratique (traînée) vers la masse : F \= -d v |v|.
- #nlink(<nflow_blocks:acausal_translational.RampForce>)[RampForce]: Force en rampe sur une bride : F \= Slope (t - StartTime) pour t \>\= StartTime, sinon 0.
- #nlink(<nflow_blocks:acausal_translational.RelPositionSensor>)[RelPositionSensor]: Mesure la position relative s\_a - s\_b entre deux brides.
- #nlink(<nflow_blocks:acausal_translational.RelSpeedSensor>)[RelSpeedSensor]: Mesure la vitesse relative v\_a - v\_b entre deux brides.
- #nlink(<nflow_blocks:acausal_translational.Rod>)[Rod]: Tige rigide sans masse : s\_a \= s\_b (fusion structurelle ; ratio par défaut 1).
- #nlink(<nflow_blocks:acausal_translational.SineForce>)[SineForce]: Force sinusoidale sur une bride : F \= Amplitude sin(2 pi Frequency t + Phase).
- #nlink(<nflow_blocks:acausal_translational.SlidingMass>)[SlidingMass]: Masse coulissante de longueur L : m dv\/dt \= F\_net (L est géométrique, n affecte pas la dynamique).
- #nlink(<nflow_blocks:acausal_translational.Speed>)[Speed]: Mouvement impose : la vitesse de la bride suit le signal d entrée.
- #nlink(<nflow_blocks:acausal_translational.SpeedSensor>)[SpeedSensor]: Mesure la vitesse absolue d une bride.
- #nlink(<nflow_blocks:acausal_translational.Spring>)[Spring]: Ressort linéaire en translation : F \= k (s\_a - s\_b).
- #nlink(<nflow_blocks:acausal_translational.SpringDamper>)[SpringDamper]: Ressort et amortisseur en parallèle : F \= k (s\_a - s\_b) + d (v\_a - v\_b).
- #nlink(<nflow_blocks:acausal_translational.TranslationalEMF>)[TranslationalEMF]: Convertisseur électromécanique linéaire : force contre-électromotrice v \= k v\_flange, force F \= k i.
- #nlink(<nflow_blocks:acausal_translational.TrapezoidForce>)[TrapezoidForce]: Force trapézoïdale sur une bride (montée \/ maintien \/ descente en rampe continue).

== Blocs continus

Blocs continus avec état, mis à jour avec le pas de simulation.

=== Functions

- #nlink(<nflow_blocks:continuous.Derivative>)[Derivative]: Estime la dérivée temporelle d une entrée.
- #nlink(<nflow_blocks:continuous.Integrator>)[Integrator]: Intègre l entrée dans le temps avec bornes optionnelles.
- #nlink(<nflow_blocks:continuous.PID1dof>)[PID1dof]: Le contrôleur PID du standard de fait, en temps continu ou discret, avec limites de sortie et anti-windup.
- #nlink(<nflow_blocks:continuous.StateSpace>)[StateSpace]: Implémente un modèle d état continu scalaire.
- #nlink(<nflow_blocks:continuous.TransferFcn>)[TransferFcn]: Implémente une approximation de fonction de transfert continue.
- #nlink(<nflow_blocks:continuous.TransportDelay>)[TransportDelay]: Retarde un signal avec un tampon circulaire.
- #nlink(<nflow_blocks:continuous.ZeroPole>)[ZeroPole]: Fonction de transfert continue donnée par ses zéros, ses pôles et son gain.
- #nlink(<nflow_blocks:continuous.constraint>)[constraint]: État algébrique (différentiel-algébrique) résolu par le solveur DAE.
- #nlink(<nflow_blocks:continuous.hpf>)[hpf]: Applique un filtre passe-haut du premier ordre.
- #nlink(<nflow_blocks:continuous.lpf>)[lpf]: Applique un filtre passe-bas du premier ordre.

== Blocs tableau de bord

Widgets interactifs de tableau de bord liés aux signaux et paramètres pour observer ou piloter un modèle en cours d exécution.

=== Functions

- #nlink(<nflow_blocks:dashboard.CallbackButton>)[CallbackButton]: Exécute un rappel et écrit une valeur lorsqu on clique.
- #nlink(<nflow_blocks:dashboard.CheckBox>)[CheckBox]: Bascule un paramètre lié entre deux valeurs via une case a cocher.
- #nlink(<nflow_blocks:dashboard.ComboBox>)[ComboBox]: Sélectionne une valeur parmi une liste déroulante.
- #nlink(<nflow_blocks:dashboard.DashboardDisplay>)[DashboardDisplay]: Affiche la valeur courante d un signal lié sous forme de texte.
- #nlink(<nflow_blocks:dashboard.DashboardScope>)[DashboardScope]: Trace les signaux liés en fonction du temps de simulation.
- #nlink(<nflow_blocks:dashboard.Edit>)[Edit]: Permet de saisir une valeur écrite dans un paramètre lié.
- #nlink(<nflow_blocks:dashboard.Gauge>)[Gauge]: Affiche un signal lié sous forme d aiguille sur un cadran circulaire.
- #nlink(<nflow_blocks:dashboard.HalfGauge>)[HalfGauge]: Affiche un signal lié sur un cadran semi-circulaire de 180 degrés.
- #nlink(<nflow_blocks:dashboard.Knob>)[Knob]: Définit un paramètre lié en tournant un bouton rotatif.
- #nlink(<nflow_blocks:dashboard.Lamp>)[Lamp]: Affiche un voyant colore qui change selon un signal lié.
- #nlink(<nflow_blocks:dashboard.LinearGauge>)[LinearGauge]: Affiche un signal lié sur une échelle linéaire droite.
- #nlink(<nflow_blocks:dashboard.MultiStateImage>)[MultiStateImage]: Affiche une image parmi plusieurs selon un signal lié.
- #nlink(<nflow_blocks:dashboard.PushButton>)[PushButton]: Écrit une valeur dans un paramètre lié lorsqu on l actionne.
- #nlink(<nflow_blocks:dashboard.QuarterGauge>)[QuarterGauge]: Affiche un signal lié sur un cadran en quart de cercle de 90 degrés.
- #nlink(<nflow_blocks:dashboard.RadioButton>)[RadioButton]: Sélectionne une valeur parmi un groupe de boutons radio.
- #nlink(<nflow_blocks:dashboard.RockerSwitch>)[RockerSwitch]: Bascule un paramètre lié entre deux états via un interrupteur a bascule.
- #nlink(<nflow_blocks:dashboard.RotarySwitch>)[RotarySwitch]: Sélectionne un état parmi plusieurs via un sélecteur rotatif.
- #nlink(<nflow_blocks:dashboard.Slider>)[Slider]: Définit un paramètre lié en deplacant un curseur linéaire.
- #nlink(<nflow_blocks:dashboard.SliderSwitch>)[SliderSwitch]: Bascule un paramètre lié entre deux états via un interrupteur coulissant.
- #nlink(<nflow_blocks:dashboard.ToggleSwitch>)[ToggleSwitch]: Bascule un paramètre lié entre deux états via un interrupteur a levier.

== Blocs discrets

Blocs echantillonnes qui stockent des valeurs, historiques ou états discrets.

=== Functions

- #nlink(<nflow_blocks:discrete.Delay>)[Delay]: Retarde un signal échantillonné d’un nombre entier d’échantillons.
- #nlink(<nflow_blocks:discrete.DetectChange>)[DetectChange]: Sort 1 à tout pas ou l entrée diffère du pas précédent.
- #nlink(<nflow_blocks:discrete.DetectDecrease>)[DetectDecrease]: Sort 1 quand l entrée diminue strictement par rapport au pas précédent.
- #nlink(<nflow_blocks:discrete.DetectFallNegative>)[DetectFallNegative]: Sort 1 au pas ou l entrée passe de \>\= 0 a \< 0.
- #nlink(<nflow_blocks:discrete.DetectIncrease>)[DetectIncrease]: Sort 1 quand l entrée augmente strictement par rapport au pas précédent.
- #nlink(<nflow_blocks:discrete.DetectRisePositive>)[DetectRisePositive]: Sort 1 au pas ou l entrée passe de \<\= 0 a \> 0.
- #nlink(<nflow_blocks:discrete.Difference>)[Difference]: Produit la différence avec l entrée précédente.
- #nlink(<nflow_blocks:discrete.DiscreteDerivative>)[DiscreteDerivative]: Dérivée en temps discret : y(k) \= K u(k)\/Ts - K u(k-1)\/Ts.
- #nlink(<nflow_blocks:discrete.DiscreteFilter>)[DiscreteFilter]: Filtre discret dont le numérateur et le dénominateur sont en puissances croissantes de z^-1.
- #nlink(<nflow_blocks:discrete.DiscreteFir>)[DiscreteFir]: Filtre à réponse impulsionnelle finie : y(k) \= h0 u(k) + h1 u(k-1) + ... + hn u(k-n).
- #nlink(<nflow_blocks:discrete.DiscreteIntegrator>)[DiscreteIntegrator]: Intègre ou accumule un signal en temps discret.
- #nlink(<nflow_blocks:discrete.DiscreteStateSpace>)[DiscreteStateSpace]: Implémente un modèle d état discret scalaire.
- #nlink(<nflow_blocks:discrete.DiscreteTransferFcn>)[DiscreteTransferFcn]: Implémente une fonction de transfert discrète.
- #nlink(<nflow_blocks:discrete.DiscreteZeroPole>)[DiscreteZeroPole]: Fonction de transfert discrète donnée par ses zéros, ses pôles et son gain.
- #nlink(<nflow_blocks:discrete.Memory>)[Memory]: Produit son entrée du pas majeur précédent.
- #nlink(<nflow_blocks:discrete.RateTransition>)[RateTransition]: Rééchantillonne un signal à son propre pas d'échantillonnage (bloqueur d'ordre zéro).
- #nlink(<nflow_blocks:discrete.TappedDelayLine>)[TappedDelayLine]: Sort les N derniers échantillons d’un signal scalaire sous forme de vecteur.
- #nlink(<nflow_blocks:discrete.UnitDelay>)[UnitDelay]: Retarde l entrée d une mise à jour.
- #nlink(<nflow_blocks:discrete.ZeroOrderHold>)[ZeroOrderHold]: Échantillonne une entrée et conserve la dernière valeur.
- #nlink(<nflow_blocks:discrete.foh>)[foh]: Maintien d ordre un pour valeurs d entrée échantillonnées.

== Blocs FMI et Modelica

Blocs pour importer, exécuter ou compiler des unités de simulation et des modèles.

=== Functions

- #nlink(<nflow_blocks:fmi.fmu>)[fmu]: Exécute une FMU de co-simulation dans un diagramme NFlow.
- #nlink(<nflow_blocks:fmi.fmuMe>)[fmuMe]: Intègre une FMU d'échange de modèle avec le solveur NFlow.
- #nlink(<nflow_blocks:fmi.modelica>)[modelica]: Compile un modèle Modelica et l'utilise comme bloc NFlow.

== Blocs logiques

Blocs booléens et de comparaison pour signaux numériques.

=== Functions

- #nlink(<nflow_blocks:logic.ArithShift>)[ArithShift]: Décalage arithmétique de bits à gauche\/droite de ShiftNumber (64 bits signes).
- #nlink(<nflow_blocks:logic.BitClear>)[BitClear]: Met à 0 le bit a la position BitIndex de l entrée entière.
- #nlink(<nflow_blocks:logic.BitSet>)[BitSet]: Met à 1 le bit a la position BitIndex de l entrée entière.
- #nlink(<nflow_blocks:logic.BitwiseOperator>)[BitwiseOperator]: AND\/OR\/XOR\/NAND\/NOR\/NOT bit-a-bit de l entrée avec un BitMask constant.
- #nlink(<nflow_blocks:logic.CombinatorialLogic>)[CombinatorialLogic]: Recherche par table de vérité : un vecteur d entrée de N bits indexe une TruthTable de 2^N entrées.
- #nlink(<nflow_blocks:logic.CompareToConstant>)[CompareToConstant]: Compare une entrée à une constante.
- #nlink(<nflow_blocks:logic.CompareToZero>)[CompareToZero]: Compare une entrée à zéro.
- #nlink(<nflow_blocks:logic.ExtractBits>)[ExtractBits]: Extrait NumBitsToExtract bits à partir de StartBit, alignés à droite.
- #nlink(<nflow_blocks:logic.If>)[If]: Sélectionne une sortie d'action à partir d'une expression booléenne sur les entrées.
- #nlink(<nflow_blocks:logic.IntervalTest>)[IntervalTest]: Sort 1 quand l entrée est dans \[LowerLimit, UpperLimit\], sinon 0.
- #nlink(<nflow_blocks:logic.IntervalTestDynamic>)[IntervalTestDynamic]: Comme IntervalTest mais les bornes proviennent des ports d entrée (lo, u, up).
- #nlink(<nflow_blocks:logic.Logic>)[Logic]: AND\/OR\/NAND\/NOR\/XOR\/NXOR\/NOT logique configurable des entrées.
- #nlink(<nflow_blocks:logic.RelationalOperator>)[RelationalOperator]: Compare deux signaux d entrée.
- #nlink(<nflow_blocks:logic.SwitchCase>)[SwitchCase]: Aiguille un contrôle entier vers l'une de plusieurs sorties d'action.

== Tables de consultation

Blocs de tables de consultation interpolées et directes (1-D, 2-D, n-D et directe).

=== Functions

- #nlink(<nflow_blocks:lookup.Interpolation_n-D>)[Interpolation\_n-D]: Interpole une Table statique à partir du couple \[k, f\] issu d'un PreLookup.
- #nlink(<nflow_blocks:lookup.LookupNDDirect>)[LookupNDDirect]: Table de consultation directe (n-D) sans interpolation.
- #nlink(<nflow_blocks:lookup.LookupTableDynamic>)[LookupTableDynamic]: Recherche 1-D interpolée dont les breakpoints et la table sont pris sur les ports d entrée.
- #nlink(<nflow_blocks:lookup.Lookup_n-D>)[Lookup\_n-D]: Table de consultation n-D : interpolation d'une table statique en une coordonnée par dimension.
- #nlink(<nflow_blocks:lookup.PreLookup>)[PreLookup]: Calcule l indice d intervalle k et la fraction f pour une recherche de breakpoints partagée.

== Blocs mathématiques

Opérations mathématiques scalaires algébriques.

=== Functions

- #nlink(<nflow_blocks:math.Abs>)[Abs]: Produit la valeur absolue de son entrée.
- #nlink(<nflow_blocks:math.Bias>)[Bias]: Ajoute un biais constant a l entrée.
- #nlink(<nflow_blocks:math.Cart2Polar>)[Cart2Polar]: Convertit des coordonnées cartésiennes en coordonnées polaires.
- #nlink(<nflow_blocks:math.ComplexToMagnitudeAngle>)[ComplexToMagnitudeAngle]: Émet le module et l’angle d’un signal complexe.
- #nlink(<nflow_blocks:math.ComplexToRealImag>)[ComplexToRealImag]: Sépare un signal complexe en sorties réelle et imaginaire.
- #nlink(<nflow_blocks:math.DotProduct>)[DotProduct]: Produit scalaire de deux vecteurs d entrée.
- #nlink(<nflow_blocks:math.Gain>)[Gain]: Multiplie l entrée par un gain scalaire ou vectoriel, élément par élément.
- #nlink(<nflow_blocks:math.MagnitudeAngleToComplex>)[MagnitudeAngleToComplex]: Construit un signal complexe à partir d’entrées module et angle.
- #nlink(<nflow_blocks:math.Math>)[Math]: Fonction mathématique de l’entrée.
- #nlink(<nflow_blocks:math.MinMax>)[MinMax]: Minimum ou maximum des entrées, ou des éléments d'une entrée.
- #nlink(<nflow_blocks:math.Polar2Cart>)[Polar2Cart]: Convertit des coordonnées polaires en coordonnées cartésiennes.
- #nlink(<nflow_blocks:math.Polyval>)[Polyval]: Évalue un polynôme de Coefficients constants (puissance la plus haute d abord).
- #nlink(<nflow_blocks:math.Product>)[Product]: Multiplie les entrées connectées.
- #nlink(<nflow_blocks:math.RealImagToComplex>)[RealImagToComplex]: Construit un signal complexe à partir d’entrées réelle et imaginaire.
- #nlink(<nflow_blocks:math.Rounding>)[Rounding]: Arrondit l’entrée à une valeur entière.
- #nlink(<nflow_blocks:math.Signum>)[Signum]: Signe de l’entrée (-1, 0 ou +1).
- #nlink(<nflow_blocks:math.Sqrt>)[Sqrt]: Famille de racines carrées de l’entrée.
- #nlink(<nflow_blocks:math.Sum>)[Sum]: Additionne les entrées connectées avec des signes configurables.
- #nlink(<nflow_blocks:math.Trigonometry>)[Trigonometry]: Fonction trigonométrique de l’entrée.
- #nlink(<nflow_blocks:math.UnaryMinus>)[UnaryMinus]: Inverse le signe du signal d entrée.
- #nlink(<nflow_blocks:math.UnitConversion>)[UnitConversion]: Convertit un signal d'une unité dans une autre.
- #nlink(<nflow_blocks:math.WrapToZero>)[WrapToZero]: Sort 0 quand l entrée atteint Threshold, sinon la transmet telle quelle.
- #nlink(<nflow_blocks:math.crossProduct>)[crossProduct]: Produit vectoriel de deux vecteurs a 3 éléments.

== Blocs non linéaires

Blocs avec saturation, seuils, hystérésis ou limites de vitesse.

=== Functions

- #nlink(<nflow_blocks:nonlinear.Backlash>)[Backlash]: Modèle un jeu avec une bande morte autour de la sortie précédente.
- #nlink(<nflow_blocks:nonlinear.CoulombicandViscousFriction>)[CoulombicandViscousFriction]: Friction statique : terme visqueux Gain\*u plus terme de Coulomb signe Offset\*sign(u).
- #nlink(<nflow_blocks:nonlinear.DeadZone>)[DeadZone]: Supprime les valeurs dans une zone morte.
- #nlink(<nflow_blocks:nonlinear.DeadZoneDynamic>)[DeadZoneDynamic]: Sortie nulle dans une zone donnée par deux signaux d’entrée.
- #nlink(<nflow_blocks:nonlinear.HitCross>)[HitCross]: Sort 1 au pas ou l entrée franchit HitCrossingOffset.
- #nlink(<nflow_blocks:nonlinear.Quantizer>)[Quantizer]: Arrondit l entrée au plus proche intervalle.
- #nlink(<nflow_blocks:nonlinear.RateLimiter>)[RateLimiter]: Limite les vitesses de montée et de descente du signal.
- #nlink(<nflow_blocks:nonlinear.RateLimiterDynamic>)[RateLimiterDynamic]: Limite les vitesses de montée et de descente d’un signal à des pentes données par deux signaux d’entrée.
- #nlink(<nflow_blocks:nonlinear.Relay>)[Relay]: Relais : bascule à deux seuils avec mémoire (OnSwitchValue, OffSwitchValue, OnOutputValue, OffOutputValue).
- #nlink(<nflow_blocks:nonlinear.Saturate>)[Saturate]: Borne l entrée entre LowerLimit et UpperLimit.
- #nlink(<nflow_blocks:nonlinear.SaturationDynamic>)[SaturationDynamic]: Borne un signal entre des limites données par deux signaux d’entrée.

== Développement de plugins natifs

Fonctions utilisées pour compiler des plugins de blocs natifs (C++) pour NFlow.

=== Functions

- #nlink(<nflow_blocks:plugin_development.dlgetnflowincludes>)[dlgetnflowincludes]: Renvoie les répertoires d'includes nécessaires pour compiler un plugin de bloc natif nflow.
- #nlink(<nflow_blocks:plugin_development.dlgetnflowlibraries>)[dlgetnflowlibraries]: Renvoie les bibliothèques auxquelles un plugin de bloc natif nflow doit être lié.

== Blocs récepteurs

Blocs qui consomment, affichent ou nomment les signaux.

=== Functions

- #nlink(<nflow_blocks:sink.Assertion>)[Assertion]: Vérifie que son entrée est non nulle à chaque pas.
- #nlink(<nflow_blocks:sink.Display>)[Display]: Stocke la dernière valeur d entrée pour affichage.
- #nlink(<nflow_blocks:sink.Goto>)[Goto]: Envoie son signal d'entrée aux blocs From de même étiquette.
- #nlink(<nflow_blocks:sink.Outport>)[Outport]: Port de sortie d'un modèle ou d'un sous-système.
- #nlink(<nflow_blocks:sink.Scope>)[Scope]: Stocke des séries temporelles pour affichage.
- #nlink(<nflow_blocks:sink.Stop>)[Stop]: Termine le run à la fin du pas ou son entrée devient non nulle pour la première fois.
- #nlink(<nflow_blocks:sink.Terminator>)[Terminator]: Consomme un signal intentionnellement inutilise.
- #nlink(<nflow_blocks:sink.ToFile>)[ToFile]: Représente un recepteur de sortie fichier.
- #nlink(<nflow_blocks:sink.ToWorkspace>)[ToWorkspace]: Écrit le signal d'entrée dans une variable du workspace Nelson.
- #nlink(<nflow_blocks:sink.xyScope>)[xyScope]: Stocke des paires X\/Y pour affichage.
- #nlink(<nflow_blocks:sink.xyzScope>)[xyzScope]: Stocke des échantillons X\/Y\/Z pour affichage 3D.

== Blocs sources

Blocs qui génèrent des signaux depuis des paramètres, le temps, des étiquettes ou des fichiers.

=== Functions

- #nlink(<nflow_blocks:source.Clock>)[Clock]: Produit le temps courant de simulation.
- #nlink(<nflow_blocks:source.Constant>)[Constant]: Produit une valeur numérique constante.
- #nlink(<nflow_blocks:source.CounterFree-Running>)[CounterFree-Running]: Compteur incremental libre, replie modulo 2^NumBits.
- #nlink(<nflow_blocks:source.CounterLimited>)[CounterLimited]: Compteur incremental qui revient à 0 dès qu il atteint UpperLimit.
- #nlink(<nflow_blocks:source.DiscretePulseGenerator>)[DiscretePulseGenerator]: Générateur d'impulsions : train d'impulsions périodique (Amplitude, Period, Width, StartTime, Offset).
- #nlink(<nflow_blocks:source.EnumeratedConstant>)[EnumeratedConstant]: Sort une valeur d énumération fixe (EnumClass la documente, Value est le nombre).
- #nlink(<nflow_blocks:source.From>)[From]: Lit le signal du bloc Goto de même étiquette.
- #nlink(<nflow_blocks:source.FromFile>)[FromFile]: Produit des valeurs depuis les tableaux préchargés times et values.
- #nlink(<nflow_blocks:source.FromWorkspace>)[FromWorkspace]: Lit un signal depuis une variable du workspace Nelson.
- #nlink(<nflow_blocks:source.Inport>)[Inport]: Port d'entrée d'un modèle ou d'un sous-système.
- #nlink(<nflow_blocks:source.Ramp>)[Ramp]: Génère une rampe commençant a start.
- #nlink(<nflow_blocks:source.RepeatingSequenceInterpolated>)[RepeatingSequenceInterpolated]: Source périodique linéaire par morceaux interpolant une table (TimeValues, OutValues).
- #nlink(<nflow_blocks:source.RepeatingSequenceStair>)[RepeatingSequenceStair]: Escalier périodique : une entrée de OutValues par échantillon, en boucle.
- #nlink(<nflow_blocks:source.SignalGenerator>)[SignalGenerator]: Source périodique configurable : sinus, carré ou dent de scie (Amplitude, Frequency).
- #nlink(<nflow_blocks:source.Sin>)[Sin]: Génère un signal sinusoidal.
- #nlink(<nflow_blocks:source.Step>)[Step]: Passe d’une valeur initiale à une valeur finale à un instant donné.
- #nlink(<nflow_blocks:source.UniformRandomNumber>)[UniformRandomNumber]: Génère un bruit pseudo-aléatoire déterministe.
- #nlink(<nflow_blocks:source.chirp>)[chirp]: Génère un chirp sinusoidal de f1 a f2.
- #nlink(<nflow_blocks:source.impulse>)[impulse]: Produit une impulsion a un instant configuré.

== Blocs chaîne

Blocs qui produisent, combinent, comparent et convertissent des signaux chaîne.

=== Functions

- #nlink(<nflow_blocks:string.stringCompare>)[stringCompare]: Compare deux signaux chaîne.
- #nlink(<nflow_blocks:string.stringConcatenate>)[stringConcatenate]: Concatène des signaux chaîne.
- #nlink(<nflow_blocks:string.stringConstant>)[stringConstant]: Produit un signal chaîne constant.
- #nlink(<nflow_blocks:string.stringLength>)[stringLength]: Produit la longueur d un signal chaîne.
- #nlink(<nflow_blocks:string.stringToDouble>)[stringToDouble]: Convertit un signal chaîne en double.
- #nlink(<nflow_blocks:string.toString>)[toString]: Convertit un nombre en signal chaîne.

== Blocs fonctions utilisateur

Blocs évaluant des expressions ou des fonctions Nelson fournies par l'utilisateur.

=== Functions

- #nlink(<nflow_blocks:userdefined.Fcn>)[Fcn]: Évalue une expression mathématique restreinte de u, en simulation et dans le code généré.
- #nlink(<nflow_blocks:userdefined.nelsonFunction>)[nelsonFunction]: Évalue une fonction Nelson à chaque pas de simulation.

== Blocs utilitaires

Blocs de routage, regroupement, annotation et commutation interactive.

=== Functions

- #nlink(<nflow_blocks:utility.Assignment>)[Assignment]: Écrit des éléments dans un signal : out \= base avec out\[Indices\] \= valeurs.
- #nlink(<nflow_blocks:utility.BusAssignment>)[BusAssignment]: Remplace des membres choisis d un bus et laisse passer le reste inchangé.
- #nlink(<nflow_blocks:utility.BusCreator>)[BusCreator]: Regroupe des signaux hétérogènes (ou des bus imbriqués) en un bus.
- #nlink(<nflow_blocks:utility.BusSelector>)[BusSelector]: Extrait des membres d’un bus par chemin.
- #nlink(<nflow_blocks:utility.Concatenate>)[Concatenate]: Concatène les signaux d'entrée selon une dimension sélectionnée.
- #nlink(<nflow_blocks:utility.DataStoreMemory>)[DataStoreMemory]: Déclare une mémoire nommée partagée sans fil dans son niveau et les niveaux inférieurs (valeur initiale).
- #nlink(<nflow_blocks:utility.DataStoreRead>)[DataStoreRead]: Sort la valeur de la mémoire de données nommée.
- #nlink(<nflow_blocks:utility.DataStoreWrite>)[DataStoreWrite]: Écrit son entrée dans la mémoire de données nommée.
- #nlink(<nflow_blocks:utility.DataTypeConversion>)[DataTypeConversion]: Convertit un signal vers un type de données sélectionné.
- #nlink(<nflow_blocks:utility.Demux>)[Demux]: Route une entrée vers plusieurs ports de sortie.
- #nlink(<nflow_blocks:utility.Function-CallGenerator>)[Function-CallGenerator]: Pilote un sous-système function-call un nombre fixe de fois par pas.
- #nlink(<nflow_blocks:utility.InitialCondition>)[InitialCondition]: Force la sortie a InitialValue au premier pas, puis transmet l entrée.
- #nlink(<nflow_blocks:utility.ManualSwitch>)[ManualSwitch]: Produit l une de deux valeurs configurées depuis state.
- #nlink(<nflow_blocks:utility.Merge>)[Merge]: Recombine les sorties de sous-systèmes conditionnels mutuellement exclusifs.
- #nlink(<nflow_blocks:utility.MultiPortSwitch>)[MultiPortSwitch]: Route une des entrées de données vers la sortie, selon une entrée de contrôle.
- #nlink(<nflow_blocks:utility.Mux>)[Mux]: Regroupe plusieurs routes d entrée vers une route de sortie.
- #nlink(<nflow_blocks:utility.Reshape>)[Reshape]: Modifie les dimensions d'un signal sans changer ses valeurs.
- #nlink(<nflow_blocks:utility.Selector>)[Selector]: Sélectionne des éléments du signal d'entrée avec des indices commençant à un.
- #nlink(<nflow_blocks:utility.SignalConversion>)[SignalConversion]: Passe-plat qui recopie son entrée vers sa sortie inchangée (point de conversion).
- #nlink(<nflow_blocks:utility.SubSystem>)[SubSystem]: Exécute un diagramme imbriqué comme un seul bloc.
- #nlink(<nflow_blocks:utility.Switch>)[Switch]: Transmet la première ou la troisième entrée selon l'entrée de commande (Criteria, Threshold).
- #nlink(<nflow_blocks:utility.Width>)[Width]: Sort le nombre d éléments (largeur) de son signal d entrée, sous forme scalaire.
- #nlink(<nflow_blocks:utility.comment>)[comment]: Ajoute un texte d annotation non exécute au diagramme.
- #nlink(<nflow_blocks:utility.functionCallSplit>)[functionCallSplit]: Distribue un function-call à plusieurs callees, dans l'ordre.
- #nlink(<nflow_blocks:utility.iteratorCondition>)[iteratorCondition]: porte le prédicat de continuation d'un sous-système While Iterator
- #nlink(<nflow_blocks:utility.iteratorNumber>)[iteratorNumber]: fournit l'indice d'itération courant dans un sous-système For\/While Iterator


#nested[
#pagebreak(weak: true)
#include "block_names.typ"
#pagebreak(weak: true)
#include "acausal_electrical/CCC.typ"
#pagebreak(weak: true)
#include "acausal_electrical/CCV.typ"
#pagebreak(weak: true)
#include "acausal_electrical/Capacitor.typ"
#pagebreak(weak: true)
#include "acausal_electrical/Conductor.typ"
#pagebreak(weak: true)
#include "acausal_electrical/ConstantCurrent.typ"
#pagebreak(weak: true)
#include "acausal_electrical/ConstantVoltage.typ"
#pagebreak(weak: true)
#include "acausal_electrical/CurrentSensor.typ"
#pagebreak(weak: true)
#include "acausal_electrical/Diode.typ"
#pagebreak(weak: true)
#include "acausal_electrical/ExpSineCurrent.typ"
#pagebreak(weak: true)
#include "acausal_electrical/ExpSineVoltage.typ"
#pagebreak(weak: true)
#include "acausal_electrical/Ground.typ"
#pagebreak(weak: true)
#include "acausal_electrical/Gyrator.typ"
#pagebreak(weak: true)
#include "acausal_electrical/HeatingResistor.typ"
#pagebreak(weak: true)
#include "acausal_electrical/IdealDiode.typ"
#pagebreak(weak: true)
#include "acausal_electrical/IdealOpAmp.typ"
#pagebreak(weak: true)
#include "acausal_electrical/IdealSwitch.typ"
#pagebreak(weak: true)
#include "acausal_electrical/IdealTransformer.typ"
#pagebreak(weak: true)
#include "acausal_electrical/Idle.typ"
#pagebreak(weak: true)
#include "acausal_electrical/Inductor.typ"
#pagebreak(weak: true)
#include "acausal_electrical/NMOS.typ"
#pagebreak(weak: true)
#include "acausal_electrical/NPN.typ"
#pagebreak(weak: true)
#include "acausal_electrical/PMOS.typ"
#pagebreak(weak: true)
#include "acausal_electrical/PNP.typ"
#pagebreak(weak: true)
#include "acausal_electrical/PotentialSensor.typ"
#pagebreak(weak: true)
#include "acausal_electrical/RampCurrent.typ"
#pagebreak(weak: true)
#include "acausal_electrical/RampVoltage.typ"
#pagebreak(weak: true)
#include "acausal_electrical/Resistor.typ"
#pagebreak(weak: true)
#include "acausal_electrical/Short.typ"
#pagebreak(weak: true)
#include "acausal_electrical/SignalCurrent.typ"
#pagebreak(weak: true)
#include "acausal_electrical/SignalVoltage.typ"
#pagebreak(weak: true)
#include "acausal_electrical/SineCurrent.typ"
#pagebreak(weak: true)
#include "acausal_electrical/SineVoltage.typ"
#pagebreak(weak: true)
#include "acausal_electrical/TrapezoidCurrent.typ"
#pagebreak(weak: true)
#include "acausal_electrical/TrapezoidVoltage.typ"
#pagebreak(weak: true)
#include "acausal_electrical/VCC.typ"
#pagebreak(weak: true)
#include "acausal_electrical/VCV.typ"
#pagebreak(weak: true)
#include "acausal_electrical/VariableCapacitor.typ"
#pagebreak(weak: true)
#include "acausal_electrical/VariableConductor.typ"
#pagebreak(weak: true)
#include "acausal_electrical/VariableInductor.typ"
#pagebreak(weak: true)
#include "acausal_electrical/VariableResistor.typ"
#pagebreak(weak: true)
#include "acausal_electrical/VoltageSensor.typ"
#pagebreak(weak: true)
#include "acausal_electrical/ZDiode.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarAccelerationSensor.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarBody.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarDamper.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarDistance.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarDistanceSensor.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarFixed.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarForce.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarPointMass.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarPositionSensor.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarPrismatic.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarRelPositionSensor.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarRelativeTorque.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarRevolute.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarRollingWheel.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarSpring.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarSpringDamper.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarTorque.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarVelocitySensor.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarWorld.typ"
#pagebreak(weak: true)
#include "acausal_rotational/AngleSensor.typ"
#pagebreak(weak: true)
#include "acausal_rotational/BearingFriction.typ"
#pagebreak(weak: true)
#include "acausal_rotational/Clutch.typ"
#pagebreak(weak: true)
#include "acausal_rotational/ConstantRotSpeed.typ"
#pagebreak(weak: true)
#include "acausal_rotational/ConstantTorque.typ"
#pagebreak(weak: true)
#include "acausal_rotational/EMF.typ"
#pagebreak(weak: true)
#include "acausal_rotational/ElastoBacklash.typ"
#pagebreak(weak: true)
#include "acausal_rotational/ExpSineTorque.typ"
#pagebreak(weak: true)
#include "acausal_rotational/Freewheel.typ"
#pagebreak(weak: true)
#include "acausal_rotational/IdealGear.typ"
#pagebreak(weak: true)
#include "acausal_rotational/Inertia.typ"
#pagebreak(weak: true)
#include "acausal_rotational/LinearSpeedDependentTorque.typ"
#pagebreak(weak: true)
#include "acausal_rotational/QuadraticSpeedDependentTorque.typ"
#pagebreak(weak: true)
#include "acausal_rotational/RampTorque.typ"
#pagebreak(weak: true)
#include "acausal_rotational/RelAngleSensor.typ"
#pagebreak(weak: true)
#include "acausal_rotational/RelRotSpeedSensor.typ"
#pagebreak(weak: true)
#include "acausal_rotational/RotAccelerate.typ"
#pagebreak(weak: true)
#include "acausal_rotational/RotBrake.typ"
#pagebreak(weak: true)
#include "acausal_rotational/RotDamper.typ"
#pagebreak(weak: true)
#include "acausal_rotational/RotFixed.typ"
#pagebreak(weak: true)
#include "acausal_rotational/RotSpeed.typ"
#pagebreak(weak: true)
#include "acausal_rotational/RotSpeedSensor.typ"
#pagebreak(weak: true)
#include "acausal_rotational/RotSpring.typ"
#pagebreak(weak: true)
#include "acausal_rotational/RotSpringDamper.typ"
#pagebreak(weak: true)
#include "acausal_rotational/SineTorque.typ"
#pagebreak(weak: true)
#include "acausal_rotational/Torque.typ"
#pagebreak(weak: true)
#include "acausal_rotational/Torque2.typ"
#pagebreak(weak: true)
#include "acausal_rotational/TrapezoidTorque.typ"
#pagebreak(weak: true)
#include "acausal_thermal/BodyRadiation.typ"
#pagebreak(weak: true)
#include "acausal_thermal/Convection.typ"
#pagebreak(weak: true)
#include "acausal_thermal/ConvectiveResistor.typ"
#pagebreak(weak: true)
#include "acausal_thermal/FixedHeatFlow.typ"
#pagebreak(weak: true)
#include "acausal_thermal/FixedTemperature.typ"
#pagebreak(weak: true)
#include "acausal_thermal/HeatCapacitor.typ"
#pagebreak(weak: true)
#include "acausal_thermal/HeatFlowSensor.typ"
#pagebreak(weak: true)
#include "acausal_thermal/PrescribedHeatFlow.typ"
#pagebreak(weak: true)
#include "acausal_thermal/PrescribedTemperature.typ"
#pagebreak(weak: true)
#include "acausal_thermal/RelTemperatureSensor.typ"
#pagebreak(weak: true)
#include "acausal_thermal/TemperatureSensor.typ"
#pagebreak(weak: true)
#include "acausal_thermal/ThermalConductor.typ"
#pagebreak(weak: true)
#include "acausal_thermal/ThermalResistor.typ"
#pagebreak(weak: true)
#include "acausal_translational/Accelerate.typ"
#pagebreak(weak: true)
#include "acausal_translational/Brake.typ"
#pagebreak(weak: true)
#include "acausal_translational/ConstantForce.typ"
#pagebreak(weak: true)
#include "acausal_translational/ConstantSpeed.typ"
#pagebreak(weak: true)
#include "acausal_translational/Damper.typ"
#pagebreak(weak: true)
#include "acausal_translational/ElastoGap.typ"
#pagebreak(weak: true)
#include "acausal_translational/ExpSineForce.typ"
#pagebreak(weak: true)
#include "acausal_translational/Fixed.typ"
#pagebreak(weak: true)
#include "acausal_translational/Force.typ"
#pagebreak(weak: true)
#include "acausal_translational/Force2.typ"
#pagebreak(weak: true)
#include "acausal_translational/Friction.typ"
#pagebreak(weak: true)
#include "acausal_translational/Lever.typ"
#pagebreak(weak: true)
#include "acausal_translational/LinearSpeedDependentForce.typ"
#pagebreak(weak: true)
#include "acausal_translational/Mass.typ"
#pagebreak(weak: true)
#include "acausal_translational/MassWithWeight.typ"
#pagebreak(weak: true)
#include "acausal_translational/PositionSensor.typ"
#pagebreak(weak: true)
#include "acausal_translational/Pulley.typ"
#pagebreak(weak: true)
#include "acausal_translational/QuadraticSpeedDependentForce.typ"
#pagebreak(weak: true)
#include "acausal_translational/RampForce.typ"
#pagebreak(weak: true)
#include "acausal_translational/RelPositionSensor.typ"
#pagebreak(weak: true)
#include "acausal_translational/RelSpeedSensor.typ"
#pagebreak(weak: true)
#include "acausal_translational/Rod.typ"
#pagebreak(weak: true)
#include "acausal_translational/SineForce.typ"
#pagebreak(weak: true)
#include "acausal_translational/SlidingMass.typ"
#pagebreak(weak: true)
#include "acausal_translational/Speed.typ"
#pagebreak(weak: true)
#include "acausal_translational/SpeedSensor.typ"
#pagebreak(weak: true)
#include "acausal_translational/Spring.typ"
#pagebreak(weak: true)
#include "acausal_translational/SpringDamper.typ"
#pagebreak(weak: true)
#include "acausal_translational/TranslationalEMF.typ"
#pagebreak(weak: true)
#include "acausal_translational/TrapezoidForce.typ"
#pagebreak(weak: true)
#include "continuous/Derivative.typ"
#pagebreak(weak: true)
#include "continuous/Integrator.typ"
#pagebreak(weak: true)
#include "continuous/PID1dof.typ"
#pagebreak(weak: true)
#include "continuous/StateSpace.typ"
#pagebreak(weak: true)
#include "continuous/TransferFcn.typ"
#pagebreak(weak: true)
#include "continuous/TransportDelay.typ"
#pagebreak(weak: true)
#include "continuous/ZeroPole.typ"
#pagebreak(weak: true)
#include "continuous/constraint.typ"
#pagebreak(weak: true)
#include "continuous/hpf.typ"
#pagebreak(weak: true)
#include "continuous/lpf.typ"
#pagebreak(weak: true)
#include "dashboard/CallbackButton.typ"
#pagebreak(weak: true)
#include "dashboard/CheckBox.typ"
#pagebreak(weak: true)
#include "dashboard/ComboBox.typ"
#pagebreak(weak: true)
#include "dashboard/DashboardDisplay.typ"
#pagebreak(weak: true)
#include "dashboard/DashboardScope.typ"
#pagebreak(weak: true)
#include "dashboard/Edit.typ"
#pagebreak(weak: true)
#include "dashboard/Gauge.typ"
#pagebreak(weak: true)
#include "dashboard/HalfGauge.typ"
#pagebreak(weak: true)
#include "dashboard/Knob.typ"
#pagebreak(weak: true)
#include "dashboard/Lamp.typ"
#pagebreak(weak: true)
#include "dashboard/LinearGauge.typ"
#pagebreak(weak: true)
#include "dashboard/MultiStateImage.typ"
#pagebreak(weak: true)
#include "dashboard/PushButton.typ"
#pagebreak(weak: true)
#include "dashboard/QuarterGauge.typ"
#pagebreak(weak: true)
#include "dashboard/RadioButton.typ"
#pagebreak(weak: true)
#include "dashboard/RockerSwitch.typ"
#pagebreak(weak: true)
#include "dashboard/RotarySwitch.typ"
#pagebreak(weak: true)
#include "dashboard/Slider.typ"
#pagebreak(weak: true)
#include "dashboard/SliderSwitch.typ"
#pagebreak(weak: true)
#include "dashboard/ToggleSwitch.typ"
#pagebreak(weak: true)
#include "discrete/Delay.typ"
#pagebreak(weak: true)
#include "discrete/DetectChange.typ"
#pagebreak(weak: true)
#include "discrete/DetectDecrease.typ"
#pagebreak(weak: true)
#include "discrete/DetectFallNegative.typ"
#pagebreak(weak: true)
#include "discrete/DetectIncrease.typ"
#pagebreak(weak: true)
#include "discrete/DetectRisePositive.typ"
#pagebreak(weak: true)
#include "discrete/Difference.typ"
#pagebreak(weak: true)
#include "discrete/DiscreteDerivative.typ"
#pagebreak(weak: true)
#include "discrete/DiscreteFilter.typ"
#pagebreak(weak: true)
#include "discrete/DiscreteFir.typ"
#pagebreak(weak: true)
#include "discrete/DiscreteIntegrator.typ"
#pagebreak(weak: true)
#include "discrete/DiscreteStateSpace.typ"
#pagebreak(weak: true)
#include "discrete/DiscreteTransferFcn.typ"
#pagebreak(weak: true)
#include "discrete/DiscreteZeroPole.typ"
#pagebreak(weak: true)
#include "discrete/Memory.typ"
#pagebreak(weak: true)
#include "discrete/RateTransition.typ"
#pagebreak(weak: true)
#include "discrete/TappedDelayLine.typ"
#pagebreak(weak: true)
#include "discrete/UnitDelay.typ"
#pagebreak(weak: true)
#include "discrete/ZeroOrderHold.typ"
#pagebreak(weak: true)
#include "discrete/foh.typ"
#pagebreak(weak: true)
#include "fmi/fmu.typ"
#pagebreak(weak: true)
#include "fmi/fmuMe.typ"
#pagebreak(weak: true)
#include "fmi/modelica.typ"
#pagebreak(weak: true)
#include "logic/ArithShift.typ"
#pagebreak(weak: true)
#include "logic/BitClear.typ"
#pagebreak(weak: true)
#include "logic/BitSet.typ"
#pagebreak(weak: true)
#include "logic/BitwiseOperator.typ"
#pagebreak(weak: true)
#include "logic/CombinatorialLogic.typ"
#pagebreak(weak: true)
#include "logic/CompareToConstant.typ"
#pagebreak(weak: true)
#include "logic/CompareToZero.typ"
#pagebreak(weak: true)
#include "logic/ExtractBits.typ"
#pagebreak(weak: true)
#include "logic/If.typ"
#pagebreak(weak: true)
#include "logic/IntervalTest.typ"
#pagebreak(weak: true)
#include "logic/IntervalTestDynamic.typ"
#pagebreak(weak: true)
#include "logic/Logic.typ"
#pagebreak(weak: true)
#include "logic/RelationalOperator.typ"
#pagebreak(weak: true)
#include "logic/SwitchCase.typ"
#pagebreak(weak: true)
#include "lookup/Interpolation_n-D.typ"
#pagebreak(weak: true)
#include "lookup/LookupNDDirect.typ"
#pagebreak(weak: true)
#include "lookup/LookupTableDynamic.typ"
#pagebreak(weak: true)
#include "lookup/Lookup_n-D.typ"
#pagebreak(weak: true)
#include "lookup/PreLookup.typ"
#pagebreak(weak: true)
#include "math/Abs.typ"
#pagebreak(weak: true)
#include "math/Bias.typ"
#pagebreak(weak: true)
#include "math/Cart2Polar.typ"
#pagebreak(weak: true)
#include "math/ComplexToMagnitudeAngle.typ"
#pagebreak(weak: true)
#include "math/ComplexToRealImag.typ"
#pagebreak(weak: true)
#include "math/DotProduct.typ"
#pagebreak(weak: true)
#include "math/Gain.typ"
#pagebreak(weak: true)
#include "math/MagnitudeAngleToComplex.typ"
#pagebreak(weak: true)
#include "math/Math.typ"
#pagebreak(weak: true)
#include "math/MinMax.typ"
#pagebreak(weak: true)
#include "math/Polar2Cart.typ"
#pagebreak(weak: true)
#include "math/Polyval.typ"
#pagebreak(weak: true)
#include "math/Product.typ"
#pagebreak(weak: true)
#include "math/RealImagToComplex.typ"
#pagebreak(weak: true)
#include "math/Rounding.typ"
#pagebreak(weak: true)
#include "math/Signum.typ"
#pagebreak(weak: true)
#include "math/Sqrt.typ"
#pagebreak(weak: true)
#include "math/Sum.typ"
#pagebreak(weak: true)
#include "math/Trigonometry.typ"
#pagebreak(weak: true)
#include "math/UnaryMinus.typ"
#pagebreak(weak: true)
#include "math/UnitConversion.typ"
#pagebreak(weak: true)
#include "math/WrapToZero.typ"
#pagebreak(weak: true)
#include "math/crossProduct.typ"
#pagebreak(weak: true)
#include "nonlinear/Backlash.typ"
#pagebreak(weak: true)
#include "nonlinear/CoulombicandViscousFriction.typ"
#pagebreak(weak: true)
#include "nonlinear/DeadZone.typ"
#pagebreak(weak: true)
#include "nonlinear/DeadZoneDynamic.typ"
#pagebreak(weak: true)
#include "nonlinear/HitCross.typ"
#pagebreak(weak: true)
#include "nonlinear/Quantizer.typ"
#pagebreak(weak: true)
#include "nonlinear/RateLimiter.typ"
#pagebreak(weak: true)
#include "nonlinear/RateLimiterDynamic.typ"
#pagebreak(weak: true)
#include "nonlinear/Relay.typ"
#pagebreak(weak: true)
#include "nonlinear/Saturate.typ"
#pagebreak(weak: true)
#include "nonlinear/SaturationDynamic.typ"
#pagebreak(weak: true)
#include "plugin_development/dlgetnflowincludes.typ"
#pagebreak(weak: true)
#include "plugin_development/dlgetnflowlibraries.typ"
#pagebreak(weak: true)
#include "sink/Assertion.typ"
#pagebreak(weak: true)
#include "sink/Display.typ"
#pagebreak(weak: true)
#include "sink/Goto.typ"
#pagebreak(weak: true)
#include "sink/Outport.typ"
#pagebreak(weak: true)
#include "sink/Scope.typ"
#pagebreak(weak: true)
#include "sink/Stop.typ"
#pagebreak(weak: true)
#include "sink/Terminator.typ"
#pagebreak(weak: true)
#include "sink/ToFile.typ"
#pagebreak(weak: true)
#include "sink/ToWorkspace.typ"
#pagebreak(weak: true)
#include "sink/xyScope.typ"
#pagebreak(weak: true)
#include "sink/xyzScope.typ"
#pagebreak(weak: true)
#include "source/Clock.typ"
#pagebreak(weak: true)
#include "source/Constant.typ"
#pagebreak(weak: true)
#include "source/CounterFree-Running.typ"
#pagebreak(weak: true)
#include "source/CounterLimited.typ"
#pagebreak(weak: true)
#include "source/DiscretePulseGenerator.typ"
#pagebreak(weak: true)
#include "source/EnumeratedConstant.typ"
#pagebreak(weak: true)
#include "source/From.typ"
#pagebreak(weak: true)
#include "source/FromFile.typ"
#pagebreak(weak: true)
#include "source/FromWorkspace.typ"
#pagebreak(weak: true)
#include "source/Inport.typ"
#pagebreak(weak: true)
#include "source/Ramp.typ"
#pagebreak(weak: true)
#include "source/RepeatingSequenceInterpolated.typ"
#pagebreak(weak: true)
#include "source/RepeatingSequenceStair.typ"
#pagebreak(weak: true)
#include "source/SignalGenerator.typ"
#pagebreak(weak: true)
#include "source/Sin.typ"
#pagebreak(weak: true)
#include "source/Step.typ"
#pagebreak(weak: true)
#include "source/UniformRandomNumber.typ"
#pagebreak(weak: true)
#include "source/chirp.typ"
#pagebreak(weak: true)
#include "source/impulse.typ"
#pagebreak(weak: true)
#include "string/stringCompare.typ"
#pagebreak(weak: true)
#include "string/stringConcatenate.typ"
#pagebreak(weak: true)
#include "string/stringConstant.typ"
#pagebreak(weak: true)
#include "string/stringLength.typ"
#pagebreak(weak: true)
#include "string/stringToDouble.typ"
#pagebreak(weak: true)
#include "string/toString.typ"
#pagebreak(weak: true)
#include "userdefined/Fcn.typ"
#pagebreak(weak: true)
#include "userdefined/nelsonFunction.typ"
#pagebreak(weak: true)
#include "utility/Assignment.typ"
#pagebreak(weak: true)
#include "utility/BusAssignment.typ"
#pagebreak(weak: true)
#include "utility/BusCreator.typ"
#pagebreak(weak: true)
#include "utility/BusSelector.typ"
#pagebreak(weak: true)
#include "utility/Concatenate.typ"
#pagebreak(weak: true)
#include "utility/DataStoreMemory.typ"
#pagebreak(weak: true)
#include "utility/DataStoreRead.typ"
#pagebreak(weak: true)
#include "utility/DataStoreWrite.typ"
#pagebreak(weak: true)
#include "utility/DataTypeConversion.typ"
#pagebreak(weak: true)
#include "utility/Demux.typ"
#pagebreak(weak: true)
#include "utility/Function-CallGenerator.typ"
#pagebreak(weak: true)
#include "utility/InitialCondition.typ"
#pagebreak(weak: true)
#include "utility/ManualSwitch.typ"
#pagebreak(weak: true)
#include "utility/Merge.typ"
#pagebreak(weak: true)
#include "utility/MultiPortSwitch.typ"
#pagebreak(weak: true)
#include "utility/Mux.typ"
#pagebreak(weak: true)
#include "utility/Reshape.typ"
#pagebreak(weak: true)
#include "utility/Selector.typ"
#pagebreak(weak: true)
#include "utility/SignalConversion.typ"
#pagebreak(weak: true)
#include "utility/SubSystem.typ"
#pagebreak(weak: true)
#include "utility/Switch.typ"
#pagebreak(weak: true)
#include "utility/Width.typ"
#pagebreak(weak: true)
#include "utility/comment.typ"
#pagebreak(weak: true)
#include "utility/functionCallSplit.typ"
#pagebreak(weak: true)
#include "utility/iteratorCondition.typ"
#pagebreak(weak: true)
#include "utility/iteratorNumber.typ"
]

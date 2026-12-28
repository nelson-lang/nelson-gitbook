# Blocs NFlow


    
Le module nflow_blocks fournit les blocs de simulation utilisés par NFlow, avec leurs ports, paramètres, phases et comportements à l'exécution.

    
NFlow est actuellement publié en version **1.0.0-beta.1** : fonctionnel et testé, mais les détails de ses interfaces et de son format de fichier peuvent encore évoluer selon les retours.

  

## Electrical (acausal)


    
Blocs acausals (physiques) a broches non dirigées, simules nativement par le moteur différentiel-algébrique.

  

### Functions

- [CCC](acausal_electrical/CCC.md) - Source de courant commandée en courant : i_pn = gain i_cp (la branche de mesure cp-cn est un court-circuit).
- [CCV](acausal_electrical/CCV.md) - Source de tension commandée en courant : v_pn = gain i_cp (la branche de mesure cp-cn est un court-circuit).
- [Capacitor](acausal_electrical/Capacitor.md) - Condensateur linéaire idéal : i = C dv/dt.
- [Conductor](acausal_electrical/Conductor.md) - Conducteur linéaire idéal : i = G (v_p - v_n).
- [ConstantCurrent](acausal_electrical/ConstantCurrent.md) - Source de courant constant : le courant I circule de p vers n.
- [ConstantVoltage](acausal_electrical/ConstantVoltage.md) - Source de tension constante : v_p - v_n = V.
- [CurrentSensor](acausal_electrical/CurrentSensor.md) - Mesure le courant de branche de p vers n (amperemetre idéal).
- [Diode](acausal_electrical/Diode.md) - Diode exponentielle (Shockley) : i = Is (exp(vd/Vt) - 1).
- [ExpSineCurrent](acausal_electrical/ExpSineCurrent.md) - Source de courant sinusoidal amorti exponentiellement.
- [ExpSineVoltage](acausal_electrical/ExpSineVoltage.md) - Source de tension sinusoidale amortie exponentiellement.
- [Ground](acausal_electrical/Ground.md) - Noeud de référence (0 V) pour un îlot électrique.
- [Gyrator](acausal_electrical/Gyrator.md) - Gyrateur : i1 = G2 v2, i2 = -G1 v1 (transducteur across<->through).
- [HeatingResistor](acausal_electrical/HeatingResistor.md) - Résistance qui dissipe sa puissance P = v^2 / R sous forme de chaleur dans un port thermique.
- [IdealDiode](acausal_electrical/IdealDiode.md) - Diode idéale commutant a la tension de coude Vknee : bloquée en dessous (conductance de fuite Goff), passante au-dessus (résistance Ron en série avec Vknee) ; le changement de mode est un événement.
- [IdealOpAmp](acausal_electrical/IdealOpAmp.md) - Amplificateur operationnel idéal (nullor) : court-circuit virtuel e_+ = e_-, courant de sortie libre.
- [IdealSwitch](acausal_electrical/IdealSwitch.md) - Interrupteur idéal : commande > 0.5 -> court-circuit fermé, sinon ouvert (i = 0).
- [IdealTransformer](acausal_electrical/IdealTransformer.md) - Transformateur idéal : v1 = n v2, i2 = -n i1 (structurel, sans stockage d état).
- [Idle](acausal_electrical/Idle.md) - Branche ouverte idéale : i = 0 (tension de branche libre).
- [Inductor](acausal_electrical/Inductor.md) - Inductance linéaire idéale : v = L di/dt.
- [NMOS](acausal_electrical/NMOS.md) - MOSFET a canal N (loi quadratique) : broches de drain, de grille et de source.
- [NPN](acausal_electrical/NPN.md) - Transistor bipolaire NPN (Ebers-Moll) : broches de collecteur, de base et d emetteur.
- [PMOS](acausal_electrical/PMOS.md) - MOSFET a canal P (loi quadratique) : broches drain, grille et source.
- [PNP](acausal_electrical/PNP.md) - Transistor bipolaire PNP (Ebers-Moll) : broches collecteur, base et emetteur.
- [PotentialSensor](acausal_electrical/PotentialSensor.md) - Mesure le potentiel absolu du noeud.
- [RampCurrent](acausal_electrical/RampCurrent.md) - Source de courant en rampe : i = Slope (t - StartTime) pour t >= StartTime, sinon 0.
- [RampVoltage](acausal_electrical/RampVoltage.md) - Source de tension en rampe : v = Slope (t - StartTime) pour t >= StartTime, sinon 0.
- [Resistor](acausal_electrical/Resistor.md) - Résistance linéaire idéale : i = (v_p - v_n) / R.
- [Short](acausal_electrical/Short.md) - Court-circuit idéal : e_p = e_n (courant de branche libre).
- [SignalCurrent](acausal_electrical/SignalCurrent.md) - Source de courant pilotée par le signal d entrée.
- [SignalVoltage](acausal_electrical/SignalVoltage.md) - Source de tension pilotée par le signal d entrée.
- [SineCurrent](acausal_electrical/SineCurrent.md) - Source de courant sinusoidale : i = Amplitude sin(2 pi Frequency t + Phase).
- [SineVoltage](acausal_electrical/SineVoltage.md) - Source de tension sinusoidale : v = Amplitude sin(2 pi Frequency t + Phase).
- [TrapezoidCurrent](acausal_electrical/TrapezoidCurrent.md) - Source de courant trapézoïdale (montée / maintien / descente continus).
- [TrapezoidVoltage](acausal_electrical/TrapezoidVoltage.md) - Source de tension trapézoïdale (montée / maintien / descente continus).
- [VCC](acausal_electrical/VCC.md) - Source de courant commandée en tension : i = gain (v_cp - v_cn).
- [VCV](acausal_electrical/VCV.md) - Source de tension commandée en tension : v_pn = gain (v_cp - v_cn).
- [VariableCapacitor](acausal_electrical/VariableCapacitor.md) - Condensateur dont la capacité C est définie par un signal (formulation exacte en charge Q).
- [VariableConductor](acausal_electrical/VariableConductor.md) - Conducteur dont la conductance G est définie par le signal d entrée.
- [VariableInductor](acausal_electrical/VariableInductor.md) - Bobine dont l inductance L est définie par un signal (formulation exacte en flux phi).
- [VariableResistor](acausal_electrical/VariableResistor.md) - Résistance dont la résistance R est définie par le signal d entrée.
- [VoltageSensor](acausal_electrical/VoltageSensor.md) - Mesure la tension v_p - v_n (idéale, sans charge).
- [ZDiode](acausal_electrical/ZDiode.md) - Diode Zener : conduction directe de Shockley plus claquage inverse a -Vz.

## Planar (acausal)


    
Blocs acausals (physiques) a broches non dirigées, simules nativement par le moteur différentiel-algébrique.

  

### Functions

- [PlanarAccelerationSensor](acausal_planar/PlanarAccelerationSensor.md) - Accélération absolue du corps au repère a selon l axe choisi (x, y) ou l accélération angulaire (alpha).
- [PlanarBody](acausal_planar/PlanarBody.md) - Corps rigide : masse m, inertie centrale I ; six états (xc, yc, phi, vx, vy, w). Les reperes nommés sont des décalages fixes au corps par rapport au centre de masse.
- [PlanarDamper](acausal_planar/PlanarDamper.md) - Amortisseur linéaire 2D entre les points aux reperes a et b : F = -d dv.
- [PlanarDistance](acausal_planar/PlanarDistance.md) - Tige rigide : maintient une distance fixe L entre les points aux reperes a et b.
- [PlanarDistanceSensor](acausal_planar/PlanarDistanceSensor.md) - Distance entre les points aux reperes a et b.
- [PlanarFixed](acausal_planar/PlanarFixed.md) - Repère rigidement fixe au point monde (x, y).
- [PlanarForce](acausal_planar/PlanarForce.md) - Force externe du monde (fx, fy) appliquée au point du repère a (ajoute un couple lorsqu elle est décalée du centre de masse).
- [PlanarPointMass](acausal_planar/PlanarPointMass.md) - Masse ponctuelle (sans orientation) : quatre états (xc, yc, vx, vy) ; attachez les liaisons a son point.
- [PlanarPositionSensor](acausal_planar/PlanarPositionSensor.md) - Position absolue du point du repère a selon l axe choisi (x, y) ou l angle du corps (phi).
- [PlanarPrismatic](acausal_planar/PlanarPrismatic.md) - Liaison prismatique : le repère b glisse selon l axe monde (dx, dy) passant par le repère a, rotation relative bloquée.
- [PlanarRelPositionSensor](acausal_planar/PlanarRelPositionSensor.md) - Position relative du point du repère à moins le point du repère b selon l axe choisi (x, y).
- [PlanarRelativeTorque](acausal_planar/PlanarRelativeTorque.md) - Couple d actionneur : +tau sur le corps au repère a, -tau sur le corps au repère b (entraîne une liaison).
- [PlanarRevolute](acausal_planar/PlanarRevolute.md) - Liaison pivot (rotoide) : les reperes a et b partagent la position, rotation relative libre.
- [PlanarRollingWheel](acausal_planar/PlanarRollingWheel.md) - La roue au repère a roule sans glisser sur la ligne de surface fixe (px,py)+(dx,dy), en restant a la hauteur radius.
- [PlanarSpring](acausal_planar/PlanarSpring.md) - Ressort linéaire 2D entre les points aux reperes a et b : F = -c dr.
- [PlanarSpringDamper](acausal_planar/PlanarSpringDamper.md) - Ressort-amortisseur linéaire 2D entre les points aux reperes a et b : F = -(c dr + d dv).
- [PlanarTorque](acausal_planar/PlanarTorque.md) - Couple externe tau applique au corps au repère a.
- [PlanarVelocitySensor](acausal_planar/PlanarVelocitySensor.md) - Vitesse absolue du point du repère a selon l axe choisi (x, y) ou la vitesse angulaire (omega).
- [PlanarWorld](acausal_planar/PlanarWorld.md) - Monde inertiel avec gravité uniforme (bas = -y) ; fournit un repère fixe a l origine.

## Rotational (acausal)


    
Blocs acausals (physiques) a broches non dirigées, simules nativement par le moteur différentiel-algébrique.

  

### Functions

- [AngleSensor](acausal_rotational/AngleSensor.md) - Mesure l angle absolu d une bride.
- [BearingFriction](acausal_rotational/BearingFriction.md) - Frottement de palier regularise (sans événement) : tau = -tau_c tanh(w / w_eps).
- [Clutch](acausal_rotational/Clutch.md) - Embrayage rotatif (adherence-glissement sans événement) : tau = tau_max tanh((w_a - w_b) / w_eps) réduit le glissement vers une vitesse commune.
- [ConstantRotSpeed](acausal_rotational/ConstantRotSpeed.md) - Mouvement impose : la bride tourne a une vitesse angulaire constante w.
- [ConstantTorque](acausal_rotational/ConstantTorque.md) - Couple constant sur une bride.
- [EMF](acausal_rotational/EMF.md) - Convertisseur électromécanique (moteur/générateur) : force contre-électromotrice v = k w, couple tau = k i.
- [ElastoBacklash](acausal_rotational/ElastoBacklash.md) - Jeu rotatif : couple élastique avec une zone morte de jeu total b.
- [ExpSineTorque](acausal_rotational/ExpSineTorque.md) - Couple sinusoidal amorti exponentiellement sur une bride.
- [Freewheel](acausal_rotational/Freewheel.md) - Embrayage unidirectionnel : accouple la bride a a b uniquement tant que a dépasse b (roue libre sinon).
- [IdealGear](acausal_rotational/IdealGear.md) - Engrenage idéal phi_a = ratio phi_b (fusion structurelle de noeuds, inertie repliée).
- [Inertia](acausal_rotational/Inertia.md) - Inertie en rotation : J dw/dt = tau_net.
- [LinearSpeedDependentTorque](acausal_rotational/LinearSpeedDependentTorque.md) - Résistance proportionnelle à la vitesse par rapport au bâti : tau = -d w.
- [QuadraticSpeedDependentTorque](acausal_rotational/QuadraticSpeedDependentTorque.md) - Résistance quadratique (traînée) par rapport au bâti : tau = -d w |w|.
- [RampTorque](acausal_rotational/RampTorque.md) - Couple en rampe sur une bride : tau = Slope (t - StartTime) pour t >= StartTime, sinon 0.
- [RelAngleSensor](acausal_rotational/RelAngleSensor.md) - Mesure l angle relatif phi_a - phi_b entre deux brides.
- [RelRotSpeedSensor](acausal_rotational/RelRotSpeedSensor.md) - Mesure la vitesse angulaire relative w_a - w_b entre deux brides.
- [RotAccelerate](acausal_rotational/RotAccelerate.md) - Mouvement impose : l accélération angulaire de la bride suit le signal d entrée.
- [RotBrake](acausal_rotational/RotBrake.md) - Frein rotatif actionne par signal par rapport au bâti : l entrée fixe le couple de freinage maximal.
- [RotDamper](acausal_rotational/RotDamper.md) - Amortisseur en rotation : tau = d (w_a - w_b).
- [RotFixed](acausal_rotational/RotFixed.md) - Bride fixée a un angle impose phi0.
- [RotSpeed](acausal_rotational/RotSpeed.md) - Mouvement impose : la vitesse angulaire de la bride suit le signal d entrée.
- [RotSpeedSensor](acausal_rotational/RotSpeedSensor.md) - Mesure la vitesse angulaire absolue d une bride.
- [RotSpring](acausal_rotational/RotSpring.md) - Ressort en rotation : tau = c (phi_a - phi_b).
- [RotSpringDamper](acausal_rotational/RotSpringDamper.md) - Ressort et amortisseur en rotation en parallèle : tau = c (phi_a - phi_b) + d (w_a - w_b).
- [SineTorque](acausal_rotational/SineTorque.md) - Couple sinusoidal sur une bride : tau = Amplitude sin(2 pi Frequency t + Phase).
- [Torque](acausal_rotational/Torque.md) - Couple externe sur une bride, piloté par le signal d entrée.
- [Torque2](acausal_rotational/Torque2.md) - Couple égal et oppose entre deux brides : +tau sur a, -tau sur b (piloté par signal).
- [TrapezoidTorque](acausal_rotational/TrapezoidTorque.md) - Couple trapezoidal sur une bride (montée / maintien / descente continues).

## Thermal (acausal)


    
Blocs acausals (physiques) a broches non dirigées, simules nativement par le moteur différentiel-algébrique.

  

### Functions

- [BodyRadiation](acausal_thermal/BodyRadiation.md) - Rayonnement (Stefan-Boltzmann) : Q_flow = Gr (T_a^4 - T_b^4).
- [Convection](acausal_thermal/Convection.md) - Convection : Q_flow = Gc (T_a - T_b) avec un coefficient Gc piloté par signal.
- [ConvectiveResistor](acausal_thermal/ConvectiveResistor.md) - Résistance convective : Q_flow = (T_a - T_b) / Rc avec un Rc piloté par signal.
- [FixedHeatFlow](acausal_thermal/FixedHeatFlow.md) - Flux thermique constant Q dans le port connecté.
- [FixedTemperature](acausal_thermal/FixedTemperature.md) - Frontière a une température fixe T.
- [HeatCapacitor](acausal_thermal/HeatCapacitor.md) - Capacité thermique concentrée : C dT/dt = Q_flow (port référence a 0).
- [HeatFlowSensor](acausal_thermal/HeatFlowSensor.md) - Mesure le flux thermique à travers la connexion.
- [PrescribedHeatFlow](acausal_thermal/PrescribedHeatFlow.md) - Flux thermique dans le port piloté par le signal d entrée.
- [PrescribedTemperature](acausal_thermal/PrescribedTemperature.md) - Frontière de température pilotée par le signal d entrée.
- [RelTemperatureSensor](acausal_thermal/RelTemperatureSensor.md) - Mesure la différence de température T_a - T_b.
- [TemperatureSensor](acausal_thermal/TemperatureSensor.md) - Mesure la température absolue d un port.
- [ThermalConductor](acausal_thermal/ThermalConductor.md) - Conducteur thermique : Q_flow = G (T_a - T_b).
- [ThermalResistor](acausal_thermal/ThermalResistor.md) - Résistance thermique : Q_flow = (T_a - T_b) / R.

## Translational (acausal)


    
Blocs acausals (physiques) a broches non dirigées, simules nativement par le moteur différentiel-algébrique.

  

### Functions

- [Accelerate](acausal_translational/Accelerate.md) - Mouvement impose : l accélération de la bride suit le signal d entrée.
- [Brake](acausal_translational/Brake.md) - Frein a friction actionne par signal vers la masse : l entrée fixe la force de freinage maximale.
- [ConstantForce](acausal_translational/ConstantForce.md) - Force constante sur une bride.
- [ConstantSpeed](acausal_translational/ConstantSpeed.md) - Mouvement impose : la bride se déplace a une vitesse constante v.
- [Damper](acausal_translational/Damper.md) - Amortisseur linéaire en translation : F = d (v_a - v_b).
- [ElastoGap](acausal_translational/ElastoGap.md) - Ressort-amortisseur de contact unilateral : agit uniquement lorsque le jeu est fermé (s_rel < s_rel0).
- [ExpSineForce](acausal_translational/ExpSineForce.md) - Force sinusoidale amortie exponentiellement sur une bride.
- [Fixed](acausal_translational/Fixed.md) - Bride fixée a une position imposée s0.
- [Force](acausal_translational/Force.md) - Force externe sur une bride, pilotée par le signal d entrée.
- [Force2](acausal_translational/Force2.md) - Force égale et opposée entre deux brides : +F sur a, -F sur b (pilotée par signal).
- [Friction](acausal_translational/Friction.md) - Frottement de Coulomb regularise (sans événement) : F = -Fc tanh(v / vEps).
- [Lever](acausal_translational/Lever.md) - Levier (petit angle) : s_a = ratio s_b, le rapport de bras (fusion structurelle).
- [LinearSpeedDependentForce](acausal_translational/LinearSpeedDependentForce.md) - Résistance proportionnelle à la vitesse vers la masse : F = -d v.
- [Mass](acausal_translational/Mass.md) - Masse coulissante avec inertie : m dv/dt = F_net.
- [MassWithWeight](acausal_translational/MassWithWeight.md) - Masse coulissante sous gravité : m dv/dt = F_net - m g (se developpe en Mass + ConstantForce).
- [PositionSensor](acausal_translational/PositionSensor.md) - Mesure la position absolue d une bride.
- [Pulley](acausal_translational/Pulley.md) - Poulie idéale : s_a = ratio s_b (fusion structurelle ; ratio = rapport des rayons).
- [QuadraticSpeedDependentForce](acausal_translational/QuadraticSpeedDependentForce.md) - Résistance quadratique (traînée) vers la masse : F = -d v |v|.
- [RampForce](acausal_translational/RampForce.md) - Force en rampe sur une bride : F = Slope (t - StartTime) pour t >= StartTime, sinon 0.
- [RelPositionSensor](acausal_translational/RelPositionSensor.md) - Mesure la position relative s_a - s_b entre deux brides.
- [RelSpeedSensor](acausal_translational/RelSpeedSensor.md) - Mesure la vitesse relative v_a - v_b entre deux brides.
- [Rod](acausal_translational/Rod.md) - Tige rigide sans masse : s_a = s_b (fusion structurelle ; ratio par défaut 1).
- [SineForce](acausal_translational/SineForce.md) - Force sinusoidale sur une bride : F = Amplitude sin(2 pi Frequency t + Phase).
- [SlidingMass](acausal_translational/SlidingMass.md) - Masse coulissante de longueur L : m dv/dt = F_net (L est géométrique, n affecte pas la dynamique).
- [Speed](acausal_translational/Speed.md) - Mouvement impose : la vitesse de la bride suit le signal d entrée.
- [SpeedSensor](acausal_translational/SpeedSensor.md) - Mesure la vitesse absolue d une bride.
- [Spring](acausal_translational/Spring.md) - Ressort linéaire en translation : F = k (s_a - s_b).
- [SpringDamper](acausal_translational/SpringDamper.md) - Ressort et amortisseur en parallèle : F = k (s_a - s_b) + d (v_a - v_b).
- [TranslationalEMF](acausal_translational/TranslationalEMF.md) - Convertisseur électromécanique linéaire : force contre-électromotrice v = k v_flange, force F = k i.
- [TrapezoidForce](acausal_translational/TrapezoidForce.md) - Force trapézoïdale sur une bride (montée / maintien / descente en rampe continue).

## Blocs continus


    
Blocs continus avec état, mis à jour avec le pas de simulation.

  

### Functions

- [Derivative](continuous/Derivative.md) - Estime la dérivée temporelle d une entrée.
- [Integrator](continuous/Integrator.md) - Intègre l entrée dans le temps avec bornes optionnelles.
- [PID1dof](continuous/PID1dof.md) - Le contrôleur PID du standard de fait, en temps continu ou discret, avec limites de sortie et anti-windup.
- [StateSpace](continuous/StateSpace.md) - Implémente un modèle d état continu scalaire.
- [TransferFcn](continuous/TransferFcn.md) - Implémente une approximation de fonction de transfert continue.
- [TransportDelay](continuous/TransportDelay.md) - Retarde un signal avec un tampon circulaire.
- [ZeroPole](continuous/ZeroPole.md) - Fonction de transfert continue donnée par ses zéros, ses pôles et son gain.
- [constraint](continuous/constraint.md) - État algébrique (différentiel-algébrique) résolu par le solveur DAE.
- [hpf](continuous/hpf.md) - Applique un filtre passe-haut du premier ordre.
- [lpf](continuous/lpf.md) - Applique un filtre passe-bas du premier ordre.

## Blocs tableau de bord


    
Widgets interactifs de tableau de bord liés aux signaux et paramètres pour observer ou piloter un modèle en cours d exécution.

  

### Functions

- [CallbackButton](dashboard/CallbackButton.md) - Exécute un rappel et écrit une valeur lorsqu on clique.
- [CheckBox](dashboard/CheckBox.md) - Bascule un paramètre lié entre deux valeurs via une case a cocher.
- [ComboBox](dashboard/ComboBox.md) - Sélectionne une valeur parmi une liste déroulante.
- [DashboardDisplay](dashboard/DashboardDisplay.md) - Affiche la valeur courante d un signal lié sous forme de texte.
- [DashboardScope](dashboard/DashboardScope.md) - Trace les signaux liés en fonction du temps de simulation.
- [Edit](dashboard/Edit.md) - Permet de saisir une valeur écrite dans un paramètre lié.
- [Gauge](dashboard/Gauge.md) - Affiche un signal lié sous forme d aiguille sur un cadran circulaire.
- [HalfGauge](dashboard/HalfGauge.md) - Affiche un signal lié sur un cadran semi-circulaire de 180 degrés.
- [Knob](dashboard/Knob.md) - Définit un paramètre lié en tournant un bouton rotatif.
- [Lamp](dashboard/Lamp.md) - Affiche un voyant colore qui change selon un signal lié.
- [LinearGauge](dashboard/LinearGauge.md) - Affiche un signal lié sur une échelle linéaire droite.
- [MultiStateImage](dashboard/MultiStateImage.md) - Affiche une image parmi plusieurs selon un signal lié.
- [PushButton](dashboard/PushButton.md) - Écrit une valeur dans un paramètre lié lorsqu on l actionne.
- [QuarterGauge](dashboard/QuarterGauge.md) - Affiche un signal lié sur un cadran en quart de cercle de 90 degrés.
- [RadioButton](dashboard/RadioButton.md) - Sélectionne une valeur parmi un groupe de boutons radio.
- [RockerSwitch](dashboard/RockerSwitch.md) - Bascule un paramètre lié entre deux états via un interrupteur a bascule.
- [RotarySwitch](dashboard/RotarySwitch.md) - Sélectionne un état parmi plusieurs via un sélecteur rotatif.
- [Slider](dashboard/Slider.md) - Définit un paramètre lié en deplacant un curseur linéaire.
- [SliderSwitch](dashboard/SliderSwitch.md) - Bascule un paramètre lié entre deux états via un interrupteur coulissant.
- [ToggleSwitch](dashboard/ToggleSwitch.md) - Bascule un paramètre lié entre deux états via un interrupteur a levier.

## Blocs discrets


    
Blocs echantillonnes qui stockent des valeurs, historiques ou états discrets.

  

### Functions

- [Delay](discrete/Delay.md) - Retarde un signal échantillonné d’un nombre entier d’échantillons.
- [DetectChange](discrete/DetectChange.md) - Sort 1 à tout pas ou l entrée diffère du pas précédent.
- [DetectDecrease](discrete/DetectDecrease.md) - Sort 1 quand l entrée diminue strictement par rapport au pas précédent.
- [DetectFallNegative](discrete/DetectFallNegative.md) - Sort 1 au pas ou l entrée passe de >= 0 a < 0.
- [DetectIncrease](discrete/DetectIncrease.md) - Sort 1 quand l entrée augmente strictement par rapport au pas précédent.
- [DetectRisePositive](discrete/DetectRisePositive.md) - Sort 1 au pas ou l entrée passe de <= 0 a > 0.
- [Difference](discrete/Difference.md) - Produit la différence avec l entrée précédente.
- [DiscreteDerivative](discrete/DiscreteDerivative.md) - Dérivée en temps discret : y(k) = K u(k)/Ts - K u(k-1)/Ts.
- [DiscreteFilter](discrete/DiscreteFilter.md) - Filtre discret dont le numérateur et le dénominateur sont en puissances croissantes de z^-1.
- [DiscreteFir](discrete/DiscreteFir.md) - Filtre à réponse impulsionnelle finie : y(k) = h0 u(k) + h1 u(k-1) + ... + hn u(k-n).
- [DiscreteIntegrator](discrete/DiscreteIntegrator.md) - Intègre ou accumule un signal en temps discret.
- [DiscreteStateSpace](discrete/DiscreteStateSpace.md) - Implémente un modèle d état discret scalaire.
- [DiscreteTransferFcn](discrete/DiscreteTransferFcn.md) - Implémente une fonction de transfert discrète.
- [DiscreteZeroPole](discrete/DiscreteZeroPole.md) - Fonction de transfert discrète donnée par ses zéros, ses pôles et son gain.
- [Memory](discrete/Memory.md) - Produit son entrée du pas majeur précédent.
- [RateTransition](discrete/RateTransition.md) - Rééchantillonne un signal à son propre pas d'échantillonnage (bloqueur d'ordre zéro).
- [TappedDelayLine](discrete/TappedDelayLine.md) - Sort les N derniers échantillons d’un signal scalaire sous forme de vecteur.
- [UnitDelay](discrete/UnitDelay.md) - Retarde l entrée d une mise à jour.
- [ZeroOrderHold](discrete/ZeroOrderHold.md) - Échantillonne une entrée et conserve la dernière valeur.
- [foh](discrete/foh.md) - Maintien d ordre un pour valeurs d entrée échantillonnées.

## Blocs FMI et Modelica


    
Blocs pour importer, exécuter ou compiler des unités de simulation et des modèles.

  

### Functions

- [fmu](fmi/fmu.md) - Exécute une FMU de co-simulation dans un diagramme NFlow.
- [fmuMe](fmi/fmuMe.md) - Intègre une FMU d'échange de modèle avec le solveur NFlow.
- [modelica](fmi/modelica.md) - Compile un modèle Modelica et l'utilise comme bloc NFlow.

## Blocs logiques


    
Blocs booléens et de comparaison pour signaux numériques.

  

### Functions

- [ArithShift](logic/ArithShift.md) - Décalage arithmétique de bits à gauche/droite de ShiftNumber (64 bits signes).
- [BitClear](logic/BitClear.md) - Met à 0 le bit a la position BitIndex de l entrée entière.
- [BitSet](logic/BitSet.md) - Met à 1 le bit a la position BitIndex de l entrée entière.
- [BitwiseOperator](logic/BitwiseOperator.md) - AND/OR/XOR/NAND/NOR/NOT bit-a-bit de l entrée avec un BitMask constant.
- [CombinatorialLogic](logic/CombinatorialLogic.md) - Recherche par table de vérité : un vecteur d entrée de N bits indexe une TruthTable de 2^N entrées.
- [CompareToConstant](logic/CompareToConstant.md) - Compare une entrée à une constante.
- [CompareToZero](logic/CompareToZero.md) - Compare une entrée à zéro.
- [ExtractBits](logic/ExtractBits.md) - Extrait NumBitsToExtract bits à partir de StartBit, alignés à droite.
- [If](logic/If.md) - Sélectionne une sortie d'action à partir d'une expression booléenne sur les entrées.
- [IntervalTest](logic/IntervalTest.md) - Sort 1 quand l entrée est dans [LowerLimit, UpperLimit], sinon 0.
- [IntervalTestDynamic](logic/IntervalTestDynamic.md) - Comme IntervalTest mais les bornes proviennent des ports d entrée (lo, u, up).
- [Logic](logic/Logic.md) - AND/OR/NAND/NOR/XOR/NXOR/NOT logique configurable des entrées.
- [RelationalOperator](logic/RelationalOperator.md) - Compare deux signaux d entrée.
- [SwitchCase](logic/SwitchCase.md) - Aiguille un contrôle entier vers l'une de plusieurs sorties d'action.

## Tables de consultation


    
Blocs de tables de consultation interpolées et directes (1-D, 2-D, n-D et directe).

  

### Functions

- [Interpolation_n-D](lookup/Interpolation_n-D.md) - Interpole une Table statique à partir du couple [k, f] issu d'un PreLookup.
- [LookupNDDirect](lookup/LookupNDDirect.md) - Table de consultation directe (n-D) sans interpolation.
- [LookupTableDynamic](lookup/LookupTableDynamic.md) - Recherche 1-D interpolée dont les breakpoints et la table sont pris sur les ports d entrée.
- [Lookup_n-D](lookup/Lookup_n-D.md) - Table de consultation n-D : interpolation d'une table statique en une coordonnée par dimension.
- [PreLookup](lookup/PreLookup.md) - Calcule l indice d intervalle k et la fraction f pour une recherche de breakpoints partagée.

## Blocs mathématiques


    
Opérations mathématiques scalaires algébriques.

  

### Functions

- [Abs](math/Abs.md) - Produit la valeur absolue de son entrée.
- [Bias](math/Bias.md) - Ajoute un biais constant a l entrée.
- [Cart2Polar](math/Cart2Polar.md) - Convertit des coordonnées cartésiennes en coordonnées polaires.
- [ComplexToMagnitudeAngle](math/ComplexToMagnitudeAngle.md) - Émet le module et l’angle d’un signal complexe.
- [ComplexToRealImag](math/ComplexToRealImag.md) - Sépare un signal complexe en sorties réelle et imaginaire.
- [DotProduct](math/DotProduct.md) - Produit scalaire de deux vecteurs d entrée.
- [Gain](math/Gain.md) - Multiplie l entrée par un gain scalaire ou vectoriel, élément par élément.
- [MagnitudeAngleToComplex](math/MagnitudeAngleToComplex.md) - Construit un signal complexe à partir d’entrées module et angle.
- [Math](math/Math.md) - Fonction mathématique de l’entrée.
- [MinMax](math/MinMax.md) - Minimum ou maximum des entrées, ou des éléments d'une entrée.
- [Polar2Cart](math/Polar2Cart.md) - Convertit des coordonnées polaires en coordonnées cartésiennes.
- [Polyval](math/Polyval.md) - Évalue un polynôme de Coefficients constants (puissance la plus haute d abord).
- [Product](math/Product.md) - Multiplie les entrées connectées.
- [RealImagToComplex](math/RealImagToComplex.md) - Construit un signal complexe à partir d’entrées réelle et imaginaire.
- [Rounding](math/Rounding.md) - Arrondit l’entrée à une valeur entière.
- [Signum](math/Signum.md) - Signe de l’entrée (-1, 0 ou +1).
- [Sqrt](math/Sqrt.md) - Famille de racines carrées de l’entrée.
- [Sum](math/Sum.md) - Additionne les entrées connectées avec des signes configurables.
- [Trigonometry](math/Trigonometry.md) - Fonction trigonométrique de l’entrée.
- [UnaryMinus](math/UnaryMinus.md) - Inverse le signe du signal d entrée.
- [UnitConversion](math/UnitConversion.md) - Convertit un signal d'une unité dans une autre.
- [WrapToZero](math/WrapToZero.md) - Sort 0 quand l entrée atteint Threshold, sinon la transmet telle quelle.
- [crossProduct](math/crossProduct.md) - Produit vectoriel de deux vecteurs a 3 éléments.

## Blocs non linéaires


    
Blocs avec saturation, seuils, hystérésis ou limites de vitesse.

  

### Functions

- [Backlash](nonlinear/Backlash.md) - Modèle un jeu avec une bande morte autour de la sortie précédente.
- [CoulombicandViscousFriction](nonlinear/CoulombicandViscousFriction.md) - Friction statique : terme visqueux Gain*u plus terme de Coulomb signe Offset*sign(u).
- [DeadZone](nonlinear/DeadZone.md) - Supprime les valeurs dans une zone morte.
- [DeadZoneDynamic](nonlinear/DeadZoneDynamic.md) - Sortie nulle dans une zone donnée par deux signaux d’entrée.
- [HitCross](nonlinear/HitCross.md) - Sort 1 au pas ou l entrée franchit HitCrossingOffset.
- [Quantizer](nonlinear/Quantizer.md) - Arrondit l entrée au plus proche intervalle.
- [RateLimiter](nonlinear/RateLimiter.md) - Limite les vitesses de montée et de descente du signal.
- [RateLimiterDynamic](nonlinear/RateLimiterDynamic.md) - Limite les vitesses de montée et de descente d’un signal à des pentes données par deux signaux d’entrée.
- [Relay](nonlinear/Relay.md) - Relais : bascule à deux seuils avec mémoire (OnSwitchValue, OffSwitchValue, OnOutputValue, OffOutputValue).
- [Saturate](nonlinear/Saturate.md) - Borne l entrée entre LowerLimit et UpperLimit.
- [SaturationDynamic](nonlinear/SaturationDynamic.md) - Borne un signal entre des limites données par deux signaux d’entrée.

## Développement de plugins natifs


    
Fonctions utilisées pour compiler des plugins de blocs natifs (C++) pour NFlow.

  

### Functions

- [dlgetnflowincludes](plugin_development/dlgetnflowincludes.md) - Renvoie les répertoires d'includes nécessaires pour compiler un plugin de bloc natif nflow.
- [dlgetnflowlibraries](plugin_development/dlgetnflowlibraries.md) - Renvoie les bibliothèques auxquelles un plugin de bloc natif nflow doit être lié.

## Blocs récepteurs


    
Blocs qui consomment, affichent ou nomment les signaux.

  

### Functions

- [Assertion](sink/Assertion.md) - Vérifie que son entrée est non nulle à chaque pas.
- [Display](sink/Display.md) - Stocke la dernière valeur d entrée pour affichage.
- [Goto](sink/Goto.md) - Envoie son signal d'entrée aux blocs From de même étiquette.
- [Outport](sink/Outport.md) - Port de sortie d'un modèle ou d'un sous-système.
- [Scope](sink/Scope.md) - Stocke des séries temporelles pour affichage.
- [Stop](sink/Stop.md) - Termine le run à la fin du pas ou son entrée devient non nulle pour la première fois.
- [Terminator](sink/Terminator.md) - Consomme un signal intentionnellement inutilise.
- [ToFile](sink/ToFile.md) - Représente un recepteur de sortie fichier.
- [ToWorkspace](sink/ToWorkspace.md) - Écrit le signal d'entrée dans une variable du workspace Nelson.
- [xyScope](sink/xyScope.md) - Stocke des paires X/Y pour affichage.
- [xyzScope](sink/xyzScope.md) - Stocke des échantillons X/Y/Z pour affichage 3D.

## Blocs sources


    
Blocs qui génèrent des signaux depuis des paramètres, le temps, des étiquettes ou des fichiers.

  

### Functions

- [Clock](source/Clock.md) - Produit le temps courant de simulation.
- [Constant](source/Constant.md) - Produit une valeur numérique constante.
- [CounterFree-Running](source/CounterFree-Running.md) - Compteur incremental libre, replie modulo 2^NumBits.
- [CounterLimited](source/CounterLimited.md) - Compteur incremental qui revient à 0 dès qu il atteint UpperLimit.
- [DiscretePulseGenerator](source/DiscretePulseGenerator.md) - Générateur d'impulsions : train d'impulsions périodique (Amplitude, Period, Width, StartTime, Offset).
- [EnumeratedConstant](source/EnumeratedConstant.md) - Sort une valeur d énumération fixe (EnumClass la documente, Value est le nombre).
- [From](source/From.md) - Lit le signal du bloc Goto de même étiquette.
- [FromFile](source/FromFile.md) - Produit des valeurs depuis les tableaux préchargés times et values.
- [FromWorkspace](source/FromWorkspace.md) - Lit un signal depuis une variable du workspace Nelson.
- [Inport](source/Inport.md) - Port d'entrée d'un modèle ou d'un sous-système.
- [Ramp](source/Ramp.md) - Génère une rampe commençant a start.
- [RepeatingSequenceInterpolated](source/RepeatingSequenceInterpolated.md) - Source périodique linéaire par morceaux interpolant une table (TimeValues, OutValues).
- [RepeatingSequenceStair](source/RepeatingSequenceStair.md) - Escalier périodique : une entrée de OutValues par échantillon, en boucle.
- [SignalGenerator](source/SignalGenerator.md) - Source périodique configurable : sinus, carré ou dent de scie (Amplitude, Frequency).
- [Sin](source/Sin.md) - Génère un signal sinusoidal.
- [Step](source/Step.md) - Passe d’une valeur initiale à une valeur finale à un instant donné.
- [UniformRandomNumber](source/UniformRandomNumber.md) - Génère un bruit pseudo-aléatoire déterministe.
- [chirp](source/chirp.md) - Génère un chirp sinusoidal de f1 a f2.
- [impulse](source/impulse.md) - Produit une impulsion a un instant configuré.

## Blocs chaîne


    
Blocs qui produisent, combinent, comparent et convertissent des signaux chaîne.

  

### Functions

- [stringCompare](string/stringCompare.md) - Compare deux signaux chaîne.
- [stringConcatenate](string/stringConcatenate.md) - Concatène des signaux chaîne.
- [stringConstant](string/stringConstant.md) - Produit un signal chaîne constant.
- [stringLength](string/stringLength.md) - Produit la longueur d un signal chaîne.
- [stringToDouble](string/stringToDouble.md) - Convertit un signal chaîne en double.
- [toString](string/toString.md) - Convertit un nombre en signal chaîne.

## Blocs fonctions utilisateur


    
Blocs évaluant des expressions ou des fonctions Nelson fournies par l'utilisateur.

  

### Functions

- [Fcn](userdefined/Fcn.md) - Évalue une expression mathématique restreinte de u, en simulation et dans le code généré.
- [nelsonFunction](userdefined/nelsonFunction.md) - Évalue une fonction Nelson à chaque pas de simulation.

## Blocs utilitaires


    
Blocs de routage, regroupement, annotation et commutation interactive.

  

### Functions

- [Assignment](utility/Assignment.md) - Écrit des éléments dans un signal : out = base avec out[Indices] = valeurs.
- [BusAssignment](utility/BusAssignment.md) - Remplace des membres choisis d un bus et laisse passer le reste inchangé.
- [BusCreator](utility/BusCreator.md) - Regroupe des signaux hétérogènes (ou des bus imbriqués) en un bus.
- [BusSelector](utility/BusSelector.md) - Extrait des membres d’un bus par chemin.
- [Concatenate](utility/Concatenate.md) - Concatène les signaux d'entrée selon une dimension sélectionnée.
- [DataStoreMemory](utility/DataStoreMemory.md) - Déclare une mémoire nommée partagée sans fil dans son niveau et les niveaux inférieurs (valeur initiale).
- [DataStoreRead](utility/DataStoreRead.md) - Sort la valeur de la mémoire de données nommée.
- [DataStoreWrite](utility/DataStoreWrite.md) - Écrit son entrée dans la mémoire de données nommée.
- [DataTypeConversion](utility/DataTypeConversion.md) - Convertit un signal vers un type de données sélectionné.
- [Demux](utility/Demux.md) - Route une entrée vers plusieurs ports de sortie.
- [Function-CallGenerator](utility/Function-CallGenerator.md) - Pilote un sous-système function-call un nombre fixe de fois par pas.
- [InitialCondition](utility/InitialCondition.md) - Force la sortie a InitialValue au premier pas, puis transmet l entrée.
- [ManualSwitch](utility/ManualSwitch.md) - Produit l une de deux valeurs configurées depuis state.
- [Merge](utility/Merge.md) - Recombine les sorties de sous-systèmes conditionnels mutuellement exclusifs.
- [MultiPortSwitch](utility/MultiPortSwitch.md) - Route une des entrées de données vers la sortie, selon une entrée de contrôle.
- [Mux](utility/Mux.md) - Regroupe plusieurs routes d entrée vers une route de sortie.
- [Reshape](utility/Reshape.md) - Modifie les dimensions d'un signal sans changer ses valeurs.
- [Selector](utility/Selector.md) - Sélectionne des éléments du signal d'entrée avec des indices commençant à un.
- [SignalConversion](utility/SignalConversion.md) - Passe-plat qui recopie son entrée vers sa sortie inchangée (point de conversion).
- [SubSystem](utility/SubSystem.md) - Exécute un diagramme imbriqué comme un seul bloc.
- [Switch](utility/Switch.md) - Transmet la première ou la troisième entrée selon l'entrée de commande (Criteria, Threshold).
- [Width](utility/Width.md) - Sort le nombre d éléments (largeur) de son signal d entrée, sous forme scalaire.
- [comment](utility/comment.md) - Ajoute un texte d annotation non exécute au diagramme.
- [functionCallSplit](utility/functionCallSplit.md) - Distribue un function-call à plusieurs callees, dans l'ordre.
- [iteratorCondition](utility/iteratorCondition.md) - porte le prédicat de continuation d'un sous-système While Iterator
- [iteratorNumber](utility/iteratorNumber.md) - fournit l'indice d'itération courant dans un sous-système For/While Iterator

## Functions

- [block_names](block_names.md) - Correspondance entre les anciens et les nouveaux noms de types de blocs.


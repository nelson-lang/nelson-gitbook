# Statistiques


    
Le module Statistiques fournit des outils pour analyser et resumer des données dans Nelson.

    
Il comprend des fonctions pour calculer des mesures de tendance centrale, de variabilité, de corrélation et des distributions de probabilités.

    
Le module prend également en charge des structures avancées de synthèse de données pour une estimation précise des quantiles, permettant une analyse statistique robuste et l'interprétation des jeux de données.

  

## Statistiques descriptives et visualisation


    
Fonctions pour resumer, explorer, classer et visualiser des données statistiques.

  

### Functions

- [bootci](1_descriptive_statistics_visualization/bootci.md) - Intervalle de confiance bootstrap.
- [bootstrp](1_descriptive_statistics_visualization/bootstrp.md) - Échantillonnage bootstrap.
- [corr](1_descriptive_statistics_visualization/corr.md) - Corrélation linéaire ou de rang.
- [corrcoef](1_descriptive_statistics_visualization/corrcoef.md) - Coefficients de corrélation
- [cov](1_descriptive_statistics_visualization/cov.md) - Covariance
- [crosstab](1_descriptive_statistics_visualization/crosstab.md) - Tableau croisé.
- [ecdf](1_descriptive_statistics_visualization/ecdf.md) - Fonction de répartition empirique.
- [geomean](1_descriptive_statistics_visualization/geomean.md) - Moyenne géométrique d'un jeu de données.
- [harmmean](1_descriptive_statistics_visualization/harmmean.md) - Moyenne harmonique d'un jeu de données.
- [hist](1_descriptive_statistics_visualization/hist.md) - Comptage des classes d'un histogramme.
- [histfit](1_descriptive_statistics_visualization/histfit.md) - Histogramme avec courbe de distribution ajustée.
- [iqr](1_descriptive_statistics_visualization/iqr.md) - Écart interquartile.
- [jackknife](1_descriptive_statistics_visualization/jackknife.md) - Statistiques jackknife.
- [ksdensity](1_descriptive_statistics_visualization/ksdensity.md) - Estimation par lissage a noyau.
- [kurtosis](1_descriptive_statistics_visualization/kurtosis.md) - Aplatissement d'un jeu de données.
- [mad](1_descriptive_statistics_visualization/mad.md) - Écart absolu moyen ou median.
- [mape](1_descriptive_statistics_visualization/mape.md) - Erreur absolue moyenne en pourcentage.
- [mean](1_descriptive_statistics_visualization/mean.md) - Moyenne des éléments d'un tableau.
- [median](1_descriptive_statistics_visualization/median.md) - Valeur médiane des éléments d'un tableau.
- [mode](1_descriptive_statistics_visualization/mode.md) - Valeurs les plus fréquentes.
- [moment](1_descriptive_statistics_visualization/moment.md) - Moment centre d'un jeu de données.
- [nanmax](1_descriptive_statistics_visualization/nanmax.md) - Maximum, en ignorant les valeurs NaN.
- [nanmean](1_descriptive_statistics_visualization/nanmean.md) - Moyenne en ignorant les valeurs NaN.
- [nanmedian](1_descriptive_statistics_visualization/nanmedian.md) - Médiane en ignorant les valeurs NaN.
- [nanmin](1_descriptive_statistics_visualization/nanmin.md) - Minimum, en ignorant les valeurs NaN.
- [nanstd](1_descriptive_statistics_visualization/nanstd.md) - Écart type en ignorant les valeurs NaN.
- [nansum](1_descriptive_statistics_visualization/nansum.md) - Somme, en ignorant les valeurs NaN.
- [nanvar](1_descriptive_statistics_visualization/nanvar.md) - Variance en ignorant les valeurs NaN.
- [prctile](1_descriptive_statistics_visualization/prctile.md) - Percentiles d'un jeu de données.
- [probplot](1_descriptive_statistics_visualization/probplot.md) - Trace de probabilité.
- [qqplot](1_descriptive_statistics_visualization/qqplot.md) - Trace quantile-quantile.
- [quantile](1_descriptive_statistics_visualization/quantile.md) - Quantiles d'un jeu de données.
- [range](1_descriptive_statistics_visualization/range.md) - Étendue des valeurs
- [rmse](1_descriptive_statistics_visualization/rmse.md) - Erreur quadratique moyenne.
- [skewness](1_descriptive_statistics_visualization/skewness.md) - Asymétrie d'un jeu de données.
- [std](1_descriptive_statistics_visualization/std.md) - Écart type
- [tabulate](1_descriptive_statistics_visualization/tabulate.md) - Table de fréquences.
- [tdigest](1_descriptive_statistics_visualization/tdigest.md) - Structure de données t-digest pour une estimation précise des quantiles avec paramètres de compression configurables
- [tiedrank](1_descriptive_statistics_visualization/tiedrank.md) - Rangs avec moyenne pour les ex aequo.
- [trimmean](1_descriptive_statistics_visualization/trimmean.md) - Moyenne après suppression des valeurs extrêmes.
- [var](1_descriptive_statistics_visualization/var.md) - Variance
- [zscore](1_descriptive_statistics_visualization/zscore.md) - Scores z standardises.

## Distributions de probabilités


    
Fonctions de distribution pour densité, probabilité cumulée, probabilité inverse, ajustement, vraisemblance, tirage aléatoire et statistiques de synthèse.

  

### Functions

- [betacdf](2_probability_distributions/betacdf.md) - Fonction de répartition beta
- [betafit](2_probability_distributions/betafit.md) - Estimation des paramètres beta
- [betainv](2_probability_distributions/betainv.md) - Fonction de répartition inverse beta
- [betalike](2_probability_distributions/betalike.md) - Oppose de la log-vraisemblance beta
- [betapdf](2_probability_distributions/betapdf.md) - Densité de probabilité beta
- [betarnd](2_probability_distributions/betarnd.md) - Nombres aléatoires beta
- [betastat](2_probability_distributions/betastat.md) - Moyenne et variance beta
- [binocdf](2_probability_distributions/binocdf.md) - Fonction de répartition binomiale
- [binofit](2_probability_distributions/binofit.md) - Estimation de probabilité binomiale
- [binoinv](2_probability_distributions/binoinv.md) - Fonction de répartition inverse binomiale
- [binolike](2_probability_distributions/binolike.md) - Oppose de la log-vraisemblance binomiale
- [binopdf](2_probability_distributions/binopdf.md) - Fonction de masse binomiale
- [binornd](2_probability_distributions/binornd.md) - Nombres aléatoires binomiaux
- [binostat](2_probability_distributions/binostat.md) - Moyenne et variance binomiales
- [chi2cdf](2_probability_distributions/chi2cdf.md) - Fonction de répartition chi-square
- [chi2inv](2_probability_distributions/chi2inv.md) - Inverse de la fonction de répartition chi-square
- [chi2pdf](2_probability_distributions/chi2pdf.md) - Densité de probabilité chi-square
- [chi2rnd](2_probability_distributions/chi2rnd.md) - Nombres aléatoires khi deux
- [chi2stat](2_probability_distributions/chi2stat.md) - Moyenne et variance du khi deux
- [evcdf](2_probability_distributions/evcdf.md) - Fonction de répartition de la loi extrême value
- [evfit](2_probability_distributions/evfit.md) - Estimation des paramètres de la loi extrême value
- [evinv](2_probability_distributions/evinv.md) - Inverse de la fonction de répartition de la loi extrême value
- [evlike](2_probability_distributions/evlike.md) - Oppose de la log-vraisemblance de la loi extrême value
- [evpdf](2_probability_distributions/evpdf.md) - Fonction de densité de la loi extrême value
- [evrnd](2_probability_distributions/evrnd.md) - Nombres aléatoires de loi extrême value
- [evstat](2_probability_distributions/evstat.md) - Moyenne et variance de la loi extrême value
- [expcdf](2_probability_distributions/expcdf.md) - Fonction de répartition exponentielle
- [expfit](2_probability_distributions/expfit.md) - Estimation de la moyenne exponentielle
- [expinv](2_probability_distributions/expinv.md) - Fonction de répartition inverse exponentielle
- [explike](2_probability_distributions/explike.md) - Oppose de la log-vraisemblance exponentielle
- [exppdf](2_probability_distributions/exppdf.md) - Densité de probabilité exponentielle
- [exprnd](2_probability_distributions/exprnd.md) - Nombres aléatoires exponentiels
- [expstat](2_probability_distributions/expstat.md) - Moyenne et variance exponentielles
- [fcdf](2_probability_distributions/fcdf.md) - Fonction de répartition F
- [finv](2_probability_distributions/finv.md) - Fonction de répartition inverse F
- [fpdf](2_probability_distributions/fpdf.md) - Densité de probabilité F
- [frnd](2_probability_distributions/frnd.md) - Nombres aléatoires F
- [fstat](2_probability_distributions/fstat.md) - Moyenne et variance F
- [gamcdf](2_probability_distributions/gamcdf.md) - Fonction de répartition gamma
- [gamfit](2_probability_distributions/gamfit.md) - Estimations des paramètres gamma
- [gaminv](2_probability_distributions/gaminv.md) - Fonction de répartition inverse gamma
- [gamlike](2_probability_distributions/gamlike.md) - Log-vraisemblance négative gamma
- [gampdf](2_probability_distributions/gampdf.md) - Densité de probabilité gamma
- [gamrnd](2_probability_distributions/gamrnd.md) - Nombres aléatoires gamma
- [gamstat](2_probability_distributions/gamstat.md) - Moyenne et variance gamma
- [geocdf](2_probability_distributions/geocdf.md) - Fonction de répartition géométrique
- [geofit](2_probability_distributions/geofit.md) - Estimation de probabilité géométrique
- [geoinv](2_probability_distributions/geoinv.md) - Inverse de la fonction de répartition géométrique
- [geolike](2_probability_distributions/geolike.md) - Oppose de la log-vraisemblance géométrique
- [geopdf](2_probability_distributions/geopdf.md) - Probabilité de la loi géométrique
- [geornd](2_probability_distributions/geornd.md) - Nombres aléatoires géométriques
- [geostat](2_probability_distributions/geostat.md) - Moyenne et variance géométriques
- [gevcdf](2_probability_distributions/gevcdf.md) - Fonction de répartition de loi extrême généralisée
- [gevfit](2_probability_distributions/gevfit.md) - Estimation des paramètres de la loi extrême généralisée
- [gevinv](2_probability_distributions/gevinv.md) - Inverse de répartition de loi extrême généralisée
- [gevlike](2_probability_distributions/gevlike.md) - Oppose de la log-vraisemblance de la loi extrême généralisée
- [gevpdf](2_probability_distributions/gevpdf.md) - Densité de probabilité de loi extrême généralisée
- [gevrnd](2_probability_distributions/gevrnd.md) - Nombres aléatoires de loi extrême généralisée
- [gevstat](2_probability_distributions/gevstat.md) - Moyenne et variance de loi extrême généralisée
- [logncdf](2_probability_distributions/logncdf.md) - Fonction de répartition lognormale
- [lognfit](2_probability_distributions/lognfit.md) - Estimations des paramètres lognormaux
- [logninv](2_probability_distributions/logninv.md) - Inverse de répartition lognormale
- [lognlike](2_probability_distributions/lognlike.md) - Log-vraisemblance négative lognormale
- [lognpdf](2_probability_distributions/lognpdf.md) - Densité de probabilité lognormale
- [lognrnd](2_probability_distributions/lognrnd.md) - Nombres aléatoires lognormaux
- [lognstat](2_probability_distributions/lognstat.md) - Moyenne et variance lognormales
- [nbincdf](2_probability_distributions/nbincdf.md) - Fonction de répartition binomiale négative
- [nbinfit](2_probability_distributions/nbinfit.md) - Estimation des paramètres binomiaux négatifs
- [nbininv](2_probability_distributions/nbininv.md) - Inverse de répartition binomiale négative
- [nbinlike](2_probability_distributions/nbinlike.md) - Oppose de la log-vraisemblance binomiale négative
- [nbinpdf](2_probability_distributions/nbinpdf.md) - Probabilités binomiales négatives
- [nbinrnd](2_probability_distributions/nbinrnd.md) - Nombres aléatoires binomiaux négatifs
- [nbinstat](2_probability_distributions/nbinstat.md) - Moyenne et variance binomiales négatives
- [normcdf](2_probability_distributions/normcdf.md) - Fonction de répartition normale
- [normfit](2_probability_distributions/normfit.md) - Estimation de la moyenne et de l'écart type normaux
- [norminv](2_probability_distributions/norminv.md) - Inverse de la fonction de répartition normale
- [normlike](2_probability_distributions/normlike.md) - Oppose de la log-vraisemblance normale
- [normpdf](2_probability_distributions/normpdf.md) - Densité de probabilité normale
- [normrnd](2_probability_distributions/normrnd.md) - Nombres aléatoires normaux
- [normstat](2_probability_distributions/normstat.md) - Moyenne et variance normales
- [poisscdf](2_probability_distributions/poisscdf.md) - Fonction de répartition de Poisson
- [poissfit](2_probability_distributions/poissfit.md) - Estimation du taux de Poisson
- [poissinv](2_probability_distributions/poissinv.md) - Fonction de répartition inverse de Poisson
- [poisslike](2_probability_distributions/poisslike.md) - Oppose de la log-vraisemblance de Poisson
- [poisspdf](2_probability_distributions/poisspdf.md) - Fonction de masse de Poisson
- [poissrnd](2_probability_distributions/poissrnd.md) - Nombres aléatoires de Poisson
- [poissstat](2_probability_distributions/poissstat.md) - Moyenne et variance Poisson
- [randsample](2_probability_distributions/randsample.md) - Échantillon aléatoire depuis une population.
- [raylcdf](2_probability_distributions/raylcdf.md) - Fonction de répartition Rayleigh
- [raylfit](2_probability_distributions/raylfit.md) - Estimation de l'échelle Rayleigh
- [raylinv](2_probability_distributions/raylinv.md) - Inverse de répartition Rayleigh
- [rayllike](2_probability_distributions/rayllike.md) - Log-vraisemblance négative Rayleigh
- [raylpdf](2_probability_distributions/raylpdf.md) - Densité de probabilité Rayleigh
- [raylrnd](2_probability_distributions/raylrnd.md) - Nombres aléatoires Rayleigh
- [raylstat](2_probability_distributions/raylstat.md) - Moyenne et variance Rayleigh
- [tcdf](2_probability_distributions/tcdf.md) - Fonction de répartition de Student t
- [tinv](2_probability_distributions/tinv.md) - Fonction de répartition inverse de Student t
- [tpdf](2_probability_distributions/tpdf.md) - Densité de probabilité de Student t
- [trnd](2_probability_distributions/trnd.md) - Nombres aléatoires Student t
- [tstat](2_probability_distributions/tstat.md) - Moyenne et variance Student t
- [unidcdf](2_probability_distributions/unidcdf.md) - Fonction de répartition uniforme discrète
- [unidfit](2_probability_distributions/unidfit.md) - Estimation du maximum uniforme discret
- [unidinv](2_probability_distributions/unidinv.md) - Inverse de répartition uniforme discrète
- [unidlike](2_probability_distributions/unidlike.md) - Oppose de la log-vraisemblance uniforme discrète
- [unidpdf](2_probability_distributions/unidpdf.md) - Probabilités de loi uniforme discrète
- [unidrnd](2_probability_distributions/unidrnd.md) - Nombres aléatoires uniformes discrets
- [unidstat](2_probability_distributions/unidstat.md) - Moyenne et variance uniformes discrètes
- [unifcdf](2_probability_distributions/unifcdf.md) - Fonction de répartition uniforme continue
- [unifinv](2_probability_distributions/unifinv.md) - Fonction de répartition inverse uniforme continue
- [unifit](2_probability_distributions/unifit.md) - Estimations des paramètres uniformes continus
- [uniflike](2_probability_distributions/uniflike.md) - Oppose de la log-vraisemblance uniforme continue
- [unifpdf](2_probability_distributions/unifpdf.md) - Densité de probabilité uniforme continue
- [unifrnd](2_probability_distributions/unifrnd.md) - Nombres aléatoires uniformes continus
- [unifstat](2_probability_distributions/unifstat.md) - Moyenne et variance uniformes continues
- [wblcdf](2_probability_distributions/wblcdf.md) - Fonction de répartition Weibull
- [wblfit](2_probability_distributions/wblfit.md) - Estimation des paramètres de la loi Weibull
- [wblinv](2_probability_distributions/wblinv.md) - Inverse de la fonction de répartition Weibull
- [wbllike](2_probability_distributions/wbllike.md) - Oppose de la log-vraisemblance de la loi Weibull
- [wblpdf](2_probability_distributions/wblpdf.md) - Densité de probabilité Weibull
- [wblrnd](2_probability_distributions/wblrnd.md) - Nombres aléatoires Weibull
- [wblstat](2_probability_distributions/wblstat.md) - Moyenne et variance Weibull

## Tests d hypothèses


    
Tests statistiques pour ajustement de distribution, position, variance, rangs, indépendance et comparaisons.

  

### Functions

- [adtest](3_hypothesis_tests/adtest.md) - Test d'adequation d'Anderson-Darling.
- [ansaribradley](3_hypothesis_tests/ansaribradley.md) - Test d'Ansari-Bradley pour dispersion égale.
- [chi2gof](3_hypothesis_tests/chi2gof.md) - Test d'adequation du chi-carré.
- [fishertest](3_hypothesis_tests/fishertest.md) - Test exact de Fisher pour un tableau 2 par 2.
- [friedman](3_hypothesis_tests/friedman.md) - Test de Friedman pour données en blocs.
- [fsrftest](3_hypothesis_tests/fsrftest.md) - Classement des prédicteurs avec des tests F de régression univaries.
- [jbtest](3_hypothesis_tests/jbtest.md) - Test de normalité de Jarque-Bera.
- [kruskalwallis](3_hypothesis_tests/kruskalwallis.md) - Analyse de variance de Kruskal-Wallis par rangs.
- [kstest](3_hypothesis_tests/kstest.md) - Test de Kolmogorov-Smirnov a un échantillon
- [kstest2](3_hypothesis_tests/kstest2.md) - Test de Kolmogorov-Smirnov a deux échantillons
- [lillietest](3_hypothesis_tests/lillietest.md) - Test d'adequation de Lilliefors.
- [ranksum](3_hypothesis_tests/ranksum.md) - Test de somme des rangs de Wilcoxon.
- [runstest](3_hypothesis_tests/runstest.md) - Test des runs pour le hasard.
- [signrank](3_hypothesis_tests/signrank.md) - Test des rangs signes de Wilcoxon.
- [signtest](3_hypothesis_tests/signtest.md) - Test des signes.
- [ttest](3_hypothesis_tests/ttest.md) - Test t a un échantillon ou apparie
- [ttest2](3_hypothesis_tests/ttest2.md) - Test t a deux échantillons
- [vartest](3_hypothesis_tests/vartest.md) - Test du chi-square pour une variance
- [vartest2](3_hypothesis_tests/vartest2.md) - Test F pour égalité des variances
- [ztest](3_hypothesis_tests/ztest.md) - Test z pour une moyenne avec écart type connu

## ANOVA


    
Fonctions d analyse de variance.

  

### Functions

- [anova1](4_anova/anova1.md) - Analyse de variance a un facteur.
- [anova2](4_anova/anova2.md) - Analyse de variance a deux facteurs.

## Régression


    
Fonctions de régression, corrélation et prédiction supervisée.

  

### Functions

- [GeneralizedLinearModel](5_regression/GeneralizedLinearModel.md) - Modèle de régression linéaire généralisée.
- [LinearModel](5_regression/LinearModel.md) - Modèle de régression linéaire.
- [RegressionEnsemble](5_regression/RegressionEnsemble.md) - Modèle d'ensemble pour la régression.
- [RegressionSVM](5_regression/RegressionSVM.md) - Modèle de régression par machine a vecteurs de support.
- [RegressionTree](5_regression/RegressionTree.md) - Modèle d'arbre de régression.
- [canoncorr](5_regression/canoncorr.md) - Analyse de corrélation canonique.
- [compact](5_regression/compact.md) - Retourne un modèle predictif compact.
- [fitensemble](5_regression/fitensemble.md) - Ajuste un modèle d'ensemble avec la syntaxe historique.
- [fitglm](5_regression/fitglm.md) - Ajuste un modèle de régression linéaire generalise.
- [fitlm](5_regression/fitlm.md) - Ajuste un modèle de régression linéaire.
- [fitrensemble](5_regression/fitrensemble.md) - Ajuste un modèle de régression d'ensemble.
- [fitrknn](5_regression/fitrknn.md) - Ajuste un modèle de régression par k plus proches voisins.
- [fitrsvm](5_regression/fitrsvm.md) - Ajuste un modèle de régression par machine a vecteurs de support.
- [fitrtree](5_regression/fitrtree.md) - Ajuste un arbre de régression.
- [lasso](5_regression/lasso.md) - Régularisation lasso et elastic net pour modèles linéaires.
- [partialcorr](5_regression/partialcorr.md) - Coefficients de corrélation partielle linéaire ou de rang.
- [partialcorri](5_regression/partialcorri.md) - Coefficients de corrélation partielle ajustés sur des variables internes.
- [predict](5_regression/predict.md) - Prédire des réponses ou des étiquettes de classe à partir d'un modèle ajusté.
- [regress](5_regression/regress.md) - Régression linéaire multiple.
- [regstats](5_regression/regstats.md) - Statistiques de diagnostic de régression.
- [ridge](5_regression/ridge.md) - Régression ridge.
- [robustfit](5_regression/robustfit.md) - Régression linéaire robuste.

## Classification


    
Fonctions de modèles de classification et aides pour données groupées.

  

### Functions

- [ClassificationDiscriminant](6_classification/ClassificationDiscriminant.md) - Modèle de classification par analyse discriminante.
- [ClassificationECOC](6_classification/ClassificationECOC.md) - Modèle de classification par codes correcteurs d'erreurs.
- [ClassificationEnsemble](6_classification/ClassificationEnsemble.md) - Modèle d'ensemble pour la classification.
- [ClassificationKNN](6_classification/ClassificationKNN.md) - Modèle de classification par k plus proches voisins.
- [ClassificationNaiveBayes](6_classification/ClassificationNaiveBayes.md) - Modèle de classification naive Bayes.
- [ClassificationSVM](6_classification/ClassificationSVM.md) - Modèle de classification par machine a vecteurs de support.
- [ClassificationTree](6_classification/ClassificationTree.md) - Modèle d'arbre de classification.
- [dummyvar](6_classification/dummyvar.md) - Crée des variables indicatrices depuis des variables de groupe.
- [fitcdiscr](6_classification/fitcdiscr.md) - Ajuste un classifieur par analyse discriminante.
- [fitcecoc](6_classification/fitcecoc.md) - Ajuste un classifieur multiclasses par codes correcteurs d'erreurs.
- [fitcensemble](6_classification/fitcensemble.md) - Ajuste un classifieur d'ensemble.
- [fitcknn](6_classification/fitcknn.md) - Ajuste un classifieur par k plus proches voisins.
- [fitcnb](6_classification/fitcnb.md) - Ajuste un classifieur naive Bayes.
- [fitcsvm](6_classification/fitcsvm.md) - Ajuste un classifieur binaire par machine a vecteurs de support.
- [fitctree](6_classification/fitctree.md) - Ajuste un arbre de décision de classification.
- [grp2idx](6_classification/grp2idx.md) - Crée un vecteur d'indices depuis une variable de groupe.

## Regroupement et détection d anomalies


    
Fonctions d apprentissage non supervise, recherche de plus proches voisins, gestion des valeurs aberrantes et modèles de séquences.

  

### Functions

- [KDTreeSearcher](7_clustering_anomaly_detection/KDTreeSearcher.md) - Objet de recherche de plus proches voisins.
- [cluster](7_clustering_anomaly_detection/cluster.md) - Construire des classes depuis un arbre hiérarchique.
- [clusterdata](7_clustering_anomaly_detection/clusterdata.md) - Regrouper les observations depuis les données.
- [dbscan](7_clustering_anomaly_detection/dbscan.md) - Regroupement spatial fonde sur la densité.
- [dendrogram](7_clustering_anomaly_detection/dendrogram.md) - Trace d'un dendrogramme pour un arbre de classification hiérarchique.
- [evalclusters](7_clustering_anomaly_detection/evalclusters.md) - Évaluer des solutions de clustering.
- [filloutliers](7_clustering_anomaly_detection/filloutliers.md) - Détecte et remplace les valeurs aberrantes dans des données numériques.
- [fitgmdist](7_clustering_anomaly_detection/fitgmdist.md) - Ajuster une distribution de mélange gaussien.
- [gmdistribution](7_clustering_anomaly_detection/gmdistribution.md) - Distribution de mélange gaussien.
- [grpstats](7_clustering_anomaly_detection/grpstats.md) - Statistiques de synthèse par groupe.
- [hmmdecode](7_clustering_anomaly_detection/hmmdecode.md) - Probabilités posterieures des états d'un modèle de Markov cache discret.
- [hmmestimate](7_clustering_anomaly_detection/hmmestimate.md) - Estime les probabilités d'un modèle de Markov cache discret avec états connus.
- [hmmgenerate](7_clustering_anomaly_detection/hmmgenerate.md) - Génère une séquence de Markov cachée discrète.
- [hmmtrain](7_clustering_anomaly_detection/hmmtrain.md) - Entraîne un modèle de Markov cache discret.
- [hmmviterbi](7_clustering_anomaly_detection/hmmviterbi.md) - Chemin d'états le plus probable pour un modèle de Markov cache discret.
- [isoutlier](7_clustering_anomaly_detection/isoutlier.md) - Détecte les valeurs aberrantes dans des données numériques.
- [kmeans](7_clustering_anomaly_detection/kmeans.md) - Classification k-means.
- [kmedoids](7_clustering_anomaly_detection/kmedoids.md) - Partitionner des données en groupes avec des médoïdes.
- [knnsearch](7_clustering_anomaly_detection/knnsearch.md) - Trouver les k plus proches voisins.
- [linkage](7_clustering_anomaly_detection/linkage.md) - Arbre de classification hiérarchique ascendante.
- [mahal](7_clustering_anomaly_detection/mahal.md) - Distance de Mahalanobis au carré vers des échantillons de référence.
- [pdist](7_clustering_anomaly_detection/pdist.md) - Distances deux a deux entre observations.
- [pdist2](7_clustering_anomaly_detection/pdist2.md) - Distances deux a deux entre deux ensembles d'observations.
- [rangesearch](7_clustering_anomaly_detection/rangesearch.md) - Trouver tous les voisins dans une distance donnée.
- [rmoutliers](7_clustering_anomaly_detection/rmoutliers.md) - Détecte et supprime les valeurs aberrantes de données numériques.
- [silhouette](7_clustering_anomaly_detection/silhouette.md) - Valeurs silhouette pour des données groupées.
- [spectralcluster](7_clustering_anomaly_detection/spectralcluster.md) - Clustering spectral.
- [squareform](7_clustering_anomaly_detection/squareform.md) - Convertir entre vecteur de distances condense et matrice carrée de distances.

## Réduction de dimension et sélection de variables


    
Fonctions de réduction de dimension, analyse factorielle, classement de variables et représentations de faible rang.

  

### Functions

- [cmdscale](8_dimension_reduction_feature_selection/cmdscale.md) - Positionnement multidimensionnel classique.
- [factoran](8_dimension_reduction_feature_selection/factoran.md) - Analyse factorielle.
- [mdscale](8_dimension_reduction_feature_selection/mdscale.md) - Positionnement multidimensionnel non classique.
- [nnmf](8_dimension_reduction_feature_selection/nnmf.md) - Factorisation de matrice non négative.
- [pca](8_dimension_reduction_feature_selection/pca.md) - Analyse en composantes principales de données brutes.
- [pcacov](8_dimension_reduction_feature_selection/pcacov.md) - Analyse en composantes principales sur une matrice de covariance.
- [pcares](8_dimension_reduction_feature_selection/pcares.md) - Résidus d'une analyse en composantes principales.
- [ppca](8_dimension_reduction_feature_selection/ppca.md) - Analyse en composantes principales probabiliste.
- [relieff](8_dimension_reduction_feature_selection/relieff.md) - Classement d'importance des prédicteurs avec ReliefF.
- [rotatefactors](8_dimension_reduction_feature_selection/rotatefactors.md) - Rotation de charges factorielles.
- [sequentialfs](8_dimension_reduction_feature_selection/sequentialfs.md) - Sélection séquentielle de variables avec un critère utilisateur.

## Plans d expériences


    
Fonctions pour plans d expériences et configuration de modèles.

  

### Functions

- [candexch](9_design_of_experiments/candexch.md) - Sélection D-optimale de lignes depuis un ensemble candidat.
- [candgen](9_design_of_experiments/candgen.md) - Générer un ensemble candidat pour les plans.
- [cordexch](9_design_of_experiments/cordexch.md) - Plan D-optimal avec une interface de type échange de coordonnées.
- [daugment](9_design_of_experiments/daugment.md) - Augmenter un plan D-optimal.
- [rowexch](9_design_of_experiments/rowexch.md) - Plan D-optimal par échange de lignes.
- [statget](9_design_of_experiments/statget.md) - Accéder aux valeurs de champs dans les structures d'options statistiques.
- [statset](9_design_of_experiments/statset.md) - Créer ou modifier des structures d'options statistiques.
- [x2fx](9_design_of_experiments/x2fx.md) - Convertir des facteurs en matrice de plan.


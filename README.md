 # T4 - Niveria Reboot

- Nom du groupe : Les Blueprintables
- Membres du groupe : [Fahri CETINKAYA](https://git.unistra.fr/fcetinkaya), [Yasmine CHETTATI](https://git.unistra.fr/ychettati), [Elena FRISON](https://git.unistra.fr/e.frison), [Martin FRISON](https://git.unistra.fr/martin.frison)
- Liens vers les évaluations T4 :
  - [BAKIRAY Jehat](https://git.unistra.fr/les-blueprintables/niveria-reboot/-/blob/main/evaluations/Evaluation-Jehat_Bakiray.md)
  - [DE AZEVEDO Mathis](https://git.unistra.fr/les-blueprintables/niveria-reboot/-/blob/main/evaluations/Evaluation-Mathis_DeAzevedo.md)
  - [GIESE Jean](https://git.unistra.fr/les-blueprintables/niveria-reboot/-/blob/main/evaluations/Evaluation-Jean_Giese.md)
  - [LÉGER Hugo](https://git.unistra.fr/les-blueprintables/niveria-reboot/-/blob/main/evaluations/Evaluation-Hugo_L%C3%A9ger.md)
  - [MUHARREMOGLU Acelya](https://git.unistra.fr/les-blueprintables/niveria-reboot/-/blob/main/evaluations/Evaluation-Acelya_Muharremoglu.md)
  - [SCHNEIDER-SYLVESTRE Martin](https://git.unistra.fr/les-blueprintables/niveria-reboot/-/blob/main/evaluations/Evaluation-Martin_Schneider-Sylvestre.md)
  - [WAHL Matéo](https://git.unistra.fr/les-blueprintables/niveria-reboot/-/blob/main/evaluations/Evaluation-Mat%C3%A9o_Wahl.md)

## Présentation du projet

Un engin détruit _Niveria_, une **station polaire franco-allemande** où les conditions de vie étaient insupportables, implantée à 1000 km de la côte antarctique. Vous incarnerez **l'architecte chargé de reconstruire la station** pour la rendre un minimum confortable pour les chercheurs et les techniciens qui y vivent pendant des mois, dans un milieu naturel extrêmement hostile.

### Captures d'écran

#### Écran de lancement :
<img src="game/screenshots/menu_screen.png" width="700" alt="Menu Screen">
<em>(Notez le jeu de mots !)</em>

#### Le début du jeu :
<img src="game/screenshots/main_screen.png" width="700" alt="Jeu en cours">

#### Choix et résultat :

<div style="display: flex; gap: 20px;">
  <img src="game/screenshots/choice1.png" width="550" alt="Choix">
  <img src="game/screenshots/choice2.png" width="550" alt="Résultat">
</div>

#### Écrans de fin :

<div style="display: flex; gap: 20px; margin-top: 10px;">
  <img src="game/screenshots/gameover.png" width="400" alt="Game Over">
  <img src="game/screenshots/gameover_exp.png" width="400" alt="Explications">
</div>

#### Procédures d'installation et d'exécution

Plusieurs options sont possibles.

#### Depuis le dépôt 

Appuyez sur le bouton "Fork/Créer une bifurcation" à droite. Une copie indépendante sera créée sur votre compte GitLab, que vous pourrez ensuite cloner sur votre machine :

```
git clone <url_de_votre_fork>
```

Si vous optez pour cette solution, assurez-vous d'avoir `git` (même s'il y a de fortes chances qu'il soit déjà installé). 

Une fois l'ensemble des fichiers est téléchargé sur votre machine, vous pourrez ouvrir `project.godot` et lancer le jeu.

Si vous n'avez pas Godot Engine, sachez qu'il s'installe très facilement depuis son [site officiel](https://godotengine.org/download/).

#### Depuis l'exécutable

Vous pouvez également télécharger directement le fichier binaire, [pour Linux](niveria-reboot-linux.zip) ou [pour Windows](niveria-reboot-windows.exe).

## Cahier des charges

Ceci est un _serious game_, ou jeu sérieux, c'est-à-dire, éducatif.

Il a été inspiré par un retour d'expérience apporté par un ancien résident d'une station polaire antarctique réelle, _Concordia_ (voir plus d'informations sur le site de l'Institut polaire français ci-dessous, ainsi que les documents fournis dans le répertoire `bibliography`).

### Objectifs pédagogiques

Les objectifs pédagogiques consistent à sensibiliser le joueur, qui découvre probablement tout ce qui concerne l'Antarctique et les projets scientifiques français ou internationaux qui y sont menés, aux idées suivantes :
 
- **Contrairement à ce qu'on pourrait imaginer, le travail d'un architecte est essentiel dans une station polaire.**
	- Chaque détail architectural détermine la survie et la productivité dans les conditions extrêmes qui y règnent.
- **On peut et on doit humaniser la recherche dans les milieux hostiles comme l'Antarctique.**
	- Une conception centrée sur l'humain est bénéfique pour les équipes aussi bien que pour la qualité des travaux réalisés.
- **L'architecture polaire préfigure les habitats extraterrestres.**
	- Les solutions élaborés ici peuvent servir de prototype pour de futures bases lunaires ou martiennes.

#### Objectifs pédagogiques avancés 

- **L'architecture de la station n'est pas accessoire, elle permet d'améliorer considérablement les conditions de vie dans un milieu hostile** nécessitant une adaptation :
	- aux conditions physiques et climatiques extrêmes,
	- à l''enfermement,
	- à l'isolement,
	- à un manque d'intimité flagrant (chambre, douche, WC, canapé du salon), 
	- aux conflits qui se déclenchent pour des raisons personnelles ou communautaires ;
- **L'architecture de la station devrait pallier les problèmes existants, qui impactent déjà le quotidien des résidents** :
	- manque d'espace de vie, 
	- absence d'insonorisation dans les chambres et les laboratoires, 
	- mauvaise isolation thermique des passerelles et contraste de températures,
	- difficultés de faire une sieste, 
	- manque de places à la cantine,
	- difficultés pour partager l'espace commun ;
- **L'architecture de la station devrait évoluer avec l'évolution des mentalités** :
	- À l'heure qu'il est, les besoins spécifiques des femmes devraient encore être pris en considération pour quiconque conçoit l'intérieur d'une station polaire
		- toilettes adaptées, 
		- produits hygiéniques,
		- éventuellement espaces d'intimité pour mieux vivre les problèmes dus au cycle hormonal ou pour faire face à des problèmes de harcèlement;
- **Des mesures concrètes peuvent être prises pour mieux aménager l'espace de vie, remettant l'humain au centre de la conception architecturale** :
	- choix de couleurs et de matériaux,
	- ajustement de la lumière artificielle,
	- meilleure organisation des espaces de loisirs ;
- **Les conditions physiques en Antarctiques étant proches de celles de la Lune, les stations antarctiques servent de laboratoires aux recherches spatiales** :
	- recyclage,
	- pressurisation,
	- gestion de l'isolement.

#### Références

- [Encyclopédie polaire](https://www.polarpod.fr/fr/encyclopedie/antarctique/3-milieu/2-le-climat-antarctique)
- [FOSCARI, Giulia (2021), Antarctic Resolution](https://www.lars-mueller-publishers.com/antarctic-resolution?srsltid=AfmBOoohu21izuq56Y0qhLvg80N8TB85wES-_zovjIF_hFqlzF0zfYiM)
- [Institut polaire français Paul-Émile Victor](https://institut-polaire.fr/fr/)
- [Le traité sur l'Antarctique](https://www.ats.aq/f/antarctictreaty.html)
- [SARGENTI, Justin (2023), Interview sur Concordia, Impact#6](https://www.fpa2.org/en/news/impact-6-08349)

### Description des fonctionnalités

#### Simulation

- Le pas de la simulation est d'un mois.
- La station est composée de plusieurs éléments
- Concrètement, le jeu consiste à faire des choix en répondant aux suggestions d'aménagment, qu'il s'agisse de l'intérieur des bâtiments, de meubles, d'équipements de loisirs, de choix de design... En revanche, l'architecte n'a pas de prise sur la forme des bâtiments ni le plan de la station.
- Les **budgets initial et restant** sont calculés et affichés sur la barre de status, en haut de l'écran. Ce budget est, bien entendu, commun à tous les éléments de la station et s'élève à 18 millions d'euros par an. Il va de soi qu'il sera partagé entre les différentes missions scientifiques réalisées à la station (en sismologie, météorologie, écologie, études spatiales...)
- Deux blocs d'indicateurs sont calculés pour toute station, mais aussi pour chaque installation en partilier :
	- **confort** des résidents, qui est la visée principale de l'architecte d'une station polaire, sa raison d'être dans ce lieu inhospitalier ;
	- **état** des bâtiments et des infrastructures. Généralement, il est tout à fait satisfaisant, car un accident pourrait être mortel, mais comme n'importe quels matériels, ceux de la station polaire se dégradent aussi, surtout ceux qui sont exposés au froid extrême dehors. Plus les infrastructures sont en mauvais état, plus il faudra octroyer de moyens à leur réparation rapide, si possible immédiate.
- Dans cette première déclinaison de notre jeu, **l'architecte** ne manipule pas directment des objets ou des matériaux, mais fait des choix parmi ceux proposés. Certains de ces choix sont utiles et bénéfiques, d'autres n'apportent pas de changements considérables, d'autres encore peuvent avoir des effets délétères. Une fois que le joueur a validé son choix en  cliquant sur la proposition qu'il privilégie, son choix est évalué, avec un explication à la clé, affichée à côté du choix qu'il a fait.
- Les interventions du joueur sont limitées par le budget, que certains aléas peuvent diminuer encore. Le jeu s'achève donc au moment où le joueur n'a plus d'argent - ou avant en cliquant sur le bouton de sortie, s'il ne souhaite pas rester jusqu'à la fin. Dans les deux cas, un récapitulatif de ses actions est affiché, avec un score basé sur le niveau de confort atteint. 
- Dans la version avec authentification, les résultats sont sauvegardés dans un fichier CSV. Ainsi pourra-t-il consulter ses résultats précédents pour se perfectionner.

#### Interface

Ce jeu est plus agréable à contrôler avec la souris, à défaut avec le pavé tactile.

L'interface du jeu se compose des éléments suivants :

- Une **fenêtre d'accueil**, qui introduit le jeu tout en montrant un vrai paysage de l'Antarctique ;
- La **vue d'ensemble**, permettant de visualiser la station en entier et d'appréhender les grosses modifications qui s'imposent ;
- La **barre de statut** en haut de l'écran, qui agrège les indicateurs tels que le budget restant, le confort des personnels et l'état actuel des bâtiments. Au milieu de la barre de statut, un résumé de l'histoire est proposé ; il est mis à jour au fil du temps ;
- La **vue bâtiment**, qui affiche des informations au clic sur un bâtiment, telles que description, principales caractéristiques techniques (matériaux, technologies), couleurs utilisées, nombre de personnes qui sont rattachées à telle structure ;
- le **panel d'action** contenant des boutons qui affichent des suggestions de :
	- construction,
	- aménagement,
	- réorganisation, selon le choix de l'auteur ;
- Les **bulles pop-up**, qui fournissent des informations complémentaires et des explications. Ces dernière tendent à être très techniques, sans pour autant être hermétiques, notree préoccupation majeure restant la vulgarisation scientifique. ;
- Une **fenêtre de fin de partie**, qui donne le récapitulatif des actions menées et affiche le score.

#### Actions du joueur

Le joueur peut :

- Cliquer sur un module de la station polaire, pour afficher les informations qui en relèvent, en modifier des paramètres (suivant le nature du module, car certains ne prévoient pas de modifications de valeurs) ;
- Cliquer sur un bouton de suggestion pour créer un nouvel élément de la structure, aménager l'espace existant ou encore repenser l'organisation actueelle, respectivement ;
- Choisir une action dans la liste, affichée sur le panel pendant le temps que le joueur prendra à réfléchir ;
- Valider ses actions du mois et prendre connaissance des résultats intermédiaires :
	- Le score est recalculé ;
	- Une brève explication de ce qu'impliquent vos choix est proposé.
	
Les explications tendent à être très techniques, sans pour autant être hermétiques, notree préoccupation majeure restant la vulgarisation.

Ce jeu n'étant pas chronométré, le joueur peut prendre le temps de réfléchir aux solutions qui lui sont proposées, afin d'en choisir celle qui le convainc le plus.

### Scénario

Suite à une destruction de la station _Niveria_ - on se demande si c'était un acte volontaire provenant d'un pays belligérant, au mépris du _Traité sur l'Antarctique_, ou simplement une démolition de bâtiments vétustes - les différents modules la composant doivent être reconstruits. Voilà donc une bonne occasion, pour l'architecte incarné par le joueur, de réaménager l'espace intérieur de ces installations, celles à vocation technique aussi bien que celles de vie.

Pour ce faire, il a à sa disposition un budget fixe restreint et doit diriger les travaux pour maximiser le confort de l'équipe résidant à la base et en prenant des décisions avisées au rythme mensuel. Son score à la fin du jeu dépend essentiellement du confort apporté par la station finale, mais aussi des phénomènes naturels et d'autres aléas.

Au début du jeu, on est en novembre ; il importe de savoir que l'équipe de 80 personnes actuellement présentes à la station sera réduite à seulement 15 pendant l'hiver, soit à partir du mois de mars. Le temps passe vite, et il va falloir se préparer aux conditions les plus hostiles possibles, avec -70°C dehors, la nuit 24h/24, la neige qui ressemble davantage à d'énormes grêlons et l'impossibilité d'être rapatrié à la demande...

Face à ces défis, l'architecte s'efforcera de rendre le chez-soi provisoire des chercheurs et des techniciens confortable, reposant et, de manière générale, adapté à leurs besoins.

Deux fins de jeu sont possibles :

- Cela se solde par un échec si on a épuisé le budget avant l'heure. Malheureusement, faire de la recherche en Antarctique demande des moyens très importants, impossible pour un particulier de financier ce projet !
- Si on arrive à réagir à tous les problèmes et à faire tous les choix dans les limites du budget, la station continuera de fonctionner dans tous les cas, mais vous pourrez vous flatter d'avoir embelli le quotidien des chercheurs et techniciens qui y résident - ou, au contraire, leur gâcher complètement leurs longs mois d'hivernance...

_Reboot_ ta Niveria !

### Contraintes de développement

Ce jeu a été développé avec le moteur [Godot Engine 4](https://godotengine.org/), versions 4.4 et 4.3 selon les membres. Certains  ont travaillé sur une machine Linux, d'autres sur Windows. Nous confirmons que le jeu fonctionne parfaitement sur les deux.

À noter qu'il s'agit de GDScript (langage natif de Godot), pas de Godot C# (plus lourd et plus difficile à partager, mais c'est le prix à payer pour son universalité).

Le code, contenu dans le répertoire [game/res/code/](game/res/code/) (modèles et contrôleurs) et [game/interface/](game/interface/) (vues)), est modularisé suivant le patron de conception MVC + Observer.

### Fonctionnalités et scénarios avancés 

- Ce jeu aurait pu être développé en 3D, probablement avec intégration de personnages qui se déplacent (personnels de la station, manchots, yetis, hallucinations...) et d'animations (transports qui roulent, neige - ou plutôt _névé_, qui tombe, aurore australe...) ;
- Nous partons de l'idée que la station, bien que présumée détruite au lancement du jeu, possède toujours les mêmes modules, dont on n'a pas le droit de varier la forme. On pourrait imaginer un scénario où le joueur la reconstruit vraiment à zéro, un module après l'autre, sur plusieurs années. Par contre, il faudrait que les choix conceptuels adoptés soient réalistes d'un point de vue du génie polaire, techniquement réalisables en réalité ;
- En l'état, le jeu reflète une vue d'ensemble. Dans une version ultérieure, on pourrait choisir de faire un zoom sur un objectif spécifique de l'architecture polaire, en approfondissant et en proposant des vues détaillée de certaines zone de la carte, voire d'une vue en coupe qui permettrait de réellement visualiser l'intérieur d'un ou de plusieurs modules ;
- Au lieu de proposer des réponses à choisir dans la liste, mettre à la disposition du joueur une "boîte à outils" qu'il pourra manipuler ;
- Il serait possible d'introduire des niveaux de difficulté ;
- Modéliser la relation humaine dans le jeu : le fait de ne pas avoir le même rapport avec les membres de l'équipe peut le faire avancer ou le freiner, le décourager ou le stimuler ;
- Exploiter, dans le scénario du jeu, que la station soit utilisée conjointement par deux nations, la France et l'Allemagne ;
- Faire alterner les saisons, l'été et l'hiver polaires, avec des adaptations saisonnières de l'aménagement ;
- Modéliser les déplacements des personnels entre les différents modules de la station ;
- Ajouter un tableau de bord avec des conditions météorologiques réelles.

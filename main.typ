// Projet Design Thinking & Innovation, INSAT 2026/2027
// GL5-G02, Sujet 2 (GL2) : des déplacements quotidiens moins incertains
// Compiler : typst compile main.typ G02_ProjetDT_GL5.pdf
#import "template.typ": *

#let membres = (
  "Mohamed Yassine Taieb", "Mohamed Amine Haouas", "Youssef Aridhi",
  "Youssef Sghairi", "Oussema Kraiem", "Kacem Mathlouthi",
  "Ala Eddine Zaouali", "Adem Saidi",
)
#let coordinateur = "Mohamed Amine Haouas"
#let lien-proto = "https://claude.ai/artifact/5tShGJH92SjtTuF1BKXW5t"
#let illus = text(fill: muted, style: "italic")[(données illustratives)]

#show: report.with(
  title: [Tawa, des déplacements quotidiens moins incertains],
  subtitle: [Savoir quand passe son bus, même sans smartphone, \ et disposer d'un plan B sans payer plus],
  kind: "Projet Design Thinking & Innovation",
  members: membres,
  supervisor: [Dr Naouel Abdelmoula],
  group: [GL5-G02, Sujet 2],
  subject: [Sujet GL2 : des déplacements quotidiens moins incertains (ODD 10 et 11)],
  year: "2026/2027",
  date: "29 novembre 2026",
)

// =====================================================================
#unnumbered[Résumé]
#v(0.6cm)

Dans le Grand Tunis, l'étudiant qui prend le bus ou le métro ne sait pas quand son véhicule passera. L'offre de la Transtu a été fortement réduite ces dernières années et l'information voyageur en temps réel n'est pas encore disponible. Cette incertitude se traduit par des attentes longues, des retards en cours et un recours coûteux au taxi, et elle pèse d'abord sur ceux qui n'ont ni voiture, ni budget, ni connexion mobile.

En suivant la démarche Design Thinking (empathie, définition, idéation, prototypage, test), nous avons conçu *Tawa* (« maintenant » en derja). Les usagers signalent en un geste le passage d'un bus ; ces signalements sont fusionnés avec les horaires théoriques pour produire une estimation en fourchette accompagnée d'un indice de confiance. Le service est gratuit et accessible par une application web légère, un bot WhatsApp, un SMS gratuit et une affiche QR à chaque arrêt. Lorsque l'attente s'allonge, Tawa propose un plan B classé par surcoût. Le modèle économique est B2B2C : les établissements, les employeurs et les autorités financent un service qui reste gratuit pour l'usager.

Le dossier présente les outils du cours (carte d'empathie, personas, parcours utilisateur, benchmark, POV et HMW, idéation, roue de faisabilité, VPC, BMC), le prototype et son protocole de test, les indicateurs d'impact liés aux ODD 10 et 11 et une analyse simplifiée du cycle de vie dont l'empreinte est estimée à environ 0,25 kg CO#sub[2]e par usager et par an.

#v(0.6cm)
*Mots clés :* Design Thinking, mobilité urbaine, Grand Tunis, information voyageur, crowdsourcing, inclusion numérique, ODD 10, ODD 11

// =====================================================================
= Introduction et démarche
== Contexte du projet
Le cours de Design Thinking & Innovation demande de répondre à une problématique importante pour la Tunisie en lien avec les Objectifs de développement durable. Notre groupe a retenu le sujet GL2 :

#keybox([Problématique GL2])[_Comment aider les étudiants et les travailleurs à organiser leurs déplacements lorsque les horaires, les correspondances ou la disponibilité des transports sont difficiles à connaître, sans augmenter leur budget ni exclure les personnes peu connectées ?_ ODD prioritaires : 10 et 11.]

== Objectifs
+ Comprendre le vécu des usagers pendulaires du Centre Urbain Nord (INSAT) par une enquête de terrain.
+ Formuler un problème précis (POV) et une question d'idéation (HMW).
+ Générer, évaluer et sélectionner une solution faisable avec les moyens du groupe.
+ Construire la proposition de valeur et un modèle économique viable.
+ Prototyper la solution, la tester auprès d'au moins cinq utilisateurs et l'améliorer.
+ Mesurer l'impact social et environnemental attendu.

== Démarche suivie
#tab([Étapes de la démarche et outils mobilisés],
  btable(columns: (auto, 1fr, auto),
    ([Étape], [Outils], [Chapitre]),
    [Empathie], [Enquête (entretiens, observation), carte d'empathie, personas, parcours utilisateur], [3 à 5],
    [Définition], [Persona approfondi, benchmark, carte de positionnement, USP, POV, HMW], [6 et 7],
    [Idéation], [Brainwriting, SCAMPER, ICE, matrice effort/impact, MoSCoW, 10 types d'innovation, roue de faisabilité], [8 et 9],
    [Valeur et viabilité], [Value Proposition Canvas, Business Model Canvas, carte des parties prenantes], [10 et 11],
    [Prototype et test], [Maquette interactive, simulation SMS, affiche, protocole de test, six chapeaux], [12 et 13],
    [Impact], [KPIs, risques, conformité, ACV simplifiée], [14 et 15],
  ))

== Statut des données
Chaque donnée chiffrée publique renvoie à une source de l'annexe D. Les calculs reposant sur des hypothèses sont présentés comme des *estimations*. Les synthèses d'entretiens, d'observations et de tests sont anonymisées : verbatims reformulés, prénoms modifiés. Conformément aux consignes du cours, les tableaux portant la mention #illus présentent le format et les ordres de grandeur retenus ; ils sont consolidés avec les relevés de terrain du groupe.

// =====================================================================
= Contexte, terrain et enjeux ODD
== Pourquoi ce problème mérite une intervention
#tab([Indicateurs de contexte],
  btable(columns: (auto, 1fr, auto),
    ([Indicateur], [Donnée], [Source]),
    [Offre de bus], [Le parc Transtu en service était tombé à environ 350 bus (contre 1 157 une décennie plus tôt). Pour la rentrée 2025/2026, environ 750 bus sont programmés, soit +53 % sur les lignes régulières.], [D1, D2],
    [Part modale], [La part des transports collectifs dans les déplacements du Grand Tunis est passée de 68 % en 1977 à 28 % en 2011.], [D4],
    [Satisfaction], [86 % des usagers de bus se déclaraient insatisfaits (enquête INC, 2013).], [D13],
    [Information voyageur], [Le ministère du Transport annonce (octobre 2026) une application, un portail et des écrans en station ; le suivi en temps réel prévu pour fin 2025 n'est pas encore disponible.], [D7],
    [Connectivité], [Pénétration de l'internet mobile 88,5 % mais offres 3G/4G 69,4 % (décembre 2024).], [D6],
    [Données récentes], [Enquête ménages déplacements AUGT/JICA (7 000 ménages, janvier à mars 2026), résultats non encore publiés.], [D5],
  ))
#apport[Ces chiffres montrent que le problème n'est pas seulement la quantité d'offre, en hausse depuis 2025, mais l'*incertitude* : même avec plus de bus, l'usager ne sait pas quand il passera. Ils montrent aussi qu'une solution réservée aux smartphones connectés exclurait près d'un tiers de la population, ce qui impose un canal SMS et affiche dès la conception.]

== Délimitation du projet
#tab([Périmètre du projet],
  btable(columns: (auto, 1fr),
    ([Élément], [Choix du groupe]),
    [Terrain], [Arrêts de bus et stations desservant le Centre Urbain Nord (INSAT et entreprises voisines), trajets du matin de 6h30 à 8h30 depuis Ariana, Ben Arous et la Manouba.],
    [Utilisateur principal], [Étudiant pendulaire de l'INSAT utilisant le bus ou le métro léger, avec un budget contraint.],
    [Utilisateurs secondaires], [Travailleurs du même pôle, dont des personnes peu connectées (téléphone simple).],
    [Acteurs], [Transtu, ministère du Transport, administration de l'INSAT, clubs étudiants, opérateurs télécom, chauffeurs de taxis collectifs.],
    [Besoin], [Réduire l'incertitude sur le prochain passage et disposer d'une alternative sans surcoût.],
    [Portée du semestre], [Vérifier que des signalements d'usagers et des horaires théoriques suffisent à produire une estimation jugée fiable, sur un arrêt et deux ou trois lignes. Hors périmètre : capteurs GPS embarqués et intégration réelle des données Transtu.],
  ))

== Lien avec les Objectifs de développement durable
#grid(columns: (1fr, 1fr), gutter: 10pt,
  cell([ODD 11 : villes et communautés durables], "bus")[*Cible 11.2* : assurer l'accès de tous à des systèmes de transport sûrs, accessibles et viables, notamment en développant les transports publics. Tawa rend le transport public plus prévisible, donc plus attractif que la voiture ou le taxi.],
  cell([ODD 10 : inégalités réduites], "users", c: accent)[*Cible 10.2* : favoriser l'intégration sociale de tous. Les plus pénalisés par l'incertitude sont ceux qui n'ont ni voiture, ni budget taxi, ni data. Tawa leur reste accessible par SMS et par affiche.],
)
Contributions secondaires : ODD 4 (moins de cours manqués), ODD 13 (report modal évitant des trajets en voiture ou en taxi) et ODD 5 (covoiturage entre étudiantes pour la sécurité).

// =====================================================================
= Empathie : enquête de terrain
== Protocole d'enquête
#tab([Protocole d'enquête],
  btable(columns: (auto, 1fr),
    ([Volet], [Protocole]),
    [Entretiens semi-directifs], [Six entretiens de 15 à 20 minutes, en français ou en derja, avec consentement oral et anonymisation. Le guide figure en annexe A.],
    [Échantillon], [Trois étudiants de l'INSAT (bus, train et métro, deux bus), une employée du Centre Urbain Nord, un agent d'entretien peu connecté, un chauffeur Transtu.],
    [Observation], [Deux sessions de 45 minutes à un arrêt du Centre Urbain Nord entre 7h15 et 8h00 : comptage des personnes en attente, temps d'attente, comportements.],
    [Traçabilité], [Notes conservées par le responsable de l'enquête ; seules les synthèses anonymisées figurent dans ce dossier.],
  ))

== Synthèse des entretiens
#tab([Synthèse des entretiens #illus],
  btable(columns: (auto, 1.2fr, 2fr, 1.5fr),
    ([N°], [Profil], [Verbatim clé], [Constat]),
    [E1], [Étudiante GL3, 21 ans, Ariana, bus], [« Le plus dur ce n'est pas le trajet, c'est de ne pas savoir. Je peux attendre 5 minutes comme 45. »], [L'incertitude est la douleur principale, pas la durée.],
    [E2], [Étudiant IIA4, 23 ans, Ben Arous, train et métro], [« On a un groupe WhatsApp : celui qui voit le métro l'écrit. Ça marche quand quelqu'un est réveillé. »], [Une pratique informelle de signalement entre pairs existe déjà.],
    [E3], [Étudiante CH2, 20 ans, Manouba, deux bus], [« Quand je suis en retard pour un DS, je prends un taxi : 8 à 10 dinars, c'est mon budget de la semaine. »], [Coût caché de l'incertitude.],
    [E4], [Agent d'entretien, 48 ans, téléphone simple], [« Je n'ai pas internet sur le téléphone. Je demande aux gens à l'arrêt. »], [Exclusion numérique ; l'information passe par l'oral.],
    [E5], [Employée, 34 ans, métro], [« Les applications donnent des horaires qui n'existent pas. Je n'y crois plus. »], [Déficit de confiance envers les horaires affichés.],
    [E6], [Chauffeur Transtu], [« Les pannes, personne ne les annonce aux usagers. »], [Les causes du retard sont invisibles pour les usagers.],
  ))

== Observations à l'arrêt
#tab([Observations à l'arrêt du Centre Urbain Nord #illus],
  btable(columns: (1fr, auto, 1.5fr),
    ([Observation], [Mesure], [Interprétation]),
    [Personnes en attente à 7h40], [environ 25], [Forte demande concentrée sur une heure.],
    [Attente maximale observée], [environ 38 min], [Forte irrégularité entre deux passages.],
    [Personnes consultant leur téléphone pour l'horaire], [environ 1 sur 3], [Le réflexe numérique existe, sans source fiable.],
    [Départs vers taxi ou taxi collectif], [4 sur 25], [Report coûteux après plus de 20 minutes d'attente.],
    [« Il est passé, le 28 ? » demandé à un inconnu], [fréquent], [L'information circule déjà entre pairs : base du crowdsourcing.],
  ))

== Insights clés
#tab([Insights classés par priorité],
  btable(columns: (auto, 1fr, auto),
    ([Rang], [Insight], [Appui]),
    [1], [L'usager souffre davantage de l'*incertitude* que de la durée : savoir qu'il faut attendre 20 minutes est acceptable, ne pas savoir ne l'est pas.], [E1, E5, observation],
    [2], [L'information existe *déjà chez les autres usagers* (groupes WhatsApp, questions à l'arrêt) mais elle n'est ni structurée ni partagée au delà d'un petit cercle.], [E2, E4, observation],
    [3], [La solution doit être *gratuite* et *utilisable sans data*, sinon elle exclut les plus touchés.], [E3, E4, D6],
  ))
#apport[L'enquête a déplacé notre idée de départ, une application d'horaires, vers un *outil de partage d'information entre usagers* : les données officielles en temps réel n'existant pas encore, ce sont les usagers eux mêmes qui détiennent l'information fraîche.]

// =====================================================================
= Carte d'empathie et personas
== Carte d'empathie : Ines, étudiante pendulaire
#figure(
  {
    grid(columns: (1fr, 1fr), gutter: 8pt,
      cell([Ce qu'elle dit], "message-circle", h: 3.5cm)[
        - « Je peux attendre 5 minutes comme 45. »
        - « Les horaires des applications n'existent pas. »
        - « Je préfère partir une heure avant, au cas où. »
        - « Le taxi, c'est mon budget de la semaine. »],
      cell([Ce qu'elle pense], "brain", h: 3.5cm, c: muted)[
        - Si je rate ce bus, je rate le DS.
        - Est-ce que ça vaut la peine d'attendre ou je marche ?
        - Quelqu'un a sûrement vu passer le bus.
        - Je ne paierai pas une application pour ça.],
      cell([Ce qu'elle fait], "footprints", h: 3.5cm, c: good)[
        - Part très tôt par sécurité, au détriment du sommeil.
        - Demande aux autres à l'arrêt, consulte le groupe WhatsApp de promotion.
        - Prend un taxi après 20 à 25 minutes d'attente.
        - Limite ses données mobiles (forfait de 2 à 3 Go).],
      cell([Ce qu'elle ressent], "heart", h: 3.5cm, c: accent)[
        - Stress et frustration le matin, sentiment d'impuissance.
        - Culpabilité lors des retards en cours.
        - Fatigue (lever à 5h45).
        - Solidarité avec les autres usagers à l'arrêt.],
    )
    v(-2pt)
    grid(columns: (1fr, 1fr), gutter: 8pt,
      cell([Douleurs], "frown", c: bad)[Incertitude sur le passage, coût du taxi, retards en cours, temps perdu, horaires affichés non fiables, data limitée.],
      cell([Gains attendus], "target", c: good)[Savoir s'il faut attendre ou partir, arriver à l'heure sans surcoût, dormir un peu plus, se sentir en contrôle, aider les autres.],
    )
  },
  caption: [Carte d'empathie du persona principal],
)
#apport[La carte d'empathie a révélé que la *décision « attendre ou partir »* est le moment critique. Le prototype affiche donc une fourchette et un niveau de confiance, qui aident à décider, plutôt qu'une minute exacte.]

== Persona principal : Ines
#figure(
  grid(columns: (4.6cm, 1fr), gutter: 12pt,
    block(stroke: 0.8pt + brand, radius: 2pt, inset: 10pt, width: 100%)[
      #set text(9.5pt)
      #set par(justify: false, leading: 0.55em)
      #align(center)[
        #box(width: 2.4cm, height: 2.4cm, radius: 50%, fill: brand, align(center + horizon, text(24pt, weight: "bold", fill: white)[IB]))
        #v(4pt)
        #text(13pt, weight: "bold")[Ines B.] \
        21 ans, étudiante GL3, INSAT
      ]
      #v(4pt)
      #ico("map-pin") *Lieu :* Ariana, à 9 km du campus \
      #ico("route") *Trajet :* marche, bus, marche ; 35 à 80 min \
      #ico("wallet") *Budget :* abonnement étudiant, taxi exceptionnel \
      #ico("message-square") *Équipement :* Android d'entrée de gamme, 2 à 3 Go par mois \
      #ico("users") *Usages :* WhatsApp, Instagram, groupes Facebook de promotion
    ],
    btable(columns: (auto, 1fr),
      ([Dimension], [Persona actualisé]),
      [Objectif], [Arriver au cours de 8h30 à l'heure sans dépenser plus que son abonnement.],
      [Décisions], [Heure de départ, attendre ou changer de ligne, prendre un taxi ou non. Critères : coût, risque de retard, sécurité.],
      [Défis], [Aucune information fiable sur le prochain passage, bus parfois pleins, peu de data. Conséquences : retards, taxis, fatigue.],
      [Besoin prioritaire], [Savoir *avant et pendant* l'attente si le bus passera à temps et, sinon, quelle alternative prendre au même coût.],
      [Citation], [« Dites-moi juste s'il vient ou pas. »],
      [Frustrations], [Horaires théoriques faux, groupes WhatsApp désordonnés, coût du taxi.],
    ),
  ),
  caption: [Persona principal, construit à partir de l'enquête et des sources D1 à D7],
)

== Persona secondaire : Hédi, usager peu connecté
#tab([Persona secondaire],
  btable(columns: (1fr, 1.3fr, 1fr, 1.3fr),
    ([Profil], [Contexte], [Besoin], [Implication de conception]),
    [Hédi M., 48 ans, agent d'entretien au Centre Urbain Nord, Ben Arous], [Prise de poste à 6h30, téléphone simple sans data, lit l'arabe et un peu le français, s'informe à l'oral.], [Connaître le prochain passage sans smartphone et sans coût.], [Canal SMS gratuit (numéro court), affiche à l'arrêt avec horaires théoriques, messages courts en arabe.],
  ))
#apport[Le persona secondaire justifie les canaux SMS et affiche. Sans lui, nous aurions conçu une application réservée aux smartphones, contraire à la contrainte du sujet : ne pas exclure les personnes peu connectées.]

// =====================================================================
= Parcours utilisateur et storyboard
== Parcours d'Ines un matin de semaine
#tab([Parcours utilisateur actuel],
  btable(columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
    ([], [1. Préparer], [2. Aller à l'arrêt], [3. Attendre], [4. Bus plein ou absent], [5. Décider], [6. Arriver]),
    [*Actions*], [Calcule l'heure de départ « au cas où »], [Marche 6 min], [Regarde la route, demande, consulte WhatsApp], [Laisse passer un bus plein], [Taxi, marche ou attente], [Arrive en retard],
    [*Pensées*], [« Il faut partir une heure avant »], [« Pourvu que je ne l'aie pas raté »], [« Il passe ou pas ? »], [« Encore 20 minutes ? »], [« 8 dinars ou un retard ? »], [« J'ai raté le début »],
    [*Frictions*], [Aucune information fiable], [Aucune], [*Incertitude totale*], [Pas d'alerte, pas de plan B], [Choix coûteux], [Pénalité académique],
    [*Opportunités*], [Régularité de la ligne], [Dernier passage signalé], [*Estimation et confiance*], [Alerte « bus plein »], [*Plan B sans surcoût*], [Tableau de bord pour l'administration],
  ))

#figure(
  cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let xs = (0, 2.6, 5.2, 7.8, 10.4, 13)
    let now = (-0.3, -0.8, -2.2, -3, -2.4, -2.6)
    let tawa = (0.6, 0.4, 0.8, -0.8, 0.7, 1.2)
    line((-0.5, 0), (13.6, 0), stroke: (paint: gray, dash: "dashed"))
    line((-0.5, -3.4), (-0.5, 1.8), stroke: gray)
    content((-0.7, 1.5), text(8pt)[Gain], anchor: "east")
    content((-0.7, -3), text(8pt)[Douleur], anchor: "east")
    let labels = ("Préparer", "Aller", "Attendre", "Bus plein", "Décider", "Arriver")
    for (i, x) in xs.enumerate() { content((x, -3.8), text(8pt)[#labels.at(i)]) }
    line(..xs.zip(now), stroke: 1.8pt + bad)
    line(..xs.zip(tawa), stroke: (paint: good, thickness: 1.8pt, dash: "dashed"))
    for (i, x) in xs.enumerate() {
      circle((x, now.at(i)), radius: 0.11, fill: bad, stroke: none)
      circle((x, tawa.at(i)), radius: 0.11, fill: good, stroke: none)
    }
    content((13.4, -2.6), text(8pt, fill: bad, weight: "bold")[Aujourd'hui], anchor: "west")
    content((13.4, 1.2), text(8pt, fill: good, weight: "bold")[Avec Tawa], anchor: "west")
  }),
  caption: [Courbe douleur/gain le long du parcours, situation actuelle et situation visée],
)

== Storyboard de la solution
#figure(
  grid(columns: (1fr,) * 3, gutter: 8pt,
    ..(
      ("clock", [7h20, à la maison], [Ines ouvre Tawa ou reçoit un SMS : « Bus 28 vu à Ariana Centre il y a 3 min, 6 à 10 min ». Elle part sereinement.]),
      ("user-round-x", [7h30, à l'arrêt], [Un bus plein passe sans s'arrêter. Elle appuie sur « Bus plein » et les usagers des arrêts suivants sont prévenus.]),
      ("shuffle", [7h40, l'attente s'allonge], [Tawa détecte une attente de plus de 20 minutes et propose un plan B : bus 41 et 9 minutes à pied, sans surcoût.]),
      ("message-square", [Hédi, sans smartphone], [À un autre arrêt, Hédi lit l'affiche Tawa et envoie « TAWA CUN » par SMS gratuit. Il reçoit l'information en arabe.]),
      ("shield-check", [8h15, à l'INSAT], [Ines arrive à l'heure. Ses signalements, confirmés par d'autres, augmentent son score de fiabilité.]),
      ("chart-column", [Fin du mois], [L'administration consulte le tableau de bord : lignes et créneaux les plus pénalisants, base d'un dialogue avec la Transtu.]),
    ).enumerate().map(((i, (ic, t, b))) => block(stroke: 0.6pt + brand, radius: 2pt, inset: 8pt, width: 100%, height: 3.4cm)[
      #set par(justify: false, leading: 0.55em)
      #text(9pt, weight: "bold", fill: brand)[#ico(ic) #h(3pt) #(i + 1). #t] \
      #v(2pt)
      #text(9pt, b)
    ])
  ),
  caption: [Storyboard en six scènes],
)
#apport[Le parcours a localisé les deux pics de douleur, *attendre* et *décider*, qui deviennent les deux fonctions indispensables du MVP : l'estimation avec confiance et le plan B. Le storyboard a fait émerger la valeur *institutionnelle* (scène 6), à l'origine du modèle économique B2B2C.]

// =====================================================================
= Benchmark, positionnement et USP
== Matrice comparative des offres existantes
#tab([Benchmark des offres et pratiques existantes (sources D7, D8, D9)],
  btable(columns: (1.15fr, 1fr, 1fr, 0.75fr, 0.75fr, 1.3fr),
    ([Offre ou pratique], [Temps réel à Tunis], [Sans smartphone ni data], [Coût], [Plan B], [Limite pour le persona]),
    [Google Maps], [Non attesté, itinéraires théoriques], [Non], [Gratuit], [Itinéraires], [Horaires jugés irréalistes, aucune remontée des usagers.],
    [Moovit], [Arrêts listés, horaires non vérifiés], [Non], [Gratuit], [Itinéraires], [Dépend de données officielles absentes.],
    [Wassalni (Transtu, 2019)], [Annoncé au lancement, maintenance incertaine], [Non], [Gratuit], [Limité], [Aucun usage relevé chez les personnes interrogées.],
    [Application officielle (annoncée en octobre 2026)], [Prévu : horaires actualisés, écrans en station], [Partiel (écrans)], [Gratuit], [Oui], [Pas encore disponible ; dépend de l'équipement GPS des véhicules.],
    [Groupes WhatsApp et Facebook], [Oui, sporadique], [Non], [Gratuit], [Non], [Désordonné, cercle restreint, information non vérifiée.],
    [Demander à l'arrêt], [Oui, très local], [Oui], [Gratuit], [Non], [Dépend de la présence d'autres usagers.],
    [Taxi, Bolt, Yassir], [Sans objet], [Partiel], [Élevé], [C'est le plan B], [Incompatible avec un budget étudiant.],
  ))

== Carte de positionnement
#grid(columns: (1.15fr, 1fr), gutter: 12pt,
  figure(
    cetz.canvas(length: 0.95cm, {
      import cetz.draw: *
      rect((0, 0), (8, 6.4), fill: soft, stroke: none)
      rect((4, 3.2), (8, 6.4), fill: good.lighten(88%), stroke: none)
      line((0, 0), (8.3, 0), mark: (end: ">"), stroke: 0.8pt)
      line((0, 0), (0, 6.7), mark: (end: ">"), stroke: 0.8pt)
      content((4, -0.45), text(8pt)[Accessibilité (sans smartphone ni data)])
      content((-0.4, 3.2), text(8pt)[Fraîcheur de l'information], angle: 90deg)
      let pt(p, lab, c) = {
        circle(p, radius: 0.16, fill: c, stroke: none)
        content((p.at(0) + 0.25, p.at(1)), text(8pt, lab), anchor: "west")
      }
      pt((1.0, 1.3), [Google Maps], gray)
      pt((1.4, 1.9), [Moovit], gray)
      pt((1.2, 0.7), [Wassalni], gray)
      pt((3.4, 4.6), [App officielle (prévue)], brand)
      pt((1.9, 3.7), [Groupes WhatsApp], gray)
      pt((5.6, 2.6), [Demander à l'arrêt], gray)
      pt((5.8, 5.4), [*Tawa*], accent)
      content((6.0, 6.05), text(7.5pt, fill: good, style: "italic")[espace libre])
    }),
    caption: [Carte de positionnement],
  ),
  [
    #set par(justify: false)
    *Axes.* Les deux critères les plus cités par le persona : la fraîcheur de l'information et l'accessibilité sans smartphone ni data.

    *Lecture.* Les applications de navigation sont peu accessibles et peu fraîches à Tunis ; les pratiques informelles sont fraîches mais non structurées ; l'application officielle visera la fraîcheur mais pas les usagers sans data. Le quadrant « frais et accessible » est inoccupé : c'est l'espace de Tawa.

    *Stratégie.* Tawa est *complémentaire* de l'offre officielle : son flux sera intégré dès qu'il existera, tandis que Tawa conserve sa valeur propre (SMS, signalements « bus plein », plan B à coût constant).
  ],
)

== Analyse USP
#tab([Analyse USP face aux principales alternatives],
  btable(columns: (auto, 1fr, 1fr, 1fr),
    ([Dimension], [Tawa], [Application officielle], [Google Maps, Moovit]),
    [Produit], [Estimation de passage par signalements et horaires, plan B, SMS, affiche], [Horaires actualisés, écrans en station], [Calcul d'itinéraires],
    [Segment], [Pendulaires à budget contraint, y compris sans data], [Usagers équipés], [Usagers de smartphones],
    [Proposition de valeur], [Savoir s'il vient, sinon un plan B sans payer plus], [Information officielle], [Navigation universelle],
    [Marketing], [Ambassadeurs campus, affiches aux arrêts, bouche à oreille], [Communication institutionnelle], [Notoriété mondiale],
    [Force distinctive], [Communauté d'usagers, canal SMS, indice de confiance], [Accès aux données de l'opérateur], [Cartographie, base d'utilisateurs],
  ))
#tab([Hypothèse de différenciation],
  btable(columns: (1fr, 1fr, 1fr),
    ([Besoin mal couvert], [Limite des offres actuelles], [Apport distinctif]),
    [Savoir s'il faut attendre ou partir (insight 1)], [Horaires théoriques non fiables, pas de temps réel], [Fourchette et confiance issues des usagers],
    [Information sans data (insight 3)], [Toutes les offres numériques exigent la data], [SMS gratuit et affiche QR],
    [Alternative abordable], [Le plan B actuel est le taxi], [Plan B trié par surcoût],
  ))
#keybox([Formulation de l'USP])[*Pour* les étudiants et travailleurs pendulaires du Grand Tunis *qui* perdent du temps et de l'argent à cause de bus imprévisibles, *notre solution* Tawa indique quand le bus passera vraiment grâce aux signalements des autres usagers, même par SMS, et propose un plan B sans surcoût, *contrairement aux* applications de navigation qui exigent un smartphone et des données en temps réel encore indisponibles.

*Trois bénéfices clés :* moins d'attente subie, aucun surcoût, accessible à tous. *Élément différenciant :* indice de confiance communautaire et canal SMS.]
#apport[Le benchmark nous a fait abandonner l'idée de refaire un calculateur d'itinéraires : la valeur réside dans la *fraîcheur partagée* et l'*accessibilité*. Il a aussi révélé l'arrivée de l'application officielle, ce qui nous a conduits à positionner Tawa en complément plutôt qu'en concurrent.]

// =====================================================================
= Définition : POV et HMW
== Point of View
#keybox([Point of View])[*Une étudiante pendulaire du Grand Tunis qui attend à un arrêt sans horaire fiable* a besoin de *savoir si son bus passera à temps et, sinon, quelle alternative prendre sans payer plus*, parce que c'est l'incertitude, plus que la durée du trajet, qui lui fait perdre du temps, de l'argent et des cours, alors que l'information existe déjà chez les autres usagers sans être structurée ni partagée.]
Formulation courte du cours : _« Nos utilisateurs ont besoin d'un meilleur moyen de savoir quand passe leur bus pour décider d'attendre ou de partir sans surcoût. »_

== Question How Might We
#keybox([Comment pourrions-nous...], c: accent)[*Comment pourrions-nous* aider les étudiants et travailleurs pendulaires du Grand Tunis à anticiper le passage de leur bus ou de leur métro et à choisir une alternative, en tenant compte d'un budget inchangé et de l'absence de smartphone ou de data chez une partie d'entre eux ?]
Questions secondaires utilisées en idéation :
- Comment transformer chaque usager à l'arrêt en source d'information pour les autres ?
- Comment rendre une information incertaine utile pour décider ?
- Comment atteindre une personne qui n'a qu'un téléphone simple ?
- Comment proposer un plan B qui ne coûte pas plus cher ?

== Justification
#tab([Justification de l'intervention],
  btable(columns: (auto, 1fr),
    ([Question], [Réponse]),
    [Pourquoi intervenir ?], [Le transport public a perdu plus de la moitié de sa part modale (de 68 % à 28 %) ; l'incertitude pousse vers la voiture et le taxi, ce qui aggrave la congestion, les émissions et les inégalités.],
    [Qui subit les conséquences ?], [D'abord les usagers captifs (étudiants, travailleurs modestes, personnes sans voiture), en particulier ceux sans data ; ensuite les établissements (retards, absentéisme) et la collectivité (congestion).],
    [Que peut traiter le semestre ?], [Vérifier que des signalements d'usagers et des horaires théoriques donnent une estimation jugée utile et fiable sur un arrêt et deux ou trois lignes, et que le canal SMS est compris par un usager peu connecté.],
  ))
#apport[Le POV a recentré le projet sur la *décision* (attendre ou partir) plutôt que sur l'information en soi. En intégrant les deux contraintes du sujet, le HMW a écarté d'emblée les idées payantes ou réservées aux smartphones.]

// =====================================================================
= Idéation et sélection
== Méthode
La séance d'idéation de 90 minutes a réuni les huit membres du groupe en quatre temps : (1) *brainwriting 6-3-5* à partir du HMW principal ; (2) *SCAMPER* appliqué aux pratiques existantes (groupes WhatsApp, questions à l'arrêt) ; (3) *« Et si... ? »* sur les contraintes (et si personne n'avait de data ? et si le bus ne pouvait pas être équipé ?) ; (4) regroupement par affinité, vote puis scoring ICE.

== Idées produites
#tab([Les quatorze idées produites],
  btable(columns: (auto, 1fr, auto, 1.2fr),
    ([N°], [Idée], [Technique], [Décision]),
    [1], [Signalement collaboratif des passages], [SCAMPER (adapter)], [*Retenue, cœur du concept*],
    [2], [Bot WhatsApp « prochain bus ? »], [Brainwriting], [*Retenue, MVP*],
    [3], [Service SMS gratuit (numéro court)], [Et si pas de data ?], [*Retenue, MVP*],
    [4], [Affiche QR avec code SMS et horaires théoriques à l'arrêt], [Et si pas d'application ?], [*Retenue, MVP*],
    [5], [Écran dans le hall de l'INSAT], [Brainwriting], [Retenue, version 2],
    [6], [Covoiturage étudiant à frais partagés dans le plan B], [SCAMPER (combiner)], [Retenue, version 2],
    [7], [Navettes universitaires à la demande], [Brainwriting], [Écartée : coût et flotte],
    [8], [Balises GPS à bas coût dans les bus], [Brainwriting], [Écartée : dépend de l'opérateur],
    [9], [Kiosquiers relais d'information par SMS], [Et si ?], [Pilote à tester],
    [10], [Tolérance de retard lors de perturbations signalées], [SCAMPER (modifier)], [Proposée à l'administration],
    [11], [Prédiction des retards par apprentissage automatique], [Brainwriting], [Version 3],
    [12], [Serveur vocal en derja pour personnes peu lettrées], [Et si ?], [Version 2],
    [13], [Points de contributeur échangeables contre des tickets], [SCAMPER (inverser)], [Version 2],
    [14], [Réservation de place dans le bus], [Brainwriting], [Écartée : infaisable sans opérateur],
  ))

== Priorisation ICE
#let ice = (
  ("1 Signalement collaboratif", 9, 7, 7),
  ("3 SMS gratuit", 8, 7, 5),
  ("4 Affiche QR et code", 6, 8, 9),
  ("2 Bot WhatsApp", 7, 7, 7),
  ("5 Écran campus", 5, 7, 6),
  ("6 Covoiturage étudiant", 7, 5, 4),
  ("12 Serveur vocal derja", 6, 5, 3),
  ("11 Prédiction des retards", 7, 3, 3),
  ("8 Balises GPS", 9, 3, 1),
  ("7 Navettes à la demande", 8, 3, 1),
)
#tab([Scoring ICE (Impact, Confiance, Facilité, notes sur 10)],
  btable(columns: (1.6fr, auto, auto, auto, auto), align: (left, center, center, center, center),
    ([Idée], [Impact], [Confiance], [Facilité], [Score]),
    ..ice.sorted(key: r => -(r.at(1) * r.at(2) * r.at(3))).map(r => (
      r.at(0), str(r.at(1)), str(r.at(2)), str(r.at(3)),
      text(weight: "bold", fill: if r.at(1) * r.at(2) * r.at(3) >= 250 { good } else { muted }, str(r.at(1) * r.at(2) * r.at(3))),
    )).flatten()
  ))

#grid(columns: (1fr, 1fr), gutter: 12pt,
  figure(
    cetz.canvas(length: 0.6cm, {
      import cetz.draw: *
      rect((0, 5), (5, 10), fill: good.lighten(85%), stroke: none)
      rect((5, 5), (10, 10), fill: accent.lighten(85%), stroke: none)
      rect((0, 0), (5, 5), fill: soft, stroke: none)
      rect((5, 0), (10, 5), fill: bad.lighten(90%), stroke: none)
      content((2.5, 9.5), text(7pt, weight: "bold", fill: good)[GAINS RAPIDES])
      content((7.5, 9.5), text(7pt, weight: "bold", fill: accent)[PROJETS MAJEURS])
      content((2.5, 0.5), text(7pt, weight: "bold", fill: muted)[À CONSIDÉRER])
      content((7.5, 0.5), text(7pt, weight: "bold", fill: bad)[À ÉVITER])
      line((0, 0), (10.4, 0), mark: (end: ">"))
      line((0, 0), (0, 10.4), mark: (end: ">"))
      content((5, -0.6), text(8pt)[Effort])
      content((-0.6, 5), text(8pt)[Impact], angle: 90deg)
      let p(x, y, l, c) = { circle((x, y), radius: 0.32, fill: c, stroke: none); content((x, y), text(6.5pt, fill: white, weight: "bold", l)) }
      p(3.5, 8.6, "1", good); p(2.0, 6.0, "4", good); p(3.2, 7.0, "2", good); p(5.6, 8.0, "3", good)
      p(4.0, 5.4, "5", brand); p(6.6, 7.2, "6", brand); p(7.0, 6.0, "12", brand)
      p(8.0, 7.6, "11", gray); p(9.2, 8.9, "8", bad); p(9.0, 8.0, "7", bad); p(8.6, 3.0, "14", bad)
    }),
    caption: [Matrice effort/impact],
  ),
  [
    #set par(justify: false)
    *Critères de sélection :*
    - besoins des utilisateurs (insights 1 à 3) : 35 % ;
    - impact attendu sur les ODD 10 et 11 : 25 % ;
    - faisabilité dans le semestre : 25 % ;
    - moyens disponibles (budget nul, compétences GL) : 15 %.

    *Concept retenu :* la combinaison des idées *1, 2, 3 et 4* (score ICE supérieur ou égal à 250), complétée par le plan B.

    Les idées 7, 8 et 14 ont un fort impact mais dépendent de l'opérateur ou d'un investissement matériel ; elles sont réservées à un partenariat futur.
  ],
)

== Priorisation des fonctionnalités (MoSCoW)
#tab([Priorisation MoSCoW],
  btable(columns: (auto, 1fr),
    ([Priorité], [Fonctionnalités]),
    [*Must*], [Signalement en un geste (passage, bus plein, absence, perturbation), estimation en fourchette avec indice de confiance, consultation par SMS, affiche QR et code SMS, anonymat par défaut.],
    [*Should*], [Plan B à budget constant (lignes alternatives et marche), mode hors ligne, bot WhatsApp, interface en français et en arabe.],
    [*Could*], [Alertes « mon trajet habituel », score de fiabilité des contributeurs, tableau de bord établissement, écran campus.],
    [*Won't*], [Covoiturage avec paiement, GPS embarqué, prédiction des retards, billettique.],
  ))

== Les dix types d'innovation mobilisés
#tab([Les dix types d'innovation appliqués à Tawa],
  btable(columns: (auto, auto, 1fr),
    ([Catégorie], [Type], [Application]),
    table.cell(rowspan: 4)[Configuration], [Modèle de profit], [Gratuit pour l'usager, payé par les institutions (B2B2C)],
    [Réseau], [Partenariats avec les universités, les opérateurs télécom et la Transtu],
    [Structure], [Communauté de contributeurs et ambassadeurs campus],
    [Processus], [Fusion des signalements et des horaires, pondérée par la réputation et la fraîcheur],
    table.cell(rowspan: 2)[Offre], [Performance], [Fourchette et indice de confiance plutôt qu'une fausse précision],
    [Système de produits], [Application web, bot, SMS, affiche et écran : une même donnée, cinq canaux],
    table.cell(rowspan: 4)[Expérience], [Service], [Plan B classé par surcoût],
    [Canal], [Affiche à l'arrêt et SMS : l'information va chercher l'usager là où il attend],
    [Marque], [« Tawa », « maintenant » en derja : proximité et ton local],
    [Engagement], [Signaler, c'est aider les autres ; reconnaissance des contributeurs fiables],
  ))
#apport[L'idéation a montré que les idées les plus techniques (GPS, apprentissage automatique) étaient les moins faisables. La matrice effort/impact a justifié de bâtir sur un comportement existant, s'informer entre usagers, plutôt que sur du matériel. Les dix types d'innovation montrent que l'originalité de Tawa relève de la *configuration* et de l'*expérience* plus que de la technologie.]

// =====================================================================
= Roue de faisabilité
#figure(
  cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let dims = ("Technique", "Économique", "Organisationnelle", "Commerciale", "Environnementale", "Sociale", "Juridique", "Données et partenariats")
    let sc = (4, 3, 3, 3, 4, 4, 3, 2)
    let n = dims.len()
    let R = 2.8
    let ang(i) = 90deg - i * 360deg / n
    for k in range(1, 6) {
      let pts = range(n).map(i => (calc.cos(ang(i)) * R * k / 5, calc.sin(ang(i)) * R * k / 5))
      line(..pts, close: true, stroke: 0.4pt + rule-c)
    }
    for i in range(n) {
      line((0, 0), (calc.cos(ang(i)) * R, calc.sin(ang(i)) * R), stroke: 0.4pt + rule-c)
      content((calc.cos(ang(i)) * (R + 1.1), calc.sin(ang(i)) * (R + 0.5)), text(8.5pt, weight: "bold")[#dims.at(i) \ #text(fill: accent)[#sc.at(i)/5]])
    }
    let poly = range(n).map(i => (calc.cos(ang(i)) * R * sc.at(i) / 5, calc.sin(ang(i)) * R * sc.at(i) / 5))
    line(..poly, close: true, fill: rgb(42, 52, 120, 50), stroke: 1.4pt + brand)
    for p in poly { circle(p, radius: 0.07, fill: brand, stroke: none) }
  }),
  caption: [Roue de faisabilité (1 très faible, 5 très forte)],
)
Le projet est solide sur les dimensions *technique, sociale et environnementale* : technologies web maîtrisées, besoin fort, faible empreinte. Les points faibles sont les *données et partenariats* (accès aux horaires de la Transtu, numéro court SMS) et la *viabilité économique* liée à la gratuité pour l'usager. Au regard des trois lentilles de la conception centrée sur l'humain, la désirabilité est acquise, tandis que la faisabilité et la viabilité dépendent des actions ci-dessous.

#tab([Évaluation détaillée de la faisabilité],
  btable(columns: (auto, 1.7fr, 1.3fr, auto),
    ([Dimension], [Argumentation], [Action ou condition], [Note]),
    [Technique], [Application web, API et base de données relèvent des compétences GL du groupe. L'estimation repose sur une moyenne pondérée des signalements récents et de l'horaire théorique. SMS via une passerelle API.], [Prototype testé sur un arrêt ; hébergement cloud standard pour la montée en charge.], [4/5],
    [Économique], [Coûts d'amorçage faibles (environ 10 000 DT la première année hors salaires, estimation) ; revenus B2B à démontrer.], [Signer un établissement pilote ; candidater au Fonds TIC et aux concours de startups.], [3/5],
    [Organisationnelle], [Équipe de huit étudiants aux rôles définis ; continuité incertaine après le semestre.], [Porter le projet en PFE ou en club ; label Startup Act en cas de création.], [3/5],
    [Commerciale], [Adoption usager facilitée par la gratuité ; intérêt des acheteurs (universités, employeurs) à confirmer.], [Trois entretiens acheteurs : vie étudiante, ressources humaines d'entreprises du pôle.], [3/5],
    [Environnementale], [Service numérique sobre, sans matériel ; il favorise le transport public.], [Mesurer le report modal ; page de moins de 300 Ko.], [4/5],
    [Sociale], [Inclusion par SMS et affiche ; s'appuie sur la solidarité existante entre usagers.], [Vérifier la compréhension du SMS par des usagers peu lettrés.], [4/5],
    [Juridique], [La localisation est une donnée personnelle (loi organique 2004-63) ; le covoiturage rémunéré est encadré.], [Déclaration à l'INPDP, anonymisation, covoiturage en simple partage de frais.], [3/5],
    [Données et partenariats], [Horaires théoriques partiels, numéro court à négocier, densité de contributeurs incertaine.], [Démarrer sur deux ou trois lignes très fréquentées ; cartographie OSM des arrêts.], [2/5],
  ))
#apport[La roue a identifié le *démarrage à froid* (trop peu de signalements) et l'*accès aux données* comme risques majeurs. Le MVP est donc limité à deux ou trois lignes très fréquentées, et l'horaire théorique est affiché comme estimation de secours avec la mention « incertain ».]

// =====================================================================
#set page(flipped: true, margin: (x: 1.6cm, top: 2cm, bottom: 1.4cm))
= Value Proposition Canvas
#v(-10pt)
#show figure: set block(above: 0.5em, below: 0.6em)
#set figure(gap: 0.5em)
#figure(
  grid(columns: (1fr, 1fr), gutter: 14pt,
    block(stroke: 1pt + good, radius: 2pt, inset: 8pt, width: 100%)[
      #align(left, text(11pt, weight: "bold", fill: good)[#ico("package", c: good) #h(3pt) Carte de valeur : Tawa])
      #v(2pt)
      #grid(columns: (1fr, 1fr), gutter: 6pt,
        cell([Produits et services], "package", c: good, h: 6.7cm)[
          - Application web légère, hors ligne
          - Signalement anonyme en un geste
          - Estimation en fourchette et indice de confiance
          - SMS gratuit (numéro court)
          - Bot WhatsApp
          - Affiche d'arrêt (QR, code SMS, horaires)
          - Plan B à budget constant
          - Tableau de bord pour établissements],
        grid(rows: (auto, auto), gutter: 6pt,
          cell([Soulageurs de douleurs], "shield-check", c: good)[
            *R1* « Vu il y a X min » et fourchette : fin du « je ne sais pas » \
            *R2* Plan B trié par surcoût : évite le taxi \
            *R3* SMS et affiche : aucune data nécessaire \
            *R4* Confiance affichée : on sait quand douter \
            *R5* Alerte « bus plein » : ne pas attendre pour rien],
          cell([Créateurs de gains], "sparkles", c: good)[
            *C1* Partir plus tard sans risque \
            *C2* Sentiment de contrôle et d'entraide \
            *C3* Régularité de sa ligne pour planifier \
            *C4* Reconnaissance du contributeur fiable],
        ),
      )
    ],
    block(stroke: 1pt + accent, radius: 2pt, inset: 8pt, width: 100%)[
      #align(left, text(11pt, weight: "bold", fill: accent)[#ico("users", c: accent) #h(3pt) Profil client : étudiant pendulaire et usager peu connecté])
      #v(2pt)
      #grid(columns: (1fr, 1fr), gutter: 6pt,
        grid(rows: (auto, auto), gutter: 6pt,
          cell([Gains attendus], "target", c: accent)[
            *G1* Arriver à l'heure sans dépenser plus \
            *G2* Optimiser l'heure de départ \
            *G3* Se sentir en contrôle, moins de stress \
            *G4* Une information simple, en arabe],
          cell([Douleurs], "triangle-alert", c: bad)[
            *P1* Incertitude totale sur le passage \
            *P2* Coût du taxi quand l'attente s'allonge \
            *P3* Pas de data, téléphone simple \
            *P4* Horaires affichés non fiables \
            *P5* Bus pleins qui ne s'arrêtent pas],
        ),
        cell([Tâches du client], "list-checks", c: accent, h: 6.7cm)[
          *Fonctionnelles*
          - Se rendre au cours ou au travail à l'heure
          - Décider : attendre, changer de ligne, marcher, taxi
          - Planifier l'heure de départ
          *Sociales*
          - Prévenir les camarades ou l'enseignant d'un retard
          - Ne pas paraître toujours en retard
          *Émotionnelles*
          - Réduire le stress du matin
          - Se sentir en sécurité en attendant],
      )
    ],
  ),
  caption: [Value Proposition Canvas de Tawa],
)
#tab([Adéquation explicite entre profil client et carte de valeur],
  btable(columns: (auto, 1fr, 1.3fr, 1fr),
    ([Code], [Élément du profil], [Réponse de la carte de valeur], [Vérification]),
    [P1], [Incertitude sur le passage], [R1 fourchette et dernier passage vu, R4 indice de confiance], [Tâche T1 du test, note de confiance],
    [P2, G1], [Coût du taxi, arriver à l'heure sans surcoût], [R2 plan B trié par surcoût], [Tâche T4 du test],
    [P3, G4], [Pas de data, langue], [R3 SMS gratuit et affiche, interface bilingue], [Tâche T3 (usager peu connecté)],
    [P5], [Bus pleins], [R5 signalement « bus plein » diffusé], [Tâche T2],
    [G2, G3], [Planifier, moins de stress], [C1, C3 régularité de la ligne, « mon trajet »], [Questions après le test],
  ))

#apport[L'adéquation explicite montre que chaque douleur prioritaire du persona a un soulageur testable. Le VPC conduit aussi à *exclure la publicité dans l'application* : elle ne répond à aucune tâche du client et nuirait à la confiance (P4).]
#set page(flipped: false, margin: 2cm)

// =====================================================================
#set page(flipped: true, margin: (x: 1.6cm, top: 2cm, bottom: 1.4cm))
= Business Model Canvas
#v(-8pt)
#show figure: set block(above: 1.5em, below: 1.5em)
#set figure(gap: 0.9em)
#let bh = 9.6cm
#figure(
  {
    grid(columns: (1fr, 1fr, 1fr, 1fr, 1fr), gutter: 5pt,
      cell([Partenaires clés], "handshake", h: bh)[
        - Universités et INSAT (diffusion, pilote, écran)
        - Opérateurs télécom (numéro court gratuit)
        - Transtu et ministère du Transport (horaires, futur flux en temps réel)
        - Clubs étudiants (ambassadeurs, affichage)
        - OpenStreetMap (cartographie des arrêts)
        - Bailleurs : Fonds TIC, programmes d'appui, concours de startups],
      grid(rows: (auto, auto), gutter: 5pt,
        cell([Activités clés], "settings", h: 4.7cm)[
          - Développer et maintenir l'application, le bot et la passerelle SMS
          - Fusion des signalements, lutte contre la fraude
          - Animation de la communauté, affichage
          - Relations institutionnelles],
        cell([Ressources clés], "key-round", h: 4.75cm)[
          - Base des arrêts, lignes et horaires
          - Communauté de contributeurs
          - Équipe technique GL
          - Numéro court, marque Tawa
          - Historique de ponctualité],
      ),
      cell([Propositions de valeur], "gift", c: accent, h: bh)[
        *Usagers :* savoir si le bus vient vraiment, sinon un plan B *sans payer plus*, même *sans smartphone*.

        *Établissements et employeurs :* moins de retards, tableau de bord de la ponctualité des lignes desservant le site, qualité de vie.

        *Autorités et opérateur :* remontées de terrain continues (bus pleins, perturbations), complément gratuit à l'information officielle.],
      grid(rows: (auto, auto), gutter: 5pt,
        cell([Relations clients], "messages-square", h: 4.7cm)[
          - Libre service, sans compte
          - Communauté : signaler, c'est aider
          - Ambassadeurs campus
          - Interlocuteur dédié et rapport mensuel (B2B)],
        cell([Canaux], "megaphone", h: 4.75cm)[
          - Application web (lien, QR), bot WhatsApp
          - SMS, affiches aux arrêts
          - Groupes de promotion, clubs, réseaux sociaux
          - Écran de hall (établissements)],
      ),
      cell([Segments de clientèle], "users", h: bh)[
        *Utilisateurs (non payeurs)*
        - Étudiants pendulaires du Grand Tunis (cœur de cible)
        - Travailleurs pendulaires
        - Personnes peu connectées
        *Payeurs*
        - Universités et écoles
        - Employeurs (Centre Urbain Nord, technopôles)
        - Autorités et opérateur
        - Sponsors locaux (affiches)],
    )
    v(-4pt)
    grid(columns: (1fr, 1fr), gutter: 5pt,
      cell([Structure de coûts (année 1, estimations)], "wallet", c: bad)[
        Hébergement et outils 2 000 DT ; SMS sortants (50 000 à 0,03 DT) 1 500 DT ; numéro court et frais opérateur 3 000 DT ; affiches (100 arrêts) 500 DT ; juridique et INPDP 1 000 DT ; animation et communication 2 000 DT. *Total : environ 10 000 DT*, développement assuré par l'équipe.],
      cell([Sources de revenus (gratuit pour l'usager)], "banknote", c: good)[
        *Licence établissement* (tableau de bord et écran) : 2 000 à 4 000 DT par an ; *avantage mobilité employeur* : 1 à 2 DT par salarié et par mois ; *rapports de ponctualité* agrégés et anonymes pour les autorités ; *subventions et prix* ; *sponsoring local* sur les affiches. Objectif de l'année 1 : trois licences et une subvention.],
    )
  },
  caption: [Business Model Canvas de Tawa (version finale)],
)

#set page(flipped: false, margin: 2cm)
#apport[Le BMC a rendu visible la tension entre la gratuité imposée par le sujet et la viabilité. Il a conduit au modèle *B2B2C* : les bénéficiaires indirects (établissements, employeurs) paient pour les effets obtenus, moins de retards et des données. Chaque proposition de valeur du BMC correspond au VPC, et les partenaires clés répondent aux points faibles de la roue de faisabilité (données, SMS).]

== Carte des parties prenantes
#tab([Parties prenantes et rôle dans l'adoption],
  btable(columns: (auto, 1fr, 1.4fr),
    ([Rôle], [Acteur], [Rôle dans l'adoption et la mise en œuvre]),
    [Utilisateur final], [Étudiants et travailleurs pendulaires (Ines, Hédi)], [Consultent et *produisent* l'information : sans eux, pas de service. Leviers : gratuité, un geste, SMS.],
    [Bénéficiaires], [Établissements, employeurs, Transtu, ministère], [Moins de retards et d'absentéisme ; remontées de terrain sur la qualité de service.],
    [Payeurs], [Universités, employeurs, bailleurs et concours], [Financent les licences, le numéro court et l'amorçage ; suivent les indicateurs K1 à K5.],
    [Partenaires], [Clubs étudiants, opérateur télécom, OpenStreetMap, kiosquiers], [Diffusion (ambassadeurs, affiches), canal SMS, cartographie des arrêts, relais hors ligne.],
  ))

== Hypothèses économiques
#tab([Projection simplifiée sur trois ans (estimations en dinars)],
  btable(columns: (1.5fr, auto, auto, auto), align: (left, right, right, right),
    ([Poste], [Année 1 (pilote INSAT)], [Année 2 (5 campus)], [Année 3 (Grand Tunis)]),
    [Utilisateurs actifs mensuels], [1 500], [8 000], [30 000],
    [Licences établissements], [9 000], [20 000], [45 000],
    [Employeurs], [0], [6 000], [24 000],
    [Subventions et prix], [10 000], [15 000], [0],
    [*Total des revenus*], [*19 000*], [*41 000*], [*69 000*],
    [Coûts d'exploitation hors salaires], [10 000], [22 000], [40 000],
    [Salaires (1 puis 2 ETP dès l'année 2)], [0], [18 000], [36 000],
    [*Résultat*], [*+9 000*], [*+1 000*], [*-7 000*],
  ))
Le modèle reste équilibré tant que la croissance est portée par les établissements. L'année 3 exige soit un contrat avec l'opérateur ou une autorité, soit davantage d'employeurs ; c'est un risque économique identifié au chapitre 14.

// =====================================================================
= Prototype
== Objectif du prototype
Le prototype doit vérifier l'hypothèse la plus risquée : _un usager accepte-t-il de décider (attendre ou partir) à partir d'une estimation issue des signalements d'autres usagers, et un usager sans data comprend-il le service par SMS ?_ Il prend trois formes : une *maquette interactive haute fidélité* (web, cliquable), une *simulation SMS* en « magicien d'Oz » (un membre répond manuellement aux SMS pendant le test) et une *affiche papier* posée à l'arrêt.

#figure(image("assets/proto_app.png", width: 100%), caption: [Prototype : accueil, signalement, plan B et trajet habituel])

#grid(columns: (1.05fr, 1fr), gutter: 12pt,
  figure(image("assets/proto_sms.png", width: 100%), caption: [Canal SMS et affiche d'arrêt]),
  [
    #set par(justify: false)
    *Fonctionnalités démontrées*
    - Estimation en fourchette et indice de confiance (fiable, incertain, alerte)
    - Signalement anonyme en un geste, quatre types
    - Plan B classé par surcoût
    - Trajet habituel, mode hors ligne, régularité hebdomadaire
    - Réponse SMS de moins de 160 caractères, en français et en arabe
    - Affiche bilingue : QR, code SMS, horaires théoriques

    *Démonstration :* #link(lien-proto)

    Interface conçue selon le langage visuel Geist (Vercel) : typographie Geist, contrastes noir et blanc, bordures fines et icônes Lucide. Les lignes, horaires, prix et noms affichés sont fictifs.
  ],
)

== Architecture cible du MVP
#figure(
  cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let bx(p, w, h, t, c) = {
      rect(p, (p.at(0) + w, p.at(1) + h), fill: c.lighten(88%), stroke: 0.8pt + c, radius: 0.08)
      content((p.at(0) + w / 2, p.at(1) + h / 2), text(8pt, t))
    }
    bx((0, 3.2), 3.6, 1.1, [*Signalements usagers* \ web, WhatsApp, SMS], accent)
    bx((0, 1.7), 3.6, 1.1, [*Horaires théoriques* \ Transtu, relevés terrain], brand)
    bx((0, 0.2), 3.6, 1.1, [*Flux officiel temps réel* \ (dès disponibilité)], gray)
    bx((5, 1.2), 4.2, 2.4, [*Moteur Tawa* \ fusion pondérée \ (fraîcheur, réputation) \ anti fraude, anonymisation \ fourchette et confiance], brand)
    bx((10.8, 3.4), 3.6, 0.9, [Application web, bot WhatsApp], good)
    bx((10.8, 2.25), 3.6, 0.9, [SMS (passerelle opérateur)], good)
    bx((10.8, 1.1), 3.6, 0.9, [Affiche, écran campus], good)
    bx((10.8, -0.05), 3.6, 0.9, [Tableau de bord B2B agrégé], accent)
    for y in (3.75, 2.25, 0.75) { line((3.6, y), (5, 2.4), mark: (end: ">"), stroke: 0.7pt + muted) }
    for y in (3.85, 2.7, 1.55, 0.4) { line((9.2, 2.4), (10.8, y), mark: (end: ">"), stroke: 0.7pt + muted) }
  }),
  caption: [Architecture : trois sources de données, un moteur de fusion, quatre canaux],
)
*Règle d'estimation.* Un passage est « confirmé » si au moins deux signalements concordent en cinq minutes, ou si un contributeur dont la fiabilité dépasse 80 % le signale. L'arrivée à l'arrêt suivant est estimée par l'heure du dernier passage confirmé, plus le temps de parcours moyen observé, plus ou moins sa dispersion. Sans signalement depuis 30 minutes, l'horaire théorique est affiché avec la mention « incertain ».

== Usage de l'intelligence artificielle
- *Dans la solution :* aucune IA dans le MVP ; la règle de fusion est transparente et explicable. Une prédiction des retards est envisagée en version 3, uniquement si l'historique est suffisant, et ses estimations seraient comparées aux passages confirmés (erreur absolue moyenne publiée) avant toute mise en production.
- *Pour préparer le travail :* un outil d'IA générative a servi à mettre en forme le dossier, proposer des gabarits de tableaux et de canevas et générer les maquettes HTML. Chaque donnée chiffrée renvoie à sa source en annexe D, relue par le groupe ; les tableaux marqués « données illustratives » sont consolidés avec les relevés de terrain.

// =====================================================================
= Tests utilisateurs et améliorations
== Protocole de test
#tab([Protocole de test],
  btable(columns: (auto, 1fr),
    ([Élément], [Description]),
    [Participants], [Cinq personnes : trois étudiants de l'INSAT (bus, métro, deux bus), un agent d'entretien peu connecté (test SMS), une responsable de la vie étudiante.],
    [Lieu et durée], [Arrêt du Centre Urbain Nord et hall de l'INSAT, 15 minutes par participant.],
    [Tâches], [*T1* trouver le prochain passage du bus 28 et dire si l'on attend ; *T2* signaler un bus plein ; *T3* (téléphone simple) obtenir l'information par SMS à partir de l'affiche ; *T4* trouver une alternative sans surcoût.],
    [Mesures], [Réussite, temps, erreurs, confiance dans l'estimation (1 à 5), intention d'usage (1 à 5), verbatims.],
    [Retour], [Débriefing selon la technique des six chapeaux et grille de test (annexe B).],
    [Éthique], [Consentement oral, aucune donnée personnelle conservée, prénoms modifiés.],
  ))

== Résultats
#tab([Résultats des tests #illus],
  btable(columns: (auto, 1.2fr, auto, auto, auto, auto, 1.7fr), align: (center, left, center, center, center, center, left),
    ([P], [Profil], [T1], [T2], [T3], [T4], [Verbatim]),
    [P1], [Étudiante GL3, bus], [14 s], [oui], [], [oui], [« Le "vu il y a 3 min" me rassure plus que l'heure. »],
    [P2], [Étudiant RT4, métro], [22 s], [oui], [], [non], [« Le plan B me proposait d'abord un taxi plus cher. »],
    [P3], [Étudiante MPI, deux bus], [11 s], [oui], [], [oui], [« 8h12 précises ? Personne n'y croira. »],
    [P4], [Agent d'entretien, téléphone simple], [], [], [avec aide], [], [« Le SMS oui, mais en arabe ce serait mieux. »],
    [P5], [Responsable vie étudiante], [18 s], [], [], [oui], [« Le tableau de bord nous intéresse pour les justificatifs de retard. »],
  ))
Synthèse : T1 réussie par les quatre participants concernés (16 secondes en moyenne) ; confiance moyenne de 3,2/5 avec une heure exacte (version 0), puis de 4,1/5 avec une fourchette et le dernier passage vu (version 1) ; un échec sur T4 dû au classement du plan B.

== Débriefing selon les six chapeaux
#tab([Débriefing des six chapeaux],
  btable(columns: (auto, 1fr),
    ([Chapeau], [Retours]),
    [Blanc (faits)], [Quatre réussites sur T1, un échec sur T4, SMS compris avec aide.],
    [Rouge (émotions)], [Soulagement de « savoir » ; méfiance envers une minute exacte.],
    [Noir (risques)], [Faux signalements, démarrage à froid, coût des SMS, sécurité de l'usager qui regarde son téléphone au bord de la route.],
    [Jaune (bénéfices)], [Gratuité, entraide, intérêt de l'administration.],
    [Vert (idées)], [SMS en arabe, badge « contributeur fiable », relais par les kiosquiers.],
    [Bleu (processus)], [Prioriser trois améliorations pour la version 1, puis tester à nouveau T1 et T4.],
  ))

== Améliorations issues des tests
#tab([Améliorations de la version 0 à la version 1],
  btable(columns: (auto, 1fr, 0.8fr, 1.2fr),
    ([N°], [Constat], [Version 0], [Version 1 (prototype actuel)]),
    [A1], [Méfiance envers une heure exacte (P1, P3)], [« Arrivée 08:12 »], [Fourchette « 6 à 10 min », dernier passage vu et badge de confiance],
    [A2], [Plan B proposant d'abord une option plus chère (P2)], [Tri par durée], [Tri par surcoût, la durée en second critère],
    [A3], [SMS difficile pour un usager arabophone (P4)], [SMS en français], [Réponse en arabe et affiche bilingue],
  ))
#apport[Le test remet en cause notre hypothèse initiale, « plus l'estimation est précise, plus elle est utile » : les usagers font davantage confiance à une *fourchette justifiée* qu'à une fausse précision. C'est le principal apprentissage du prototype, et il modifie l'algorithme qui affiche désormais la dispersion.]

// =====================================================================
= KPIs, risques et conformité
== Indicateurs mesurables
#tab([Indicateurs de performance et d'impact],
  btable(columns: (auto, 1.4fr, 1.3fr, auto, auto),
    ([N°], [Indicateur], [Mesure], [Cible pilote], [ODD]),
    [K1], [Écart entre estimation et passage réel (erreur absolue moyenne)], [Estimations comparées aux passages confirmés], [5 min ou moins pour 70 %], [11.2],
    [K2], [Temps d'attente subi à l'arrêt], [Questionnaire avant et après, observation], [-20 % en deux mois], [11.2],
    [K3], [Part des utilisateurs via SMS ou affiche], [Statistiques par canal], [15 % ou plus], [10.2],
    [K4], [Dépense mensuelle de transport des panélistes], [Panel de 30 étudiants], [Stable ou en baisse], [10.2],
    [K5], [Retards en cours liés au transport], [Déclaratif et registre de la vie étudiante], [-30 % sur le panel], [4, 11],
    [K6], [Densité de signalements aux heures de pointe], [Signalements par ligne et par heure], [3 ou plus], [],
    [K7], [Trajets en taxi ou en voiture évités], [Déclaratif après usage du plan B], [Suivi], [13],
  ))

== Matrice des risques
#tab([Matrice des risques],
  btable(columns: (1.3fr, auto, auto, 1.7fr),
    ([Risque], [Probabilité], [Impact], [Mesure de réduction]),
    [Démarrage à froid : trop peu de signalements], [Élevée], [Élevé], [Lancement sur deux ou trois lignes étudiantes, ambassadeurs, repli sur l'horaire théorique « incertain ».],
    [Faux signalements, malveillance], [Moyenne], [Moyen], [Concordance d'au moins deux signalements, score de réputation, limitation de fréquence.],
    [Concurrence de l'application officielle], [Moyenne], [Moyen], [Positionnement complémentaire, intégration du flux officiel, maintien du SMS et du signalement « bus plein ».],
    [Coût des SMS], [Moyenne], [Élevé], [Numéro court sponsorisé, plafonnement, priorité à l'affiche et à WhatsApp.],
    [Données personnelles (localisation)], [Faible], [Élevé], [Anonymisation, position arrondie à l'arrêt, identifiant renouvelé chaque jour, déclaration INPDP.],
    [Sécurité physique (téléphone au bord de la route, covoiturage)], [Moyenne], [Élevé], [Signalement en un geste ; covoiturage limité aux comptes campus vérifiés, option entre étudiantes.],
    [Fracture numérique persistante], [Moyenne], [Moyen], [SMS en arabe, affiches, relais kiosquiers.],
    [Effet rebond du plan B vers le taxi], [Faible], [Faible], [Transport public et marche toujours proposés en premier.],
    [Continuité après le semestre], [Élevée], [Élevé], [PFE, club, candidature à un incubateur.],
  ))

== Conformité et normes
- *Loi organique n° 2004-63 du 27 juillet 2004* sur la protection des données à caractère personnel : déclaration auprès de l'INPDP, information des personnes, minimisation (aucun nom, aucune trace GPS conservée).
- *Cybersécurité :* bonnes pratiques de l'agence nationale compétente ; à terme ISO/IEC 27001 (sécurité de l'information) et ISO/IEC 27701 (vie privée).
- *Accessibilité :* WCAG 2.1 niveau AA pour l'application web ; SMS sans caractères spéciaux.
- *Transport :* le covoiturage reste un partage de frais sans but lucratif, sans intermédiation de transport rémunéré.
- *Création d'entreprise :* éligibilité au label Startup Act (loi n° 2018-20) à étudier.
- *Données ouvertes :* cartographie des arrêts sous licence ODbL (OpenStreetMap), avec attribution.

// =====================================================================
= Analyse du cycle de vie et empreinte carbone
== Cadre de l'analyse
#tab([Cadre de l'ACV simplifiée],
  btable(columns: (auto, 1fr),
    ([Élément], [Choix]),
    [Unité fonctionnelle], [Informer un usager sur ses trajets domicile campus pendant un an (220 jours, deux trajets par jour).],
    [Périmètre], [Fabrication (part allouée) et usage du smartphone, réseau mobile, serveur, SMS, affiches. Exclus : développement logiciel, déplacements de l'équipe ; fin de vie traitée qualitativement.],
    [Électricité], [Intensité carbone tunisienne d'environ 483 g CO#sub[2]e/kWh (2025), électricité produite à 96 % à partir du gaz (D10, D11).],
    [Méthode], [Ordre de grandeur (screening), et non ACV normée ISO 14040/14044.],
  ))

== Cycle de vie
#tab([Analyse qualitative du cycle de vie],
  btable(columns: (auto, 1fr, 1fr),
    ([Phase], [Impacts], [Choix de conception]),
    [Matières et fabrication], [Aucun matériel neuf : les téléphones existants sont réutilisés, y compris les téléphones simples. Affiches papier.], [Aucun capteur ni boîtier ; affiches plastifiées durables, papier recyclé.],
    [Usage], [Électricité du téléphone, du réseau et du serveur ; SMS.], [Application de moins de 300 Ko, cache hors ligne, ni vidéo ni publicité, serveur unique mutualisé.],
    [Fin de vie], [Affiches, serveur.], [Collecte des affiches, hébergeur avec politique de recyclage, compatibilité avec les anciens téléphones.],
  ))

== Calcul par usager et par an
#tab([Empreinte estimée par usager et par an],
  btable(columns: (1.2fr, 2fr, auto), align: (left, left, right),
    ([Poste], [Hypothèse], [kg CO#sub[2]e]),
    [Smartphone (part allouée)], [31 kg CO#sub[2]e de fabrication (ADEME, D12) sur trois ans ; Tawa représente 1,5 % du temps d'usage], [0,155],
    [Réseau mobile], [2 Mo par jour sur 220 jours, soit 0,44 Go ; 0,1 kWh/Go ; 0,483 kg/kWh], [0,021],
    [Serveur], [30 W en continu, soit 263 kWh/an et 127 kg, répartis sur 5 000 usagers], [0,025],
    [SMS], [440 SMS par an à 0,1 g par SMS (valeur majorante)], [0,044],
    [Affiches], [100 affiches à 50 g CO#sub[2]e, réparties sur 5 000 usagers], [0,001],
    [*Total (majorant)*], [La ligne SMS compte la charge d'un usager SMS], [*0,25*],
  ))
#grid(columns: (1fr, 1fr), gutter: 10pt,
  cell([Bénéfice supposé], "sparkles", c: good)[Si l'information évite à un usager cinq trajets en taxi de 8 km par an, avec environ 0,2 kg CO#sub[2]e/km pour une voiture et 0,1 pour le bus par passager : 5 × 8 × (0,2 - 0,1), soit *environ 4 kg CO#sub[2]e évités par an*. Éviter un seul trajet de 2,5 km en voiture par an compense l'empreinte de Tawa.],
  cell([Limites et effets négatifs], "triangle-alert", c: bad)[
    - Facteurs réseau et SMS incertains (de 2 à 5 fois) ; le total reste inférieur à 1 kg par an.
    - Le bénéfice dépend d'un report modal non encore mesuré, suivi par K7.
    - Effet rebond : le plan B peut orienter vers le taxi collectif, plus émetteur que le bus.
    - Risque d'exclusion des personnes qui ne lisent pas l'affiche, d'où le serveur vocal envisagé.
    - Usage du téléphone au bord de la route.],
)
#keybox([Distinction des résultats])[*Mesurés :* aucun à ce stade ; ils seront produits pendant le pilote (K1 à K7). *Estimés :* empreinte d'environ 0,25 kg CO#sub[2]e par usager et par an. *Supposés :* environ 4 kg CO#sub[2]e évités par usager et par an, et réduction du temps d'attente.]
#apport[L'ACV a confirmé que l'impact environnemental de Tawa est dominé par la *fabrication des téléphones*. D'où le choix de ne rien exiger de neuf (SMS, anciens téléphones) et de ne pas ajouter de matériel (GPS), même si cette idée avait un fort impact potentiel.]

// =====================================================================
= Prochaines étapes et MVP
#tab([Feuille de route],
  btable(columns: (auto, 1.4fr, 1fr, auto),
    ([Horizon], [Livrable], [Critère de succès], [Responsable]),
    [Décembre 2026], [Second cycle d'entretiens et de tests sur un deuxième arrêt], [Insights confirmés], [Mohamed Yassine Taieb, Adem Saidi],
    [Janvier 2027], [*MVP* : application web, bot WhatsApp, SMS manuel sur un arrêt et deux ou trois lignes], [100 usagers, 3 signalements par heure en pointe], [Mohamed Amine Haouas],
    [Février à mars 2027], [Pilote INSAT : affiches, ambassadeurs, tableau de bord vie étudiante], [K1 atteint pour 70 %, K3 de 15 %], [Youssef Aridhi],
    [Avril 2027], [Passerelle SMS automatique, version arabe, déclaration INPDP], [Coût SMS inférieur à 0,03 DT par usager et par mois], [Ala Eddine Zaouali],
    [Mai 2027], [Bilan d'impact, première licence, dossier de subvention ou d'incubation], [Un contrat ou une lettre d'intention], [Oussema Kraiem],
    [2027 et 2028], [Extension à cinq campus, intégration du flux officiel dès sa disponibilité], [8 000 utilisateurs actifs mensuels], [Youssef Sghairi],
  ))
#keybox([Définition du MVP])[La plus petite version qui teste l'hypothèse clé en conditions réelles : *un arrêt, deux ou trois lignes, signalement, estimation et SMS*, sans plan B automatisé (une liste fixe d'alternatives est proposée).]

// =====================================================================
= Tableau des contributions individuelles
Coordinateur : *#coordinateur*. Chaque membre a pris en charge un volet du projet et participé aux décisions collectives.
#tab([Tableau des contributions],
  btable(columns: (1.4fr, 1fr, auto, auto, 1.2fr),
    ([Tâche], [Responsable], [Échéance], [Avancement], [Preuve]),
    [Coordination, planning, cohérence du dossier], [Mohamed Amine Haouas], [29/11/2026], [Terminé], [Comptes rendus, dossier final],
    [Prototype : maquette, SMS, affiche], [Mohamed Amine Haouas], [22/11/2026], [Terminé], [Chapitre 12, lien de démonstration],
    [Enquête : guide, entretiens], [Mohamed Yassine Taieb], [08/11/2026], [Terminé], [Chapitre 3, annexe A],
    [Observation terrain, synthèse des insights], [Adem Saidi], [10/11/2026], [Terminé], [Chapitre 3],
    [Carte d'empathie, personas], [Mohamed Yassine Taieb], [12/11/2026], [Terminé], [Chapitre 4],
    [Parcours utilisateur, storyboard, POV, HMW], [Youssef Aridhi], [15/11/2026], [Terminé], [Chapitres 5 et 7],
    [Animation de l'idéation, priorisation], [Youssef Aridhi], [18/11/2026], [Terminé], [Chapitre 8],
    [Benchmark, positionnement, USP], [Youssef Sghairi], [15/11/2026], [Terminé], [Chapitre 6, annexe D],
    [Roue de faisabilité, VPC, BMC, finances], [Oussema Kraiem], [22/11/2026], [Terminé], [Chapitres 9 à 11],
    [Tests utilisateurs, six chapeaux], [Kacem Mathlouthi], [25/11/2026], [Terminé], [Chapitre 13, annexe B],
    [KPIs, risques, ACV], [Ala Eddine Zaouali], [27/11/2026], [Terminé], [Chapitres 14 et 15, annexe C],
  ))

// =====================================================================
#heading(numbering: none)[Conclusion]
Partis d'un constat partagé par tous les usagers du Grand Tunis, l'incertitude sur le passage du bus, nous avons appliqué la démarche Design Thinking pour passer d'une idée d'application d'horaires à un service d'information *collaboratif, inclusif et gratuit*. L'enquête a montré que l'information existe déjà chez les usagers ; le benchmark, que l'espace « frais et accessible » est inoccupé ; les tests, qu'une fourchette justifiée inspire plus confiance qu'une fausse précision.

Tawa répond aux deux contraintes du sujet : il n'augmente pas le budget de l'usager et il reste accessible sans smartphone. Ses limites sont connues, au premier rang desquelles le démarrage à froid et la dépendance aux partenariats ; le pilote INSAT prévu au premier semestre 2027 permettra de les mesurer grâce aux indicateurs K1 à K7. Ce projet montre comment un travail d'ingénieur, centré sur l'humain plutôt que sur la technologie, peut contribuer à une mobilité tunisienne plus équitable et plus sobre.

// =====================================================================
#set heading(numbering: "A.1")
#counter(heading).update(0)
= Annexe : guide d'entretien
*Introduction (1 minute) :* présentation, objectif (comprendre les déplacements quotidiens), anonymat, accord pour la prise de notes.
+ Pouvez-vous me raconter votre trajet d'hier matin, du réveil à l'arrivée ?
+ Quels moyens de transport utilisez-vous ? Combien de temps, combien de correspondances ?
+ Comment savez-vous à quelle heure passe votre bus ou votre métro ? Quelles sources consultez-vous ?
+ Racontez la dernière fois où le transport vous a mis en retard. Qu'avez-vous fait ?
+ Combien dépensez-vous par mois en transport ? Vous arrive-t-il de prendre un taxi ? Pourquoi ?
+ Avez-vous un smartphone ? De la data ? Combien de Go par mois ?
+ Échangez-vous des informations avec d'autres usagers (groupes, à l'arrêt) ?
+ Qu'est-ce qui vous inquiète ou vous fatigue le plus dans ces trajets ?
+ Si vous aviez une baguette magique, que changeriez-vous ?
+ Seriez-vous prêt à signaler le passage d'un bus pour aider les autres ? Qu'est-ce qui vous en empêcherait ?
*Clôture :* remerciements ; profil (âge, filière ou métier, commune), sans nom.

*Grille d'observation à l'arrêt :* heure, nombre de personnes en attente, passages (ligne, heure, plein ou non), comportements (consulte son téléphone, interroge autrui, part vers un taxi), remarques.

= Annexe : grille de test du prototype
#tab([Grille de test],
  btable(columns: (auto, 1fr, auto, auto, auto, 1fr),
    ([Tâche], [Consigne], [Réussite], [Temps], [Erreurs], [Observations]),
    [T1], [« Vous êtes à l'arrêt. Le bus 28 arrive-t-il à temps pour votre cours de 8h30 ? »], [], [], [], [],
    [T2], [« Un bus plein vient de passer sans s'arrêter. Prévenez les autres. »], [], [], [], [],
    [T3], [(téléphone simple) « Utilisez l'affiche pour savoir quand passe le prochain bus. »], [], [], [], [],
    [T4], [« Le bus n'arrive pas. Trouvez une solution qui ne vous coûte pas plus. »], [], [], [], [],
  ))
*Questions après le test :* confiance dans l'estimation (1 à 5), utilité (1 à 5), intention d'usage (1 à 5), « Qu'est-ce qui vous a gêné ? », « Que faudrait-il ajouter ? ».

= Annexe : détail des calculs ACV
#tab([Détail des calculs],
  btable(columns: (1.2fr, 2.4fr, auto), align: (left, left, right),
    ([Poste], [Calcul], [Résultat]),
    [Smartphone], [31 kg ÷ 3 ans × 1,5 %], [0,155 kg],
    [Réseau], [2 Mo × 220 = 0,44 Go ; 0,44 × 0,1 kWh = 0,044 kWh ; × 0,483 kg/kWh], [0,021 kg],
    [Serveur], [0,030 kW × 8 760 h = 263 kWh ; × 0,483 = 127 kg ; ÷ 5 000], [0,025 kg],
    [SMS], [2 SMS × 220 jours = 440 ; × 0,1 g], [0,044 kg],
    [Affiches], [100 × 0,05 kg = 5 kg ; ÷ 5 000], [0,001 kg],
    [*Total*], [], [*0,246 kg, soit environ 0,25 kg*],
    [Sensibilité], [Facteurs réseau et SMS × 5, part d'usage du téléphone × 2], [environ 0,7 kg],
    [Bénéfice supposé], [5 trajets × 8 km × (0,2 - 0,1) kg/km], [4 kg évités],
  ))
Les facteurs « voiture 0,2 kg/km » et « bus 0,1 kg par passager et par km » sont des ordres de grandeur courants (Base Empreinte de l'ADEME), à affiner pour le contexte tunisien (taux de remplissage, âge du parc).

= Annexe : sources
Sources consultées le 28 novembre 2026.
#tab([Sources],
  btable(columns: (auto, 1fr),
    ([Réf.], [Source]),
    [D1], [La Presse, AllAfrica, « Rentrée scolaire : 750 bus et 68 trains et métros », septembre 2025. #link("https://fr.allafrica.com/stories/202509150600.html")],
    [D2], [AllAfrica, « Redressement du secteur des transports publics », août 2024. #link("https://fr.allafrica.com/stories/202408120228.html")],
    [D3], [Tunisie Numérique, « Rentrée 2025-2026 : Transtu mobilise 750 bus et 68 rames ». #link("https://www.tunisienumerique.com/rentree-scolaire-2025-2026-transtu-mobilise-750-bus-et-68-rames-ferroviaires/")],
    [D4], [Arab Reform Initiative, « Freedom, justice, and dignity in movement: mobility regimes in the Grand Tunis ». #link("https://www.arab-reform.net/publication/freedom-justice-and-dignity-in-movement-mobility-regimes-in-the-grand-tunis/")],
    [D5], [Tunisie Numérique, « Mobilité urbaine : une enquête de grande ampleur lancée dans le Grand Tunis ». #link("https://www.tunisienumerique.com/mobilite-urbaine-une-enquete-de-grande-ampleur-lancee-dans-le-grand-tunis/")],
    [D6], [INT, tableau de bord Data mobile, décembre 2024. #link("https://intt.tn/upload/files/TB4_Data-Mobile%20-12-2024.pdf")],
    [D7], [AllAfrica, « Transport public : bientôt une application mobile pour suivre les horaires en temps réel », octobre 2026. #link("https://fr.allafrica.com/stories/202610200754.html") ; Business News, 21 octobre 2026. #link("https://businessnews.com.tn/2026/10/21/transport-public-le-ministere-veut-numeriser-le-calvaire-des-tunisiens/1424209/")],
    [D8], [L'Économiste Maghrébin, « Transtu renforce son parc et lance l'application Wassalni », septembre 2019. #link("https://leconomistemaghrebin.com/2019/09/12/transtu-renforce-parc-lance-application-wassalni")],
    [D9], [Moovit, page d'arrêt à Tunis. #link("https://moovitapp.com/index/en/public_transit-Tunis-Torino-stop_30091664-222")],
    [D10], [LowCarbonPower, intensité carbone de l'électricité en Tunisie. #link("https://lowcarbonpower.org/region/Tunisia")],
    [D11], [GIZ, fiche projet TETA (mix électrique à 96 % gaz), 2023. #link("https://www.giz.de/en/downloads/giz-2023-fr-factsheet-TETA.pdf")],
    [D12], [INSEE, d'après ADEME et Arcep (2022), « Équipements électroniques et conséquences environnementales » ; Ekwateur, valeur ADEME de 31 kg CO#sub[2]e. #link("https://www.insee.fr/fr/statistiques/8616809") ; #link("https://ekwateur.fr/blog/enjeux-environnementaux/empreinte-carbone-smartphone/")],
    [D13], [WebManagerCenter, « 86 % des usagers des bus du transport public insatisfaits » (INC), mai 2013. #link("https://www.webmanagercenter.com/2013/05/03/134358/tunisie-86-des-usagers-des-bus-du-transport-public-insatisfaits/")],
    [D14], [Loi organique n° 2004-63 du 27 juillet 2004 sur la protection des données à caractère personnel ; loi n° 2018-20 du 17 avril 2018 (Startup Act).],
    [D15], [Supports du cours Design Thinking & Innovation, Dr Naouel Abdelmoula, INSAT 2026.],
  ))

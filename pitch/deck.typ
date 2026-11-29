// Tawa, pitch deck (16:9). Follows the INSAT pitching template order.
// Compile from the repository root:
//   typst compile --root . --font-path pitch/fonts pitch/deck.typ G02_ProjetDT_GL5_Pitch.pdf
#import "@preview/cetz:0.4.2"

// ---------------------------------------------------------------- tokens
#let ink = rgb("#111111")
#let g1 = rgb("#f3f3f3") // fills
#let g2 = rgb("#e2e2e2") // rules
#let g3 = rgb("#a3a3a3") // de-emphasised marks
#let g4 = rgb("#5e5e5e") // secondary text
#let accent = rgb("#1a56db") // Tawa and our choices
#let accentbg = rgb("#eaf1fd")
#let red = rgb("#c8312f") // problems and risks
#let redbg = rgb("#fbeaea")

#set document(title: "Tawa, pitch final GL5-G02 Sujet 2")
#set text(font: "Geist", size: 14pt, fill: ink, lang: "fr")
#set par(leading: 0.55em, justify: false, spacing: 9pt)
#set block(spacing: 9pt)
#set list(marker: text(fill: g3)[–], indent: 0pt, body-indent: 6pt, spacing: 0.6em)

// ---------------------------------------------------------------- helpers
#let rule = line(length: 100%, stroke: 0.6pt + g2)
#let muted(t) = text(fill: g4, t)
#let small(t) = text(size: 11.5pt, fill: g4, t)
#let src(t) = text(size: 9pt, fill: g3, t)
#let h3(t) = text(size: 15pt, weight: 600, t)
#let num(t, size: 30pt, c: ink) = text(size: size, weight: 600, tracking: -0.8pt, fill: c, t)

// Plain table: grey header, hairlines between rows
#let tbl(columns: auto, align: left, size: 11pt, inset: (x: 6pt, y: 6pt), header, ..cells) = {
  set text(size: size)
  table(
    columns: columns, align: align, inset: inset,
    stroke: (x, y) => (top: if y == 0 { none } else if y == 1 { 0.8pt + ink } else { 0.5pt + g2 }),
    ..header.map(h => text(size: size - 1pt, fill: g4, h)),
    ..cells,
  )
}

// Columns separated by thin vertical rules
#let cols(widths, ..items) = grid(
  columns: widths, column-gutter: 0pt,
  ..items.pos().enumerate().map(((i, it)) => block(
    width: 100%, inset: (left: if i == 0 { 0pt } else { 14pt }, right: 14pt),
    stroke: (left: if i == 0 { none } else { 0.6pt + g2 }), it)),
)

#let slide(section, title, body) = {
  pagebreak(weak: true)
  text(size: 10.5pt, weight: 500, fill: accent, section)
  v(2pt)
  block(text(size: 25pt, weight: 600, tracking: -0.5pt, title))
  v(14pt)
  body
}

#set page(
  width: 960pt, height: 540pt, fill: white,
  margin: (x: 48pt, top: 36pt, bottom: 46pt),
  footer: context {
    let p = counter(page).get().first()
    if p > 1 {
      set text(size: 9pt, fill: g3)
      grid(columns: (auto, 1fr, auto), align: horizon, column-gutter: 7pt,
        image("../assets/logo/tawa-mark.png", height: 11pt),
        [Tawa · GL5-G02, Sujet 2],
        [#p / #counter(page).final().first()],
      )
    }
  },
)

// =====================================================================
// 1. Couverture
#page(margin: 0pt)[
  #grid(columns: (1.35fr, 1fr), rows: 100%,
    block(width: 100%, height: 100%, inset: (x: 52pt, y: 40pt))[
      #grid(columns: (auto, auto, 1fr), column-gutter: 10pt, align: horizon,
        image("../assets/insat.png", height: 34pt),
        image("../assets/carthage.png", height: 34pt),
        small[INSAT, Université de Carthage],
      )
      #v(1fr)
      #image("../assets/logo/tawa-wordmark.png", height: 58pt)
      #v(18pt)
      #block(width: 92%, text(size: 22pt, weight: 500, tracking: -0.3pt)[Savoir quand passe son bus, même sans smartphone, et trouver une alternative sans payer plus.])
      #v(10pt)
      #muted[Design Thinking & Innovation · pitch final · ODD 10 et 11]
      #v(1fr)
      #grid(columns: (auto, auto, auto), column-gutter: 36pt, row-gutter: 4pt,
        small[Groupe], small[Encadrante], small[Année],
        [GL5-G02, Sujet 2], [Dr Naouel Abdelmoula], [2026/2027],
      )
    ],
    block(width: 100%, height: 100%, fill: g1, inset: (x: 40pt, y: 36pt),
      align(center + horizon, image("../assets/proto_home.png", height: 96%))),
  )
]

// =====================================================================
// 2. Problème
#slide([1 · Problématique], [Le problème n'est pas d'attendre, c'est de ne pas savoir combien de temps])[
  #cols((1fr, 1fr, 1fr, 1fr),
    [#num(c: red)[350] \ #small[bus Transtu en service au plus bas, contre 1 157 dix ans plus tôt ; 750 programmés à la rentrée 2025] \ #src[D1 à D3]],
    [#num(c: red)[68 % → 28 %] \ #small[part des transports collectifs dans les déplacements du Grand Tunis, de 1977 à 2011] \ #src[D4]],
    [#num(c: red)[86 %] \ #small[des usagers du bus se disaient insatisfaits (enquête INC de 2013)] \ #src[D13]],
    [#num(c: red)[≈ 30 %] \ #small[des abonnements mobiles sans data 3G/4G (décembre 2024)] \ #src[D6]],
  )
  #v(18pt)
  #rule
  #v(10pt)
  #cols((1.2fr, 1fr, 1fr),
    [#h3[Qui est touché] \
      Les étudiants et salariés pendulaires, d'abord ceux qui n'ont ni voiture, ni budget taxi, ni data. Quand l'attente s'allonge, ils arrivent en retard ou paient un taxi 8 à 10 DT.],
    [#h3[ODD 11.2] \
      Un accès de tous à des transports sûrs et abordables. Un bus dont on connaît l'heure d'arrivée est moins souvent abandonné pour le taxi.],
    [#h3[ODD 10.2] \
      L'inclusion de tous. Les usagers sans data sont les plus exposés : le service doit marcher par SMS et par affiche.],
  )
]

// =====================================================================
// 3. POV et HMW
#slide([1 · Problématique], [Du constat à la question de conception])[
  #cols((1fr, 1.25fr, 1.25fr),
    [#small[Insight] \ #v(4pt)
      #text(size: 19pt, weight: 600, tracking: -0.3pt)[« Je peux attendre 5 minutes comme 45. »] \ #v(4pt)
      #small[Étudiante GL3, Ariana. L'incertitude pèse plus que la durée du trajet.]],
    [#small[Point of view] \ #v(4pt)
      Une *étudiante pendulaire* qui attend sans horaire fiable a besoin de *savoir si son bus passera à temps et, sinon, quelle alternative prendre sans payer plus*, parce que c'est l'incertitude qui lui coûte du temps, de l'argent et des cours.],
    [#small[How might we] \ #v(4pt)
      #text(weight: 600)[Comment pourrions-nous aider les pendulaires du Grand Tunis à anticiper le passage de leur bus et à choisir une alternative, à budget inchangé et même sans smartphone ?]],
  )
  #v(22pt)
  #rule
  #v(8pt)
  #small[Questions secondaires utilisées en idéation]
  #v(4pt)
  #grid(columns: (1fr,) * 4, column-gutter: 16pt,
    [Comment faire de chaque usager à l'arrêt une source d'information ?],
    [Comment rendre une information incertaine utile pour décider ?],
    [Comment joindre une personne qui n'a qu'un téléphone simple ?],
    [Comment proposer une alternative qui ne coûte pas plus cher ?],
  )
]

// =====================================================================
// 4. Solution
#slide([2 · Solution], [Tawa : signaler, estimer, décider])[
  #cols((1fr, 1fr, 1fr),
    [#num(size: 22pt)[1. Signaler] \ #v(2pt)
      En un geste : bus passé, bus plein, aucun bus, perturbation. Anonyme, sans compte.],
    [#num(size: 22pt)[2. Estimer] \ #v(2pt)
      Les signalements récents et l'horaire théorique donnent une fourchette (« 6 à 10 min ») et un niveau de confiance.],
    [#num(size: 22pt)[3. Décider] \ #v(2pt)
      Attendre, ou prendre une alternative triée par surcoût : autre ligne, marche, taxi collectif en dernier.],
  )
  #v(16pt)
  #grid(columns: (1.45fr, 1fr), column-gutter: 28pt,
    tbl(columns: (auto, 1fr, auto), size: 12.5pt, inset: (x: 6pt, y: 7pt),
      ([Canal], [Pour qui], [Technique]),
      [Affiche à l'arrêt], [tout le monde : horaires théoriques, QR, code SMS], [papier],
      [SMS gratuit], [téléphone simple, sans data], [numéro court],
      [Bot WhatsApp], [smartphone avec forfait limité], [API],
      [Application web], [smartphone, fonctionne hors ligne], [web, < 300 Ko],
    ),
    [#h3[Sobriété] \ #v(2pt)
      - Aucun matériel neuf : pas de capteur dans les bus, téléphones existants.
      - Page de moins de 300 Ko, sans vidéo ni publicité.
      - Un seul serveur mutualisé.],
  )
]

// =====================================================================
// 5. Idéation
#slide([2 · Solution], [Idéation : 14 idées, 4 retenues])[
  #grid(columns: (1fr, 1fr), column-gutter: 36pt,
    [
      #muted[Séance de 90 minutes, huit participants.]
      #v(6pt)
      #tbl(columns: (auto, 1fr),
        ([Technique], [Appliquée à]),
        [Brainwriting (inspiré du 6-3-5)], [la question How might we principale],
        [SCAMPER], [les pratiques existantes : groupes WhatsApp, questions à l'arrêt],
        [« Et si… ? »], [les contraintes : et si personne n'avait de data ?],
        [Vote, puis score ICE], [sélection avec un seuil de 250],
      )
      #v(12pt)
      #h3[Concept retenu]
      Signalement collaboratif (1), bot WhatsApp (2), SMS gratuit (3) et affiche QR (4), complétés par le plan B.
    ],
    [
      #align(center, cetz.canvas(length: 27pt, {
        import cetz.draw: *
        rect((0, 5), (5, 10), fill: accentbg, stroke: none)
        line((5, 0), (5, 10), stroke: 0.6pt + g2)
        line((0, 5), (10, 5), stroke: 0.6pt + g2)
        content((2.5, 9.55), text(9pt, fill: accent)[Gains rapides])
        content((7.5, 9.55), text(9pt, fill: g4)[Projets majeurs])
        content((2.5, 0.45), text(9pt, fill: g4)[À considérer])
        content((7.5, 0.45), text(9pt, fill: g4)[À éviter])
        line((0, 0), (10.3, 0), mark: (end: ">"), stroke: 0.8pt + g4)
        line((0, 0), (0, 10.3), mark: (end: ">"), stroke: 0.8pt + g4)
        content((5, -0.5), text(10pt, fill: g4)[Effort])
        content((-0.5, 5), text(10pt, fill: g4)[Impact], angle: 90deg)
        let p(x, y, l, on) = {
          circle((x, y), radius: 0.36, fill: if on { accent } else { white }, stroke: 0.8pt + if on { accent } else { g3 })
          content((x, y), text(8.5pt, weight: 600, fill: if on { white } else { g4 }, l))
        }
        p(3.5, 8.6, "1", true); p(2.0, 6.0, "4", true); p(3.2, 7.2, "2", true); p(4.6, 8.0, "3", true)
        p(4.0, 5.6, "5", false); p(6.6, 7.2, "6", false); p(7.0, 6.0, "12", false)
        p(8.0, 7.6, "11", false); p(9.2, 8.9, "8", false); p(9.0, 8.0, "7", false); p(8.6, 3.0, "14", false)
      }))
      #v(2pt)
      #src[1 signalement · 2 WhatsApp · 3 SMS · 4 affiche · 5 écran campus · 6 covoiturage · 7 navettes · 8 GPS · 11 prédiction · 12 serveur vocal · 14 réservation]
    ],
  )
]

// =====================================================================
// 6. Priorisation
#slide([2 · Solution], [Priorisation : score ICE, puis MoSCoW sur les fonctionnalités])[
  #grid(columns: (1.1fr, 1fr), column-gutter: 36pt,
    [
      #small[Score ICE = impact × confiance × facilité, notes sur 10]
      #v(8pt)
      #let ice = (("Signalement collaboratif", 441), ("Affiche QR et code SMS", 432), ("Bot WhatsApp", 343), ("SMS gratuit", 280),
        ("Écran campus", 210), ("Covoiturage étudiant", 140), ("Serveur vocal en derja", 90), ("Prédiction des retards", 63),
        ("Balises GPS", 27), ("Navettes à la demande", 24))
      #for (t, val) in ice {
        grid(columns: (150pt, 1fr, 28pt), column-gutter: 8pt, align: horizon,
          text(size: 11pt, fill: if val >= 250 { ink } else { g4 }, t),
          box(width: 100%, height: 12pt, {
            place(box(width: 100% * val / 450, height: 12pt, fill: if val >= 250 { accent } else { g2 }))
            place(dx: 100% * 250 / 450, dy: -3pt, line(length: 18pt, angle: 90deg, stroke: (paint: g4, dash: "dashed", thickness: 0.8pt)))
          }),
          align(right, text(size: 11pt, weight: if val >= 250 { 600 } else { 400 }, str(val))),
        )
        v(5pt)
      }
      #small[Ligne pointillée : seuil de sélection à 250.]
    ],
    tbl(columns: (auto, 1fr), size: 12pt, inset: (x: 6pt, y: 9pt),
      ([Priorité], [Fonctionnalités]),
      text(fill: accent)[*Must*], [Signalement en un geste, fourchette et niveau de confiance, SMS, affiche QR, anonymat par défaut],
      [*Should*], [Plan B à budget constant, mode hors ligne, bot WhatsApp, français et arabe],
      [*Could*], [Alertes « mon trajet », score de fiabilité des contributeurs, tableau de bord, écran campus],
      [*Won't*], [Covoiturage payant, GPS embarqué, prédiction des retards, billettique],
    ),
  )
]

// =====================================================================
// 7. Faisabilité
#slide([2 · Solution], [Faisabilité : les données et le financement sont les points faibles])[
  #grid(columns: (0.95fr, 1.1fr), column-gutter: 30pt,
    align(center + horizon, cetz.canvas(length: 31pt, {
      import cetz.draw: *
      for c in ((0, 2.0), (-2.1, -1.6), (2.1, -1.6)) {
        circle(c, radius: 3.2, fill: none, stroke: 0.9pt + g4)
      }
      let zone(p, t, b, ts: 11pt, bs: 9pt) = content(p, align(center, {
        set par(leading: 0.4em)
        text(ts, weight: 600, t); linebreak(); text(bs, fill: g4, b)
      }))
      zone((0, 3.6), [Besoin réel], [savoir quand passe le bus, \ décider sans payer plus])
      zone((-3.3, -2.5), [Moyens], [horaires, signalements, \ web, WhatsApp, SMS])
      zone((3.3, -2.5), [Modèle], [gratuit pour l'usager, \ licences B2B])
      zone((-1.5, 0.45), [Fonctionnel], [SMS sans \ smartphone], ts: 9.5pt, bs: 8.5pt)
      zone((1.5, 0.45), [Émotionnel], [trajet \ prévisible], ts: 9.5pt, bs: 8.5pt)
      zone((0, -2.4), [Processus], [signalements \ vérifiés], ts: 9.5pt, bs: 8.5pt)
      zone((0, -0.25), [Tawa], [pilote INSAT], ts: 12pt, bs: 8.5pt)
      content((0, 5.6), text(12pt, weight: 600)[Désirabilité])
      content((-4.7, -5.25), text(12pt, weight: 600)[Faisabilité])
      content((4.7, -5.25), text(12pt, weight: 600)[Viabilité])
    })),
    [
      #tbl(columns: (auto, auto, 1fr), size: 10.5pt, inset: (x: 5pt, y: 4.5pt),
        ([Dimension], [Note], [Condition]),
        [Technique], [4/5], [prototype testé, hébergement standard],
        [Environnementale], [4/5], [mesurer le report modal],
        [Sociale], [4/5], [SMS compris par les usagers peu lettrés],
        [Économique], [3/5], [un établissement pilote, Fonds TIC],
        [Organisationnelle], [3/5], [continuité via PFE ou club],
        [Commerciale], [3/5], [trois entretiens acheteurs],
        [Juridique], [3/5], [déclaration INPDP, anonymisation],
        [Données, partenariats], text(fill: red)[*2/5*], [horaires Transtu, numéro court],
      )
      #v(6pt)
      #set text(size: 11.5pt)
      *Ressources :* 8 étudiants GL, environ 10 000 DT en année 1, un numéro court opérateur. \
      *Décision :* MVP limité à 2 ou 3 lignes très fréquentées ; sans signalement, l'horaire théorique s'affiche avec la mention « incertain ».
    ],
  )
]

// =====================================================================
// 8. Terrain
#slide([3 · Découverte du marché], [Terrain : 6 entretiens et 2 observations à l'arrêt du Centre Urbain Nord])[
  #cols((1fr, 1fr, 1fr, 1fr),
    [#num(size: 26pt)[≈ 25] \ #small[personnes en attente à 7h40]],
    [#num(size: 26pt)[≈ 38 min] \ #small[attente maximale observée]],
    [#num(size: 26pt)[1 sur 3] \ #small[cherche l'horaire sur son téléphone]],
    [#num(size: 26pt)[4 sur 25] \ #small[partent en taxi après plus de 20 min]],
  )
  #v(4pt)
  #src[Données illustratives, consolidées avec les relevés de terrain du groupe.]
  #v(12pt)
  #rule
  #v(8pt)
  #cols((1fr, 1fr, 1fr),
    ..(("1", [L'incertitude pèse plus que la durée], [« Je peux attendre 5 minutes comme 45. »], [Savoir s'il vient]),
       ("2", [L'information existe déjà chez les autres usagers], [« On a un groupe WhatsApp : celui qui voit le métro l'écrit. »], [Une information récente et partagée]),
       ("3", [Gratuit et sans data, sinon on exclut], [« Je n'ai pas internet sur le téléphone. Je demande aux gens à l'arrêt. »], [Un accès sans smartphone]),
    ).map(((n, t, q, b)) => [
      #small[Insight #n] \
      #text(size: 15pt, weight: 600, t) \ #v(2pt)
      #text(style: "italic", fill: g4, q) \ #v(4pt)
      #small[Besoin :] #b
    ])
  )
]

// =====================================================================
// 9. Carte d'empathie
#slide([3 · Découverte du marché], [Carte d'empathie : Ines, 21 ans, étudiante en GL3])[
  #set text(size: 15.5pt)
  #let q(t, items) = [#h3(t) #v(2pt) #for it in items [- #it]]
  #grid(columns: (1fr, 1fr), column-gutter: 0pt, row-gutter: 0pt,
    block(width: 100%, inset: (right: 16pt, bottom: 12pt), stroke: (right: 0.6pt + g2, bottom: 0.6pt + g2),
      q([Dit], ([« Je peux attendre 5 minutes comme 45. »], [« Les horaires des applications n'existent pas. »], [« Le taxi, c'est mon budget de la semaine. »]))),
    block(width: 100%, inset: (left: 16pt, bottom: 12pt), stroke: (bottom: 0.6pt + g2),
      q([Pense], ([Si je rate ce bus, je rate le DS.], [J'attends ou je marche ?], [Quelqu'un l'a sûrement vu passer.]))),
    block(width: 100%, inset: (right: 16pt, top: 12pt), stroke: (right: 0.6pt + g2),
      q([Fait], ([Part une heure avant, « au cas où ».], [Demande à l'arrêt, lit le groupe WhatsApp de promotion.], [Prend un taxi après 20 à 25 minutes d'attente.]))),
    block(width: 100%, inset: (left: 16pt, top: 12pt),
      q([Ressent], ([Stress et impuissance le matin.], [Culpabilité quand elle arrive en retard.], [Fatigue : lever à 5h45.]))),
  )
  #v(14pt)
  #grid(columns: (1fr, 1fr), column-gutter: 32pt,
    [*Douleurs :* incertitude sur le passage, coût du taxi, retards, horaires affichés non fiables, data limitée.],
    [*Gains attendus :* savoir s'il faut attendre ou partir, arriver à l'heure sans surcoût, dormir un peu plus.],
  )
  #v(6pt)
  #small[Moment critique : la décision « attendre ou partir ». D'où une fourchette avec niveau de confiance plutôt qu'une minute exacte.]
]

// =====================================================================
// 10. Personas
#slide([3 · Découverte du marché], [Deux personas : le second impose le SMS et l'affiche])[
  #let persona(name, role, rows, quote, impl) = [
    #text(size: 19pt, weight: 600, name) #h(6pt) #muted(role)
    #v(6pt)
    #tbl(columns: (110pt, 1fr), size: 13pt, inset: (x: 0pt, y: 7pt),
      ([], []), ..rows.flatten())
    #v(6pt)
    #text(size: 14pt, style: "italic")[#quote]
    #v(6pt)
    *Conception :* #impl
  ]
  #cols((1fr, 1fr),
    persona([Ines B.], [principal · 21 ans, étudiante GL3],
      (([Trajet], [Ariana, marche puis bus 28, 35 à 80 min]), ([Équipement], [Android d'entrée de gamme, 2 à 3 Go par mois]),
       ([Objectif], [cours de 8h30 à l'heure, sans dépenser plus que son abonnement]), ([Frustration], [horaires théoriques faux, taxi trop cher])),
      [« Dites-moi juste s'il vient ou pas. »], [fourchette, confiance et plan B dans l'application web et sur WhatsApp.]),
    persona([Hédi M.], [secondaire · 48 ans, agent d'entretien],
      (([Trajet], [Ben Arous, prise de poste à 6h30, bus]), ([Équipement], [téléphone simple, sans data]),
       ([Objectif], [connaître le prochain passage, gratuitement]), ([Habitude], [s'informe à l'oral, lit l'arabe et un peu le français])),
      [« Je demande aux gens à l'arrêt. »], [SMS gratuit en arabe et affiche bilingue à l'arrêt.]),
  )
  #v(10pt)
  #rule
  #v(4pt)
  *Besoins classés :* 1. savoir si le bus vient · 2. une alternative sans surcoût · 3. un accès sans data.
]

// =====================================================================
// 11. Parcours
#slide([3 · Découverte du marché], [Parcours : les deux pics de douleur sont l'attente et la décision])[
  #let steps = ("Préparer", "Aller à l'arrêt", "Attendre", "Bus plein", "Décider", "Arriver")
  #let fr = ("Aucune info fiable", "Peur de l'avoir raté", "Incertitude totale", "Pas d'alerte", "Taxi ou retard ?", "Cours manqué")
  #let op = ("Régularité de la ligne", "Dernier passage vu", "Fourchette et confiance", "Alerte « bus plein »", "Alternative sans surcoût", "Tableau de bord")
  #let hl = (2, 4)
  #table(columns: (80pt,) + (1fr,) * 6, inset: (x: 6pt, y: 6pt), align: left + horizon,
    stroke: (x, y) => (top: if y == 0 { none } else { 0.5pt + g2 }),
    fill: (x, y) => if x - 1 in hl { redbg },
    [], ..steps.enumerate().map(((i, s)) => text(weight: 600)[#(i + 1). #s]),
    small[Friction], ..fr.map(s => text(size: 11.5pt, s)),
    small[Avec Tawa], ..op.map(s => text(size: 11.5pt, s)),
  )
  #v(6pt)
  #align(center, cetz.canvas(length: 24pt, {
    import cetz.draw: *
    let xs = range(6).map(i => 4.9 + i * 6.05)
    let now = (-0.4, -1.0, -2.8, -3.6, -3.0, -3.2)
    let tw = (0.8, 0.5, 1.0, -0.9, 0.9, 1.5)
    for i in hl { rect((xs.at(i) - 3.0, -4.2), (xs.at(i) + 3.0, 2.2), fill: redbg, stroke: none) }
    line((1.9, 0), (37.3, 0), stroke: 0.6pt + g2)
    content((1.7, 1.6), text(9.5pt, fill: g4)[gain], anchor: "east")
    content((1.7, -3.6), text(9.5pt, fill: g4)[douleur], anchor: "east")
    line(..xs.zip(now), stroke: 2pt + red)
    line(..xs.zip(tw), stroke: (paint: accent, thickness: 2pt, dash: "dashed"))
    for (i, x) in xs.enumerate() {
      circle((x, now.at(i)), radius: 0.14, fill: red, stroke: none)
      circle((x, tw.at(i)), radius: 0.14, fill: accent, stroke: none)
    }
    content((xs.at(5), -3.6), text(10pt, weight: 600, fill: red)[aujourd'hui], anchor: "north")
    content((xs.at(5), 1.9), text(10pt, weight: 600, fill: accent)[avec Tawa], anchor: "south")
  }))
]

// =====================================================================
// 12. Concurrence
#slide([3 · Découverte du marché], [Concurrence : aucune offre n'est à la fois récente et accessible sans data])[
  #grid(columns: (0.9fr, 1.2fr), column-gutter: 32pt,
    align(center, cetz.canvas(length: 33pt, {
      import cetz.draw: *
      rect((4, 3.3), (8, 6.6), fill: accentbg, stroke: none)
      line((0, 0), (8.3, 0), mark: (end: ">"), stroke: 0.8pt + g4)
      line((0, 0), (0, 6.9), mark: (end: ">"), stroke: 0.8pt + g4)
      content((4, -0.45), text(10pt, fill: g4)[accessible sans smartphone ni data])
      content((-0.4, 3.3), text(10pt, fill: g4)[fraîcheur de l'information], angle: 90deg)
      let pt(p, lab, on: false) = {
        circle(p, radius: 0.16, fill: if on { accent } else { g3 }, stroke: none)
        content((p.at(0) + 0.28, p.at(1)), text(10pt, weight: if on { 700 } else { 400 }, fill: if on { accent } else { g4 }, lab), anchor: "west")
      }
      pt((0.9, 1.3), [Google Maps]); pt((1.3, 2.0), [Moovit]); pt((1.0, 0.6), [Wassalni])
      pt((3.0, 4.7), [App officielle (prévue)]); pt((1.6, 3.7), [Groupes WhatsApp])
      pt((5.2, 2.6), [Demander à l'arrêt]); pt((5.6, 5.5), [Tawa], on: true)
    })),
    [
      #tbl(columns: (1.5fr, 1fr, 1fr, 1fr, 1fr), align: (left, center, center, center, center), size: 11.5pt,
        ([Offre], [Temps réel], [Sans data], [Gratuit], [Plan B]),
        [Google Maps, Moovit], [non], [non], [oui], [oui],
        [Wassalni (2019)], [non], [non], [oui], [non],
        [App officielle (prévue)], [oui], [écrans], [oui], [oui],
        [Groupes WhatsApp], [parfois], [non], [oui], [non],
        [Demander à l'arrêt], [parfois], [oui], [oui], [non],
        [Taxi, Bolt, Yassir], [–], [partiel], [non], [oui],
        ..([*Tawa*], [*oui*], [*oui*], [*oui*], [*oui*]).map(c => table.cell(fill: accentbg, text(fill: accent, c))),
      )
      #v(6pt)
      #src[Sources D7 à D9.]
      #v(4pt)
      *Position :* complément de l'application officielle annoncée en octobre 2026. Tawa intégrera son flux dès qu'il existera et garde ce qu'elle ne prévoit pas : SMS, signalement « bus plein », plan B.
    ],
  )
]

// =====================================================================
// 13. BMC
#slide([4 · Business model], [Business Model Canvas : gratuit pour l'usager, payé par les établissements])[
  #set text(size: 10.5pt)
  #set list(spacing: 0.45em)
  #let b(t, body) = block(width: 100%, height: 100%, inset: 8pt, stroke: 0.6pt + g2)[#text(size: 11pt, weight: 600, t) #v(2pt) #body]
  #block(height: 292pt, grid(columns: (1fr,) * 5, rows: (1fr, 1fr), column-gutter: -0.6pt, row-gutter: -0.6pt,
    grid.cell(rowspan: 2, b([Partenaires clés])[- Universités, INSAT
      - Opérateur télécom (numéro court)
      - Transtu, ministère du Transport
      - Clubs étudiants
      - OpenStreetMap
      - Fonds TIC, concours]),
    b([Activités clés])[- Application, bot, passerelle SMS
      - Fusion des signalements, anti-fraude
      - Animation des contributeurs],
    grid.cell(rowspan: 2, b([Propositions de valeur])[*Usagers :* savoir si le bus vient et, sinon, quelle alternative prendre sans payer plus, même sans smartphone.
      #v(4pt)
      *Établissements :* moins de retards, tableau de bord de ponctualité des lignes du site.
      #v(4pt)
      *Autorités :* remontées de terrain continues (bus pleins, perturbations).]),
    b([Relations])[- Libre-service, sans compte
      - Ambassadeurs campus
      - Interlocuteur B2B, rapport mensuel],
    grid.cell(rowspan: 2, b([Segments])[*Utilisateurs*
      - Étudiants pendulaires
      - Salariés pendulaires
      - Personnes peu connectées
      #v(3pt)
      *Payeurs*
      - Universités et écoles
      - Employeurs du Centre Urbain Nord
      - Autorités, sponsors locaux]),
    b([Ressources clés])[- Base des arrêts et horaires
      - Contributeurs
      - Équipe GL, numéro court],
    b([Canaux])[- Web, QR, WhatsApp
      - SMS, affiches
      - Clubs, écran de hall],
  ))
  #grid(columns: (1fr, 1fr), column-gutter: -0.6pt,
    block(width: 100%, inset: 8pt, stroke: 0.6pt + g2)[#text(size: 11pt, weight: 600)[Coûts, année 1 : environ 10 000 DT] \ Numéro court 3 000, hébergement 2 000, communication 2 000, SMS 1 500 (50 000 SMS), juridique et INPDP 1 000, affiches 500. Développement assuré par l'équipe.],
    block(width: 100%, inset: 8pt, stroke: 0.6pt + g2)[#text(size: 11pt, weight: 600)[Revenus] \ Licence établissement 2 000 à 4 000 DT/an, avantage mobilité employeur 1 à 2 DT par salarié et par mois, rapports agrégés, subventions et prix, sponsoring des affiches.],
  )
]

// =====================================================================
// 14. Revenus
#slide([4 · Business model], [Qui paie : les établissements et les employeurs, jamais l'usager])[
  #grid(columns: (1fr, 1fr), column-gutter: 36pt,
    [
      #tbl(columns: (1fr, auto), size: 12pt, inset: (x: 6pt, y: 8pt),
        ([Source de revenus], [Montant]),
        [Licence établissement (tableau de bord, écran)], [2 000 à 4 000 DT/an],
        [Avantage mobilité, payé par l'employeur], [1 à 2 DT/salarié/mois],
        [Subventions et prix (Fonds TIC, concours)], [10 000 DT en année 1],
        [Rapports de ponctualité agrégés], [autorités, sur contrat],
        [Sponsoring local des affiches], [ponctuel],
      )
      #v(8pt)
      *Objectif de l'année 1 :* trois licences et une subvention.
      #v(4pt)
      *Pour l'usager :* chaque taxi évité représente 8 à 10 DT, soit son budget transport d'une semaine.
    ],
    [
      #small[Projection sur trois ans, milliers de DT (estimations)]
      #v(6pt)
      #align(center, cetz.canvas(length: 22pt, {
        import cetz.draw: *
        let rev = (19, 41, 69)
        let cost = (10, 40, 76)
        let yrs = ("Année 1\npilote INSAT", "Année 2\n5 campus", "Année 3\nGrand Tunis")
        let sc = 0.11
        for v in (20, 40, 60, 80) {
          line((0, v * sc), (14, v * sc), stroke: 0.5pt + g2)
          content((-0.3, v * sc), text(9pt, fill: g4, str(v)), anchor: "east")
        }
        line((0, 0), (14, 0), stroke: 0.8pt + g4)
        for i in range(3) {
          let x = 1 + i * 4.6
          rect((x, 0), (x + 1.4, rev.at(i) * sc), fill: accent, stroke: none)
          rect((x + 1.6, 0), (x + 3.0, cost.at(i) * sc), fill: g3, stroke: none)
          content((x + 0.7, rev.at(i) * sc + 0.35), text(9.5pt, str(rev.at(i))))
          content((x + 2.3, cost.at(i) * sc + 0.35), text(9.5pt, fill: g4, str(cost.at(i))))
          content((x + 1.5, -0.95), align(center, text(9.5pt, fill: g4, yrs.at(i))))
          let r = rev.at(i) - cost.at(i)
          content((x + 1.5, -2.1), text(11pt, weight: 600, fill: if r >= 0 { ink } else { red }, (if r >= 0 { "+" } else { "−" }) + str(calc.abs(r))))
        }
      }))
      #v(4pt)
      #grid(columns: (auto, auto), column-gutter: 16pt,
        [#box(width: 9pt, height: 9pt, fill: accent) #small[revenus]], [#box(width: 9pt, height: 9pt, fill: g3) #small[coûts, salaires compris]])
      #v(4pt)
      Année 3 : les subventions s'arrêtent et deux salaires s'ajoutent. Il faut un contrat avec l'opérateur ou une autorité, ou davantage d'employeurs.
    ],
  )
]

// =====================================================================
// 15. USP et innovation
#slide([5 · Proposition de valeur], [USP : une estimation issue des usagers, disponible même par SMS])[
  #block(inset: (left: 14pt, y: 2pt), stroke: (left: 3pt + accent), text(size: 15pt)[
    *Pour* les pendulaires du Grand Tunis *qui* perdent du temps et de l'argent à cause de bus imprévisibles, *Tawa* estime l'arrivée du prochain bus à partir des signalements des autres usagers, consultable aussi par SMS, et propose une alternative sans surcoût, *contrairement aux* applications de navigation, qui exigent un smartphone avec data et s'appuient sur des horaires théoriques.])
  #v(16pt)
  #cols((1fr, 1fr, 1fr, 1fr),
    [#h3[Savoir s'il faut attendre] \ #small[On part au bon moment au lieu de partir une heure avant « au cas où ».]],
    [#h3[Pas de surcoût] \ #small[Les alternatives sont triées par surcoût ; le taxi vient en dernier.]],
    [#h3[Accès sans data] \ #small[SMS gratuit et affiche à l'arrêt.]],
    [#h3[Différence clé] \ #small[« 6 à 10 min, fiable, vu il y a 3 min » plutôt qu'une heure à la minute, aussi par SMS.]],
  )
  #v(14pt)
  #rule
  #v(6pt)
  #small[Les dix types d'innovation]
  #v(4pt)
  #set text(size: 10.5pt)
  #grid(columns: (1fr,) * 5, column-gutter: 14pt, row-gutter: 8pt,
    [*Modèle de profit* \ B2B2C], [*Réseau* \ universités, opérateur, Transtu], [*Structure* \ contributeurs, ambassadeurs], [*Processus* \ fusion pondérée des signalements], [*Performance* \ fourchette et confiance],
    [*Système* \ 4 canaux, 1 estimation], [*Service* \ plan B trié par surcoût], [*Canal* \ affiche et SMS à l'arrêt], [*Marque* \ « Tawa », maintenant en derja], [*Engagement* \ signaler pour aider les autres],
  )
]

// =====================================================================
// 16. VPC
#slide([5 · Proposition de valeur], [Value Proposition Canvas : une réponse testable par douleur])[
  #set text(size: 13pt)
  #cols((1fr, 0.8fr, 1fr),
    [
      #h3[Carte de valeur]
      #v(4pt)
      #small[Produits et services] \
      Application web hors ligne, signalement en un geste, SMS gratuit, bot WhatsApp, affiche QR, plan B, tableau de bord.
      #v(6pt)
      #small[Soulageurs] \
      *R1* fourchette et dernier passage vu \
      *R2* plan B trié par surcoût \
      *R3* SMS et affiche, sans data \
      *R4* niveau de confiance affiché \
      *R5* alerte « bus plein »
      #v(6pt)
      #small[Créateurs de gains] \
      *C1* partir plus tard sans risque \
      *C2* contrôle et entraide \
      *C3* régularité de sa ligne
    ],
    [
      #h3[Correspondance]
      #v(4pt)
      #tbl(columns: (auto, auto, 1fr), size: 11pt, inset: (x: 4pt, y: 6pt),
        ([Réponse], [Profil], [Vérifié par]),
        [R1, R4], [P1], [tâche T1],
        [R2], [P2, G1], [tâche T4],
        [R3], [P3, G4], [tâche T3],
        [R5], [P5], [tâche T2],
        [C1, C3], [G2, G3], [questions post-test],
      )
      #v(6pt)
      #small[Exclu : la publicité, qui ne répond à aucune tâche du client et nuirait à la confiance (P4).]
    ],
    [
      #h3[Profil client]
      #v(4pt)
      #small[Tâches] \
      Arriver à l'heure ; décider entre attendre, changer de ligne, marcher ou prendre un taxi ; prévenir d'un retard.
      #v(6pt)
      #small[Douleurs] \
      *P1* incertitude sur le passage \
      *P2* coût du taxi \
      *P3* pas de data \
      *P4* horaires affichés non fiables \
      *P5* bus pleins qui ne s'arrêtent pas
      #v(6pt)
      #small[Gains] \
      *G1* à l'heure sans surcoût \
      *G2* optimiser l'heure de départ \
      *G3* moins de stress \
      *G4* une information simple, en arabe
    ],
  )
]

// =====================================================================
// 17. Écosystème
#slide([6 · Écosystème client], [Écosystème : sans contributeurs, pas de service])[
  #tbl(columns: (auto, 1.1fr, 1fr, 1fr), size: 12pt, inset: (x: 6pt, y: 10pt),
    ([Rôle], [Acteurs], [Ce qu'ils apportent], [Ce qu'ils obtiennent]),
    [*Utilisateurs finaux*], [Ines, Hédi : étudiants et salariés pendulaires], [les signalements], [une estimation gratuite et un plan B],
    [*Bénéficiaires*], [établissements, employeurs, Transtu, ministère], [–], [moins de retards, des remontées de terrain],
    [*Payeurs*], [universités, employeurs, bailleurs], [licences, numéro court, amorçage], [tableau de bord et indicateurs K1 à K5],
    [*Partenaires*], [clubs étudiants, opérateur télécom, OpenStreetMap, kiosquiers], [diffusion, canal SMS, carte des arrêts, relais hors ligne], [visibilité, données agrégées],
  )
  #v(14pt)
  *Adoption :* lancement sur 2 ou 3 lignes très utilisées par les étudiants, avec des ambassadeurs de clubs, pour atteindre au moins 3 signalements par heure de pointe (K6) avant d'élargir.
]

// =====================================================================
// 18. Prototype
#slide([7 · Prototype], [Prototype : quatre écrans, un SMS, une affiche])[
  #muted[Hypothèse testée : un usager décide-t-il d'attendre ou de partir à partir des signalements des autres ?]
  #v(4pt)
  #align(center, image("../assets/proto_app.png", height: 322pt))
  #v(-2pt)
  #small[Version 1, après les tests. Horaires, prix et nombres de signalements fictifs. Typographie Geist, icônes Lucide.]
]

// =====================================================================
// 19. Architecture
#slide([7 · Prototype], [Architecture : trois sources, un moteur de fusion explicable, quatre canaux])[
  #grid(columns: (1.75fr, 1fr), column-gutter: 22pt,
    [
      #align(center, cetz.canvas(length: 23pt, {
        import cetz.draw: *
        let bx(p, w, h, t, strong: false) = {
          rect(p, (p.at(0) + w, p.at(1) + h), fill: if strong { accent } else { white }, stroke: 0.8pt + if strong { accent } else { g3 })
          content((p.at(0) + w / 2, p.at(1) + h / 2), align(center, text(10pt, fill: if strong { white } else { ink }, t)))
        }
        bx((0, 4.4), 5.4, 1.5, [*Signalements* \ web, WhatsApp, SMS])
        bx((0, 2.2), 5.4, 1.5, [*Horaires théoriques* \ Transtu, relevés])
        bx((0, 0), 5.4, 1.5, [*Flux officiel* \ dès qu'il existe])
        bx((7.4, 0.9), 5.6, 4.1, [*Moteur Tawa* \ fusion pondérée \ (fraîcheur, réputation) \ anti-fraude \ fourchette et confiance], strong: true)
        let outs = ([Application web], [Bot WhatsApp], [SMS (passerelle)], [Affiche à l'arrêt], [Tableau de bord B2B])
        for (i, t) in outs.enumerate() {
          let y = 4.9 - i * 1.2
          bx((15.0, y), 6.6, 0.95, t)
          line((13.0, 2.95), (15.0, y + 0.47), mark: (end: ">"), stroke: 0.7pt + g4)
        }
        for y in (5.15, 2.95, 0.75) { line((5.4, y), (7.4, 2.95), mark: (end: ">"), stroke: 0.7pt + g4) }
      }))
      #v(10pt)
      #rule
      #v(4pt)
      #grid(columns: (1fr, 1fr, 1fr), column-gutter: 16pt,
        [*Confirmé* \ #small[au moins 2 signalements concordants en 5 min, ou un contributeur fiable à plus de 80 %]],
        [*Estimé* \ #small[dernier passage confirmé + temps de parcours moyen, ± sa dispersion]],
        [*Incertain* \ #small[aucun signalement depuis 30 min : horaire théorique affiché]],
      )
    ],
    image("../assets/proto_sms.png", width: 100%),
  )
]

// =====================================================================
// 20. Tests
#slide([7 · Prototype], [Tests : les usagers se méfient d'une heure à la minute])[
  #muted[5 participants, 4 tâches, 15 minutes chacun, à l'arrêt et dans le hall de l'INSAT.] #h(6pt) #src[Données illustratives.]
  #v(10pt)
  #cols((1fr, 1fr, 1fr, 1fr),
    [#num[4 sur 4] \ #small[ont trouvé le prochain bus (T1), en 16 s en moyenne]],
    [#num[3,2 / 5] \ #small[confiance dans l'heure exacte de la version 0]],
    [#num(c: red)[1 échec] \ #small[sur T4 : le plan B proposait d'abord un taxi]],
    [#num[avec aide] \ #small[T3 : SMS compris par l'usager peu connecté, mais en arabe ce serait mieux]],
  )
  #v(16pt)
  #tbl(columns: (auto, 1.3fr, 1fr, 1.4fr), size: 12pt, inset: (x: 6pt, y: 8pt),
    ([], [Constat], [Version 0], [Version 1]),
    [A1], [Méfiance envers l'heure exacte (P1, P3)], [« Arrivée 08:12 »], [« 6 à 10 min », dernier passage vu, nombre de signalements],
    [A2], [Plan B proposant d'abord une option plus chère (P2)], [tri par durée], [tri par surcoût, puis par heure d'arrivée],
    [A3], [SMS difficile pour un usager arabophone (P4)], [SMS en français], [SMS en arabe, affiche bilingue],
  )
  #v(8pt)
  *Prochain test :* T1 et T4 sur la version 1, pour vérifier que la confiance dépasse 3,2/5.
]

// =====================================================================
// 21. ACV
#slide([8 · ACV et empreinte carbone], [Cycle de vie : environ 0,3 kg CO#sub[2]e par usager et par an])[
  #tbl(columns: (auto, 1fr, 1fr), size: 11.5pt,
    ([Phase], [Impact], [Choix de conception]),
    [Fabrication], [part allouée des téléphones existants ; affiches papier], [aucun matériel neuf, papier recyclé],
    [Usage], [électricité du téléphone, du réseau et du serveur ; SMS], [page < 300 Ko, cache hors ligne, un serveur mutualisé],
    [Fin de vie], [affiches, serveur], [collecte des affiches, compatibilité avec les anciens téléphones],
  )
  #v(4pt)
  #small[Unité fonctionnelle : informer un usager sur ses trajets domicile-campus pendant un an (220 jours). Développement logiciel exclu.]
  #v(10pt)
  #grid(columns: (1.15fr, 1fr), column-gutter: 36pt,
    [
      #small[kg CO#sub[2]e par usager et par an, pilote de 1 500 usagers]
      #v(6pt)
      #for (t, val) in (("Smartphone (part allouée)", 0.155), ("Serveur", 0.085), ("SMS (majorant)", 0.022), ("Réseau mobile", 0.021), ("Affiches", 0.003)) {
        grid(columns: (160pt, 1fr, 40pt), column-gutter: 8pt, align: horizon,
          text(size: 11.5pt, t),
          box(width: 100%, height: 11pt, box(width: 100% * val / 0.16, height: 11pt, fill: if val > 0.1 { accent } else { accent.lighten(40%) })),
          align(right, text(size: 11.5pt, str(val).replace(".", ","))))
        v(3pt)
      }
      #src[ADEME (31 kg CO#sub[2]e par smartphone, D12) ; électricité tunisienne ≈ 483 g CO#sub[2]e/kWh (D10).]
    ],
    [
      #grid(columns: (1fr, 1fr), column-gutter: 14pt,
        [#num[0,29 kg] \ #small[émis, estimé]],
        [#num(c: accent)[≈ 4 kg] \ #small[évités si 5 trajets en taxi de 8 km sont faits en bus, supposé]],
      )
      #v(8pt)
      #set text(size: 11.5pt)
      *Limites :* facteurs réseau et SMS incertains (× 2 à × 5), le total reste sous 1 kg par an ; le report modal n'est pas encore mesuré (K7) ; le plan B peut orienter vers le taxi collectif, d'où le bus et la marche toujours proposés en premier.
    ],
  )
]

// =====================================================================
// 22. Conformité
#slide([9 · Conformité et normes], [Conformité : la localisation est une donnée personnelle])[
  #cols((1fr, 1fr, 1fr),
    [#h3[Données personnelles] #v(4pt)
      - Loi organique n° 2004-63 : déclaration à l'INPDP, information des personnes, minimisation.
      - Position arrondie à l'arrêt, identifiant renouvelé chaque jour.
      - Aucun nom, aucune trace GPS conservée, pas de compte obligatoire.],
    [#h3[Normes] #v(4pt)
      - ISO/IEC 27001 (sécurité de l'information) et ISO/IEC 27701 (vie privée), à terme.
      - WCAG 2.1 niveau AA pour l'application web.
      - Licence ODbL pour la carte des arrêts OpenStreetMap, avec attribution.],
    [#h3[Autres contraintes] #v(4pt)
      - Covoiturage (version 2) limité au partage de frais, sans transport rémunéré.
      - Données Transtu : convention d'accès, intégration du flux officiel.
      - Label Startup Act (loi n° 2018-20) à étudier en cas de création.
      - SMS : 160 caractères en français (alphabet GSM), 70 en arabe.],
  )
  #v(1fr)
  #src[Source D14.]
]

// =====================================================================
// 23. Impact et risques
#slide([10 · Impact et risques], [Impact attendu et risques, mesurés pendant le pilote INSAT])[
  #grid(columns: (1.2fr, 1fr), column-gutter: 30pt,
    tbl(columns: (auto, 1fr, auto, auto), size: 11pt, inset: (x: 5pt, y: 5.5pt),
      ([], [Indicateur], [Cible], [ODD]),
      [K1], [écart entre estimation et passage réel], [≤ 5 min dans 70 % des cas], [11.2],
      [K2], [temps d'attente subi à l'arrêt], [−20 % en 2 mois], [11.2],
      [K3], [part des usagers via SMS ou affiche], [≥ 15 %], [10.2],
      [K4], [dépense de transport d'un panel de 30 étudiants], [stable ou en baisse], [10.2],
      [K5], [retards en cours liés au transport], [−30 % sur le panel], [4, 11],
      [K6], [signalements par ligne en heure de pointe], [≥ 3 par heure], [–],
      [K7], [trajets en taxi ou en voiture évités], [suivi], [13],
    ),
    [
      #align(center, cetz.canvas(length: 26pt, {
        import cetz.draw: *
        for r in range(3) { for c in range(3) {
          let f = if r + c >= 3 { rgb("#f3cfcd") } else if r + c == 2 { redbg } else { g1 }
          rect((c * 3, r * 2.4), (c * 3 + 3, r * 2.4 + 2.4), fill: f, stroke: 1.5pt + white)
        } }
        for (i, t) in ("faible", "moyen", "élevé").enumerate() {
          content((i * 3 + 1.5, -0.35), text(9pt, fill: g4, t))
          content((-0.25, i * 2.4 + 1.2), text(9pt, fill: g4, t), anchor: "east")
        }
        content((4.5, -1.05), text(10pt, fill: g4)[impact])
        content((-2.0, 3.6), text(10pt, fill: g4)[probabilité], angle: 90deg)
        let d(x, y, n) = { circle((x, y), radius: 0.34, fill: ink, stroke: none); content((x, y), text(8.5pt, weight: 600, fill: white, n)) }
        d(7.0, 6.0, "1"); d(8.0, 6.0, "9")
        d(4.0, 3.6, "2"); d(5.0, 3.6, "3"); d(4.5, 2.9, "7")
        d(6.8, 3.9, "4"); d(7.8, 3.9, "6"); d(7.3, 3.0, "10")
        d(7.5, 1.2, "5"); d(1.5, 1.2, "8")
      }))
      #v(2pt)
      #set text(size: 9.5pt)
      #grid(columns: (1fr, 1fr), column-gutter: 8pt, row-gutter: 3pt,
        [1 démarrage à froid], [6 sécurité physique], [2 faux signalements], [7 fracture numérique], [3 application officielle], [8 effet rebond vers le taxi],
        [4 coût des SMS], [9 continuité du projet], [5 données personnelles], [10 financement insuffisant])
    ],
  )
]

// =====================================================================
// 24. Feuille de route
#slide([11 · Prochaines étapes], [Du prototype au pilote : un arrêt, puis cinq campus])[
  #let ms = (
    ([Décembre 2026], [Second cycle d'entretiens et de tests sur un deuxième arrêt], [insights confirmés], [M. Y. Taieb, A. Saidi]),
    ([Janvier 2027], [*MVP* : web, WhatsApp, SMS manuel, un arrêt, 2 ou 3 lignes], [100 usagers, 3 signalements par heure de pointe], [M. A. Haouas]),
    ([Février et mars 2027], [Pilote INSAT : affiches, ambassadeurs, tableau de bord vie étudiante], [K1 atteint dans 70 % des cas, K3 à 15 %], [Y. Aridhi]),
    ([Avril 2027], [Passerelle SMS automatique, version arabe, déclaration INPDP], [0,03 DT par SMS au plus], [A. E. Zaouali]),
    ([Mai 2027], [Bilan d'impact, première licence, dossier de subvention], [un contrat ou une lettre d'intention], [O. Kraiem]),
    ([2027-2028], [Cinq campus, intégration du flux officiel], [8 000 utilisateurs actifs par mois], [Y. Sghairi]),
  )
  #grid(columns: (1fr,) * 6, column-gutter: 12pt,
    ..ms.enumerate().map(((i, (d, l, k, r))) => block(width: 100%, height: 200pt, inset: (top: 10pt),
      stroke: (top: if i == 1 { 3pt + accent } else { 1pt + g3 }))[
      #small(d)
      #v(4pt)
      #text(size: 14pt, l)
      #v(1fr)
      #small[Succès : #k]
      #v(2pt)
      #text(size: 10.5pt, weight: 600, r)
    ])
  )
  #v(12pt)
  #rule
  #v(4pt)
  #grid(columns: (1.5fr, 1fr), column-gutter: 30pt,
    [*Passage à l'échelle :* un arrêt, puis cinq campus, le Grand Tunis, puis Sfax et Sousse. Le coût marginal se limite aux SMS et aux affiches.],
    [*Hors MVP :* plan B automatisé (liste fixe par arrêt), GPS embarqué, prédiction des retards.],
  )
]

// =====================================================================
// 25. Équipe
#slide([12 · Équipe], [Huit membres, coordination par Youssef Sghairi])[
  #let people = (
    ("Youssef Sghairi", "Coordination, benchmark, USP"),
    ("Mohamed Amine Haouas", "Prototype : maquette, SMS, affiche"),
    ("Mohamed Yassine Taieb", "Enquête, carte d'empathie, personas"),
    ("Adem Saidi", "Observation de terrain, insights"),
    ("Youssef Aridhi", "Parcours, POV, HMW, idéation"),
    ("Oussema Kraiem", "Faisabilité, VPC, BMC, finances"),
    ("Kacem Mathlouthi", "Tests utilisateurs, six chapeaux"),
    ("Ala Eddine Zaouali", "KPIs, risques, ACV"),
  )
  #v(16pt)
  #grid(columns: (1fr,) * 4, column-gutter: 22pt, row-gutter: 56pt,
    ..people.map(((n, r)) => block(width: 100%, inset: (top: 12pt), stroke: (top: 1pt + g3))[
      #text(size: 18pt, weight: 600, n) \
      #v(4pt)
      #muted(r)
    ])
  )
  #v(1fr)
  #rule
  #v(4pt)
  #muted[Encadrante : Dr Naouel Abdelmoula · INSAT, Design Thinking & Innovation, 2026/2027]
]

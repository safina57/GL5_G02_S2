// Tawa, pitch deck (16:9), Geist design language, follows the INSAT pitching template order
#import "@preview/cetz:0.4.2"

// ---------------------------------------------------------------- tokens
#let bg = rgb("#fafafa")
#let line-c = rgb("#eaeaea")
#let g100 = rgb("#f2f2f2")
#let g600 = rgb("#a8a8a8")
#let g900 = rgb("#666666")
#let ink = rgb("#171717")
#let blue = rgb("#006bff")
#let bluebg = rgb("#ebf5ff")
#let green = rgb("#297a3a")
#let greenbg = rgb("#e9f8ee")
#let amber = rgb("#a35200")
#let amberbg = rgb("#fff4d6")
#let red = rgb("#cb2a2f")
#let redbg = rgb("#ffebec")
#let mono = "Geist Mono"

#set document(title: "Tawa, pitch final GL5-G02 Sujet 2")
#set text(font: "Geist", size: 12.5pt, fill: ink, lang: "fr")
#set par(leading: 0.5em, justify: false, spacing: 8pt)
#set block(spacing: 8pt)
#set list(marker: text(fill: g600)[•], indent: 0pt, body-indent: 6pt, spacing: 0.55em)

// ---------------------------------------------------------------- helpers
#let ico(name, c: ink, s: 1em) = box(baseline: 14%, image(
  bytes(read("../assets/icons/" + name + ".svg").replace("currentColor", c.to-hex())),
  format: "svg", height: s,
))
#let card(body, fill: white, stroke: line-c, inset: 12pt, h: auto, radius: 8pt) = block(
  breakable: false, width: 100%, height: h, fill: fill, stroke: 1pt + stroke, radius: radius, inset: inset, body,
)
#let label(t, c: g900) = text(font: mono, size: 9pt, fill: c, tracking: 0.5pt, upper(t))
#let badge(t, c: green, f: greenbg) = box(fill: f, radius: 99pt, inset: (x: 7pt, y: 3pt),
  text(size: 9.5pt, weight: 500, fill: c, t))
#let icobox(name, c: ink, f: g100, s: 26pt) = box(width: s, height: s, radius: 7pt, fill: f,
  align(center + horizon, ico(name, c: c, s: s * 0.55)))
#let head(icon, t, c: ink, f: g100) = grid(columns: (auto, 1fr), column-gutter: 8pt, align: horizon,
  icobox(icon, c: c, f: f, s: 24pt), text(size: 13pt, weight: 600, t))
#let small(t) = text(size: 10.5pt, fill: g900, t)
#let illus = box(stroke: 1pt + line-c, radius: 99pt, inset: (x: 7pt, y: 3pt),
  text(font: mono, size: 8.5pt, fill: g900)[données illustratives])

#let slide(n, section, title, sub: none, body) = {
  pagebreak(weak: true)
  stack(spacing: 7pt,
    label(n + "  " + section),
    text(size: 25pt, weight: 600, tracking: -0.6pt, title),
    if sub != none { pad(top: 3pt, text(size: 13pt, fill: g900, sub)) },
  )
  v(10pt)
  body
}

#set page(
  width: 960pt, height: 540pt, fill: bg,
  margin: (x: 40pt, top: 30pt, bottom: 46pt),
  footer: context {
    let p = counter(page).get().first()
    if p > 1 {
      set text(size: 9.5pt, fill: g900)
      line(length: 100%, stroke: 1pt + line-c)
      v(-4pt)
      grid(columns: (auto, 1fr, auto), align: horizon, column-gutter: 8pt,
        box(width: 15pt, height: 15pt, radius: 4pt, fill: ink, align(center + horizon, text(9pt, weight: 700, fill: white)[T])),
        [*Tawa* #h(6pt) GL5-G02, Sujet 2, pitch final],
        text(font: mono)[#str(p) / #str(counter(page).final().first())],
      )
    }
  },
)

// =====================================================================
// 1. Cover
#page(margin: 0pt)[
  #grid(columns: (1.15fr, 1fr), rows: 100%,
    block(width: 100%, height: 100%, inset: (x: 44pt, y: 36pt))[
      #grid(columns: (auto, auto, 1fr), column-gutter: 10pt, align: horizon,
        image("../assets/insat.png", height: 40pt),
        image("../assets/carthage.png", height: 40pt),
        text(size: 9.5pt, fill: g900)[Institut National des Sciences \ Appliquées et de Technologie],
      )
      #v(1fr)
      #label("Design Thinking & Innovation  /  Pitch final")
      #v(8pt)
      #grid(columns: (auto, 1fr), column-gutter: 14pt, align: horizon,
        box(width: 58pt, height: 58pt, radius: 14pt, fill: ink, align(center + horizon, ico("bus", c: white, s: 32pt))),
        text(size: 64pt, weight: 700, tracking: -2.5pt)[Tawa],
      )
      #v(10pt)
      #text(size: 20pt, weight: 500, tracking: -0.4pt)[Savoir quand passe son bus, même sans smartphone, et avoir un plan B sans payer plus.]
      #v(14pt)
      #badge([ODD 10], c: amber, f: amberbg) #h(4pt) #badge([ODD 11], c: blue, f: bluebg) #h(4pt) #badge([Sujet GL2], c: ink, f: g100)
      #v(1fr)
      #grid(columns: (1fr, 1fr, 1fr), column-gutter: 12pt,
        [#label("Groupe") \ #text(weight: 600)[GL5-G02, Sujet 2]],
        [#label("Encadrante") \ #text(weight: 600)[Dr Naouel Abdelmoula]],
        [#label("Année") \ #text(weight: 600)[2026/2027]],
      )
    ],
    block(width: 100%, height: 100%, fill: ink, inset: 40pt)[
      #set text(fill: white)
      #v(1fr)
      #align(center, block(width: 270pt, fill: white, radius: 16pt, inset: 16pt)[
        #set text(fill: ink)
        #set align(left)
        #grid(columns: (auto, 1fr, auto), column-gutter: 10pt, align: horizon,
          box(stroke: 1pt + line-c, fill: g100, radius: 7pt, inset: (x: 8pt, y: 6pt), text(font: mono, weight: 600)[28]),
          [#text(weight: 600)[Ariana Centre → INSAT] \ #text(size: 10pt, fill: g900)[Arrêt Centre Urbain Nord]],
          ico("bell", c: g900),
        )
        #v(10pt)
        #text(size: 28pt, weight: 600, tracking: -0.8pt)[6 à 10 min]
        #v(2pt)
        #badge([#ico("shield-check", c: green) Fiable, 3 signalements])
        #v(8pt)
        #text(size: 10.5pt, fill: g900)[Vu il y a 3 min à Ariana Centre]
        #v(10pt)
        #block(width: 100%, fill: ink, radius: 8pt, inset: 9pt, align(center, text(fill: white, weight: 500)[#ico("megaphone", c: white) #h(4pt) Le bus est passé]))
      ])
      #v(18pt)
      #align(center)[
        #for (i, t) in (("smartphone", "Web"), ("message-circle", "WhatsApp"), ("message-square", "SMS gratuit"), ("qr-code", "Affiche QR")) {
          box(stroke: 1pt + rgb("#3a3a3a"), radius: 99pt, inset: (x: 9pt, y: 5pt), text(size: 10pt)[#ico(i, c: white) #h(3pt) #t])
          h(5pt)
        }
      ]
      #v(1fr)
    ],
  )
]

// =====================================================================
// 2. Problématique
#slide("01", "Problématique", [Le problème n'est pas d'attendre, c'est de ne pas savoir],
  sub: [Grand Tunis : l'offre remonte, mais aucune information fiable sur le prochain passage])[
  #let stat(val, t, s, c: ink) = card(h: 128pt)[
    #text(size: 30pt, weight: 600, tracking: -1pt, fill: c, val) \
    #v(-2pt)
    #text(size: 11.5pt, weight: 500, t) \
    #v(-4pt)
    #text(font: mono, size: 8.5pt, fill: g600, s)
  ]
  #grid(columns: (1fr,) * 4, column-gutter: 10pt,
    stat([350 → 750], [bus Transtu en service, plan rentrée 2025], [Sources D1, D2]),
    stat([68 % → 28 %], [part du transport collectif, 1977 à 2011], [Source D4], c: red),
    stat([86 %], [des usagers du bus insatisfaits], [Enquête INC, D13], c: amber),
    stat([≈ 30 %], [sans offre data 3G/4G active], [69,4 % d'offres, D6], c: blue),
  )
  #v(10pt)
  #grid(columns: (1.15fr, 1fr, 1fr), column-gutter: 10pt,
    card(h: 180pt)[
      #head("users", [Population affectée])
      #v(6pt)
      - Étudiants et travailleurs *pendulaires* du Grand Tunis
      - D'abord les *captifs* : sans voiture, sans budget taxi, sans data
      - Conséquences : attente, retards, taxi à 8 à 10 DT
    ],
    card(h: 180pt, stroke: rgb("#b8dbff"), fill: bluebg)[
      #head("bus", [ODD 11.2], c: blue, f: white)
      #v(6pt)
      Transports sûrs et accessibles pour tous. Un bus *prévisible* redevient plus attractif que le taxi ou la voiture.
    ],
    card(h: 180pt, stroke: rgb("#ffd98a"), fill: amberbg)[
      #head("scale", [ODD 10.2], c: amber, f: white)
      #v(6pt)
      Inclusion de tous. Les plus touchés sont les moins connectés : le service doit marcher *par SMS et par affiche*.
    ],
  )
]

// =====================================================================
// 3. POV & HMW
#slide("01", "Problématique", [Du constat à la question de conception],
  sub: [Point of View et How Might We, avec les deux contraintes du sujet])[
  #let arrow = align(center + horizon, ico("arrow-right", c: g600, s: 22pt))
  #grid(columns: (1fr, 26pt, 1.35fr, 26pt, 1.35fr), align: horizon,
    card(h: 245pt)[
      #label("Insight clé")
      #v(8pt)
      #text(size: 15pt, weight: 600)[« Je peux attendre 5 minutes comme 45. »]
      #v(8pt)
      #small[L'incertitude pèse plus que la durée du trajet. L'information existe déjà chez les autres usagers, sans être partagée.]
    ],
    arrow,
    card(h: 245pt)[
      #label("Point of View")
      #v(8pt)
      Une *étudiante pendulaire* qui attend sans horaire fiable a besoin de *savoir si son bus passera à temps et, sinon, quelle alternative prendre sans payer plus*, parce que c'est l'incertitude qui lui coûte du temps, de l'argent et des cours.
    ],
    arrow,
    card(h: 245pt, fill: ink, stroke: ink)[
      #set text(fill: white)
      #label("How Might We", c: g600)
      #v(8pt)
      #text(size: 14.5pt, weight: 500)[Comment pourrions-nous aider les pendulaires du Grand Tunis à *anticiper le passage* de leur bus et à *choisir une alternative*, à budget inchangé et même *sans smartphone* ?]
    ],
  )
  #v(12pt)
  #grid(columns: (1fr, 1fr, 1fr, 1fr), column-gutter: 10pt,
    ..(("repeat", "Transformer chaque usager en source d'information"),
       ("gauge", "Rendre une info incertaine utile pour décider"),
       ("message-square", "Atteindre un téléphone simple"),
       ("wallet", "Un plan B qui ne coûte pas plus")).map(((i, t)) => card(inset: 10pt)[
      #grid(columns: (auto, 1fr), column-gutter: 8pt, align: horizon,
        icobox(if i == "repeat" { "shuffle" } else { i }, s: 24pt), text(size: 11pt, t))
    ])
  )
]

// =====================================================================
// 4. Solution
#slide("02", "Solution", [Tawa en trois points],
  sub: [Un service gratuit d'information collaborative sur les passages de bus])[
  #let step(n, i, t, b) = card(h: 178pt)[
    #grid(columns: (auto, 1fr), column-gutter: 10pt, align: horizon,
      box(width: 30pt, height: 30pt, radius: 99pt, fill: ink, align(center + horizon, text(font: mono, weight: 600, fill: white, n))),
      text(size: 16pt, weight: 600, t))
    #v(10pt)
    #grid(columns: (auto, 1fr), column-gutter: 10pt,
      icobox(i, s: 34pt), b)
  ]
  #grid(columns: (1fr, 18pt, 1fr, 18pt, 1fr), align: horizon,
    step("1", "megaphone", [Signaler], [Un geste : *passé*, *plein*, *absent*, *perturbé*. Anonyme, sans compte.]),
    align(center, ico("arrow-right", c: g600, s: 18pt)),
    step("2", "git-merge", [Fusionner], [Signalements récents + horaires théoriques : une *fourchette* et un *indice de confiance*.]),
    align(center, ico("arrow-right", c: g600, s: 18pt)),
    step("3", "shuffle", [Décider], [Attendre, ou suivre le *plan B classé par surcoût* : autre ligne, marche.]),
  )
  #v(10pt)
  #grid(columns: (1.3fr, 1fr), column-gutter: 10pt,
    card(h: 150pt)[
      #head("layers", [Briques technologiques])
      #v(6pt)
      #grid(columns: (1fr, 1fr), column-gutter: 12pt,
        [#label("Low-tech") \ #v(2pt) Affiche QR à l'arrêt \ SMS gratuit (numéro court) \ Ambassadeurs campus],
        [#label("Hi-tech") \ #v(2pt) Web app légère, hors ligne \ Bot WhatsApp \ Moteur de fusion pondérée],
      )
    ],
    card(h: 150pt, fill: greenbg, stroke: rgb("#b5e3c2"))[
      #head("leaf", [Pourquoi plus durable], c: green, f: white)
      #v(6pt)
      - Aucun matériel neuf, téléphones existants
      - Rend le bus plus fiable que le taxi
      - Page de moins de 300 Ko
    ],
  )
]

// =====================================================================
// 5. Idéation
#slide("02", "Solution", [Idéation : 14 idées, 4 retenues],
  sub: [Séance de 90 minutes à huit, puis sélection par effort, impact et score ICE])[
  #grid(columns: (1fr, 1fr), column-gutter: 14pt,
    {
      let st(i, t, b) = card(inset: 10pt)[
        #grid(columns: (auto, 1fr), column-gutter: 10pt, align: horizon,
          icobox(i, s: 28pt), [#text(weight: 600, t) \ #small(b)])
      ]
      st("pencil-line", [Brainwriting 6-3-5], [sur le HMW principal])
      v(-4pt)
      st("shuffle", [SCAMPER], [sur les pratiques existantes : groupes WhatsApp, questions à l'arrêt])
      v(-4pt)
      st("lightbulb", [« Et si... ? »], [et si personne n'avait de data ?])
      v(-4pt)
      st("filter", [Vote, affinités, ICE], [seuil ICE ≥ 250])
      v(2pt)
      card(fill: ink, stroke: ink, inset: 10pt)[
        #set text(fill: white)
        #text(weight: 600)[Concept retenu :] signalement collaboratif + SMS gratuit + affiche QR + bot WhatsApp, complété par le plan B.
      ]
    },
    card(h: 385pt)[
      #label("Matrice effort / impact")
      #v(2pt)
      #align(center, cetz.canvas(length: 29pt, {
        import cetz.draw: *
        rect((0, 5), (5, 10), fill: greenbg, stroke: none)
        rect((5, 5), (10, 10), fill: amberbg, stroke: none)
        rect((0, 0), (5, 5), fill: g100, stroke: none)
        rect((5, 0), (10, 5), fill: redbg, stroke: none)
        content((2.5, 9.55), text(8pt, font: mono, fill: green)[GAINS RAPIDES])
        content((7.5, 9.55), text(8pt, font: mono, fill: amber)[PROJETS MAJEURS])
        content((2.5, 0.45), text(8pt, font: mono, fill: g900)[À CONSIDÉRER])
        content((7.5, 0.45), text(8pt, font: mono, fill: red)[À ÉVITER])
        line((0, 0), (10.3, 0), mark: (end: ">"), stroke: 0.8pt + g900)
        line((0, 0), (0, 10.3), mark: (end: ">"), stroke: 0.8pt + g900)
        content((5, -0.45), text(9pt, fill: g900)[Effort])
        content((-0.45, 5), text(9pt, fill: g900)[Impact], angle: 90deg)
        let p(x, y, l, c) = { circle((x, y), radius: 0.36, fill: c, stroke: none); content((x, y), text(8pt, fill: white, weight: 600, l)) }
        p(3.5, 8.6, "1", green); p(2.0, 6.0, "4", green); p(3.2, 7.2, "2", green); p(5.6, 8.0, "3", green)
        p(4.0, 5.6, "5", blue); p(6.6, 7.2, "6", blue); p(7.0, 6.0, "12", blue)
        p(8.0, 7.6, "11", g600); p(9.2, 8.9, "8", red); p(9.0, 8.0, "7", red); p(8.6, 3.0, "14", red)
      }))
      #v(2pt)
      #small[1 signalement, 2 WhatsApp, 3 SMS, 4 affiche, 5 écran, 6 covoiturage, 7 navettes, 8 GPS, 11 prédiction, 12 vocal, 14 réservation]
    ],
  )
]

// =====================================================================
// 6. Priorisation
#slide("02", "Solution", [Priorisation : ce qu'on construit d'abord],
  sub: [Score ICE = Impact × Confiance × Facilité (notes sur 10), puis MoSCoW sur les fonctionnalités])[
  #grid(columns: (1.15fr, 1fr), column-gutter: 14pt,
    card(h: 385pt)[
      #label("Score ICE")
      #v(6pt)
      #let ice = (("Signalement collaboratif", 441), ("Affiche QR et code SMS", 432), ("Bot WhatsApp", 343), ("SMS gratuit", 280),
        ("Écran campus", 210), ("Covoiturage étudiant", 140), ("Serveur vocal derja", 90), ("Prédiction des retards", 63),
        ("Balises GPS", 27), ("Navettes à la demande", 24))
      #for (t, val) in ice {
        grid(columns: (140pt, 1fr, 30pt), column-gutter: 8pt, align: horizon,
          text(size: 11pt, t),
          box(width: 100%, height: 14pt, {
            place(box(width: 100% * val / 450, height: 14pt, radius: 3pt, fill: if val >= 250 { ink } else { line-c }))
            place(dx: 100% * 250 / 450, line(start: (0pt, -3pt), end: (0pt, 17pt), stroke: (paint: red, dash: "dashed", thickness: 1pt)))
          }),
          align(right, text(font: mono, size: 10.5pt, weight: if val >= 250 { 600 } else { 400 }, str(val))),
        )
        v(6pt)
      }
      #v(2pt)
      #small[#text(fill: red)[- - -] seuil de sélection 250]
    ],
    {
      let m(k, c, f, b) = card(inset: 10pt, fill: f, stroke: c.lighten(60%))[
        #text(weight: 700, fill: c, k) #h(6pt) #text(size: 11.5pt, b)
      ]
      m("Must", green, greenbg, [signalement en un geste, fourchette + confiance, SMS, affiche QR, anonymat])
      v(-2pt)
      m("Should", blue, bluebg, [plan B à budget constant, hors ligne, bot WhatsApp, français et arabe])
      v(-2pt)
      m("Could", amber, amberbg, [alertes « mon trajet », score de fiabilité, tableau de bord, écran campus])
      v(-2pt)
      m("Won't", g900, g100, [covoiturage payant, GPS embarqué, prédiction IA, billettique])
    },
  )
]

// =====================================================================
// 7. Feasibility
#slide("02", "Solution", [Roue de faisabilité],
  sub: [Désirable, faisable, viable : où le projet est solide et où il doit agir])[
  #grid(columns: (1.05fr, 1fr), column-gutter: 16pt,
    align(center, cetz.canvas(length: 33pt, {
      import cetz.draw: *
      let R = 3.2
      for (c, col) in (((0, 2.0), amber), ((-2.1, -1.6), blue), ((2.1, -1.6), green)) {
        circle(c, radius: R, fill: col.transparentize(88%), stroke: 1.2pt + col)
      }
      let zone(p, t, b, col: ink, ts: 11pt, bs: 9pt) = content(p, align(center, {
        set par(leading: 0.4em)
        text(ts, weight: 600, fill: col, t); linebreak(); text(bs, fill: g900, b)
      }))
      zone((0, 3.7), [Besoin réel], [Savoir quand passe le bus \ Décider sans payer plus], col: amber)
      zone((-3.3, -2.5), [Moyens du projet], [Horaires, signalements \ Web, WhatsApp, SMS], col: blue)
      zone((3.3, -2.5), [Modèle viable], [Gratuit pour l'usager \ Licences B2B], col: green)
      zone((-1.5, 0.45), [Innovation \ fonctionnelle], [SMS sans \ smartphone], ts: 9pt, bs: 8pt)
      zone((1.5, 0.45), [Innovation \ émotionnelle], [Trajet \ prévisible], ts: 9pt, bs: 8pt)
      zone((0, -2.35), [Processus], [Signalements \ vérifiés], ts: 9pt, bs: 8pt)
      zone((0, -0.2), [Tawa], [Pilote INSAT], ts: 11pt, bs: 8pt)
      content((0, 5.6), text(12pt, weight: 600, fill: amber)[Désirabilité])
      content((-4.8, -5.3), text(12pt, weight: 600, fill: blue)[Faisabilité])
      content((4.8, -5.3), text(12pt, weight: 600, fill: green)[Viabilité])
    })),
    card(h: 385pt)[
      #label("Évaluation sur 5")
      #v(6pt)
      #for (t, s) in (("Technique", 4), ("Environnementale", 4), ("Sociale", 4), ("Économique", 3), ("Organisationnelle", 3), ("Commerciale", 3), ("Juridique", 3), ("Données et partenariats", 2)) {
        grid(columns: (1fr, auto), align: horizon,
          text(size: 11.5pt, t),
          for k in range(5) { box(width: 22pt, height: 9pt, radius: 2pt, fill: if k < s { if s >= 4 { green } else if s == 3 { ink } else { red } } else { line-c }); h(3pt) },
        )
        v(1pt)
      }
      #v(4pt)
      #line(length: 100%, stroke: 1pt + line-c)
      #v(2pt)
      #text(weight: 600)[Ressources :] 8 étudiants GL, ≈ 10 000 DT en année 1, numéro court opérateur. \
      #text(weight: 600)[Risques majeurs :] démarrage à froid et accès aux données. \
      #text(weight: 600)[Décision :] MVP limité à 2 ou 3 lignes très fréquentées, horaire théorique « incertain » en secours.
    ],
  )
]

// =====================================================================
// 8. Terrain
#slide("03", "Découverte du marché", [Ce que le terrain nous a appris],
  sub: [6 entretiens semi-directifs et 2 observations de 45 min à l'arrêt du Centre Urbain Nord #h(6pt) #illus])[
  #grid(columns: (1fr,) * 4, column-gutter: 10pt,
    ..(("users", "≈ 25", "personnes en attente à 7h40"), ("hourglass", "≈ 38 min", "attente maximale observée"),
       ("smartphone", "1 sur 3", "cherche l'horaire sur son téléphone"), ("car-taxi-front", "4 sur 25", "partent en taxi après 20 min")
    ).map(((i, val, t)) => card(inset: 10pt)[
      #grid(columns: (auto, 1fr), column-gutter: 10pt, align: horizon,
        icobox(i, s: 30pt), [#text(size: 18pt, weight: 600, val) \ #small(t)])
    ])
  )
  #v(10pt)
  #grid(columns: (1fr,) * 3, column-gutter: 10pt,
    ..(("1", "L'incertitude fait plus mal que la durée", "« Je peux attendre 5 minutes comme 45. »", "Savoir s'il vient"),
       ("2", "L'info existe déjà chez les autres usagers", "« Celui qui voit le métro l'écrit dans le groupe. »", "Une info fraîche et partagée"),
       ("3", "Gratuit et sans data, sinon on exclut", "« Je n'ai pas internet sur le téléphone. »", "Un accès sans smartphone")
    ).map(((n, t, q, b)) => card(h: 240pt)[
      #grid(columns: (auto, 1fr), column-gutter: 10pt, align: horizon,
        box(width: 28pt, height: 28pt, radius: 99pt, fill: ink, align(center + horizon, text(font: mono, weight: 600, fill: white, n))),
        label("Insight " + n))
      #v(8pt)
      #text(size: 15pt, weight: 600, t)
      #v(6pt)
      #text(style: "italic", fill: g900, q)
      #v(1fr)
      #line(length: 100%, stroke: 1pt + line-c)
      #v(-2pt)
      #label("Besoin prioritaire " + n) \
      #text(weight: 600, b)
    ])
  )
]

// =====================================================================
// 9. Empathy map
#slide("03", "Découverte du marché", [Carte d'empathie : Ines, étudiante pendulaire],
  sub: [Le moment critique est la décision « attendre ou partir »])[
  #let q(i, t, items, c: ink, f: g100) = card(h: 150pt, inset: 10pt)[
    #head(i, t, c: c, f: f)
    #v(4pt)
    #set text(size: 11pt)
    #for it in items [- #it]
  ]
  #grid(columns: (1fr, 150pt, 1fr), column-gutter: 10pt, row-gutter: 10pt,
    q("message-circle", [Dit], ([« Je peux attendre 5 min comme 45 »], [« Les horaires des applis n'existent pas »], [« Le taxi, c'est mon budget de la semaine »])),
    grid.cell(rowspan: 2, align(center + horizon)[
      #box(width: 96pt, height: 96pt, radius: 99pt, fill: ink, align(center + horizon, text(30pt, weight: 600, fill: white)[IB]))
      #v(6pt)
      #text(size: 15pt, weight: 600)[Ines B.] \
      #small[21 ans, GL3, Ariana \ bus, 35 à 80 min]
    ]),
    q("brain", [Pense], ([Si je rate ce bus, je rate le DS], [J'attends ou je marche ?], [Quelqu'un l'a sûrement vu passer])),
    q("footprints", [Fait], ([Part très tôt « au cas où »], [Demande à l'arrêt, lit le groupe WhatsApp], [Prend un taxi après 20 min])),
    q("heart", [Ressent], ([Stress et impuissance le matin], [Culpabilité quand elle est en retard], [Fatigue, lever à 5h45])),
  )
  #v(10pt)
  #grid(columns: (1fr, 1fr), column-gutter: 10pt,
    card(inset: 10pt, fill: redbg, stroke: rgb("#f7c5c7"))[#text(weight: 600, fill: red)[#ico("frown", c: red) #h(4pt) Douleurs :] incertitude, coût du taxi, retards, horaires non fiables, data limitée],
    card(inset: 10pt, fill: greenbg, stroke: rgb("#b5e3c2"))[#text(weight: 600, fill: green)[#ico("target", c: green) #h(4pt) Gains :] savoir s'il faut attendre, arriver à l'heure sans surcoût, dormir plus],
  )
]

// =====================================================================
// 10. Personas
#slide("03", "Découverte du marché", [Deux personas, deux canaux],
  sub: [Le persona secondaire impose le SMS et l'affiche dès la conception])[
  #let persona(ini, name, role, c, f, rows, quote, impl) = card(h: 330pt)[
    #grid(columns: (auto, 1fr, auto), column-gutter: 12pt, align: horizon,
      box(width: 54pt, height: 54pt, radius: 99pt, fill: c, align(center + horizon, text(19pt, weight: 600, fill: white, ini))),
      [#text(size: 17pt, weight: 600, name) \ #small(role)],
      badge(if c == ink [Principal] else [Secondaire], c: if c == ink { ink } else { amber }, f: if c == ink { g100 } else { amberbg }),
    )
    #v(10pt)
    #for (i, k, val) in rows {
      grid(columns: (18pt, 76pt, 1fr), align: top, ico(i, c: g900), text(fill: g900, k), val)
      v(2pt)
    }
    #v(4pt)
    #block(stroke: (left: 2pt + c), inset: (left: 8pt, y: 2pt), text(size: 13pt, style: "italic", quote))
    #v(1fr)
    #block(width: 100%, fill: f, radius: 6pt, inset: 8pt)[#text(weight: 600)[Conception :] #impl]
  ]
  #grid(columns: (1fr, 1fr), column-gutter: 12pt,
    persona("IB", [Ines B.], [21 ans, étudiante GL3 à l'INSAT], ink, g100,
      (("map-pin", [Trajet], [Ariana, marche + bus, 35 à 80 min]), ("smartphone", [Équipement], [Android d'entrée de gamme, 2 à 3 Go]),
       ("target", [Objectif], [Cours de 8h30 à l'heure, sans surcoût]), ("frown", [Frustration], [Horaires faux, taxi trop cher])),
      [« Dites-moi juste s'il vient ou pas. »], [fourchette, confiance et plan B dans l'app web et WhatsApp.]),
    persona("HM", [Hédi M.], [48 ans, agent d'entretien, Ben Arous], amber, amberbg,
      (("clock", [Trajet], [Prise de poste à 6h30, bus]), ("wifi-off", [Équipement], [Téléphone simple, sans data]),
       ("target", [Objectif], [Connaître le prochain passage, gratuitement]), ("message-circle", [Habitude], [S'informe à l'oral, lit l'arabe])),
      [« Je demande aux gens à l'arrêt. »], [SMS gratuit en arabe et affiche bilingue à l'arrêt.]),
  )
  #v(8pt)
  #grid(columns: (auto, 1fr, 1fr, 1fr), column-gutter: 10pt, align: horizon,
    label("Besoins classés"),
    [#badge([1], c: white, f: ink) #h(4pt) Savoir s'il vient],
    [#badge([2], c: white, f: ink) #h(4pt) Plan B sans surcoût],
    [#badge([3], c: white, f: ink) #h(4pt) Accès sans data],
  )
]

// =====================================================================
// 11. Journey + pain curve
#slide("03", "Découverte du marché", [Parcours utilisateur et courbe douleur / gain],
  sub: [Deux pics de douleur, attendre et décider, deviennent les deux fonctions clés du MVP])[
  #let steps = ("Préparer", "Aller à l'arrêt", "Attendre", "Bus plein", "Décider", "Arriver")
  #let fr = ("Aucune info fiable", "Peur de l'avoir raté", "Incertitude totale", "Pas d'alerte", "Taxi ou retard ?", "Cours manqué")
  #let op = ("Régularité de la ligne", "Dernier passage vu", "Fourchette + confiance", "Alerte « bus plein »", "Plan B sans surcoût", "Tableau de bord")
  #card(inset: 10pt)[
    #grid(columns: (70pt,) + (1fr,) * 6, column-gutter: 6pt, row-gutter: 6pt, align: horizon,
      [], ..steps.enumerate().map(((i, s)) => text(weight: 600)[#text(font: mono, fill: g600)[#(i + 1)] #s]),
      label("Friction", c: red), ..fr.enumerate().map(((i, s)) => text(size: 10.5pt, weight: if i in (2, 4) { 600 } else { 400 }, fill: if i in (2, 4) { red } else { ink }, s)),
      label("Tawa", c: green), ..op.enumerate().map(((i, s)) => text(size: 10.5pt, weight: if i in (2, 4) { 600 } else { 400 }, fill: if i in (2, 4) { green } else { ink }, s)),
    )
  ]
  #v(6pt)
  #card(inset: (x: 10pt, y: 8pt))[
    #align(center, cetz.canvas(length: 24pt, {
      import cetz.draw: *
      let xs = range(6).map(i => 4.6 + i * 6.1)
      let now = (-0.4, -1.0, -2.8, -3.6, -3.0, -3.2)
      let tw = (0.8, 0.5, 1.0, -0.9, 0.9, 1.5)
      rect((xs.at(2) - 1.4, -4.3), (xs.at(2) + 1.4, 2.3), fill: redbg, stroke: none)
      rect((xs.at(4) - 1.4, -4.3), (xs.at(4) + 1.4, 2.3), fill: redbg, stroke: none)
      line((0, 0), (37, 0), stroke: (paint: g600, dash: "dashed"))
      content((0.2, 1.7), text(9pt, fill: g900)[Gain], anchor: "west")
      content((0.2, -3.8), text(9pt, fill: g900)[Douleur], anchor: "west")
      line(..xs.zip(now), stroke: 2.2pt + red)
      line(..xs.zip(tw), stroke: (paint: green, thickness: 2.2pt, dash: "dashed"))
      for (i, x) in xs.enumerate() {
        circle((x, now.at(i)), radius: 0.16, fill: red, stroke: none)
        circle((x, tw.at(i)), radius: 0.16, fill: green, stroke: none)
      }
      content((xs.at(5) - 0.4, -3.9), text(9.5pt, weight: 600, fill: red)[Aujourd'hui], anchor: "east")
      content((xs.at(5) - 0.4, 2.0), text(9.5pt, weight: 600, fill: green)[Avec Tawa], anchor: "east")
    }))
  ]
]

// =====================================================================
// 12. Benchmark
#slide("03", "Découverte du marché", [Concurrence : un espace libre],
  sub: [Aucune offre n'est à la fois fraîche et accessible sans smartphone])[
  #grid(columns: (0.95fr, 1.15fr), column-gutter: 14pt,
    card(h: 385pt)[
      #label("Carte de positionnement")
      #align(center, cetz.canvas(length: 34pt, {
        import cetz.draw: *
        rect((0, 0), (8, 6.6), fill: g100, stroke: none)
        rect((4, 3.3), (8, 6.6), fill: greenbg, stroke: none)
        line((0, 0), (8.3, 0), mark: (end: ">"), stroke: 0.8pt + g900)
        line((0, 0), (0, 6.9), mark: (end: ">"), stroke: 0.8pt + g900)
        content((4, -0.4), text(9pt, fill: g900)[Accessible sans smartphone ni data])
        content((-0.35, 3.3), text(9pt, fill: g900)[Fraîcheur de l'information], angle: 90deg)
        let pt(p, lab, c, b: false) = {
          circle(p, radius: 0.17, fill: c, stroke: none)
          content((p.at(0) + 0.28, p.at(1)), text(9.5pt, weight: if b { 700 } else { 400 }, lab), anchor: "west")
        }
        pt((0.9, 1.3), [Google Maps], g600); pt((1.3, 2.0), [Moovit], g600); pt((1.0, 0.6), [Wassalni], g600)
        pt((3.0, 4.7), [App officielle (prévue)], blue); pt((1.6, 3.7), [Groupes WhatsApp], g600)
        pt((5.2, 2.6), [Demander à l'arrêt], g600); pt((5.6, 5.5), [Tawa], green, b: true)
        content((6.0, 6.25), text(8.5pt, font: mono, fill: green)[ESPACE LIBRE])
      }))
    ],
    card(h: 385pt)[
      #label("Benchmark")
      #v(4pt)
      #let Y = ico("circle-check", c: green, s: 15pt)
      #let N = ico("circle-x", c: g600, s: 15pt)
      #let P = text(size: 10pt, fill: amber)[partiel]
      #table(columns: (1.5fr, 1fr, 1fr, 1fr, 1fr), align: (left, center, center, center, center),
        stroke: (x, y) => if y > 0 { (top: 1pt + line-c) }, inset: (x: 4pt, y: 7pt),
        ..([Offre], [Temps réel], [Sans data], [Gratuit], [Plan B]).map(t => text(size: 10pt, fill: g900, weight: 500, t)),
        [Google Maps, Moovit], N, N, Y, Y,
        [Wassalni (2019)], N, N, Y, N,
        [App officielle (prévue)], Y, P, Y, Y,
        [Groupes WhatsApp], P, N, Y, N,
        [Demander à l'arrêt], P, Y, Y, N,
        [Taxi, Bolt, Yassir], [], P, N, Y,
        table.cell(fill: greenbg)[*Tawa*], table.cell(fill: greenbg, Y), table.cell(fill: greenbg, Y), table.cell(fill: greenbg, Y), table.cell(fill: greenbg, Y),
      )
      #v(4pt)
      #text(weight: 600)[Stratégie :] complément de l'application officielle. Tawa intègre son flux dès qu'il existe et garde le SMS, le « bus plein » et le plan B.
    ],
  )
]

// =====================================================================
// 13. BMC
#slide("04", "Business Model", [Business Model Canvas],
  sub: [B2B2C : gratuit pour l'usager, financé par ceux qui profitent de moins de retards])[
  #set text(size: 10.5pt)
  #set list(spacing: 0.4em)
  #let b(i, t, body, h: 100%, c: ink, f: white) = block(width: 100%, height: h, fill: f, stroke: 1pt + line-c, radius: 8pt, inset: 9pt)[
    #text(size: 11pt, weight: 600, fill: c)[#ico(i, c: c) #std.h(3pt) #t]
    #v(2pt)
    #body
  ]
  #block(height: 300pt, grid(columns: (1fr,) * 5, column-gutter: 6pt, rows: 100%,
    b("handshake", [Partenaires clés])[- Universités, INSAT
      - Opérateur télécom (numéro court)
      - Transtu, ministère
      - Clubs étudiants
      - OpenStreetMap
      - Fonds TIC, concours],
    grid(rows: (1fr, 1fr), row-gutter: 6pt,
      b("settings", [Activités clés])[- App, bot, passerelle SMS
        - Fusion, anti fraude
        - Animation communauté],
      b("key-round", [Ressources clés])[- Base arrêts et horaires
        - Communauté de contributeurs
        - Équipe GL, marque]),
    b("gift", [Propositions de valeur], c: blue, f: bluebg)[*Usagers :* savoir si le bus vient, sinon un plan B sans payer plus, même sans smartphone.
      #v(3pt)
      *Établissements :* moins de retards, tableau de bord de ponctualité.
      #v(3pt)
      *Autorités :* remontées terrain continues.],
    grid(rows: (1fr, 1fr), row-gutter: 6pt,
      b("messages-square", [Relations])[- Libre service, sans compte
        - « Signaler, c'est aider »
        - Interlocuteur B2B dédié],
      b("megaphone", [Canaux])[- Web, QR, WhatsApp
        - SMS, affiches
        - Clubs, écran de hall]),
    b("users", [Segments])[*Utilisateurs*
      - Étudiants pendulaires
      - Travailleurs pendulaires
      - Personnes peu connectées
      *Payeurs*
      - Universités, employeurs
      - Autorités, sponsors],
  ))
  #v(-2pt)
  #grid(columns: (1fr, 1fr), column-gutter: 6pt,
    b("wallet", [Coûts, année 1 : ≈ 10 000 DT], h: auto, c: red, f: redbg)[Hébergement 2 000, numéro court 3 000, SMS 1 500, communication 2 000, juridique 1 000, affiches 500],
    b("banknote", [Revenus, gratuit pour l'usager], h: auto, c: green, f: greenbg)[Licence établissement 2 000 à 4 000 DT/an, avantage mobilité employeur, rapports agrégés, subventions],
  )
]

// =====================================================================
// 14. Revenue model
#slide("04", "Business Model", [Comment Tawa gagne de l'argent],
  sub: [L'usager ne paie jamais : les bénéficiaires indirects financent le service])[
  #grid(columns: (1fr, 1fr), column-gutter: 14pt,
    {
      card(h: 215pt)[
        #label("Mécanisme de revenus")
        #v(4pt)
        #align(center, cetz.canvas(length: 26pt, {
          import cetz.draw: *
          let node(p, t, s, c, f) = {
            rect((p.at(0) - 2.3, p.at(1) - 0.75), (p.at(0) + 2.3, p.at(1) + 0.75), fill: f, stroke: 1pt + c, radius: 0.2)
            content(p, align(center, text(10.5pt, weight: 600, t) + linebreak() + text(8.5pt, fill: g900, s)))
          }
          node((0, 0), [Tawa], [plateforme], ink, white)
          node((-6, 1.6), [Usagers], [gratuit], green, greenbg)
          node((6, 1.6), [Établissements], [2 000 à 4 000 DT/an], blue, bluebg)
          node((6, -1.6), [Employeurs], [1 à 2 DT/salarié/mois], blue, bluebg)
          node((-6, -1.6), [Autorités, bailleurs], [rapports, subventions], amber, amberbg)
          line((-3.7, 1.3), (-2.3, 0.4), mark: (end: ">"), stroke: 1pt + g900)
          line((-2.3, 0.2), (-3.7, 1.0), mark: (end: ">"), stroke: 1pt + green)
          line((3.7, 1.4), (2.3, 0.4), mark: (end: ">"), stroke: 1pt + blue)
          line((3.7, -1.4), (2.3, -0.4), mark: (end: ">"), stroke: 1pt + blue)
          line((-3.7, -1.4), (-2.3, -0.4), mark: (end: ">"), stroke: 1pt + amber)
        }))
        #small[Les usagers donnent des signalements et reçoivent l'information ; les payeurs financent moins de retards et des données agrégées.]
      ]
      v(-2pt)
      card(fill: greenbg, stroke: rgb("#b5e3c2"))[
        #text(weight: 600, fill: green)[Valeur monétaire pour l'usager :] chaque taxi évité, ce sont *8 à 10 DT* économisés, soit le budget transport d'une semaine.
      ]
    },
    card(h: 385pt)[
      #label("Projection sur trois ans (milliers de DT, estimations)")
      #v(8pt)
      #align(center, cetz.canvas(length: 22pt, {
        import cetz.draw: *
        let rev = (19, 41, 69)
        let cost = (10, 40, 76)
        let yrs = ("Année 1 \n pilote INSAT", "Année 2 \n 5 campus", "Année 3 \n Grand Tunis")
        let sc = 0.11
        line((0, 0), (14, 0), stroke: 1pt + g900)
        for v in (20, 40, 60, 80) {
          line((0, v * sc), (14, v * sc), stroke: 0.5pt + line-c)
          content((-0.3, v * sc), text(8pt, font: mono, fill: g900, str(v)), anchor: "east")
        }
        for i in range(3) {
          let x = 1 + i * 4.6
          rect((x, 0), (x + 1.4, rev.at(i) * sc), fill: ink, stroke: none)
          rect((x + 1.6, 0), (x + 3.0, cost.at(i) * sc), fill: g600, stroke: none)
          content((x + 0.7, rev.at(i) * sc + 0.35), text(8.5pt, font: mono, str(rev.at(i))))
          content((x + 2.3, cost.at(i) * sc + 0.35), text(8.5pt, font: mono, str(cost.at(i))))
          content((x + 1.5, -0.9), align(center, text(8.5pt, fill: g900, yrs.at(i))))
          let r = rev.at(i) - cost.at(i)
          content((x + 1.5, -2.0), text(9.5pt, weight: 600, fill: if r >= 0 { green } else { red }, (if r >= 0 { "+" } else { "" }) + str(r)))
        }
      }))
      #v(4pt)
      #grid(columns: (auto, auto, 1fr), column-gutter: 12pt, align: horizon,
        [#box(width: 10pt, height: 10pt, fill: ink) Revenus], [#box(width: 10pt, height: 10pt, fill: g600) Coûts], [])
      #v(2pt)
      #small[Année 3 négative : il faut un contrat opérateur ou autorité, ou davantage d'employeurs.]
    ],
  )
]

// =====================================================================
// 15. USP
#slide("05", "Proposition de valeur", [USP et innovation],
  sub: [Notre proposition en une phrase, trois bénéfices et un élément différenciant])[
  #card(fill: ink, stroke: ink, inset: 18pt)[
    #set text(fill: white, size: 15.5pt)
    *Pour* les pendulaires du Grand Tunis *qui* perdent temps et argent à cause de bus imprévisibles, *notre solution* Tawa indique quand le bus passera vraiment grâce aux signalements des usagers, même par SMS, et propose un plan B sans surcoût, *contrairement aux* applications de navigation qui exigent un smartphone et un temps réel encore absent.
  ]
  #v(10pt)
  #grid(columns: (1fr, 1fr, 1fr, 1.15fr), column-gutter: 10pt,
    ..(("timer", [Moins d'attente subie], [On part au bon moment, on n'attend plus « au cas où ».]),
       ("wallet", [Aucun surcoût], [Plan B trié par surcoût : le taxi passe en dernier.]),
       ("accessibility", [Accessible à tous], [SMS gratuit et affiche : pas besoin de data.])
    ).enumerate().map(((n, (i, t, b))) => card(h: 185pt)[
      #label("Bénéfice " + str(n + 1))
      #v(6pt)
      #icobox(i, s: 34pt)
      #v(6pt)
      #text(size: 15pt, weight: 600, t)
      #v(2pt)
      #small(b)
    ]),
    card(h: 185pt, fill: greenbg, stroke: rgb("#b5e3c2"))[
      #label("Élément différenciant", c: green)
      #v(6pt)
      #icobox("shield-check", c: green, f: white, s: 34pt)
      #v(6pt)
      #text(size: 15pt, weight: 600)[Indice de confiance communautaire]
      #v(2pt)
      #small[« 6 à 10 min, fiable, vu il y a 3 min » plutôt qu'une fausse heure exacte, aussi par SMS.]
    ],
  )
  #v(4pt)
  #card(inset: 10pt)[
    #grid(columns: (auto, 1fr), column-gutter: 10pt, align: horizon,
      label("10 types d'innovation"),
      {
        for (k, t) in (("Profit", "B2B2C"), ("Réseau", "universités, opérateur"), ("Processus", "fusion pondérée"), ("Performance", "fourchette + confiance"), ("Système", "5 canaux, 1 donnée"), ("Canal", "affiche et SMS"), ("Engagement", "signaler, c'est aider")) {
          box(fill: g100, radius: 99pt, inset: (x: 7pt, y: 3pt), text(size: 10pt)[*#k* #t])
          h(4pt)
        }
      })
  ]
]

// =====================================================================
// 16. VPC
#slide("05", "Proposition de valeur", [Value Proposition Canvas et fit],
  sub: [Chaque douleur prioritaire a un soulageur testé pendant les tests utilisateurs])[
  #set text(size: 10.5pt)
  #set list(spacing: 0.4em)
  #let sec(t, c, body) = block(width: 100%, fill: white, stroke: 1pt + line-c, radius: 6pt, inset: 7pt)[#text(size: 10.5pt, weight: 600, fill: c, t) #v(1pt) #body]
  #grid(columns: (1fr, 0.82fr, 1fr), column-gutter: 10pt,
    card(h: 385pt, inset: 9pt, fill: bluebg, stroke: rgb("#b8dbff"))[
      #text(size: 12.5pt, weight: 600, fill: blue)[#ico("package", c: blue) Carte de valeur : Tawa]
      #v(4pt)
      #sec([Produits et services], blue)[Web app hors ligne, signalement en un geste, SMS gratuit, bot WhatsApp, affiche QR, plan B, tableau de bord]
      #sec([Soulageurs], blue)[*R1* fourchette + dernier passage vu \ *R2* plan B trié par surcoût \ *R3* SMS et affiche, sans data \ *R4* confiance affichée \ *R5* alerte « bus plein »]
      #sec([Créateurs de gains], blue)[*C1* partir plus tard sans risque \ *C2* contrôle et entraide \ *C3* régularité de la ligne]
    ],
    card(h: 385pt, inset: 9pt)[
      #align(center, label("Fit"))
      #v(4pt)
      #for (a, b, t) in (("R1, R4", "P1", "T1 du test"), ("R2", "P2, G1", "T4 du test"), ("R3", "P3, G4", "T3 du test"), ("R5", "P5", "T2 du test"), ("C1, C3", "G2, G3", "questions post-test")) {
        block(width: 100%, fill: g100, radius: 6pt, inset: 6pt, below: 5pt, align(center)[
          #text(font: mono, weight: 600, fill: blue, a) #h(3pt) #ico("arrow-right", c: g900) #h(3pt) #text(font: mono, weight: 600, fill: amber, b) \
          #text(size: 9.5pt, fill: g900)[vérifié par #t]
        ])
      }
      #v(2pt)
      #small[Exclu : la publicité, qui ne répond à aucune tâche et nuirait à la confiance.]
    ],
    card(h: 385pt, inset: 9pt, fill: amberbg, stroke: rgb("#ffd98a"))[
      #text(size: 12.5pt, weight: 600, fill: amber)[#ico("users", c: amber) Profil client : pendulaire]
      #v(4pt)
      #sec([Tâches], amber)[Arriver à l'heure ; décider : attendre, changer, marcher, taxi ; prévenir d'un retard ; réduire le stress]
      #sec([Douleurs], amber)[*P1* incertitude totale \ *P2* coût du taxi \ *P3* pas de data \ *P4* horaires non fiables \ *P5* bus pleins]
      #sec([Gains], amber)[*G1* à l'heure sans surcoût \ *G2* optimiser le départ \ *G3* moins de stress \ *G4* info simple, en arabe]
    ],
  )
]

// =====================================================================
// 17. Customer ecosystem
#slide("06", "Customer Ecosystem", [Adoption sociale : qui utilise, qui profite, qui paie],
  sub: [Sans contributeurs, pas de service : l'adoption repose d'abord sur les usagers])[
  #grid(columns: (1.35fr, 1fr), column-gutter: 14pt,
    card(h: 385pt)[
      #align(center + horizon, cetz.canvas(length: 28pt, {
        import cetz.draw: *
        let node(p, i, t, s, c, f) = {
          rect((p.at(0) - 3.1, p.at(1) - 1.1), (p.at(0) + 3.1, p.at(1) + 1.1), fill: f, stroke: 1pt + c, radius: 0.25)
          content(p, align(center, text(11pt, weight: 600, fill: c, t) + linebreak() + text(9pt, fill: g900, s)))
        }
        circle((0, 0), radius: 1.5, fill: ink, stroke: none)
        content((0, 0), text(14pt, weight: 700, fill: white)[Tawa])
        node((-5.4, 3.6), "", [Utilisateurs finaux], [Ines, Hédi, pendulaires], green, greenbg)
        node((5.4, 3.6), "", [Bénéficiaires], [établissements, Transtu], blue, bluebg)
        node((5.4, -3.6), "", [Payeurs], [universités, employeurs, bailleurs], amber, amberbg)
        node((-5.4, -3.6), "", [Partenaires], [clubs, opérateur, OSM, kiosques], ink, g100)
        let lk(a, b, t, c) = {
          line(a, b, mark: (end: ">"), stroke: 1.1pt + c)
        }
        lk((-3.2, 2.5), (-1.1, 1.0), none, green)
        lk((1.1, 1.0), (3.2, 2.5), none, blue)
        lk((3.2, -2.5), (1.1, -1.0), none, amber)
        lk((-3.2, -2.5), (-1.1, -1.0), none, g900)
        let pill(p, t, c) = content(p, box(fill: white, stroke: 1pt + c.lighten(50%), radius: 99pt, inset: (x: 6pt, y: 3pt), text(9pt, fill: c, t)))
        pill((-2.15, 1.75), [signalements], green)
        pill((2.15, 1.75), [ponctualité], blue)
        pill((2.15, -1.75), [licences], amber)
        pill((-2.15, -1.75), [diffusion], g900)
      }))
    ],
    {
      let r(c, f, t, b) = card(inset: 10pt, fill: f, stroke: c.lighten(55%))[#text(weight: 600, fill: c, t) \ #text(size: 11pt, b)]
      r(green, greenbg, [Utilisateurs finaux], [Consultent *et produisent* l'info. Leviers : gratuité, un geste, SMS.])
      v(-2pt)
      r(blue, bluebg, [Bénéficiaires], [Moins de retards et d'absentéisme, remontées terrain sur la qualité de service.])
      v(-2pt)
      r(amber, amberbg, [Payeurs], [Financent licences, numéro court et amorçage ; suivent les KPIs.])
      v(-2pt)
      r(ink, g100, [Partenaires], [Ambassadeurs, affichage, canal SMS, cartographie des arrêts, relais hors ligne.])
    },
  )
]

// =====================================================================
// 18. Prototype
#slide("07", "Prototype / POC", [Prototype : quatre écrans, un SMS, une affiche],
  sub: [Hypothèse testée : un usager décide-t-il à partir des signalements des autres ?])[
  #grid(columns: (2.05fr, 1fr), column-gutter: 12pt,
    card(inset: 6pt, image("../assets/proto_app.png", width: 100%)),
    card(h: 300pt)[
      #label("Features v0")
      #v(6pt)
      #for t in ([Fourchette et indice de confiance], [Signalement anonyme, 4 types], [Plan B classé par surcoût], [Trajet habituel, hors ligne], [SMS de moins de 160 caractères, FR et AR], [Affiche bilingue QR + code SMS]) {
        grid(columns: (18pt, 1fr), ico("check", c: green), text(size: 11.5pt, t))
        v(1pt)
      }
      #v(1fr)
      #small[Design Geist, icônes Lucide. Lignes, horaires et prix fictifs.]
    ],
  )
  #v(4pt)
  #grid(columns: (1fr, 1fr, 1fr, 1fr), column-gutter: 10pt,
    ..([Accueil : prochains bus], [Signaler en un geste], [Plan B par surcoût], [Mon trajet habituel]).map(t => align(center, small(t)))
  )
]

// =====================================================================
// 19. Architecture
#slide("07", "Prototype / POC", [Architecture et canal sans smartphone],
  sub: [Trois sources de données, un moteur de fusion explicable, quatre canaux])[
  #grid(columns: (1.6fr, 1fr), column-gutter: 12pt,
    {
      card(inset: 10pt)[
        #align(center, cetz.canvas(length: 24pt, {
          import cetz.draw: *
          let bx(p, w, h, t, c, f) = {
            rect(p, (p.at(0) + w, p.at(1) + h), fill: f, stroke: 1pt + c, radius: 0.2)
            content((p.at(0) + w / 2, p.at(1) + h / 2), align(center, text(9.5pt, t)))
          }
          bx((0, 4.4), 5.2, 1.5, [*Signalements* \ web, WhatsApp, SMS], amber, amberbg)
          bx((0, 2.2), 5.2, 1.5, [*Horaires théoriques* \ Transtu, relevés], blue, bluebg)
          bx((0, 0), 5.2, 1.5, [*Flux officiel* \ dès disponibilité], g600, g100)
          bx((7.2, 0.9), 5.6, 4.1, [*Moteur Tawa* \ fusion pondérée \ fraîcheur, réputation \ anti fraude \ fourchette + confiance], ink, white)
          bx((14.8, 4.6), 5.2, 1.2, [Web app, bot WhatsApp], green, greenbg)
          bx((14.8, 3.1), 5.2, 1.2, [SMS, passerelle], green, greenbg)
          bx((14.8, 1.6), 5.2, 1.2, [Affiche, écran campus], green, greenbg)
          bx((14.8, 0.1), 5.2, 1.2, [Tableau de bord B2B], amber, amberbg)
          for y in (5.15, 2.95, 0.75) { line((5.2, y), (7.2, 2.95), mark: (end: ">"), stroke: 1pt + g900) }
          for y in (5.2, 3.7, 2.2, 0.7) { line((12.8, 2.95), (14.8, y), mark: (end: ">"), stroke: 1pt + g900) }
        }))
      ]
      v(-2pt)
      card(inset: 10pt)[
        #label("Règle d'estimation")
        #v(4pt)
        #grid(columns: (1fr, 1fr, 1fr), column-gutter: 10pt,
          [#text(weight: 600)[Confirmé] \ #small[2 signalements concordants en 5 min, ou un contributeur fiable à plus de 80 %]],
          [#text(weight: 600)[Estimé] \ #small[dernier passage confirmé + temps de parcours moyen, ± dispersion]],
          [#text(weight: 600)[Incertain] \ #small[aucun signalement depuis 30 min : horaire théorique affiché]],
        )
      ]
    },
    card(inset: 6pt, image("../assets/proto_sms.png", width: 100%)),
  )
]

// =====================================================================
// 20. Tests
#slide("07", "Prototype / POC", [Tests utilisateurs : ce qui a changé],
  sub: [5 participants, 4 tâches, 15 min chacun, à l'arrêt et dans le hall de l'INSAT #h(6pt) #illus])[
  #grid(columns: (1fr, 1fr), column-gutter: 12pt,
    {
      grid(columns: (1fr, 1fr), column-gutter: 10pt,
        card(inset: 10pt)[#text(size: 24pt, weight: 600)[4 / 4] \ #small[réussite de T1 (prochain bus), 16 s en moyenne]],
        card(inset: 10pt)[#text(size: 24pt, weight: 600, fill: red)[1 échec] \ #small[sur T4 : le plan B proposait d'abord le taxi]],
      )
      v(-2pt)
      card(h: 215pt)[
        #label("Confiance dans l'estimation (sur 5)")
        #v(10pt)
        #for (t, val, c) in (([v0 : heure exacte « 08:12 »], 3.2, g600), ([v1 : fourchette + dernier passage vu], 4.1, green)) {
          text(size: 11.5pt, t)
          v(-2pt)
          grid(columns: (1fr, 34pt), column-gutter: 8pt, align: horizon,
            box(width: 100%, height: 22pt, radius: 4pt, fill: g100, box(width: 100% * val / 5, height: 22pt, radius: 4pt, fill: c)),
            text(font: mono, weight: 600, str(val)))
          v(6pt)
        }
        #small[Les usagers croient plus une fourchette justifiée qu'une fausse précision.]
      ]
    },
    card(h: 340pt)[
      #label("Améliorations v0 → v1")
      #v(6pt)
      #for (n, c, a, b) in (("A1", [Méfiance envers l'heure exacte], [« Arrivée 08:12 »], [« 6 à 10 min », badge de confiance]),
        ("A2", [Plan B trop cher en premier], [tri par durée], [tri par surcoût]),
        ("A3", [SMS difficile en français], [SMS en français], [SMS en arabe, affiche bilingue])) {
        block(width: 100%, stroke: 1pt + line-c, radius: 6pt, inset: 8pt, below: 7pt)[
          #text(font: mono, weight: 600)[#n] #h(4pt) #text(weight: 600, c) \
          #v(2pt)
          #box(fill: redbg, radius: 4pt, inset: (x: 5pt, y: 2pt), text(size: 10.5pt, fill: red, a))
          #h(3pt) #ico("arrow-right", c: g900) #h(3pt)
          #box(fill: greenbg, radius: 4pt, inset: (x: 5pt, y: 2pt), text(size: 10.5pt, fill: green, b))
        ]
      }
      #v(1fr)
      #small[Débriefing des six chapeaux : prochain test sur T1 et T4.]
    ],
  )
]

// =====================================================================
// 21. ACV
#slide("08", "ACV / Empreinte carbone", [Cycle de vie : ≈ 0,25 kg CO#sub[2]e par usager et par an],
  sub: [Analyse simplifiée (ordre de grandeur), unité : informer un usager sur ses trajets pendant un an])[
  #grid(columns: (1fr, 14pt, 1fr, 14pt, 1fr, 14pt, 1fr), align: horizon,
    ..{
      let ph(i, t, a, b) = card(h: 125pt, inset: 9pt)[
        #head(i, t)
        #v(4pt)
        #text(size: 11pt)[#text(fill: g900)[Impact :] #a] \
        #text(size: 11pt)[#text(fill: green)[Choix :] #b]
      ]
      (ph("factory", [Ressources, fabrication], [téléphones (part allouée), affiches], [aucun matériel neuf, papier recyclé]),
       align(center, ico("arrow-right", c: g600, s: 14pt)),
       ph("package", [Développement, transport], [code, serveur ; affiches livrées localement], [serveur mutualisé, pas de logistique]),
       align(center, ico("arrow-right", c: g600, s: 14pt)),
       ph("zap", [Utilisation], [électricité téléphone, réseau, serveur, SMS], [page < 300 Ko, sans vidéo ni pub]),
       align(center, ico("arrow-right", c: g600, s: 14pt)),
       ph("recycle", [Fin de vie], [affiches, serveur], [collecte, anciens téléphones compatibles]))
    }
  )
  #v(8pt)
  #grid(columns: (1.25fr, 1fr), column-gutter: 12pt,
    card(h: 200pt)[
      #label("Répartition par poste (kg CO2e / usager / an)")
      #v(8pt)
      #for (t, val, c) in (("Smartphone (part allouée)", 0.155, ink), ("SMS (majorant)", 0.044, blue), ("Serveur", 0.025, amber), ("Réseau mobile", 0.021, green), ("Affiches", 0.001, g600)) {
        grid(columns: (150pt, 1fr, 40pt), column-gutter: 8pt, align: horizon,
          text(size: 11pt, t),
          box(width: 100%, height: 13pt, box(width: 100% * val / 0.16, height: 13pt, radius: 3pt, fill: c)),
          align(right, text(font: mono, size: 10.5pt, str(val).replace(".", ","))))
        v(2pt)
      }
    ],
    card(h: 200pt, fill: greenbg, stroke: rgb("#b5e3c2"))[
      #label("Bilan", c: green)
      #v(4pt)
      #grid(columns: (1fr, 1fr), column-gutter: 8pt,
        [#text(size: 24pt, weight: 600)[0,25 kg] \ #small[émis (estimé)]],
        [#text(size: 24pt, weight: 600, fill: green)[≈ 4 kg] \ #small[évités si 5 taxis de 8 km évités (supposé)]],
      )
      #v(6pt)
      #text(size: 11pt)[*Améliorations :* SMS sobres, cache hors ligne, serveur unique. *Risque :* effet rebond vers le taxi collectif ; bus et marche toujours proposés en premier.]
    ],
  )
  #v(2pt)
  #small[Sources et hypothèses : ADEME (31 kg CO#sub[2]e par smartphone), réseau tunisien ≈ 483 g CO#sub[2]e/kWh. Limites : facteurs réseau et SMS incertains (×2 à ×5), le total reste < 1 kg/an ; report modal non encore mesuré (K7).]
]

// =====================================================================
// 22. Conformité
#slide("09", "Conformité & normes", [Conformité, normes et risques réglementaires],
  sub: [La localisation est une donnée personnelle : la confidentialité est conçue dès le départ])[
  #let col(i, t, c, f, items) = card(h: 330pt)[
    #head(i, t, c: c, f: f)
    #v(8pt)
    #for (k, val) in items {
      text(weight: 600, k); linebreak(); small(val); v(6pt)
    }
  ]
  #grid(columns: (1fr, 1fr, 1fr), column-gutter: 10pt,
    col("globe", [Normes], blue, bluebg, (
      ([ISO/IEC 27001], [sécurité de l'information, à terme]),
      ([ISO/IEC 27701], [gestion de la vie privée]),
      ([WCAG 2.1 AA], [accessibilité de l'application web]),
      ([ODbL], [cartographie OpenStreetMap avec attribution]))),
    col("landmark", [Contraintes légales], ink, g100, (
      ([Loi organique 2004-63], [données personnelles : déclaration INPDP, information, minimisation]),
      ([Covoiturage], [simple partage de frais, sans transport rémunéré]),
      ([Startup Act, loi 2018-20], [label à étudier en cas de création]))),
    col("shield", [Risques réglementaires], red, redbg, (
      ([Traçage des usagers], [position arrondie à l'arrêt, identifiant renouvelé chaque jour]),
      ([Faux signalements], [2 signalements concordants, score de réputation]),
      ([Données Transtu], [convention d'accès, intégration du flux officiel]))),
  )
  #v(8pt)
  #card(inset: 10pt)[#ico("lock", c: green) #h(4pt) *Aucun nom, aucune trace GPS conservée* : anonymat par défaut, sans compte obligatoire.]
]

// =====================================================================
// 23. KPIs & risks
#slide("10", "Impact & risques", [Impact attendu, indicateurs et risques],
  sub: [Impacts social, environnemental et économique, mesurés pendant le pilote INSAT])[
  #grid(columns: (1.2fr, 1fr), column-gutter: 12pt,
    {
      let row(i, t, c, f, odd, kpis) = card(inset: 10pt, fill: f, stroke: c.lighten(60%))[
        #grid(columns: (auto, 1fr, auto), column-gutter: 8pt, align: horizon,
          icobox(i, c: c, f: white, s: 26pt), text(size: 13.5pt, weight: 600, fill: c, t), badge(odd, c: c, f: white))
        #v(4pt)
        #grid(columns: (1fr, 1fr), column-gutter: 8pt,
          ..kpis.map(((k, val, d)) => [#text(font: mono, size: 9.5pt, fill: g900, k) #h(3pt) #text(size: 15pt, weight: 600, val) \ #text(size: 10pt, fill: g900, d)]))
      ]
      row("users", [Social], blue, bluebg, [ODD 10.2],
        (("K3", [≥ 15 %], [usagers via SMS ou affiche]), ("K5", [-30 %], [retards liés au transport])))
      row("leaf", [Environnemental], green, greenbg, [ODD 11.2, 13],
        (("K7", [suivi], [trajets taxi ou voiture évités]), ("ACV", [≈ 4 kg], [CO#sub[2]e évités / usager / an, supposé])))
      row("wallet", [Économique], amber, amberbg, [ODD 10, 11],
        (("K4", [stable], [dépense transport du panel]), ("Taxi", [8 à 10 DT], [économisés par taxi évité])))
      card(inset: 10pt)[
        #label("Qualité du service")
        #v(3pt)
        #grid(columns: (1fr, 1fr, 1fr), column-gutter: 8pt,
          [#text(font: mono, size: 9.5pt, fill: g900)[K1] #text(weight: 600)[≤ 5 min] \ #text(size: 10pt, fill: g900)[écart estimé / réel, 70 %]],
          [#text(font: mono, size: 9.5pt, fill: g900)[K2] #text(weight: 600)[-20 %] \ #text(size: 10pt, fill: g900)[attente subie, 2 mois]],
          [#text(font: mono, size: 9.5pt, fill: g900)[K6] #text(weight: 600)[≥ 3 / h] \ #text(size: 10pt, fill: g900)[signalements en pointe]],
        )
      ]
    },
    card(h: 385pt)[
      #label("Probabilité × impact")
      #v(4pt)
      #align(center, cetz.canvas(length: 28pt, {
        import cetz.draw: *
        let cols = ((greenbg, amberbg, redbg), (greenbg, amberbg, redbg), (g100, greenbg, amberbg))
        for r in range(3) { for c in range(3) {
          let f = if r + c >= 3 { redbg } else if r + c == 2 { amberbg } else { greenbg }
          rect((c * 3, r * 2.5), (c * 3 + 3, r * 2.5 + 2.5), fill: f, stroke: 1pt + white)
        } }
        content((4.5, -1.0), text(9pt, fill: g900)[Impact])
        content((-0.45, 3.75), text(9pt, fill: g900)[Probabilité], angle: 90deg)
        for (i, t) in ("faible", "moyen", "élevé").enumerate() { content((i * 3 + 1.5, -0.05), text(8pt, font: mono, fill: g900, t), anchor: "north") }
        let d(x, y, n) = { circle((x, y), radius: 0.36, fill: ink, stroke: none); content((x, y), text(8.5pt, weight: 600, fill: white, n)) }
        d(7.5, 6.25, "1"); d(8.5, 6.25, "9")
        d(4.5, 3.75, "2"); d(3.6, 3.2, "3"); d(5.4, 3.2, "7"); d(7.5, 3.75, "4"); d(8.5, 3.2, "6")
        d(7.5, 1.25, "5"); d(1.5, 1.25, "8")
      }))
      #v(4pt)
      #set text(size: 9.5pt)
      #grid(columns: (1fr, 1fr), column-gutter: 6pt, row-gutter: 3pt,
        [*1* démarrage à froid], [*2* faux signalements], [*3* app officielle], [*4* coût des SMS], [*5* données perso], [*6* sécurité physique],
        [*7* fracture numérique], [*8* effet rebond], [*9* continuité du projet])
    ],
  )
]

// =====================================================================
// 24. MVP roadmap
#slide("11", "Next steps / MVP", [Du prototype au pilote],
  sub: [MVP : un arrêt, deux ou trois lignes, signalement, estimation et SMS])[
  #let ms = (
    ([Déc. 2026], [2e cycle d'entretiens et de tests], [insights confirmés], [M. Y. Taieb, A. Saidi]),
    ([Janv. 2027], [*MVP* : web, WhatsApp, SMS manuel], [100 usagers, 3 signalements/h], [M. A. Haouas]),
    ([Fév. à mars], [Pilote INSAT, ambassadeurs, tableau de bord], [K1 à 70 %, K3 à 15 %], [Y. Aridhi]),
    ([Avril 2027], [Passerelle SMS auto, arabe, INPDP], [SMS < 0,03 DT/usager/mois], [A. E. Zaouali]),
    ([Mai 2027], [Bilan d'impact, première licence], [1 contrat ou lettre d'intention], [O. Kraiem]),
    ([2027-2028], [5 campus, flux officiel intégré], [8 000 utilisateurs actifs/mois], [Y. Sghairi]),
  )
  #block(height: 40pt, width: 100%, {
    place(dy: 19pt, line(length: 100%, stroke: 2pt + line-c))
    grid(columns: (1fr,) * 6, ..ms.enumerate().map(((i, m)) => align(center, {
      box(width: 38pt, height: 38pt, radius: 99pt, fill: if i == 1 { ink } else { white }, stroke: 2pt + if i == 1 { ink } else { line-c },
        align(center + horizon, text(font: mono, weight: 600, fill: if i == 1 { white } else { ink }, str(i + 1))))
    })))
  })
  #v(6pt)
  #grid(columns: (1fr,) * 6, column-gutter: 8pt,
    ..ms.enumerate().map(((i, (d, l, k, r))) => card(h: 220pt, inset: 9pt, fill: if i == 1 { ink } else { white }, stroke: if i == 1 { ink } else { line-c })[
      #set text(fill: if i == 1 { white } else { ink })
      #label(d, c: if i == 1 { g600 } else { g900 })
      #v(4pt)
      #text(size: 12pt, l)
      #v(1fr)
      #text(size: 10pt, fill: if i == 1 { g600 } else { g900 })[Succès : #k]
      #v(2pt)
      #text(size: 10pt, weight: 600, r)
    ])
  )
  #v(8pt)
  #grid(columns: (1.5fr, 1fr), column-gutter: 8pt,
    card(inset: 10pt, fill: bluebg, stroke: rgb("#b8dbff"))[#ico("trending-up", c: blue) #h(4pt) *Passage à l'échelle en Tunisie :* 1 arrêt → 5 campus → Grand Tunis → autres villes (Sfax, Sousse). Coût marginal faible : logiciel, SMS et affiches ; flux officiel intégré dès qu'il existe.],
    card(inset: 10pt)[#ico("rocket") #h(4pt) *Hors MVP :* plan B automatisé, GPS embarqué, prédiction des retards.],
  )
]

// =====================================================================
// 25. Team
#slide("12", "Équipe", [L'équipe Tawa],
  sub: [Huit membres, coordination par Youssef Sghairi])[
  #let people = (
    ("YS", "Youssef Sghairi", "Coordination, benchmark, USP"),
    ("MH", "Mohamed Amine Haouas", "Prototype : maquette, SMS, affiche"),
    ("MT", "Mohamed Yassine Taieb", "Enquête, empathie, personas"),
    ("AS", "Adem Saidi", "Observation terrain, insights"),
    ("YA", "Youssef Aridhi", "Parcours, POV, HMW, idéation"),
    ("OK", "Oussema Kraiem", "Faisabilité, VPC, BMC, finances"),
    ("KM", "Kacem Mathlouthi", "Tests utilisateurs, six chapeaux"),
    ("AZ", "Ala Eddine Zaouali", "KPIs, risques, ACV"),
  )
  #grid(columns: (1fr,) * 4, column-gutter: 10pt, row-gutter: 10pt,
    ..people.enumerate().map(((i, (ini, n, r))) => card(h: 170pt, fill: if i == 0 { ink } else { white }, stroke: if i == 0 { ink } else { line-c })[
      #set text(fill: if i == 0 { white } else { ink })
      #box(width: 46pt, height: 46pt, radius: 99pt, fill: if i == 0 { white } else { ink },
        align(center + horizon, text(15pt, weight: 600, fill: if i == 0 { ink } else { white }, ini)))
      #v(8pt)
      #text(size: 14pt, weight: 600, n)
      #v(2pt)
      #text(size: 11pt, fill: if i == 0 { g600 } else { g900 }, r)
      #if i == 0 { v(2pt); badge([Coordinateur], c: ink, f: white) }
    ])
  )
]

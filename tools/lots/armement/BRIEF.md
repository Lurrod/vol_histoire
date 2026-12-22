# Brief — textes des pages armement de Vol d'Histoire

Tu rédiges la page de chaque arme d'un lot pour Vol d'Histoire, encyclopédie bilingue (français/anglais) de l'aviation
militaire depuis 1945.

Entrée : `.lots/armes/texte-NN.json`, une entrée par arme : `name`, `category`, `porteurs` (avions du catalogue qui l'ont
portée, avec leur nombre), `ancienne_description` (à corriger au besoin), `article` (URL) et `texte` (chemin du wikitexte de
l'article anglais, déjà téléchargé). Ne télécharge rien de plus : Wikipédia limite notre débit. Si `texte` est null ou traite
d'une autre arme, cherche UNE bonne source par WebSearch (mode `standard`) ; à défaut, `history: null`.

## Sortie : `.lots/armes/fait-NN.json`
```json
[{
  "name": "AIM-9 Sidewinder", "name_en": null, "category": "air-air", "country": "USA",
  "maker": "Naval Ordnance Test Station", "service_year": 1956,
  "mass_kg": 85, "range_km": 35, "caliber_mm": 127, "fire_rate": null,
  "description": {"fr": "Missile air-air à courte portée, guidage infrarouge", "en": "Short-range air-to-air missile, infrared guidance"},
  "history": {"fr": "…", "en": "…"},
  "sources": ["https://en.wikipedia.org/wiki/AIM-9_Sidewinder"],
  "note": ""
}]
```
- `name` : exactement celui de l'entrée. `name_en` : seulement s'il doit différer (« Torpille Mk 13 » → « Mk 13 torpedo »).
- `country` : code du pays concepteur parmi USA RUS CHN FRA GBR DEU ITA SWE IND JPN BRA ISR UKR ROK TUR CSK TWN POL ESP ZAF ARG
  CHE NLD FIN CHL PAK IDN CAN ROU AUS EGY ARE SRB YUG BGR DNK THA BEL IRN NZL SYR (URSS = RUS) ; sinon null. Programme commun à
  plusieurs pays : null, et le texte les nomme.
- `maker` : concepteur ou premier fabricant, nom court. `service_year` : année d'entrée en service.
- Chiffres : ceux de la version la plus répandue ou la plus connue, unités métriques, **null si la source ne donne rien**.
  `mass_kg` : l'arme complète (canon : l'arme seule ; roquette : une roquette). `range_km` : portée maximale annoncée, jamais
  pour une bombe lisse, une mine ou une roquette ; pour un canon, null. `caliber_mm` : canons, mitrailleuses, roquettes,
  torpilles, et diamètre des missiles. `fire_rate` : coups par minute, canons et mitrailleuses.
- `description` : une ligne, 90 caractères au plus, sans point final : ce que c'est.
- `history` : 55 à 120 mots par langue (70 suffisent pour une arme peu documentée), un ou deux paragraphes séparés par une
  ligne vide. À quoi elle sert, comment elle fonctionne, d'où elle vient, ce qui la distingue, son emploi réel au combat s'il
  est documenté.

## Règles
- **N'invente rien** : tout fait, date ou chiffre vient de la source indiquée. Pas de fait venu de mémoire. Divergence → `note`.
- Ne dis pas qu'un avion porte l'arme s'il n'est ni dans `porteurs` ni dans la source ; n'énumère pas les porteurs, la page en
  affiche la frise.
- Présente l'arme en historien : rôle, principe, histoire. Aucun détail de fabrication, de composition ou d'assemblage d'un
  explosif ou d'une charge nucléaire.
- Français soigné, phrases complètes, sobre : ni superlatifs publicitaires (« redoutable », « légendaire », « emblématique »),
  ni listes, ni titres, ni gras, ni jargon non expliqué, pas de tiret cadratin. Écris « environ », jamais « ~ ». Nombres : espace
  pour les milliers et virgule décimale en français. Anglais naturel, pas du mot à mot.
- Travaille dans `.lots/armes/t-NN/` pour tes fichiers temporaires et supprime-le à la fin. Ne touche à rien d'autre.
- Contrôle : `python -X utf8 tools/lots/armement_build.py --check`.

# Brief — pages constructeurs de Vol d'Histoire

Tu rédiges l'histoire sourcée de constructeurs aéronautiques pour Vol d'Histoire, une encyclopédie bilingue (français/anglais) de l'aviation militaire depuis 1945. Ton message de mission te donne les **codes** à traiter. `liste.txt` (même dossier) donne pour chaque code : rang, code, nom, pays, appareils du catalogue avec l'année du premier vol.

## À produire : un fichier `tools/lots/constructeurs/<CODE>.json` par constructeur (UTF-8)

```json
{
  "code": "DAS",
  "founded": 1929,
  "ended": null,
  "place": {"fr": "Saint-Cloud, France", "en": "Saint-Cloud, France"},
  "fate": {"fr": "Toujours en activité, société cotée contrôlée par la famille Dassault.", "en": "..."},
  "history": {"fr": "Markdown, 2 à 3 paragraphes", "en": "..."},
  "sources": ["https://...", "https://..."],
  "note": "divergences entre sources, doutes ; vide sinon"
}
```

- `founded` : année de création de l'entreprise (ou du bureau d'études) qui porte CE nom ou de son ancêtre direct ; `ended` : année où elle disparaît (fusion, rachat, faillite, changement de nom), `null` si elle existe encore. L'histoire explique le choix si la date est ambiguë.
- `place` : siège ou site principal, ville et pays d'aujourd'hui.
- `fate` : une phrase, ce qu'elle est devenue (150 caractères au plus).
- `history` : 130 à 220 mots par langue. D'où vient l'entreprise, ses grandes étapes, ce qui la distingue dans l'aviation MILITAIRE depuis 1945, comment elle finit ou ce qu'elle fait aujourd'hui.

## Règles

- **Recherche externe obligatoire** : au moins deux sources réellement ouvertes par constructeur (site officiel ou historique, Wikipédia EN/FR, Encyclopædia Britannica, musées, FlightGlobal, presse de référence). N'indique que des URL que tu as consultées et qui disent ce que tu écris.
- **N'invente rien.** Toute date, tout nombre, toute opération de fusion vient d'une source citée. Si les sources divergent, dis-le dans `note` et reste prudent dans le texte.
- Un appareil cité dans l'histoire doit être un vrai produit de ce constructeur ; écris son nom comme dans `liste.txt` s'il y figure. N'énumère pas la liste : trois à six appareils bien choisis suffisent, la page affiche déjà la frise complète.
- Le catalogue attribue un avion au constructeur de son PREMIER VOL (ex. le F-16 est chez General Dynamics, pas Lockheed Martin). Ne contredis pas cette règle : si un avion a changé de maison, dis-le.
- Français soigné, phrases complètes, sobre : ni superlatifs publicitaires (« légendaire », « emblématique », « incontournable »), ni listes à puces, ni titres, ni jargon non expliqué. Guillemets « » en français, " " en anglais. Anglais naturel, pas du mot à mot. Pas de tiret cadratin en incise à répétition.
- N'écris que dans `tools/lots/constructeurs/<CODE>.json`. Aucune autre modification du dépôt, aucune commande git.
- Vérifie chaque fichier : `python -X utf8 -c "import json;json.load(open(r'<fichier>',encoding='utf-8'))"`.

Compte rendu final court : codes faits, divergences ou doutes, rien d'autre.

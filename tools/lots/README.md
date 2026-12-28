# tools/lots — chaîne de contenu

Outils Python qui produisent les fiches et les fichiers SQL « générés » de
`backend/db_backup/`. Ils sont versionnés ici pour que ces fichiers restent
régénérables et relisibles en revue.

## Ce qui est versionné, ce qui ne l'est pas

| Emplacement | Contenu | Git |
|---|---|---|
| `tools/lots/*.py`, `valider.sh` | générateurs et contrôles | oui |
| `tools/lots/conflits/<slug>.json` | sources des 61 pages de conflit | oui |
| `tools/lots/conflits/<slug>.api.json` | réponse de `/api/wars/<slug>` (appareils rattachés) | oui |
| `tools/lots/conflits/BRIEF*.md` | consignes de recherche | oui |
| `tools/lots/operateurs/<slug>.json` | pays utilisateurs d'une fiche, preuve et source par pays | oui |
| `tools/lots/operateurs/pays.json`, `aucun.json` | codes admis ; avions sans utilisateur connu et pourquoi | oui |
| `.lots/json`, `.lots/photos`, `.lots/review`, `.lots/specs7`, `.lots/wiki`, `.lots/operateurs`, `.lots/valid` | données de travail volumineuses, journaux, caches | non |

Les outils lisent les données de travail dans `.lots/` à la racine du dépôt
(`RACINE` dans chaque script) et écrivent dans `backend/`.

## Fichiers générés

| Fichier | Générateur | Sources |
|---|---|---|
| `backend/db_backup/zz_conflits.sql` | `conflits_build.py` | `tools/lots/conflits/*.json` |
| `backend/db_backup/zz_specs_strate7.sql` | `specs7_build.py` | `.lots/specs7/` (hors git) |
| `backend/db_backup/zz_constructeurs.sql` | `constructeurs_build.py` | `tools/lots/constructeurs/*.json` |
| `backend/db_backup/zz_armement.sql` | `armement_build.py` | `tools/lots/armement/*.json` |
| `backend/db_backup/zz_operateurs.sql` | `operateurs_build.py` | `tools/lots/operateurs/*.json` |
| `backend/db_backup/<fiche>.sql` | `gen_fiche.py` | `.lots/json/<slug>.json` (hors git) |

Ne jamais éditer ces fichiers à la main : corriger la source puis régénérer.
La CI régénère `zz_conflits.sql`, `zz_constructeurs.sql`, `zz_armement.sql` et `zz_operateurs.sql`, et échoue s'ils diffèrent des versions committées.

Les armes d'un avion ne sont **jamais** dans sa fiche : `gen_fiche.py` les range dans
`tools/lots/armement/liaisons.json`, puis `armement_build.py` régénère `zz_armement.sql`.

## Commandes courantes

```bash
python -X utf8 tools/lots/conflits_build.py --check   # valide les JSON sans écrire
python -X utf8 tools/lots/conflits_build.py           # régénère zz_conflits.sql
python -X utf8 tools/lots/constructeurs_build.py      # régénère zz_constructeurs.sql (--check : valide seulement)
python -X utf8 tools/lots/armement_photos.py chercher  # candidates Wikimedia Commons (standards en tête du script)
python -X utf8 tools/lots/armement_photos.py apercus   # aperçus et planches à relire, dans .lots/armes/photos/
node scripts/weapon-photos.js                          # recadre les photos retenues -> frontend/assets/weapons/ + photos.json
python -X utf8 tools/lots/armement_build.py          # régénère zz_armement.sql (--check : valide seulement)
python -X utf8 tools/lots/operateurs_dossiers.py dossiers   # un dossier de preuves par fiche, dans .lots/operateurs/
python -X utf8 tools/lots/operateurs_dossiers.py compiler .lots/operateurs/lots/*.txt  # contrôle les lots (--ecrire : fiches JSON)
python -X utf8 tools/lots/operateurs_pays.py         # déclare les pays cités qui manquent (db.sql, 001, alpha3.js, drapeaux)
python -X utf8 tools/lots/operateurs_build.py        # régénère zz_operateurs.sql (--check ; --preuves : recherche chaque extrait dans .lots/)
python -X utf8 tools/lots/conflits_retirer.py <spec.json>
python -X utf8 tools/lots/conflits_completer.py <fix.json> <lot> "<raison>"
python -I tools/lots/gen_fiche.py --check <slug>
python -I tools/lots/corriger.py <corrections.json> "<commentaire>" --check
python -I tools/lots/corriger.py <corrections.json> "<commentaire>"
bash tools/lots/valider.sh                            # installation neuve vs migration (PostgreSQL local)
```

## Corriger le récit d'une fiche publiée

`corriger.py` applique une liste de corrections (récit complet réécrit, ou
remplacements `old` → `new`) à la fois dans la fiche `db_backup/<slug>.sql`,
dans sa source `.lots/json/<slug>.json` quand elle existe, et dans un bloc
gardé ajouté avant le `COMMIT` final de `001_mise_a_niveau.sql`. Il refuse
tout le lot, sans rien écrire, si un `old` est absent ou ambigu, si un `old`
subsiste dans le texte final (le rejeu réécrirait la ligne), si la trame des
titres est rompue, ou si le rejeu d'un `replace()` antérieur de `001`
modifierait le nouveau texte. Le format est décrit en tête du script. Après
écriture : `valider.sh`, puis un second passage de `001` sur la base de
migration doit écrire 0 ligne.

Les repères textuels écrits dans `db.sql`, `001_mise_a_niveau.sql` et
`zz_backfill_relations.sql` citent encore l'ancien chemin `.lots/tools/…` :
ce sont des ancres que les outils recherchent, à ne pas modifier.

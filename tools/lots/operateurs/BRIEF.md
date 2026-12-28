# Brief — pays utilisateurs d'un avion (Vol d'Histoire)

Tu établis, pour chaque avion de ton lot, la liste des pays dont les forces l'ont réellement fait voler, avec une preuve par
pays. Encyclopédie bilingue (français/anglais) de l'aviation militaire depuis 1945. Date de référence : décembre 2026.

## Ce qui compte
- **Un pays compte** si ses forces armées, ou un service armé de l'État (garde-côtes, garde-frontières, gendarmerie, police), ont
  **reçu l'avion et l'ont mis en service**, neuf, d'occasion, prêté ou loué avec leurs propres équipages, ou capturé puis engagé.
- **Ne compte pas** : commande non livrée, intention d'achat, acheteur potentiel, contrat annulé ; exemplaire capturé ou acquis
  pour essais, évaluation ou rôle d'adversaire ; compagnie aérienne, société privée, agence ou protection civile (NASA, sécurité civile, EMERCOM…), ONU ; pièce de musée
  ou cellule d'instruction au sol ; pays constructeur qui ne s'en est pas servi ; force étrangère de passage.
- Une livraison commencée suffit (premier avion remis au pays), même s'il est encore à l'entraînement chez le constructeur.

## Quel État
- Codes admis : `tools/lots/operateurs/pays.json`. Aucun autre.
- Un État qui a changé de nom ou de régime reste une seule ligne, sous son nom actuel : URSS → `RUS` (note « Union soviétique
  jusqu'en 1991 »), Zaïre → `COD`, Rhodésie → `ZWE`, République arabe unie → `EGY`, Haute-Volta → `BFA`, Ceylan → `LKA`, Yémen du
  Nord → `YEM`, RFA → `DEU`, Cambodge/République khmère → `KHM`, Kampuchéa → `KHM`.
- Un État disparu garde sa ligne : `DDR` (Allemagne de l'Est), `CSK`, `YUG`, `VNS` (Sud-Vietnam), `YMD` (Yémen du Sud). Ses
  successeurs (`CZE`, `SVK`, `SRB`, `HRV`, `DEU`…) ont la leur s'ils ont repris l'avion en service.
- Entité non reconnue ou groupe armé (Biafra, Katanga, Transnistrie, Hezbollah…) : pas de ligne, à citer dans `ecartes`.

## Quelle version
- Fiche générale (« MiG-21 », « F-16 Fighting Falcon », « Rafale ») : utilisateurs de **toutes** les versions, y compris celles qui ont
  leur propre fiche.
- Fiche d'une version (« F-16I Sufa », « Il-20 », « F-5E Tiger II » s'il existe aussi un « F-5 ») : utilisateurs de **cette version**
  seulement. Le résumé et la ligne « fiches voisines » du dossier disent de quoi parle la fiche. L'article, le registre et
  l'annuaire couvrent souvent toute la famille : trie.
- Une copie ou un dérivé qui a une autre désignation (J-7 pour le MiG-21, C-27J pour le G.222) ne compte pas ; une production sous
  licence de même désignation compte.

## Le dossier d'une fiche : `.lots/operateurs/dossiers/<slug>.txt`
Tout y est déjà réuni, chaque ligne avec son repère. Rien à télécharger, pas d'article complet à lire en principe.
- `W123` : ligne 123 de l'article Wikipédia (encadré, introduction, section des utilisateurs, phrases référencées trouvées ailleurs).
  `[réf …]` signale une référence. L'article complet, si besoin : `.lots/specs7/raw/`, numéro de ligne = repère + 1.
- `L1.45` : ligne 45 de la 1re liste détaillée d'utilisateurs.
- `S123` : livraison entre pays, registre du SIPRI depuis 1950 (pays, commande, nombre, désignation, **années de livraison**, remarques).
  Preuve solide. N'y figurent pas les avions qu'un pays construit pour lui-même. Lis la remarque : prêt, usage civil, police,
  évaluation, avion présidentiel… et la désignation : ce n'est pas toujours la bonne version ni le bon avion.
- `F123` : annuaire FlightGlobal 2020, avions en ligne fin 2019. Preuve d'usage militaire à cette date, sans année d'entrée.

## Sortie : un seul fichier texte, `.lots/operateurs/lots/<n° de lot>.txt`
```
= antonov-an-24
POL | r | 1966-1977 | S1635+W209
COD | r | - | W185
RUS | s | 1962- | W168+W13
KHM | r | 1988- | https://exemple.org/page | extrait copié de la page, 15 à 200 caractères | Garde côtière seulement // Coast Guard only
YEM | r | 1981- | S3588 | Yémen du Nord jusqu'en 1990 // North Yemen until 1990
x Canada | un avion prêté pour essais (1956-1957)
! Remarque utile à la relecture, une ligne, rarement
= bell-x-1
AUCUN | avion de recherche, jamais livré à une unité
```
- Séparateur ` | ` avec ses espaces. `= <slug>` ouvre une fiche ; **chaque fiche du lot doit apparaître**.
- Statut : `s` en service (rien ne dit le retrait, ou une source récente le confirme), `r` retiré (stocké sans retour compris),
  `?` si les sources se contredisent ou si rien ne permet de trancher. Un avion des années 1950-1960 présent dans aucune source récente est `r`.
- Années `début-fin` d'entrée et de sortie de service **dans ce pays**, vides si inconnues (`-`, `1966-`, `-1977`). Année de livraison
  admise pour le début, jamais l'année de commande. Première livraison = la plus ancienne des lignes S du pays pour cet avion.
  **Chaque année écrite doit se lire dans un des repères cités** : le contrôle la refuse sinon. Pas de fin pour `s`.
  Une année manquante se cherche dans tout le dossier (encadré, introduction, phrases référencées, S) avant d'être laissée vide.
- Repères joints par `+`. Il faut au moins **une preuve solide** par pays : ligne W ou L avec `[réf …]`, S, F, ou une page externe.
  Le premier repère solide devient la source affichée. L'encadré sans référence peut fournir l'année, pas la preuve.
- Pays constructeur : pas de ligne S ; prends une phrase référencée de l'article qui dit que ses forces l'ont utilisé.
- Note : seulement si la ligne serait trompeuse sans elle, 80 caractères au plus, sans point final, `français // English`.
  « Union soviétique jusqu'en 1991 » et « Rhodésie jusqu'en 1980 » sont ajoutées toutes seules.
- `x` : pays cité dans le dossier mais qui ne compte pas, et pourquoi (nom français). Inutile pour les usages purement civils.
- `AUCUN` : prototype, démonstrateur, projet, avion de recherche ou purement civil, jamais mis en service par une force armée. Des essais
  par l'armée de l'air du pays constructeur ne sont pas une mise en service. Un avion d'essais opérationnels affecté à une unité, si.

## Méthode
1. Lis les dossiers du lot par paquets (`cat` de plusieurs fichiers à la fois). Décide pays par pays.
2. Contrôle : `python -X utf8 tools/lots/operateurs_dossiers.py compiler .lots/operateurs/lots/<n>.txt`. Il liste les problèmes et les
   pays « sans preuve solide ». Corrige.
3. Pour les pays sans preuve solide qui restent : cherche d'abord dans l'article complet, puis **une recherche WebSearch par fiche au plus**
   (mode `standard`), qui regroupe ces pays. N'écris une page externe que si tu as vu l'extrait dans le résultat ou en ouvrant la page.
   Bonnes sources : armées, ministères, constructeurs, musées, presse spécialisée, encyclopédies, bibliothèques. Jamais Wikipédia dans une
   autre langue, forum, jeu vidéo, maquettisme, réseau social, wiki de fans. Rien trouvé : laisse la ligne avec son repère W ; elle sera
   mise de côté « à confirmer », c'est normal.
4. Relis les cas risqués : commande non livrée, « potential operators », évaluation, société privée, version d'une autre fiche.

**N'invente rien.** Aucune donnée personnelle ni nom de projet dans les requêtes. Ne touche à aucun autre fichier que celui de ton lot.
Rends un compte rendu de huit lignes au plus : nombre de fiches et de pays, lignes laissées sans preuve, cas douteux à trancher.

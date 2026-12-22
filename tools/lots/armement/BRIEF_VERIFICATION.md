# Brief — vérifier un texte d'arme contre sa source

Entrée : `.lots/armes/verif-N.json`. Ces textes ont été écrits à partir de résumés de recherche. Pour chaque arme :
1. Ouvre vraiment la page citée (WebFetch ; au besoin une autre bonne source : constructeur, musée, armée, encyclopédie,
   presse spécialisée ; jamais forum, jeu vidéo, maquettisme ou réseau social).
2. Compare chaque fait, date et chiffre du texte français et anglais, et des `chiffres`.
3. Rends l'arme dans `.lots/armes/verifie-N.json` :
   `{"name", "verdict": "confirme" | "corrige" | "sans_page", "history": {"fr","en"} | null, "chiffres": {…}, "sources": [URL réellement ouvertes], "raison": "…"}`
   - `confirme` : tout est dans la page ouverte ; recopie `history` et `chiffres` tels quels.
   - `corrige` : retire ou rectifie ce que la source ne dit pas (55 à 120 mots par langue, même ton ; règles de `BRIEF.md`).
   - `sans_page` : aucune bonne source ouverte ne permet 55 mots vrais : `history: null`, et les chiffres non prouvés à null.
Écris au fur et à mesure. Ne touche à aucun autre fichier. Aucune donnée personnelle ni nom de projet dans les requêtes.

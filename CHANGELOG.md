# Changelog

Toutes les modifications notables de Vol d'Histoire sont consignées dans ce fichier.

Le format s'appuie sur [Keep a Changelog](https://keepachangelog.com/fr/1.1.0/), et ce projet adhère au
[versionnage sémantique](https://semver.org/lang/fr/).

## [Unreleased]

## [4.43.1] - 2026-12-28

### Fixed

- « En service » ou « Retiré » : le statut suit maintenant la même règle pour tous. Un avion est en service tant
  qu'une armée ou un organisme public le fait encore voler, où que ce soit dans le monde. Trente avions
  repassent « En service », comme le Jaguar en Inde, le Mirage III au Pakistan ou le MiG-23 en Corée du Nord.
- Le T-1 Jayhawk, le Buffalo, le Fantrainer et le Yak-18 sont indiqués retirés, et le B-250 en développement
  tant qu'aucune livraison n'est confirmée.
- Pays utilisateurs : huit lignes corrigées, dont le Nomad philippin, retiré en décembre 2026, et le Pucará
  argentin. Les textes de huit avions, dont l'Orao et le J-8, sont mis à jour.

## [4.43.0] - 2026-12-28

### Added

- Pays utilisateurs : la fiche nomme les pays qui ont fait voler l'avion, avec leur drapeau, leurs années de
  service et les sources. La liste couvre 692 avions et 175 pays, d'aujourd'hui ou disparus ; les autres fiches
  sont surtout des prototypes qu'aucune armée n'a reçus.

### Changed

- Une seule fiche par avion : quinze fiches racontaient le même appareil vu d'un seul pays (« MiG-29 Allemand »,
  « Tornado Italien »…). Leur histoire rejoint la fiche générale, qui nomme maintenant tous ses utilisateurs.
  Les anciennes adresses y mènent, et vos favoris ont suivi.

### Fixed

- La recherche du hangar trouve un avion même sans son tiret ni ses accents : « F16 », « mig21 », « B52 » ou
  « Algerie » donnent enfin des résultats, et la liste reste juste pendant la frappe.
- Huit fiches remises à jour : l'AT-3, l'An-22, le CT-114 Tutor des Snowbirds, le KZO et l'Apoena sont
  indiqués retirés, le Tejas Mk1A en développement tant qu'aucun n'est livré. Le Crusader français retrouve
  ses 42 exemplaires, au lieu des 1 261 de toute la famille, et le Patroller l'ordre réel de ses commandes.
- Site en anglais : plusieurs textes restaient en français, comme « Partager » et l'année du premier vol sur les
  fiches, « 4e Gén » et les filtres du hangar, ou les pays et descriptions de vos favoris. Ils suivent maintenant
  la langue choisie.
- Avec une connexion lente, le hangar et les favoris n'affichent plus de codes comme « hangar.results » à la
  place des textes.
- La première génération s'écrit « 1re génération » dans le hangar et sur les fiches, au lieu de « 1e ».

## [4.42.0] - 2026-12-23

### Added

- Les armes ont leur photo : l'arme seule, au musée ou sur son support, dans la liste et en tête de sa page.
  Auteurs et licences figurent sous chaque image et dans les crédits photo.

## [4.41.0] - 2026-12-22

### Added

- Pages constructeurs : 64 maisons, de Dassault à Mikoyan, avec leur histoire, leurs modèles décennie par
  décennie et leurs chiffres. Le nom du constructeur mène à sa page depuis chaque fiche.
- Pages armement : canons, missiles, bombes et roquettes ont chacun leur page, avec leur histoire, leurs
  chiffres et tous les avions qui les ont portés. Le nom de l'arme y mène depuis chaque fiche.
- Dans les récits, les termes techniques (post-combustion, aile delta, supercroisière…) sont soulignés :
  un toucher ou un survol ouvre leur définition.
- L'altitude maximale de chaque appareil se lit sur une échelle en mètres, à côté de l'Everest et d'un
  avion de ligne.
- En bas de fiche, l'appareil suivant de la lignée s'ouvre d'un geste : sa photo grandit jusqu'à la
  nouvelle page.
- Le comparateur montre aussi le Mach, le plafond, la poussée, les dimensions et la production, avec les
  profils de capacités superposés.
- Une fiche partagée sur un réseau social s'annonce par une vraie carte : photo, nom, pays et année.

### Changed

- L'armement de tous les avions a été revérifié, source à l'appui : les armes jamais montées ont été
  retirées, les oubliées ajoutées. Quand un avion en porte beaucoup, elles sont rangées par famille.
- Au défilement d'une fiche, la photo recule et s'assombrit doucement derrière le texte.

### Fixed

- Sur une connexion lente, une fiche n'affiche plus de textes techniques à la place des intitulés.

## [4.40.3] - 2026-12-22

### Changed

- La chronologie s'affiche beaucoup plus vite, surtout sur téléphone, et la page ne saute plus pendant
  son chargement.
- Après une mise à jour du site, les photos déjà vues ne sont plus retéléchargées.
- Sur l'accueil, les conflits très courts de la frise sont plus faciles à toucher du doigt.
- La politique de confidentialité indique combien de temps les sauvegardes sont conservées : 30 jours au plus.

### Fixed

- Vitesses maximales corrigées sur plusieurs fiches, dont le Rafale, le F-22, le F-35, le Su-57, le Su-24
  et le B-21, ainsi que des vitesses en Mach (Draken, Su-7, Tu-128…).
- Le conflit tchado-libyen a désormais une date de début : il apparaît dans la chronologie.
- Dans le hangar, « Précédent » et « Suivant » ne sont plus des liens sans destination en début et en fin
  de liste.
- Un message de contact mal rempli reçoit une explication au lieu d'une erreur du site.
- Deux textes trop pâles sont plus lisibles, et les lecteurs d'écran annoncent le même texte que celui
  affiché sur la mini-carte de la chronologie.

### Security

- Une même adresse ne peut plus recevoir qu'un code par minute, et cinq par jour.
- Le dernier administrateur du site ne peut plus perdre ses droits par erreur.

## [4.40.2] - 2026-12-20

### Changed

- La chronologie se lit mieux sur téléphone : chaque année est marquée d'un point sur la ligne du temps,
  son millésime sert de titre, et ses événements et appareils occupent toute la largeur de l'écran.
  Sur les petits écrans, les appareils s'affichent en liste avec leur nom complet.
- Sur tablette tenue en hauteur et sur téléphone tenu à l'horizontale, la chronologie défile désormais
  de haut en bas, comme sur téléphone.
- Sur ordinateur, les événements d'une même année sont tous reliés à leur date sur la frise.

### Fixed

- Sur les écrans peu hauts, le texte des événements ne déborde plus de leur carte.
- Les photos des appareils de la chronologie se chargent dans une taille adaptée, donc plus vite.

## [4.40.1] - 2026-12-20

### Added

- La fiche technique détaillée (vitesse maximale en Mach, carburant interne, points d'emport, soute à
  armement, radar, distance de convoyage) est désormais renseignée pour 107 appareils de plus, parmi
  lesquels le F-111B, le MiG-29K, le CP-140 Aurora, le Su-47 et le Xian JH-7.

## [4.40.0] - 2026-12-20

### Added

- 153 nouveaux appareils (983 au total) et cinq nouvelles nations : la Belgique, la Bulgarie, le
  Danemark, la Nouvelle-Zélande et la Thaïlande. On y trouve des avions d'entraînement du monde
  entier, des prototypes européens de l'après-guerre (Leduc 021, Avro Ashton, Supermarine Type 525),
  des avions de recherche et de transport américains, de l'hydravion géant Hughes H-4 Hercules au
  MC-130 Combat Talon des forces spéciales, et de nombreux drones de reconnaissance et de combat,
  des engins d'essai sans pilote des années 1950 (Lockheed X-7, North American X-10) aux drones
  d'aujourd'hui.
- Les pages de conflit comptent 26 engagements d'appareils de plus, chacun avec son rôle dans le conflit.
- La carte des nations de l'accueil et du hangar couvre désormais 40 pays.

## [4.39.0] - 2026-12-20

### Added

- Dans la chronologie, un clic sur une année ou sur un événement ouvre le tiroir de cette année : tous ses
  événements, les conflits en cours et la liste complète de ses appareils. Les flèches passent à l'année
  voisine.

### Changed

- La chronologie se parcourt désormais à l'horizontale, comme une vraie frise : on avance à la molette, en
  faisant glisser la frise à la souris ou avec les flèches du clavier. Chaque année a sa colonne, avec ses
  événements au-dessus de l'axe et ses appareils marquants en dessous.
- La page s'ouvre directement sur la frise : le titre, les chiffres clés et les filtres par nation et par
  type tiennent dans un bandeau au-dessus.
- Sous la frise, une mini-carte montre les huit décennies d'un coup d'œil : un trait par année, d'autant
  plus haut que l'année compte d'appareils, et l'année que l'on est en train de lire. Un clic sur la carte
  ou sur une décennie y mène directement.
- Les conflits s'affichent en bandes au bas de la frise, de leur première à leur dernière année ; chacune
  mène à la page du conflit.
- Sur téléphone, la frise reste verticale et la barre des décennies reste en haut de l'écran.

## [4.38.0] - 2026-12-18

### Changed

- Les titres des sections de la page d'accueil changent : « 80 ans d'aviation en chiffres. »,
  « Une histoire mondiale. », « L'aviation au fil des conflits. », « Des archives photographiques
  documentées. » et « L'histoire appartient à tous. ». Le graphique par décennie s'intitule
  « L'évolution au fil des décennies. ».
- La carte des nations se lit mieux : les pays se répartissent en cinq teintes, du bronze sombre à l'or
  pâle, de 1–2 fiches à plus de 100, et la légende indique la tranche de chaque teinte. Un pays qui ne
  compte que quelques appareils ne se confond plus avec un pays qui en compte une quinzaine. La même
  carte, dans le hangar, en profite aussi.
- Sous la carte de l'accueil, seul le nombre de nations reste affiché : les trois pays mis en avant
  disparaissent.

## [4.37.0] - 2026-12-15

### Changed

- Sur la page d'accueil, dans « Le catalogue en un coup d'œil », certaines cases se rejoignent désormais :
  le nombre d'avions au catalogue est relié par un pont à leur répartition par génération, et les
  constructeurs ne forment plus qu'une seule pièce avec la mise en service par décennie. La photo reste à part.

## [4.36.1] - 2026-12-08

### Security

- Après un changement d'adresse email, un code de réinitialisation envoyé à l'ancienne adresse ne permet
  plus d'accéder au compte.
- « Se déconnecter de tous les appareils », le changement et la réinitialisation du mot de passe coupent
  désormais toutes les sessions sans exception, même une session qui se renouvelait au même instant.
- Le blocage du compte après dix mots de passe erronés tient aussi face à des essais envoyés en même
  temps. La même règle s'applique quand les réglages demandent le mot de passe actuel.
- Les demandes de changement d'adresse email sont limitées à trois par quart d'heure et par compte : le
  site ne peut plus servir à envoyer des messages en série à des adresses inconnues.

### Fixed

- Une adresse de fiche anormalement longue ne ralentit plus le site.
- Un numéro de page démesuré dans le catalogue affiche un message d'erreur clair au lieu d'une erreur du
  serveur.

## [4.36.0] - 2026-12-07

### Changed

- Nouvelle page d'accueil. Une grande photo ouvre la page, avec deux accès directs : le catalogue et la
  chronologie. Suivent le catalogue en un coup d'œil (nombre de fiches, répartition par génération, par
  constructeur et par décennie de mise en service), un comparateur où l'on choisit deux avions pour
  confronter vitesse, rayon d'action, poussée, masse, plafond et nombre d'exemplaires, un mur de photos
  avec leurs auteurs, la carte des nations et une frise des conflits depuis 1945 : chaque barre ouvre la
  page du conflit.
- Les chiffres de l'accueil suivent le catalogue au lieu d'être écrits une fois pour toutes.
- Visite guidée : la deuxième étape présente désormais le bouton du catalogue.

### Removed

- L'appareil du jour, le quiz, la recherche placée en haut de l'accueil et les entrées par mission
  quittent la page d'accueil. La recherche et tous les filtres restent dans le hangar.

### Security

- Mise à jour du composant qui nettoie les textes avant leur affichage, après la publication d'une faille
  le concernant.

## [4.35.1] - 2026-12-01

### Changed

- Connexion : le bouton « Se connecter », comme ceux de l'inscription et du mot de passe oublié, est
  désormais doré et se repère d'un coup d'œil. Les onglets « Identification » et « Enregistrement »
  perdent leur icône, qui faisait doublon avec celle du formulaire.
- La chronologie et la liste des cookies de la politique de confidentialité s'affichent dans une police
  à chasse fixe plus nette ; « Partager », sur la fiche d'un appareil, reprend la police du site.

### Fixed

- Fiche d'un appareil : sur grand écran, le sommaire s'aligne sur le reste de la page au lieu de coller
  au bord de l'écran ; sur téléphone, les sections ne touchent plus les bords.
- Chronologie, sur téléphone : « Continuer la lecture » tient sur une ligne et ne touche plus les
  chiffres placés au-dessus.

## [4.35.0] - 2026-11-29

### Changed

- 42 fiches encore rédigées en style de notes sont réécrites en récit complet, à partir de
  sources vérifiées : F-16, F-4, MiG-21, MiG-23, MiG-25, MiG-29, Mirage 2000 et F1, Tornado,
  Gripen, Viggen, B-1, B-2, Sea Harrier, Su-25, ainsi que les fiches propres à l'Inde, Israël,
  le Japon, le Brésil et l'Italie. Toutes les fiches se terminent désormais par « Place dans
  l'histoire ».
- Dans 338 autres fiches, le texte est plus sobre : les phrases de morale en fin de récit, les
  formules creuses (« incarne », « ouvre la voie », « véritable »…) et les répétitions de chiffres
  laissent place aux faits. Les mentions qui vieillissaient (« depuis vingt ans », « à ce jour »)
  portent maintenant une date.
- En anglais, les grands nombres s'écrivent en chiffres (« 1,948 built »).
- Quatre résumés de fiche sont plus exacts (Tucano, Mirage IIICJ Shahak, X-2, Rafale indien).

### Added

- Quatorze engagements de plus sur les pages de conflit, chacun raconté sur la fiche de l'appareil :
  les F-16 et les Mirage 2000 ukrainiens face à l'invasion russe, les F-16 turcs contre le PKK, les
  Mirage 2000, Su-30MKI et Jaguar indiens dans le conflit de 2025, les MiG-29 indiens à Kargil, les
  Jaguar au-dessus du Sri Lanka, les Tornado saoudiens au Yémen, les Tornado italiens en Afghanistan,
  les AMX italiens contre l'État islamique, le B-2 en Libye en 2017, les Tucano contre les FARC et
  les Super Tucano burkinabè au Sahel.

### Fixed

- Les fiches réécrites corrigent de nombreuses erreurs : l'accord « Kennedy-Eshkol » qui n'a
  jamais existé (F-4E Kurnass, Kfir), le Sir Galahad attribué au MB-339 (ce sont des Skyhawk), la
  destination des Mirage IIICJ revendus (l'Argentine, pas le Chili), le montant du contrat du
  Su-30MKI, les armes du Mirage 2000 indien à Kargil, ou encore le Sea Harrier présenté comme
  toujours en service en Inde (retiré en 2016).
- Le X-13 Vertijet ne parle plus d'un « pilote de ligne », et le D-21 n'est plus présenté comme
  le drone le plus rapide jamais construit.
- Les F-4 Phantom II, F-5 et Kfir sont indiqués en service : la Turquie, la Grèce, la Suisse, le
  Brésil et le Sri Lanka les font encore voler.
- Dates et chiffres vérifiés sur 21 fiches, dont le premier vol du MiG-21 (Ye-4, 16 juin 1955), du
  F-15J, du Nesher, du Kfir, du F-104S et du Tornado italiens, la mise en service du F-16, le nombre
  de pays utilisateurs du MiG-21 et du MiG-29, et le nombre de F-5 modernisés par le Brésil.

## [4.34.1] - 2026-11-29

### Fixed

- Les récits du Noratlas et du Griffon nomment la SNCAN, qui les a fait voler en 1949 et en 1955,
  et non Nord Aviation, nom qu'elle ne prend qu'en 1958.
- Les Piaggio P.148, P.149 et P.166 sont attribués à Piaggio, et non à Piaggio Aero, société
  créée en 1998.

## [4.34.0] - 2026-11-29

### Added

- 97 nouveaux appareils (830 au total) et une nouvelle nation, la Serbie : prototypes français et
  britanniques des années 1950, appareils soviétiques méconnus, aviation chinoise, industries
  émergentes (Iran, Turquie, Pakistan, Inde, Afrique du Sud, Serbie), renseignement et haute
  altitude, aéronavale de la guerre froide, drones récents, démonstrateurs américains.
- Les pages de conflit présentent 25 appareils de plus, chacun avec son rôle dans le conflit.

### Changed

- Les avions français et italiens affichent eux aussi le constructeur de leur premier vol : le
  Vautour II et le Trident sont de la SNCASO, le Noratlas et le Griffon de la SNCAN, les MB-326,
  MB-339 et M-346 d'Aermacchi, le C-27J d'Alenia, le G.91Y et le F-104S de Fiat.

## [4.33.0] - 2026-11-27

### Changed

- Supprimer un favori, une fiche, la sélection du comparateur, un utilisateur ou ses sessions se
  confirme désormais sur place : la poubelle s'ouvre, le bouton s'élargit et propose ✓ pour
  confirmer et ✗ pour garder. « Garder » est choisi par défaut, pour qu'un double appui ne supprime
  rien par erreur.
- La suppression de votre compte ne passe plus par une fenêtre du navigateur : tapez « SUPPRIMER »
  sous votre mot de passe, puis confirmez sur le bouton.
- Sur la page Favoris, la touche Suppr d'une carte sélectionnée au clavier propose de la retirer.
- Chaque appareil affiche le constructeur de son premier vol : le F-14 est de Grumman, le F-16 de
  General Dynamics, le SR-71 de Lockheed, le Phantom II de McDonnell Douglas.
- Fiches mises à jour : MiG-21 indiens retirés en septembre 2025, AMX italiens retirés en avril
  2024, Mirage 5 toujours en service au Pakistan, Gripen commandé par la Colombie.

### Fixed

- Les dates des fiches (premier vol, mise en service) s'affichaient un jour trop tôt pour les
  visiteurs d'Amérique, et une date connue seulement à l'année pouvait y devenir le 31 décembre de
  l'année précédente.
- Sur Safari, un clic sur la poubelle d'un utilisateur, dans les paramètres, pouvait rester sans
  effet.
- Sur téléphone, « Comparer » et « PDF » ne sont plus coupés quand le cœur d'un favori demande
  confirmation, et « Se déconnecter de tous les appareils » ne déborde plus de sa carte.
- La barre du comparateur ne coupe plus « Copier le lien » et « Effacer » quand on demande
  d'effacer la sélection.

## [4.32.0] - 2026-11-26

### Changed

- Sur la page d'un conflit, les dates clés défilent désormais en cartes, avec la photo de l'appareil
  concerné : faites-les glisser au doigt, à la souris ou au pavé tactile, ou passez de l'une à
  l'autre au clavier. L'année de la date au centre s'affiche en grand au-dessus et ses chiffres
  défilent quand elle change.

## [4.31.0] - 2026-11-26

### Added

- Installé sur un téléphone, le site propose désormais des raccourcis vers le hangar, la frise et
  les favoris, s'affiche en anglais si votre appareil l'est, et montre des aperçus avant
  l'installation.

### Changed

- 64 fiches de l'ancien catalogue, dont les récits étaient les plus courts, ont été entièrement
  réécrites en français et en anglais à partir de sources vérifiées : genèse, conception, carrière
  et place dans l'histoire.
- La typographie française est soignée partout : apostrophes et guillemets « » typographiques,
  espaces insécables avant les signes doubles, titres à la française.
- Les pages se chargent plus vite : photos allégées dans les grilles, pages légales et page de
  contact plus légères, outils d'administration chargés seulement pour les comptes concernés.
- Les fiches et les pages en anglais arrivent complètes dès le premier affichage (récit, appareils
  liés, textes de l'interface), ce qui les rend aussi mieux lisibles par les moteurs de recherche.
- Les pages légales ont été revues : identité complète de l'hébergeur, âge minimum précisé dans les
  conditions d'utilisation, liste complète de ce que le site enregistre dans votre navigateur. Si
  l'usage des cookies change, le bandeau vous redemande votre choix.

### Fixed

- La fiche du Su-35 ne mentionne plus de « F-15 ukrainiens » imaginaires ; ses pertes et ses
  exportations sont désormais sourcées.
- La case « Se souvenir de moi » garde enfin votre session ouverte d'une visite à l'autre.
- Une recherche transmise dans l'adresse du hangar filtre bien les appareils.
- Navigation au clavier : le focus reste toujours visible, n'est plus caché sous l'en-tête, un lien
  permet de sauter directement au contenu, et Échap referme le menu en rendant la main au bouton.
- Lecteurs d'écran : le bouton d'export PDF est nommé sur mobile, le comparateur annonce chaque
  valeur et la meilleure, et les filtres sont présentés comme des panneaux.
- Sur mobile, cinq petits contrôles offrent désormais une zone d'appui suffisante, sans changer
  d'apparence.
- Les indices animés s'arrêtent après trois cycles.

### Security

- Supprimer son compte demande désormais de confirmer son mot de passe actuel.
- Si un jeton de session volé est réutilisé, toutes les sessions du compte sont fermées, y compris
  celles déjà ouvertes.
- Les demandes de code par email répondent dans le même délai que l'adresse ait un compte ou non.
- L'email d'activation ne reprend plus le nom saisi à l'inscription.

## [4.30.0] - 2026-11-23

### Added

- Sur la fiche d'un appareil, chaque conflit dit désormais ce que cet appareil y a fait et dans quel
  camp, au lieu d'une description générale du conflit.
- Dans la chronologie, chaque conflit s'ouvre sur ses dates clés, de l'entrée en guerre au
  cessez-le-feu, avec un lien vers sa page.

### Security

- Mise à jour de la bibliothèque qui filtre les textes affichés sur le site.

## [4.29.0] - 2026-11-23

### Added

- Les 61 conflits du catalogue ont désormais leur page complète, de la guerre de Corée à la guerre
  Iran-Israël en passant par la guerre froide : l'issue du conflit, son contexte, le récit de la
  guerre aérienne, ses dates clés et, pour chaque camp, ce que chaque appareil y a réellement fait,
  avec les sources.
- Les dates clés d'un conflit se parcourent en onglets ; chacune s'ouvre sur un grand panneau avec
  la photo de l'appareil concerné.
- La page des crédits photo se parcourt mieux : recherche par appareil, auteur ou licence, filtre par
  famille de licence et compteur de résultats.
- Hors connexion, la page d'attente montre ce que vous pouvez encore lire : les fiches, les conflits
  et les pages déjà consultées sur cet appareil, et elle signale le retour du réseau.

### Changed

- Les fiches racontent désormais chaque conflit auquel l'appareil est rattaché.
- Les rattachements d'appareils aux conflits ont été revus un par un : ceux qu'aucune source ne
  confirmait ont été retirés.
- Sur l'accueil, la photo de l'appareil du jour s'affiche plus vite.

### Fixed

- Plusieurs fiches corrigées d'après les sources, notamment le Kfir, le F-15I Ra'am, le Mirage IIICJ
  Shahak, le F-15 Eagle, le F-16I Soufa, le Tornado italien, le F-14 Tomcat, le Dornier Do 28 et le
  HA-200 Saeta.
- Les icônes des titres des pages légales ne disparaissent plus au changement de langue.

## [4.28.0] - 2026-11-22

### Added

- La fiche technique de chaque appareil s'enrichit :
  - vitesse maximale en Mach, supercroisière, distance de convoyage et carburant interne ;
  - un groupe « Emport et systèmes » : nombre de points d'emport, soute interne et modèle de radar ;
  - un groupe « Rapports » : charge alaire et rapport poussée/poids, calculés à la masse maximale au
    décollage ;
  - la poussée totale des multimoteurs et la charge emportable.
- La vitesse maximale et la distance franchissable figurent aussi dans les performances de la fiche
  technique.

### Changed

- Sur les multimoteurs, la poussée indiquée précise qu'elle s'entend par moteur.

### Fixed

- L'avis « Nouvelle version disponible » s'affiche de nouveau sur une seule ligne sur ordinateur, au
  lieu d'être écrasé.
- La poussée du Tu-95, qui affichait en réalité la puissance de ses turbopropulseurs, est retirée.

## [4.27.0] - 2026-11-21

### Added

- Une erreur sur une fiche ? Le lien « Signalez-la », en bas de chaque fiche, ouvre le formulaire de
  contact avec l'appareil déjà indiqué, et votre message nous arrive avec le lien de la fiche.
- Le formulaire de contact se remplit plus vite : le sujet se choisit d'un clic, le délai de réponse
  s'affiche selon le sujet, un compteur montre la longueur du message, et l'adresse e-mail se copie
  d'un geste.

### Changed

- La page contact est repensée : un seul champ pour le nom, facultatif, et le formulaire à côté des
  autres moyens de nous écrire.
- Sur les fiches d'appareil :
  - la fiche technique se lit en trois groupes (cellule, performances, motorisation), bien plus
    courte sur téléphone ;
  - le profil de capacités rejoint les autres sections et le sommaire, et il figure dans l'export
    PDF ;
  - la génération s'affiche avec le pays, le constructeur et l'année ;
  - sur téléphone, les boutons favori, comparer et PDF tiennent sur une seule ligne.
- Les en-têtes du hangar, des favoris et des conflits sont plus compacts sur téléphone et tablette, et
  la petite ligne au-dessus des titres disparaît. Sur la page d'un conflit, ses dates s'affichent sous
  son nom.
- La barre de comparaison tient dans l'écran à toutes les tailles ; sur téléphone, elle passe sur
  deux lignes avec des boutons plus grands.
- De nouvelles icônes remplacent le bouclier, par exemple pour la mise en service d'un appareil ou
  l'onglet « Confidentialité » des paramètres.

### Fixed

- Les nombres d'une fiche s'écrivent partout de la même façon, selon la langue du site
  (« 2 336 km/h »).
- Un conflit d'une seule année n'affiche plus « 1999 – 1999 ».
- Les grands nombres de la page des conflits sont groupés (« 1 119 »).
- Sur la page d'un conflit, le dernier chevron du fil d'Ariane avait une taille et une couleur
  différentes des autres.

## [4.26.0] - 2026-11-21

### Added

- Les pages longues (fiches d'appareils, CGU, politique de confidentialité, mentions légales) ont un
  sommaire qui vous suit pendant la lecture : un filet pointillé désigne la partie en cours et un clic
  vous y emmène. Sur téléphone, il tient dans une barre en haut de l'écran.
- Les documents légaux s'ouvrent sur un en-tête clair : des onglets pour passer de l'un à l'autre, la
  version, la date de mise à jour, le temps de lecture, et un bouton pour les imprimer ou les
  enregistrer en PDF.
- Le pied de page affiche les chiffres du catalogue : appareils, nations et conflits.

### Changed

- Nouveau pied de page : il se découvre comme un rideau en fin de page, avec le nom du site en grand,
  et ne garde que les liens utiles.
- Les notifications s'empilent : la plus récente devant, les autres derrière ; survolez-les pour
  toutes les voir.
- La fenêtre des cookies est plus courte et plus claire : une ligne par usage, les détails repliés, et
  sur téléphone un panneau qui monte du bas de l'écran.
- Les interrupteurs des paramètres et des cookies s'étirent en glissant ; celui de « Réduire les
  animations » garde son mouvement même quand l'option est active.
- La page contact a un titre plus simple, « Nous écrire », et un en-tête centré.
- Le récit des fiches commence sans lettrine.

### Fixed

- Les cookies publicitaires, que le site n'utilise pas, ne s'affichent plus comme activés.
- Les pages légales indiquent leur vraie version et leur vraie date de mise à jour.

## [4.25.0] - 2026-11-20

### Added

- Une nouvelle page « page introuvable » : un avion écrit 404 dans le ciel, la recherche est déjà
  remplie avec les mots de l'adresse, et un tableau des départs vous propose quatre appareils à
  découvrir.
- Paramètres : « Ma collection » montre vos favoris en photos, leur répartition par décennie et par
  pays, et la dernière fiche que vous avez consultée.
- Paramètres : vous pouvez vous déconnecter d'un coup de tous les appareils où votre compte est
  ouvert.
- Paramètres : un onglet « Préférences » pour choisir la langue, réduire les animations sur tout le
  site et revoir la visite guidée.
- Comparateur : la photo de l'appareil que vous cochez rejoint la barre de comparaison, et la barre
  s'ouvre en fenêtre de comparaison.

### Changed

- Les paramètres ont été entièrement revus : un en-tête compact à votre nom, cinq onglets au lieu de
  six, des onglets en bandeau sur téléphone, et une barre « Modifications non enregistrées » pour
  enregistrer ou annuler.
- Hangar : quand vous changez de filtre ou de page, les cartes glissent vers leur nouvelle place au
  lieu de disparaître, et le chargement se transforme directement en cartes.
- Connexion : les étapes (connexion, inscription, code, mot de passe) s'enchaînent en douceur ; à
  l'inscription, « Se connecter » passe sous la question ; sur téléphone et tablette, le fond est
  celui des autres pages.
- Pour les administrateurs : recherche, filtre par rôle et rôle modifiable directement dans la liste
  des comptes.

### Fixed

- La page introuvable s'affiche correctement, textes et bandeau des cookies compris, même à une
  adresse à plusieurs niveaux.

## [4.24.0] - 2026-11-20

### Added

- Vous pouvez ajouter la recherche de Vol d'Histoire à votre navigateur et chercher un appareil
  directement depuis la barre d'adresse.
- Votre gestionnaire de mots de passe sait ouvrir directement la page où changer votre mot de passe.
- Les assistants d'intelligence artificielle disposent d'un sommaire du site (pages, conflits, liste
  des fiches) pour mieux le comprendre et le citer.
- Ce journal des modifications.

### Security

- Les chercheurs en sécurité trouvent plus facilement comment nous signaler une faille.

## [4.23.1] - 2026-11-20

### Fixed

- L'annonce « Nouvelle version disponible » tient sur une seule ligne sur ordinateur. Sur téléphone,
  elle est mieux disposée, avec un bouton « Recharger » plus facile à toucher, et reste lisible
  par-dessus la page.

## [4.23.0] - 2026-11-20

### Added

- Quand vous ouvrez une fiche depuis une carte, la photo de l'appareil s'agrandit jusqu'à la fiche ;
  au retour, elle reprend sa place (Chrome, Edge et Safari).
- Dans le hangar, la frise et vos favoris, les appareils glissent vers leur nouvelle place quand vous
  changez d'affichage, de filtre ou de tri.
- Sur une fiche, un clic sur la photo l'affiche en plein écran, avec son crédit.
- Les boutons d'enregistrement confirment d'une coche que tout s'est bien passé.
- Le quiz de l'accueil coche la bonne réponse et barre la mauvaise.

### Changed

- Effacer le comparateur ou supprimer une fiche demande une confirmation plus claire.

### Fixed

- Sur téléphone, la barre du comparateur débordait de l'écran ; elle passe sur deux lignes.

## [4.22.0] - 2026-11-19

### Added

- Un nouveau menu sur ordinateur : la page s'écarte pour le laisser apparaître.

### Changed

- Activer votre compte, retrouver votre mot de passe ou changer d'adresse email se fait avec un code à
  6 chiffres reçu par email, à saisir sur le site. À l'inscription, vous choisissez votre mot de passe
  après avoir reçu le code.
- Le récit du Mirage F1 raconte ses engagements au Sahara occidental, en Afrique australe et au Cenepa.

### Removed

- Les liens à cliquer dans les emails d'activation et de mot de passe oublié, remplacés par les codes.

### Fixed

- Roquettes corrigées sur une quarantaine d'appareils (calibre et modèle exacts).

## [4.21.0] - 2026-11-19

### Added

- Un nouveau menu sur téléphone et tablette.
- Un nouveau sélecteur de langue.
- Une visite guidée pour les nouveaux visiteurs.

### Changed

- Nouveau logo.

## [4.20.0] - 2026-11-18

### Added

- 120 nouveaux appareils (733 au total) : avions de recherche et à décollage vertical, démonstrateurs
  furtifs, drones, avions de renseignement et de transport officiel, écoles de pilotage, appareils de
  combat oubliés.

## [4.19.0] - 2026-11-18

### Added

- 59 nouveaux appareils (613 au total) : prototypes américains de la guerre froide, transports
  d'après-guerre, avions de commandement, écoles, patrouille maritime.
- La frise se filtre par nation et par type.
- Le hangar se filtre par décennie.

### Changed

- Nouvelle frise chronologique : une règle des années pour naviguer, les appareils marquants de chaque
  décennie et les conflits qui l'ont marquée.

## [4.18.0] - 2026-11-18

### Added

- Les chiffres défilent quand ils changent (compteurs, pagination, comparateur).
- Icônes animées : envoi du formulaire de contact, affichage du mot de passe, favori, comparaison, copie
  du lien.

### Changed

- Retirer un favori ou supprimer un élément se confirme sur place, sans fenêtre surgissante.
- Accueil, fiche, connexion et favoris retravaillés ; l'appareil du jour s'affiche en grande photo.
- L'export PDF d'une fiche donne un document sobre, facile à imprimer.

## [4.16.0] - 2026-11-17

### Changed

- Toutes les animations du site suivent les mêmes rythmes, plus fluides et sans rebond.

## [4.15.0] - 2026-11-17

### Added

- 120 nouveaux appareils (554 au total) et une nouvelle nation : les Émirats arabes unis.

## [4.14.2] - 2026-11-16

### Security

- Protection de votre compte renforcée, notamment à la connexion et à l'inscription.

## [4.14.1] - 2026-11-10

### Changed

- Nouvelles photos libres de droits pour plusieurs appareils.

### Fixed

- Rattachements de certains appareils aux conflits.

## [4.14.0] - 2026-11-10

### Added

- Vous pouvez télécharger toutes vos données personnelles depuis vos réglages.
- Une page recense l'auteur et la licence de chaque photo.
- Le site fonctionne en partie hors connexion et vous prévient quand une nouvelle version est prête.

### Changed

- Votre choix des cookies est daté et vous est redemandé tous les 6 mois ; textes légaux mis à jour.
- La version anglaise est mieux référencée par les moteurs de recherche.
- Plusieurs récits sont corrigés et sourcés.

### Fixed

- La modification d'une fiche par un administrateur pouvait effacer ses liens de filiation.

### Security

- Liens envoyés par email mieux protégés.

## [4.13.1] - 2026-11-09

### Fixed

- Plusieurs animations et indications visuelles (filtres sélectionnés, menus qui se ferment) ne
  s'affichaient plus.

## [4.13.0] - 2026-11-09

### Added

- Une page par conflit, avec les appareils qui y ont été engagés.
- Le hangar se filtre par conflit et par mission.
- 42 nouveaux conflits (61 au total) et des centaines d'appareils rattachés à leurs engagements.

### Changed

- La recherche trouve les appareils dès les premières lettres (« mira » trouve les Mirage).

## [4.12.2] - 2026-11-09

### Fixed

- L'icône pour afficher le mot de passe ne changeait plus ; des icônes manquaient sur cinq pages.

## [4.12.1] - 2026-11-09

### Fixed

- Sur la page de connexion, impossible de revenir à la connexion depuis l'inscription.

## [4.12.0] - 2026-11-09

### Added

- 51 nouveaux appareils (434 au total).

## [4.11.1] - 2026-11-09

### Security

- Changer d'email ou de mot de passe demande votre mot de passe actuel et ferme vos autres sessions.

## [4.11.0] - 2026-10-21

### Changed

- Le site s'adapte mieux aux téléphones et aux tablettes ; le menu mobile reprend celui de l'ordinateur.

## [4.10.0] - 2026-10-20

### Changed

- Nouvel accueil : recherche avec suggestions, exploration par génération, par mission et par nation.

### Fixed

- L'éphéméride de l'accueil ne s'affichait plus.

## [4.9.0] - 2026-09-08

### Added

- Chaque jour, un appareil et une éphéméride (« ce jour-là ») sur l'accueil.

### Changed

- Site plus rapide et plus accessible.

### Fixed

- Votre refus des cookies n'était pas respecté par l'outil de suivi des erreurs.

## [4.8.0] - 2026-09-07

### Added

- La fiche montre toute la lignée d'un appareil, de ses ancêtres à ses successeurs.
- Une carte du monde des nations qui ont conçu des avions.
- Le comparateur se partage par un lien.

## [4.7.0] - 2026-09-07

### Added

- 276 nouveaux appareils (383 au total) : chasseurs, bombardiers, transports, ravitailleurs, avions de
  surveillance, écoles de pilotage, drones et prototypes, de 31 nations.

## [4.4.5] - 2026-06-10 [YANKED]

### Changed

- Nouvelle transition entre les onglets de connexion et d'inscription, retirée par la suite.

## [4.4.4] - 2026-05-27

### Changed

- Animations harmonisées sur tout le site.

## [4.4.3] - 2026-05-27

### Changed

- Nouvelles transitions : menus, fenêtres, onglets et messages s'ouvrent et se ferment en douceur.

## [4.4.2] - 2026-05-14

### Changed

- Meilleure lisibilité des textes (contraste) sur l'ensemble du site.

## [4.4.1] - 2026-05-12

### Changed

- Photos plus légères, pages plus accessibles.

## [4.4.0] - 2026-05-12

### Changed

- Cartes de l'accueil retravaillées.

### Fixed

- Les liens de l'accueil vers l'anecdote et le quiz ne fonctionnaient plus.

## [4.3.4] - 2026-05-12

### Changed

- Accueil renouvelé, avec une anecdote et un quiz.

## [4.3.3] - 2026-05-06

### Changed

- Politique de confidentialité mise à jour.

## [4.3.2] - 2026-04-29

### Changed

- Meilleure accessibilité au clavier et pour les lecteurs d'écran ; photos plus légères.

## [4.3.1] - 2026-04-28

### Fixed

- Corrections d'accessibilité.

## [4.3.0] - 2026-04-24

### Added

- 33 nouveaux appareils (107 au total) du Brésil, d'Israël, du Japon, d'Inde, de Suède, de Taïwan et de
  France.

## [4.2.1] - 2026-04-23

### Added

- Vol d'Histoire s'installe comme une application sur votre téléphone ou votre ordinateur.

### Changed

- Nouvelle identité visuelle.

## [4.2.0] - 2026-04-22

### Added

- La frise « Le Journal de Bord » : l'histoire de l'aviation militaire décennie par décennie, en
  54 événements.

## [4.1.1] - 2026-04-21

### Changed

- Pages plus rapides à afficher.

## [4.1.0] - 2026-04-17

### Changed

- Accueil plein écran, fil d'Ariane sur les pages, nouvelle page d'erreur.

## [4.0.1] - 2026-04-16

### Fixed

- Fenêtre de comparaison retravaillée.

## [4.0.0] - 2026-04-16

### Added

- Des fiches complètes : caractéristiques, motorisation, production, lignée, récit historique en
  français et en anglais, vidéos.

### Security

- Comptes verrouillés après plusieurs tentatives de connexion échouées.

## [3.8.0] - 2026-04-14

### Added

- Recherche dans tout le catalogue.

### Security

- Sécurité renforcée.

## [3.7.5] - 2026-04-13

### Added

- Un email de bienvenue à l'inscription.
- Une visite guidée de l'accueil.

### Changed

- Comparateur retravaillé ; fenêtre des cookies en thème sombre.

## [3.7.4] - 2026-04-12

### Fixed

- Stabilité du site.

## [3.7.3] - 2026-04-12

### Fixed

- Page de contact et choix des cookies.

## [3.7.0] - 2026-04-12

### Changed

- Adresses des fiches lisibles (nom de l'appareil dans l'URL).
- Meilleure accessibilité.

### Security

- Sécurité renforcée.

## [3.6.0] - 2026-04-10

### Added

- Un sélecteur de langue.

### Changed

- Meilleur affichage sur toutes les tailles d'écran.

## [3.5.0] - 2026-04-10

### Changed

- Pages plus rapides à charger.

### Fixed

- Titre affiché en double sur la page de connexion.

## [3.4.1] - 2026-04-10

### Fixed

- Défauts d'affichage sur plusieurs pages.

## [3.4.0] - 2026-04-10

### Changed

- Choix des cookies repensé ; meilleur référencement en français et en anglais.

## [3.3.0] - 2026-04-08

### Changed

- Site plus rapide et mieux référencé.

### Security

- Sécurité renforcée.

## [3.2.0] - 2026-04-08

### Added

- Une première frise chronologique.

### Changed

- Interface repensée.

## [3.1.3] - 2026-04-07

### Changed

- Traductions complétées.

## [3.1.1] - 2026-04-07

### Security

- Protection renforcée contre l'injection de code malveillant.

## [3.1.0] - 2026-04-07

### Changed

- Site plus rapide.

### Security

- Sécurité renforcée.

## [3.0.1] - 2026-04-02

### Fixed

- Textes de l'accueil.

## [3.0.0] - 2026-04-02

### Changed

- Site entièrement reconstruit.

## [2.3.2] - 2026-03-18

### Fixed

- Pages introuvables mal redirigées ; petits défauts d'affichage.

## [2.3.1] - 2026-03-17

### Fixed

- Certaines pages étaient inaccessibles.

## [2.3.0] - 2026-03-20

### Added

- 8 nouveaux appareils.

### Security

- Connexion plus sûre et site servi uniquement en HTTPS.

## [2.2.1] - 2026-03-17

### Added

- Une première version anglaise du site (traduction en cours).

### Fixed

- Défauts d'interface.

## [2.0.1] - 2026-03-16

### Fixed

- Défauts d'interface et de connexion.

## [1.1.1] - 2025-06-03

### Changed

- Pages de connexion et de réglages retravaillées.

## [1.1.0] - 2025-04-24

### Changed

- Le site s'adapte aux téléphones.

## [1.0.3] - 2025-03-26

### Fixed

- Affichage du hangar.

## [1.0.2] - 2025-03-12

### Fixed

- Chargement du hangar.

## [1.0.1] - 2025-03-12

### Added

- Première version de Vol d'Histoire : un catalogue d'avions militaires.

[unreleased]: https://github.com/Lurrod/vol_histoire/compare/v4.43.1...HEAD
[4.43.1]: https://github.com/Lurrod/vol_histoire/compare/v4.43.0...v4.43.1
[4.43.0]: https://github.com/Lurrod/vol_histoire/compare/v4.42.0...v4.43.0
[4.42.0]: https://github.com/Lurrod/vol_histoire/compare/v4.41.0...v4.42.0
[4.41.0]: https://github.com/Lurrod/vol_histoire/compare/v4.40.3...v4.41.0
[4.40.3]: https://github.com/Lurrod/vol_histoire/compare/v4.40.2...v4.40.3
[4.40.2]: https://github.com/Lurrod/vol_histoire/compare/v4.40.1...v4.40.2
[4.40.1]: https://github.com/Lurrod/vol_histoire/compare/v4.40.0...v4.40.1
[4.40.0]: https://github.com/Lurrod/vol_histoire/compare/v4.39.0...v4.40.0
[4.39.0]: https://github.com/Lurrod/vol_histoire/compare/v4.38.0...v4.39.0
[4.38.0]: https://github.com/Lurrod/vol_histoire/compare/v4.37.0...v4.38.0
[4.37.0]: https://github.com/Lurrod/vol_histoire/compare/v4.36.1...v4.37.0
[4.36.1]: https://github.com/Lurrod/vol_histoire/compare/v4.36.0...v4.36.1
[4.36.0]: https://github.com/Lurrod/vol_histoire/compare/v4.35.1...v4.36.0
[4.35.1]: https://github.com/Lurrod/vol_histoire/compare/v4.35.0...v4.35.1
[4.35.0]: https://github.com/Lurrod/vol_histoire/compare/v4.34.1...v4.35.0
[4.34.1]: https://github.com/Lurrod/vol_histoire/compare/v4.34.0...v4.34.1
[4.34.0]: https://github.com/Lurrod/vol_histoire/compare/v4.33.0...v4.34.0
[4.33.0]: https://github.com/Lurrod/vol_histoire/compare/v4.32.0...v4.33.0
[4.32.0]: https://github.com/Lurrod/vol_histoire/compare/v4.31.0...v4.32.0
[4.31.0]: https://github.com/Lurrod/vol_histoire/compare/v4.30.0...v4.31.0
[4.30.0]: https://github.com/Lurrod/vol_histoire/compare/v4.29.0...v4.30.0
[4.29.0]: https://github.com/Lurrod/vol_histoire/compare/v4.28.0...v4.29.0
[4.28.0]: https://github.com/Lurrod/vol_histoire/compare/v4.27.0...v4.28.0
[4.27.0]: https://github.com/Lurrod/vol_histoire/compare/v4.26.0...v4.27.0
[4.26.0]: https://github.com/Lurrod/vol_histoire/compare/v4.25.0...v4.26.0
[4.25.0]: https://github.com/Lurrod/vol_histoire/compare/v4.24.0...v4.25.0
[4.24.0]: https://github.com/Lurrod/vol_histoire/compare/v4.23.1...v4.24.0
[4.23.1]: https://github.com/Lurrod/vol_histoire/compare/v4.23.0...v4.23.1
[4.23.0]: https://github.com/Lurrod/vol_histoire/compare/v4.22.0...v4.23.0
[4.22.0]: https://github.com/Lurrod/vol_histoire/compare/v4.21.0...v4.22.0
[4.21.0]: https://github.com/Lurrod/vol_histoire/compare/v4.20.0...v4.21.0
[4.20.0]: https://github.com/Lurrod/vol_histoire/compare/v4.19.0...v4.20.0
[4.19.0]: https://github.com/Lurrod/vol_histoire/compare/v4.18.0...v4.19.0
[4.18.0]: https://github.com/Lurrod/vol_histoire/compare/v4.16.0...v4.18.0
[4.16.0]: https://github.com/Lurrod/vol_histoire/compare/v4.15.0...v4.16.0
[4.15.0]: https://github.com/Lurrod/vol_histoire/compare/v4.14.2...v4.15.0
[4.14.2]: https://github.com/Lurrod/vol_histoire/compare/v4.14.1...v4.14.2
[4.14.1]: https://github.com/Lurrod/vol_histoire/compare/v4.14.0...v4.14.1
[4.14.0]: https://github.com/Lurrod/vol_histoire/compare/v4.13.1...v4.14.0
[4.13.1]: https://github.com/Lurrod/vol_histoire/compare/v4.13.0...v4.13.1
[4.13.0]: https://github.com/Lurrod/vol_histoire/compare/v4.12.2...v4.13.0
[4.12.2]: https://github.com/Lurrod/vol_histoire/compare/v4.12.1...v4.12.2
[4.12.1]: https://github.com/Lurrod/vol_histoire/compare/v4.12.0...v4.12.1
[4.12.0]: https://github.com/Lurrod/vol_histoire/compare/v4.11.1...v4.12.0
[4.11.1]: https://github.com/Lurrod/vol_histoire/compare/v4.11.0...v4.11.1
[4.11.0]: https://github.com/Lurrod/vol_histoire/compare/v4.10.0...v4.11.0
[4.10.0]: https://github.com/Lurrod/vol_histoire/compare/v4.9.0...v4.10.0
[4.9.0]: https://github.com/Lurrod/vol_histoire/compare/v4.8.0...v4.9.0
[4.8.0]: https://github.com/Lurrod/vol_histoire/compare/v4.7.0...v4.8.0
[4.7.0]: https://github.com/Lurrod/vol_histoire/compare/v4.4.5...v4.7.0
[4.4.5]: https://github.com/Lurrod/vol_histoire/compare/v4.4.4...v4.4.5
[4.4.4]: https://github.com/Lurrod/vol_histoire/compare/v4.4.3...v4.4.4
[4.4.3]: https://github.com/Lurrod/vol_histoire/compare/v4.4.2...v4.4.3
[4.4.2]: https://github.com/Lurrod/vol_histoire/compare/v4.4.1...v4.4.2
[4.4.1]: https://github.com/Lurrod/vol_histoire/compare/v4.4.0...v4.4.1
[4.4.0]: https://github.com/Lurrod/vol_histoire/compare/v4.3.4...v4.4.0
[4.3.4]: https://github.com/Lurrod/vol_histoire/compare/v4.3.3...v4.3.4
[4.3.3]: https://github.com/Lurrod/vol_histoire/compare/v4.3.2...v4.3.3
[4.3.2]: https://github.com/Lurrod/vol_histoire/compare/v4.3.1...v4.3.2
[4.3.1]: https://github.com/Lurrod/vol_histoire/compare/v4.3.0...v4.3.1
[4.3.0]: https://github.com/Lurrod/vol_histoire/compare/v4.2.1...v4.3.0
[4.2.1]: https://github.com/Lurrod/vol_histoire/compare/v4.2.0...v4.2.1
[4.2.0]: https://github.com/Lurrod/vol_histoire/compare/v4.1.1...v4.2.0
[4.1.1]: https://github.com/Lurrod/vol_histoire/compare/v4.1.0...v4.1.1
[4.1.0]: https://github.com/Lurrod/vol_histoire/compare/v4.0.1...v4.1.0
[4.0.1]: https://github.com/Lurrod/vol_histoire/compare/v4.0.0...v4.0.1
[4.0.0]: https://github.com/Lurrod/vol_histoire/compare/v3.8.0...v4.0.0
[3.8.0]: https://github.com/Lurrod/vol_histoire/compare/v3.7.5...v3.8.0
[3.7.5]: https://github.com/Lurrod/vol_histoire/compare/v3.7.4...v3.7.5
[3.7.4]: https://github.com/Lurrod/vol_histoire/compare/v3.7.3...v3.7.4
[3.7.3]: https://github.com/Lurrod/vol_histoire/compare/v3.7.0...v3.7.3
[3.7.0]: https://github.com/Lurrod/vol_histoire/compare/v3.6.0...v3.7.0
[3.6.0]: https://github.com/Lurrod/vol_histoire/compare/v3.5.0...v3.6.0
[3.5.0]: https://github.com/Lurrod/vol_histoire/compare/v3.4.1...v3.5.0
[3.4.1]: https://github.com/Lurrod/vol_histoire/compare/v3.4.0...v3.4.1
[3.4.0]: https://github.com/Lurrod/vol_histoire/compare/v3.3.0...v3.4.0
[3.3.0]: https://github.com/Lurrod/vol_histoire/compare/v3.2.0...v3.3.0
[3.2.0]: https://github.com/Lurrod/vol_histoire/compare/v3.1.3...v3.2.0
[3.1.3]: https://github.com/Lurrod/vol_histoire/compare/v3.1.1...v3.1.3
[3.1.1]: https://github.com/Lurrod/vol_histoire/compare/v3.1.0...v3.1.1
[3.1.0]: https://github.com/Lurrod/vol_histoire/compare/v3.0.1...v3.1.0
[3.0.1]: https://github.com/Lurrod/vol_histoire/compare/v3.0.0...v3.0.1
[3.0.0]: https://github.com/Lurrod/vol_histoire/compare/v2.3.2...v3.0.0
[2.3.2]: https://github.com/Lurrod/vol_histoire/compare/v2.3.1...v2.3.2
[2.3.1]: https://github.com/Lurrod/vol_histoire/compare/v2.3.0...v2.3.1
[2.3.0]: https://github.com/Lurrod/vol_histoire/compare/v2.2.1...v2.3.0
[2.2.1]: https://github.com/Lurrod/vol_histoire/compare/v2.0.1...v2.2.1
[2.0.1]: https://github.com/Lurrod/vol_histoire/compare/v1.1.1...v2.0.1
[1.1.1]: https://github.com/Lurrod/vol_histoire/compare/v1.1.0...v1.1.1
[1.1.0]: https://github.com/Lurrod/vol_histoire/compare/v1.0.3...v1.1.0
[1.0.3]: https://github.com/Lurrod/vol_histoire/compare/v1.0.2...v1.0.3
[1.0.2]: https://github.com/Lurrod/vol_histoire/compare/v1.0.1...v1.0.2
[1.0.1]: https://github.com/Lurrod/vol_histoire/releases/tag/v1.0.1

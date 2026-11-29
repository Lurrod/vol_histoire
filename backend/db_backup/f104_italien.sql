-- Insertion dans airplanes
INSERT INTO airplanes (
    name,
    name_en,
    complete_name,
    complete_name_en,
    little_description,
    little_description_en,
    image_url,
    description,
    description_en,
    country_id,
    date_concept,
    date_first_fly,
    date_operationel,
    max_speed,
    max_range,
    id_manufacturer,
    id_generation,
    type,
    status,
    status_en
) VALUES (
    'F-104S Starfighter Italien',
    'Italian F-104S Starfighter',
    'Aeritalia F-104S ASA-M Starfighter (Aeronautica Militare)',
    'Aeritalia F-104S ASA-M Starfighter (Aeronautica Militare)',
    'Intercepteur supersonique de 2e génération produit sous licence par Aeritalia',
    '2nd-generation supersonic interceptor license-built by Aeritalia',
    '/assets/airplanes/f104-italien.jpg',
    'Le F-104S est la version italienne la plus avancée du Starfighter, développée conjointement par Lockheed et Aeritalia pour l''Aeronautica Militare et Turkish Air Force. Produit entièrement sous licence à Turin par Aeritalia entre 1969 et 1979, il se distingue du F-104G allemand par son radar NASARR R21G/M1 doté d''une capacité tout-temps améliorée et surtout par son intégration du missile semi-actif AIM-7 Sparrow, une première pour le Starfighter. La cellule est renforcée pour accepter une MTOW portée à 14 060 kg et neuf points d''emport, et le réacteur General Electric J79-GE-19 offre une poussée supérieure. L''Italie a ensuite modernisé la flotte via les programmes ASA (Aggiornamento Sistema d''Arma, 1986) puis ASA-M (2000), prolongeant la carrière jusqu''au retrait final en mai 2004. Pendant 35 ans, le F-104S a assuré la police du ciel italien au sein des 6°, 9°, 36°, 37°, 51° et 53° Stormo et servi de monture pour la transition vers l''Eurofighter Typhoon. 246 exemplaires ont été construits, faisant de l''Italie le plus gros opérateur européen du Starfighter.',
    'The F-104S is the most advanced Italian variant of the Starfighter, jointly developed by Lockheed and Aeritalia for the Aeronautica Militare and Turkish Air Force. Fully license-built in Turin by Aeritalia between 1969 and 1979, it differs from the German F-104G through its NASARR R21G/M1 radar with improved all-weather capability and notably by its integration of the semi-active AIM-7 Sparrow missile — a Starfighter first. The airframe is reinforced to accept an MTOW raised to 14,060 kg and nine hardpoints, and the General Electric J79-GE-19 engine delivers higher thrust. Italy subsequently upgraded the fleet through the ASA (Aggiornamento Sistema d''Arma, 1986) and ASA-M (2000) programs, extending service life until final retirement in May 2004. For 35 years, the F-104S provided Italian air policing within the 6°, 9°, 36°, 37°, 51° and 53° Stormo and served as the bridging aircraft to the Eurofighter Typhoon. 246 airframes were built, making Italy the largest European Starfighter operator.',
    (SELECT id FROM countries WHERE code = 'ITA'),
    '1965-06-01',
    '1966-12-22',
    '1969-12-01',
    2330.0,
    2920.0,
    (SELECT id FROM manufacturer WHERE code = 'FIAT'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Intercepteur'),
    'Retiré',
    'Retired'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'F-104S Starfighter Italien'), (SELECT id FROM tech WHERE name = 'Aile droite à faible allongement')),
((SELECT id FROM airplanes WHERE name = 'F-104S Starfighter Italien'), (SELECT id FROM tech WHERE name = 'Réacteur General Electric J79')),
((SELECT id FROM airplanes WHERE name = 'F-104S Starfighter Italien'), (SELECT id FROM tech WHERE name = 'Système de navigation inertielle')),
((SELECT id FROM airplanes WHERE name = 'F-104S Starfighter Italien'), (SELECT id FROM tech WHERE name = 'Siège incliné')),
((SELECT id FROM airplanes WHERE name = 'F-104S Starfighter Italien'), (SELECT id FROM tech WHERE name = 'Système de contre-mesures électroniques'));

-- Insertion des armements
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'F-104S Starfighter Italien'), (SELECT id FROM armement WHERE name = 'M61 Vulcan')),
((SELECT id FROM airplanes WHERE name = 'F-104S Starfighter Italien'), (SELECT id FROM armement WHERE name = 'AIM-9 Sidewinder')),
((SELECT id FROM airplanes WHERE name = 'F-104S Starfighter Italien'), (SELECT id FROM armement WHERE name = 'AIM-7 Sparrow'));

-- Insertion des guerres
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'F-104S Starfighter Italien'), (SELECT id FROM wars WHERE name = 'Guerre froide'));

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'F-104S Starfighter Italien'), (SELECT id FROM missions WHERE name = 'Interception')),
((SELECT id FROM airplanes WHERE name = 'F-104S Starfighter Italien'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne')),
((SELECT id FROM airplanes WHERE name = 'F-104S Starfighter Italien'), (SELECT id FROM missions WHERE name = 'Reconnaissance stratégique'));

-- [auto:005] enrichment block — generated by sync-enrichment-to-backups.js
UPDATE airplanes SET
  length = 16.69, wingspan = 6.63, height = 4.11, wing_area = 18.22,
  empty_weight = 6760, mtow = 14060, service_ceiling = 17680, climb_rate = 254,
  combat_radius = 1247, crew = 1, g_limit_pos = 7.33, g_limit_neg = -3.0,
  engine_name = 'General Electric J79-GE-19', engine_count = 1,
  engine_type = 'Turbojet avec postcombustion', engine_type_en = 'Afterburning turbojet',
  thrust_dry = 52.8, thrust_wet = 79.6,
  production_start = 1969, production_end = 1979, units_built = 246,
  operators_count = 2,
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/Aeritalia_F-104S_Starfighter',
  wikipedia_en = 'https://en.wikipedia.org/wiki/Aeritalia_F-104S_Starfighter'
WHERE name = 'F-104S Starfighter Italien';

-- [auto:006] enrichment block — generated by sync-enrichment-to-backups.js
UPDATE airplanes SET
  unit_cost_usd = 6700000, unit_cost_year = 1975,
  manufacturer_page = 'https://www.leonardo.com/',
  variants    = E'- **F-104S** : version d''origine, Sparrow et NASARR R21G, 1969-1979\n- **F-104S ASA** : upgrade 1986, Aspide, nouveau radar FIAR Setter-M\n- **F-104S ASA-M** : upgrade 2000, avionique numérique, GPS, prolongement jusqu''à 2004',
  variants_en = E'- **F-104S** : original variant, Sparrow and NASARR R21G, 1969-1979\n- **F-104S ASA** : 1986 upgrade, Aspide missile, new FIAR Setter-M radar\n- **F-104S ASA-M** : 2000 upgrade, digital avionics, GPS, service life extended to 2004'
WHERE name = 'F-104S Starfighter Italien';

-- [auto:007] enrichment block — generated by sync-enrichment-to-backups.js
UPDATE airplanes SET
  description = E'## Genèse\nL''Aeronautica Militare vole sur F-104G, construits sous licence par **Fiat**, depuis le début des années 1960. Pour l''interception tout temps, il lui faut un missile à guidage radar : Lockheed reprend ses études de « Super Starfighter », et l''Italie choisit le F-104S le 26 janvier 1966.\n\n## Conception\nLe F-104S reçoit le réacteur **J79-GE-19**, qui donne 79,6 kN avec postcombustion, et le radar NASARR R-21G, capable de guider le **Sparrow AIM-7**. La version d''interception sacrifie le canon M61 à l''électronique du missile ; celle de chasse-bombardement le conserve. Deux F-104G de Fiat modifiés servent de prototypes, le premier volant le 22 décembre 1966 ; le premier avion de série, construit par **Aeritalia**, vole le 30 décembre 1968.\n\n## Carrière opérationnelle\nLe 22e Gruppo du 51e Stormo est équipé le premier, à la mi-1969. L''Italie reçoit 205 F-104S jusqu''en 1979 ; la Turquie en achète une quarantaine. Pendant la **guerre froide**, les appareils en alerte QRA (12e Gruppo à Gioia del Colle, 10e Gruppo à Grazzanise et d''autres) décollent pour escorter les Tu-16, Tu-95 et Il-76 soviétiques au-dessus de l''Adriatique, de la mer Ionienne et de la Tyrrhénienne, notamment au large de l''Albanie.\n\nÀ partir de 1986, la modernisation ASA dote 147 avions d''un radar FIAR capable de voir vers le bas et du missile **Aspide** ; l''AIM-9L devient leur arme principale. La dernière, ASA-M, engagée à la fin des années 1990, ajoute GPS et nouvelle centrale inertielle à 49 monoplaces et 15 biplaces TF-104G. Cette longévité a un prix : jusqu''en 1997, l''Italie a perdu 137 de ses F-104, toutes versions confondues, soit 38 % de sa flotte.\n\n## Place dans l''histoire\nLes F-104S ASA-M quittent la première ligne en octobre 2004, au 10e Gruppo du 9e Stormo de Grazzanise : l''Italie est le dernier pays à les y avoir employés. Pour attendre l''**Eurofighter Typhoon**, Rome loue 34 F-16 américains (programme *Peace Caesar*), rendus en 2012. Quatre Starfighter volent encore au centre d''essais de l''armée de l''air jusqu''au dernier vol militaire, le 27 juillet 2005 à Pratica di Mare.',
  description_en = E'## Genesis\nThe Aeronautica Militare had flown licence-built **Fiat** F-104Gs since the early 1960s. All-weather interception called for a radar-guided missile, so Lockheed revived its "Super Starfighter" studies, and Italy selected the F-104S on 26 January 1966.\n\n## Design\nThe F-104S received the **J79-GE-19** engine, rated at 79.6 kN with afterburner, and the NASARR R-21G radar, able to guide the **AIM-7 Sparrow**. The interceptor version gave up its M61 cannon to make room for the missile electronics; the fighter-bomber kept it. Two modified Fiat F-104Gs served as prototypes, the first flying on 22 December 1966, and the first production aircraft, built by **Aeritalia**, flew on 30 December 1968.\n\n## Operational career\nThe 22nd Gruppo of the 51st Stormo was the first unit equipped, in mid-1969. Italy took delivery of 205 F-104Ss up to 1979, and Turkey bought about forty. During the **Cold War**, aircraft on QRA (the 12th Gruppo at Gioia del Colle, the 10th Gruppo at Grazzanise and others) scrambled to escort Soviet Tu-16s, Tu-95s and Il-76s over the Adriatic, Ionian and Tyrrhenian seas, notably off Albania.\n\nFrom 1986 the ASA upgrade gave 147 aircraft a FIAR look-down radar and the **Aspide** missile, while the AIM-9L became their main weapon. The final ASA-M update, launched in the late 1990s, added GPS and a new inertial system to 49 single-seaters and 15 TF-104G two-seaters. Such longevity came at a cost: by 1997 Italy had lost 137 of its F-104s of all versions, or 38% of the fleet.\n\n## Place in history\nThe F-104S ASA-M left front-line service in October 2004 with the 10th Gruppo of the 9th Stormo at Grazzanise, making Italy the last country to fly it in that role. To bridge the gap to the **Eurofighter Typhoon**, Rome leased 34 American F-16s under *Peace Caesar*, returned in 2012. Four Starfighters kept flying with the air force test centre until the last military flight, at Pratica di Mare on 27 July 2005.'
WHERE name = 'F-104S Starfighter Italien';

-- [auto:011] enrichment block — generated by sync-enrichment-to-backups.js
UPDATE airplanes SET youtube_showcase = 'https://www.youtube.com/watch?v=TJbWMSTOnlU'
WHERE name = 'F-104S Starfighter Italien';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'F-104S Starfighter Italien';

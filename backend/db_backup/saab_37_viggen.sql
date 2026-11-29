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
    'Saab 37 Viggen',
    'Saab 37 Viggen',
    'Saab 37 Viggen (Flygvapnet)',
    'Saab 37 Viggen (Swedish Air Force)',
    'Avion multirôle suédois à aile canard-delta et réacteur à inverseur de poussée',
    'Swedish multirole canard-delta aircraft with thrust reverser',
    '/assets/airplanes/saab-37-viggen.jpg',
    'Le Saab 37 Viggen ("Foudre") est un avion de combat multirôle suédois conçu pour remplacer les Saab 32 Lansen et Saab 35 Draken. Sa configuration canard-delta couplée à un réacteur Volvo RM8 doté d''un inverseur de poussée lui permet des décollages et atterrissages très courts sur routes civiles (doctrine Bas 90). Décliné en versions AJ (attaque), JA (chasse), SF/SH (reconnaissance) et SK (entraînement). Retiré du service en 2005, remplacé par le JAS 39 Gripen.',
    'The Saab 37 Viggen ("Thunderbolt") is a Swedish multirole combat aircraft designed to replace the Saab 32 Lansen and Saab 35 Draken. Its canard-delta configuration paired with a Volvo RM8 engine with thrust reverser allows very short take-offs and landings from civilian roads (Bas 90 doctrine). Delivered in AJ (attack), JA (fighter), SF/SH (reconnaissance) and SK (trainer) variants. Retired from service in 2005, replaced by the JAS 39 Gripen.',
    (SELECT id FROM countries WHERE code = 'SWE'),
    '1961-01-01',
    '1967-02-08',
    '1971-06-21',
    2231.0,
    2000.0,
    (SELECT id FROM manufacturer WHERE code = 'SAAB'),
    (SELECT id FROM generation WHERE generation = 3),
    (SELECT id FROM type WHERE name = 'Multirôle'),
    'Retiré',
    'Retired'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Saab 37 Viggen'), (SELECT id FROM tech WHERE name = 'Aile canard delta')),
((SELECT id FROM airplanes WHERE name = 'Saab 37 Viggen'), (SELECT id FROM tech WHERE name = 'Réacteur Volvo RM8')),
((SELECT id FROM airplanes WHERE name = 'Saab 37 Viggen'), (SELECT id FROM tech WHERE name = 'Radar PS-37/A')),
((SELECT id FROM airplanes WHERE name = 'Saab 37 Viggen'), (SELECT id FROM tech WHERE name = 'Système de navigation et d''attaque intégré')),
((SELECT id FROM airplanes WHERE name = 'Saab 37 Viggen'), (SELECT id FROM tech WHERE name = 'Système de contre-mesures électroniques'));

-- Insertion des armements
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Saab 37 Viggen'), (SELECT id FROM armement WHERE name = 'ADEN 30 mm')),
((SELECT id FROM airplanes WHERE name = 'Saab 37 Viggen'), (SELECT id FROM armement WHERE name = 'AIM-9 Sidewinder')),
((SELECT id FROM airplanes WHERE name = 'Saab 37 Viggen'), (SELECT id FROM armement WHERE name = 'Skyflash')),
((SELECT id FROM airplanes WHERE name = 'Saab 37 Viggen'), (SELECT id FROM armement WHERE name = 'M/71 120 kg')),
((SELECT id FROM airplanes WHERE name = 'Saab 37 Viggen'), (SELECT id FROM armement WHERE name = 'M/71 500 kg')),
((SELECT id FROM airplanes WHERE name = 'Saab 37 Viggen'), (SELECT id FROM armement WHERE name = 'Bofors 135 mm')),
((SELECT id FROM airplanes WHERE name = 'Saab 37 Viggen'), (SELECT id FROM armement WHERE name = 'Rb 04E')),
((SELECT id FROM airplanes WHERE name = 'Saab 37 Viggen'), (SELECT id FROM armement WHERE name = 'Rb 05A')),
((SELECT id FROM airplanes WHERE name = 'Saab 37 Viggen'), (SELECT id FROM armement WHERE name = 'Rb 15F'));

-- Insertion des guerres
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'Saab 37 Viggen'), (SELECT id FROM wars WHERE name = 'Guerre froide'));

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Saab 37 Viggen'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne')),
((SELECT id FROM airplanes WHERE name = 'Saab 37 Viggen'), (SELECT id FROM missions WHERE name = 'Frappe tactique')),
((SELECT id FROM airplanes WHERE name = 'Saab 37 Viggen'), (SELECT id FROM missions WHERE name = 'Reconnaissance stratégique')),
((SELECT id FROM airplanes WHERE name = 'Saab 37 Viggen'), (SELECT id FROM missions WHERE name = 'Attaque antinavire'));

-- [auto:005] enrichment block
UPDATE airplanes SET
  length = 16.40, wingspan = 10.60, height = 5.90, wing_area = 46.00,
  empty_weight = 9500, mtow = 20000, service_ceiling = 18000, climb_rate = 203,
  combat_radius = 1000, crew = 1, g_limit_pos = 7.0, g_limit_neg = -3.0,
  engine_name = 'Volvo Flygmotor RM8B (dérivé P&W JT8D)', engine_count = 1,
  engine_type = 'Turbofan avec postcombustion', engine_type_en = 'Afterburning turbofan',
  thrust_dry = 72.1, thrust_wet = 125.0,
  production_start = 1970, production_end = 1990, units_built = 329,
  operators_count = 1,
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/Saab_37_Viggen',
  wikipedia_en = 'https://en.wikipedia.org/wiki/Saab_37_Viggen'
WHERE name = 'Saab 37 Viggen';

-- [auto:006] enrichment block
UPDATE airplanes SET
  unit_cost_usd = 15000000, unit_cost_year = 1980,
  manufacturer_page = 'https://www.saab.com/',
  variants    = E'- **AJ 37** : attaque (1971), version initiale, radar PS-37/A\n- **SF 37** : reconnaissance photographique (1977)\n- **SH 37** : reconnaissance maritime (1975)\n- **SK 37** : biplace d''entraînement (1972)\n- **JA 37** : chasse, radar PS-46/A, canon Oerlikon KCA 30 mm (1979)\n- **AJS 37** : modernisation attaque/reco (1993-1997)',
  variants_en = E'- **AJ 37** : attack (1971), initial variant, PS-37/A radar\n- **SF 37** : photo reconnaissance (1977)\n- **SH 37** : maritime reconnaissance (1975)\n- **SK 37** : two-seat trainer (1972)\n- **JA 37** : fighter, PS-46/A radar, Oerlikon KCA 30 mm gun (1979)\n- **AJS 37** : attack/reco upgrade (1993-1997)'
WHERE name = 'Saab 37 Viggen';

-- [auto:007] enrichment block
UPDATE airplanes SET
  description = E'## Genèse\nDès 1952, **Saab** étudie le successeur du Lansen et du Draken et examine plus de cent formules, dont des canards et des doubles deltas. Le gouvernement suédois approuve le projet en décembre 1961 et signe le contrat de développement en octobre 1962. L''aviation suédoise veut un système d''arme complet, le Système 37, capable d''opérer depuis des pistes de 500 m dans le réseau de bases dispersées **Bas 60**. Un accord de 1960 avec les États-Unis, l''« annexe 37 », lui ouvre l''accès à la technologie aéronautique américaine.\n\n## Conception\nLe Viggen (« la foudre ») est le premier avion à plan canard produit en série : un canard placé devant une aile delta et l''inverseur de poussée de son réacteur **Volvo RM8**, version très modifiée du Pratt & Whitney JT8D civil, lui permettent de se poser court. Le RM8 est l''un des premiers moteurs à combiner postcombustion et inverseur. Le calculateur **CK 37** est le premier ordinateur embarqué au monde à circuits intégrés ; il assume les tâches d''un navigateur et permet un équipage d''un seul homme. Le prototype vole le 8 février 1967 aux mains d''Erik Dahlström, et l''État commande 175 Viggen en 1968.\n\n## Carrière opérationnelle\nLa version d''attaque AJ 37 entre en service le 21 juin 1971 à l''escadre F 7 de Såtenäs, suivie des versions de reconnaissance SF 37 et SH 37, du biplace SK 37 et, en 1979-1980, de l''intercepteur JA 37. Jamais engagé au combat, le Viggen tient la défense aérienne suédoise pendant la **guerre froide** : au milieu des années 1980, des JA 37 obtiennent plusieurs accrochages radar sur des SR-71 américains au-dessus de la Baltique, et le 29 juin 1987, des Viggen escortent un SR-71 privé d''un moteur, qui se pose en Allemagne de l''Ouest. De 1982 à 1985, le JA 37 reçoit une liaison de données qui relie quatre appareils au réseau de contrôle STRIL. Saab le propose à la Norvège en 1967-1968, puis à l''Inde, mais Washington refuse en 1978 la licence d''exportation du moteur. Le type connaît plus de 50 accidents, qui coûtent la vie à 19 personnes.\n\n## Place dans l''histoire\nLa Suède construit 329 Viggen de 1970 à 1990, loin des 800 envisagés à l''origine. Le dernier appareil de première ligne est retiré le 25 novembre 2005, remplacé par le **JAS 39 Gripen** ; les SK 37E de guerre électronique volent jusqu''en juin 2007.',
  description_en = E'## Genesis\nFrom 1952 **Saab** studied a successor to the Lansen and the Draken, examining more than a hundred layouts, including canards and double deltas. The Swedish government approved the project in December 1961 and signed the development contract in October 1962. The air force wanted a complete weapon system, System 37, able to operate from 500 m strips in the **Bas 60** dispersed-base network. A 1960 agreement with the United States, the "37 annex", gave it access to American aeronautical technology.\n\n## Design\nThe Viggen ("Thunderbolt") was the first canard aircraft produced in quantity: a canard ahead of a delta wing and the thrust reverser of its **Volvo RM8**, a heavily modified version of the civil Pratt & Whitney JT8D, let it land short. The RM8 was one of the first engines to combine an afterburner and a reverser. The **CK 37** was the world''s first airborne computer to use integrated circuits; it took over a navigator''s tasks and allowed a one-man crew. The prototype flew on 8 February 1967 with Erik Dahlström at the controls, and the state ordered 175 Viggens in 1968.\n\n## Operational career\nThe AJ 37 attack version entered service on 21 June 1971 with the F 7 wing at Såtenäs, followed by the SF 37 and SH 37 reconnaissance versions, the SK 37 two-seater and, in 1979-80, the JA 37 interceptor. Never used in combat, the Viggen held Swedish air defence during the **Cold War**: in the mid-1980s JA 37s achieved several radar locks on US SR-71s over the Baltic, and on 29 June 1987 Viggens escorted an SR-71 that had lost an engine, which landed in West Germany. From 1982 to 1985 the JA 37 received a data link connecting four aircraft to the STRIL control network. Saab offered it to Norway in 1967-68 and later to India, but Washington refused an export licence for the engine in 1978. The type suffered more than 50 accidents, which killed 19 people.\n\n## Place in history\nSweden built 329 Viggens from 1970 to 1990, far short of the 800 originally planned. The last front-line aircraft was retired on 25 November 2005 and replaced by the **JAS 39 Gripen**; the SK 37E electronic warfare trainers flew until June 2007.'
WHERE name = 'Saab 37 Viggen';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Saab 37 Viggen';

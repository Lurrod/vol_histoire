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
    'IAI Lavi',
    'IAI Lavi',
    'IAI Lavi B-2 prototype (programme annulé 1987)',
    'IAI Lavi B-2 prototype (programme cancelled 1987)',
    'Chasseur multirôle avancé israélien de 4e génération, programme annulé en 1987',
    'Advanced Israeli 4th-generation multirole fighter, programme cancelled 1987',
    '/assets/airplanes/iai-lavi.jpg',
    'L''IAI Lavi ("Lion" en hébreu) était un programme israélien de chasseur multirôle monomoteur de 4e génération lancé en 1980, conçu comme successeur du Kfir et du F-4 Phantom. Canard delta, commande de vol électrique numérique, radar Elta EL/M-2035 et moteur PW1120 (dérivé F100) en faisaient un concurrent direct du F-16C de sa génération. Premier vol du prototype B-2 le 31 décembre 1986. Programme annulé le 30 août 1987 sous pression américaine (financement US de 1,3 milliard de dollars sur 5 ans contre abandon) : Washington craignait la concurrence export contre le F-16. L''héritage technologique du Lavi a profondément influencé le Chengdu J-10 chinois (partage technologique IAI-Chine dans les années 1990).',
    'The IAI Lavi ("Lion" in Hebrew) was an Israeli single-engine 4th-generation multirole fighter programme launched in 1980, designed as successor to the Kfir and F-4 Phantom. Canard delta, digital fly-by-wire flight control, Elta EL/M-2035 radar and PW1120 engine (F100 derivative) made it a direct competitor of the F-16C of its generation. First flight of the B-2 prototype on 31 December 1986. Programme cancelled on 30 August 1987 under American pressure (US funding of $1.3 billion over 5 years in exchange for cancellation): Washington feared export competition against the F-16. The Lavi''s technological legacy deeply influenced the Chinese Chengdu J-10 (IAI-China technology sharing in the 1990s).',
    (SELECT id FROM countries WHERE code = 'ISR'),
    '1980-02-01',
    '1986-12-31',
    NULL,
    1965.0,
    3700.0,
    (SELECT id FROM manufacturer WHERE code = 'IAI'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Multirôle'),
    'Annulé',
    'Cancelled'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'IAI Lavi'), (SELECT id FROM tech WHERE name = 'Aile canard delta')),
((SELECT id FROM airplanes WHERE name = 'IAI Lavi'), (SELECT id FROM tech WHERE name = 'Commande de vol électrique (fly-by-wire)')),
((SELECT id FROM airplanes WHERE name = 'IAI Lavi'), (SELECT id FROM tech WHERE name = 'Moteurs à turbofan')),
((SELECT id FROM airplanes WHERE name = 'IAI Lavi'), (SELECT id FROM tech WHERE name = 'Matériaux composites')),
((SELECT id FROM airplanes WHERE name = 'IAI Lavi'), (SELECT id FROM tech WHERE name = 'Système de navigation et d''attaque intégré')),
((SELECT id FROM airplanes WHERE name = 'IAI Lavi'), (SELECT id FROM tech WHERE name = 'Système de contre-mesures électroniques'));

-- Insertion des armements
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'IAI Lavi'), (SELECT id FROM armement WHERE name = 'DEFA 553')),
((SELECT id FROM airplanes WHERE name = 'IAI Lavi'), (SELECT id FROM armement WHERE name = 'AIM-9 Sidewinder')),
((SELECT id FROM airplanes WHERE name = 'IAI Lavi'), (SELECT id FROM armement WHERE name = 'Python 3')),
((SELECT id FROM airplanes WHERE name = 'IAI Lavi'), (SELECT id FROM armement WHERE name = 'AGM-65 Maverick')),
((SELECT id FROM airplanes WHERE name = 'IAI Lavi'), (SELECT id FROM armement WHERE name = 'Mk 82')),
((SELECT id FROM airplanes WHERE name = 'IAI Lavi'), (SELECT id FROM armement WHERE name = 'Mk 84'));

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'IAI Lavi'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne')),
((SELECT id FROM airplanes WHERE name = 'IAI Lavi'), (SELECT id FROM missions WHERE name = 'Frappe tactique')),
((SELECT id FROM airplanes WHERE name = 'IAI Lavi'), (SELECT id FROM missions WHERE name = 'Interception'));

-- [auto:005] enrichment block
UPDATE airplanes SET
  length = 14.39, wingspan = 8.78, height = 4.78, wing_area = 33.00,
  empty_weight = 7031, mtow = 19277, service_ceiling = 15240, climb_rate = 254,
  combat_radius = 1850, crew = 1, g_limit_pos = 9.0, g_limit_neg = -3.5,
  engine_name = 'Pratt & Whitney PW1120 (dérivé F100)', engine_count = 1,
  engine_type = 'Turbofan avec postcombustion', engine_type_en = 'Afterburning turbofan',
  thrust_dry = 59.2, thrust_wet = 91.2,
  production_start = 1986, production_end = 1987, units_built = 3,
  operators_count = 0,
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/IAI_Lavi',
  wikipedia_en = 'https://en.wikipedia.org/wiki/IAI_Lavi'
WHERE name = 'IAI Lavi';

-- [auto:006] enrichment block
UPDATE airplanes SET
  unit_cost_usd = 20000000, unit_cost_year = 1987,
  manufacturer_page = 'https://www.iai.co.il/',
  variants    = E'- **Lavi B-1** : prototype aérodynamique (premier vol 31 décembre 1986)\n- **Lavi B-2** : prototype production (février 1987)\n- **Lavi TD** : démonstrateur technologique (jamais volé)\n- **Lavi B/C/D** : versions série planifiées, annulées 30 août 1987\n- Programme annulé après 2,1 milliards USD investis (deal avec Washington : 1,3 milliard USD contre abandon)',
  variants_en = E'- **Lavi B-1** : aerodynamic prototype (first flight 31 December 1986)\n- **Lavi B-2** : production prototype (February 1987)\n- **Lavi TD** : technology demonstrator (never flown)\n- **Lavi B/C/D** : planned production variants, cancelled 30 August 1987\n- Programme cancelled after USD 2.1 billion invested (deal with Washington: USD 1.3 billion against cancellation)'
WHERE name = 'IAI Lavi';

-- [auto:007] enrichment block
UPDATE airplanes SET
  description = E'## Genèse\nEn février 1980, le gouvernement israélien autorise l''armée de l''air à présenter le cahier des charges d''un chasseur national. **IAI** doit en construire jusqu''à 300 pour remplacer les A-4 Skyhawk et les **Kfir**, avec des livraisons prévues de 1993 à 2003. Le développement commence en octobre 1982, largement payé par l''aide militaire américaine : selon la Federation of American Scientists, Washington apporte 1,3 milliard de dollars sur les 1,5 milliard dépensés de 1980 à 1986.\n\n## Conception\nLe Lavi (« lion » en hébreu) est un monoréacteur à aile delta et plans canard, piloté par des commandes de vol numériques à quadruple redondance. Des composites forment la voilure, la dérive et une partie du revêtement ; les ailes et la dérive sont confiées à l''américain **Grumman**. Le radar Doppler à impulsions **EL/M-2032** vient d''**Elta**, filiale d''IAI, et le réacteur **Pratt & Whitney PW1120** dérive du F100 du F-16.\n\n## Essais\nLe prototype B-01 vole le 31 décembre 1986, et les pilotes jugent sa maniabilité excellente ; B-02 le suit le 30 mars 1987. À la fin d''août, les deux avions totalisent 82 vols. Mais le coût du programme inquiète le Pentagone, qui craint aussi une concurrence pour le F-16 et le F/A-18 à l''exportation, et le gouverneur de la banque centrale, Michael Bruno, estime qu''Israël ne peut s''offrir le « luxe » de produire ses avions de combat. Le 30 août 1987, le gouvernement abandonne le Lavi par 12 voix contre 11, avec une abstention. Le troisième avion, achevé avec des pièces des deux premiers, vole le 25 septembre 1989 comme démonstrateur technologique.\n\n## Place dans l''histoire\nIsraël approuve peu après l''achat de 90 F-16C. Le démonstrateur sert ensuite de banc d''essai volant à IAI, et la cellule vidée de B-02 est exposée au musée de l''armée de l''air à Hatzerim. Environ 5 000 ingénieurs rejoignent l''économie, tandis que l''avionique et le radar du Lavi profitent à d''autres programmes. En 2008, Jane''s rapporte que le **Chengdu J-10** chinois aurait bénéficié d''informations techniques sur le Lavi ; son concepteur, Song Wencong, avait démenti tout lien en 2007.',
  description_en = E'## Genesis\nIn February 1980 the Israeli government authorised the air force to present its requirement for a home-grown fighter. **IAI** was to build up to 300 to replace the A-4 Skyhawks and **Kfirs**, with deliveries planned from 1993 to 2003. Development began in October 1982 and was largely paid for by US military aid: according to the Federation of American Scientists, Washington provided $1.3 billion of the $1.5 billion spent from 1980 to 1986.\n\n## Design\nThe Lavi ("lion" in Hebrew) was a single-engine canard delta with quadruplex digital fly-by-wire controls. Composites made up the wing, the fin and part of the skin, and the wings and fin were contracted to the American firm **Grumman**. The **EL/M-2032** pulse-Doppler radar came from IAI''s subsidiary **Elta**, and the **Pratt & Whitney PW1120** engine was derived from the F-16''s F100.\n\n## Testing\nThe B-01 prototype flew on 31 December 1986, and its pilots rated the handling excellent; B-02 followed on 30 March 1987. By the end of August the two aircraft had flown 82 sorties. But the cost worried the Pentagon, which also feared competition for the F-16 and F/A-18 on export markets, and the central bank governor, Michael Bruno, argued that Israel could not afford the "luxury" of building its own fighters. On 30 August 1987 the cabinet cancelled the Lavi by 12 votes to 11, with one abstention. The third aircraft, completed with parts from the first two, flew on 25 September 1989 as a technology demonstrator.\n\n## Place in history\nIsrael approved the purchase of 90 F-16Cs shortly afterwards. The demonstrator went on to serve IAI as a flying testbed, and the gutted B-02 airframe is displayed at the Israeli Air Force Museum at Hatzerim. Some 5,000 engineers moved into the wider economy, and the Lavi''s avionics and radar fed into other programmes. In 2008 Jane''s reported that China''s **Chengdu J-10** had benefited from Lavi technical data; its designer, Song Wencong, had denied any link in 2007.'
WHERE name = 'IAI Lavi';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'IAI Lavi';

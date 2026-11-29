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
    'Saab JAS 39 Gripen',
    'Saab JAS 39 Gripen',
    'Saab JAS 39 Gripen C/D/E (Flygvapnet)',
    'Saab JAS 39 Gripen C/D/E (Swedish Air Force)',
    'Chasseur multirôle polyvalent suédois de 4e génération à aile canard-delta',
    'Swedish 4th-generation multirole fighter with canard-delta wing',
    '/assets/airplanes/saab-jas-39-gripen.jpg',
    'Le Saab JAS 39 Gripen ("Griffon") est un chasseur multirôle léger monomoteur conçu par Saab AB. Dénomination "JAS" pour Jakt (chasse), Attack et Spaning (reconnaissance) — le programme a été conçu dès le départ comme un véritable omnirôle. Sa configuration canard-delta, son fly-by-wire, son radar PS-05/A (Ericsson) et sa liaison de données tactique LINK 16 lui confèrent une excellente efficacité pour un coût d''exploitation parmi les plus bas au monde. Exploité par la Suède, l''Afrique du Sud, la République tchèque, la Hongrie, la Thaïlande et le Brésil (Gripen E/F). La version Gripen E (2019) introduit un radar AESA, une avionique tout nouveau et le missile Meteor.',
    'The Saab JAS 39 Gripen ("Griffon") is a single-engine lightweight multirole fighter designed by Saab AB. The "JAS" designation stands for Jakt (fighter), Attack and Spaning (reconnaissance) — the programme was designed from the outset as a genuine omnirole aircraft. Its canard-delta configuration, fly-by-wire, PS-05/A (Ericsson) radar and LINK 16 tactical data link deliver excellent effectiveness with one of the lowest operating costs in the world. Operated by Sweden, South Africa, the Czech Republic, Hungary, Thailand and Brazil (Gripen E/F). The Gripen E version (2019) introduces an AESA radar, all-new avionics and the Meteor missile.',
    (SELECT id FROM countries WHERE code = 'SWE'),
    '1979-01-01',
    '1988-12-09',
    '1996-06-09',
    2460.0,
    3200.0,
    (SELECT id FROM manufacturer WHERE code = 'SAAB'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Multirôle'),
    'En service',
    'In service'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'), (SELECT id FROM tech WHERE name = 'Aile canard delta')),
((SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'), (SELECT id FROM tech WHERE name = 'Réacteur Volvo RM12')),
((SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'), (SELECT id FROM tech WHERE name = 'Radar PS-05/A')),
((SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'), (SELECT id FROM tech WHERE name = 'Commande de vol électrique (fly-by-wire)')),
((SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'), (SELECT id FROM tech WHERE name = 'Fusion de capteurs')),
((SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'), (SELECT id FROM tech WHERE name = 'Liaison de données tactique'));

-- Insertion des armements
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'), (SELECT id FROM armement WHERE name = 'Mauser BK-27')),
((SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'), (SELECT id FROM armement WHERE name = 'AIM-9 Sidewinder')),
((SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'), (SELECT id FROM armement WHERE name = 'IRIS-T')),
((SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'), (SELECT id FROM armement WHERE name = 'AIM-120 AMRAAM')),
((SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'), (SELECT id FROM armement WHERE name = 'Meteor')),
((SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'), (SELECT id FROM armement WHERE name = 'GBU-12 Paveway II')),
((SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'), (SELECT id FROM armement WHERE name = 'AGM-65 Maverick')),
((SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'), (SELECT id FROM armement WHERE name = 'M/71 500 kg')),
((SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'), (SELECT id FROM armement WHERE name = 'Rb 15F'));

-- Insertion des guerres

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'), (SELECT id FROM missions WHERE name = 'Supériorité aérienne')),
((SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'), (SELECT id FROM missions WHERE name = 'Interception')),
((SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'), (SELECT id FROM missions WHERE name = 'Frappe tactique')),
((SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'), (SELECT id FROM missions WHERE name = 'Reconnaissance armée'));

-- [auto:005] enrichment block
UPDATE airplanes SET
  length = 14.10, wingspan = 8.40, height = 4.50, wing_area = 25.54,
  empty_weight = 6800, mtow = 14000, service_ceiling = 15240, climb_rate = 254,
  combat_radius = 800, crew = 1, g_limit_pos = 9.0, g_limit_neg = -3.0,
  engine_name = 'Volvo Flygmotor RM12 (dérivé General Electric F404)', engine_count = 1,
  engine_type = 'Turbofan avec postcombustion', engine_type_en = 'Afterburning turbofan',
  thrust_dry = 54.0, thrust_wet = 80.5,
  production_start = 1987, production_end = NULL, units_built = 271,
  operators_count = 6,
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/Saab_JAS_39_Gripen',
  wikipedia_en = 'https://en.wikipedia.org/wiki/Saab_JAS_39_Gripen'
WHERE name = 'Saab JAS 39 Gripen';

-- [auto:006] enrichment block
UPDATE airplanes SET
  unit_cost_usd = 85000000, unit_cost_year = 2018,
  manufacturer_page = 'https://www.saab.com/products/gripen-fighter-system',
  variants    = E'- **JAS 39A/B** : versions initiales (1997), 30 appareils\n- **JAS 39C/D** : standard OTAN, perche de ravitaillement, liaison 16 (2003)\n- **JAS 39E/F Gripen E** : refonte complète, radar AESA, moteur F414, EW Arexis (2019)\n- **Gripen NG** : démonstrateur export pour Brésil/Colombie\n- Exploité par Suède, Afrique du Sud, République tchèque, Hongrie, Thaïlande, Brésil',
  variants_en = E'- **JAS 39A/B** : initial variants (1997), 30 aircraft\n- **JAS 39C/D** : NATO standard, refueling probe, Link 16 (2003)\n- **JAS 39E/F Gripen E** : full redesign, AESA radar, F414 engine, Arexis EW (2019)\n- **Gripen NG** : export demonstrator for Brazil/Colombia\n- Operated by Sweden, South Africa, Czech Republic, Hungary, Thailand, Brazil'
WHERE name = 'Saab JAS 39 Gripen';

-- [auto:007] enrichment block
UPDATE airplanes SET
  description = E'## Genèse\nEn 1979, le gouvernement suédois lance l''étude d''un avion unique de chasse, d''attaque et de reconnaissance, le **JAS** (*Jakt, Attack, Spaning*), pour remplacer le Draken et le Viggen. L''année suivante, Saab-Scania, Ericsson, Svenska Radioaktiebolaget, Volvo Flygmotor et FFV forment le groupe industriel IG JAS. Le 30 juin 1982, l''agence d''armement FMV commande cinq prototypes et trente avions de série pour 25,7 milliards de couronnes.\n\n## Conception\nLe Gripen est un petit delta à plans canard, aérodynamiquement instable et piloté par commandes de vol électriques, propulsé par un réacteur **Volvo RM12** dérivé du F404 américain. Il doit opérer depuis des tronçons de route dans le système de dispersion Bas 90 et être réarmé en une dizaine de minutes. Les débuts sont difficiles : le prototype, qui vole le 9 décembre 1988, s''écrase à Linköping le 2 février 1989 sur une oscillation induite par le pilote, et un avion de série est détruit au-dessus de Stockholm le 8 août 1993.\n\n## Carrière opérationnelle\nLivré à la Flygvapnet à partir de juin 1993, il équipe d''abord l''escadre F 7 de Såtenäs ; sa mise en service est datée de 1996 ou de 1997 selon les sources. Les versions C/D, compatibles avec l''OTAN, ouvrent l''export : la République tchèque en loue quatorze à partir de 2005, la Hongrie en loue aussi, l''Afrique du Sud en reçoit 26 à partir de 2008 et la Thaïlande douze à partir de 2011. Pendant l''**intervention en Libye**, huit puis cinq Gripen suédois basés à Sigonella volent à partir du 8 avril 2011, d''abord en défense aérienne puis surtout en reconnaissance : 650 missions et plus de 150 000 photos jusqu''au 24 octobre. En juillet 2025, selon la presse, des Gripen thaïlandais frappent des positions cambodgiennes lors d''un conflit frontalier. Une étude de Jane''s publiée en 2012 estime son coût à l''heure de vol à environ 4 700 dollars, le plus bas des chasseurs comparés.\n\n## Place dans l''histoire\nLe **Gripen E**, plus grand, doté d''un radar AESA et d''un réacteur plus puissant, vole le 15 juin 2017 et est remis officiellement à l''armée de l''air suédoise le 20 octobre 2025. Le Brésil en a commandé 36 en 2014 et l''assemble sur place depuis 2023 ; la Thaïlande en commande quatre en août 2025 et la Colombie 17 le 15 novembre 2025, pour remplacer ses Kfir. L''Ukraine a signé avec la Suède une lettre d''intention portant sur 100 à 150 Gripen E, sans commande ferme.',
  description_en = E'## Genesis\nIn 1979 the Swedish government began studying a single aircraft for fighter, attack and reconnaissance duties, the **JAS** (*Jakt, Attack, Spaning*), to replace the Draken and the Viggen. The following year Saab-Scania, Ericsson, Svenska Radioaktiebolaget, Volvo Flygmotor and FFV formed the IG JAS industrial group. On 30 June 1982 the FMV procurement agency ordered five prototypes and thirty production aircraft for SEK 25.7 billion.\n\n## Design\nThe Gripen is a small canard delta, aerodynamically unstable and controlled by fly-by-wire, powered by a **Volvo RM12** derived from the American F404. It was built to operate from stretches of road under the Bas 90 dispersal system and to be rearmed in about ten minutes. Its start was difficult: the prototype, first flown on 9 December 1988, crashed at Linköping on 2 February 1989 after pilot-induced oscillation, and a production aircraft was destroyed over Stockholm on 8 August 1993.\n\n## Operational career\nDelivered to the Flygvapnet from June 1993, it first equipped the F 7 wing at Såtenäs; its entry into service is dated 1996 or 1997 depending on the source. The NATO-compatible C/D versions opened up exports: the Czech Republic leased fourteen from 2005, Hungary also leased the type, South Africa received 26 from 2008 and Thailand twelve from 2011. During the **Libyan intervention**, eight and later five Swedish Gripens based at Sigonella flew from 8 April 2011, first on air defence and then mostly reconnaissance: 650 missions and more than 150,000 photographs by 24 October. In July 2025, according to press reports, Thai Gripens struck Cambodian positions during a border conflict. A 2012 Jane''s study put its cost per flight hour at about USD 4,700, the lowest of the fighters compared.\n\n## Place in history\nThe larger **Gripen E**, with an AESA radar and a more powerful engine, first flew on 15 June 2017 and was formally handed over to the Swedish Air Force on 20 October 2025. Brazil ordered 36 in 2014 and has assembled them locally since 2023; Thailand ordered four in August 2025 and Colombia 17 on 15 November 2025 to replace its Kfirs. Ukraine signed a letter of intent with Sweden covering 100 to 150 Gripen Es, without a firm order.'
WHERE name = 'Saab JAS 39 Gripen';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'reduite' WHERE name = 'Saab JAS 39 Gripen';

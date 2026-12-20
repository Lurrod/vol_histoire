-- Douglas XTB2D-1 Skypirate
--
-- Photo : Douglas XTB2D-1 landing c1945.jpg
--   licence Public domain — U.S. Navy
--   https://commons.wikimedia.org/wiki/File:Douglas_XTB2D-1_landing_c1945.jpg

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
    'Douglas XTB2D Skypirate',
    'Douglas XTB2D Skypirate',
    'Douglas XTB2D-1 Skypirate',
    'Douglas XTB2D-1 Skypirate',
    'Un torpilleur monomoteur géant, conçu pour les porte-avions Midway et arrivé trop tard',
    'A giant single-engined torpedo bomber, built for the Midway-class carriers and ready too late',
    '/assets/airplanes/douglas-xtb2d.jpg',
    E'## Genèse\nEn 1939, les ingénieurs de **Douglas** Ed Heinemann et Bob Donovan commencent à étudier un remplaçant du torpilleur TBD Devastator. En 1942, leur équipe lance un nouveau projet, le « Devastator II ». Le 31 octobre 1943, quatre jours après la mise en production des très grands porte-avions de classe Midway, Douglas reçoit un contrat pour deux prototypes, désignés TB2D et baptisés « Skypirate ». L''avion, trop grand pour les ponts plus anciens, est conçu pour les Midway.\n\n## Conception\nLe TB2D est propulsé par un **Pratt & Whitney R-4360 Wasp Major** qui entraîne des hélices contrarotatives. Sous l''aile, des pylônes doivent porter quatre torpilles, comme la Mark 13, ou une charge de bombes équivalente ; la défense repose sur des canons d''aile et des mitrailleuses de 12,7 mm, dont une tourelle dorsale à commande électrique. Très grand pour un monomoteur, le TB2D aurait été le plus gros avion embarqué de son temps, et il emporte quatre fois la charge offensive du **Grumman TBF Avenger**. Le soutien de la Navy reste limité, et une recommandation d''annulation est émise dès le 20 mai 1944, au stade de la définition et de la maquette.\n\n## Essais\nLes deux prototypes, BuNo 36933 et 36934, sont prêts pour les essais en 1945. Le premier XTB2D-1 vole le 13 mars 1945 ; le second, dont le fuselage est allongé de 58 cm, vole plus tard dans l''été. Ni l''un ni l''autre ne porte d''armement pendant les essais. Les vols se déroulent comme prévu, mais l''effondrement des forces japonaises dans le Pacifique et les retards des Midway font disparaître le besoin : les 23 avions de présérie commandés sont annulés, les essais sont suspendus et les deux prototypes sont ferraillés en 1948.\n\n## Place dans l''histoire\nLe Skypirate est l''un des derniers avions conçus comme torpilleurs dédiés. Avec la fin de la Seconde Guerre mondiale, ce concept devenait dépassé, et l''appareil, taillé pour un seul type de porte-avions, n''a plus de raison d''être.',
    E'## Genesis\nIn 1939 **Douglas** designers Ed Heinemann and Bob Donovan began work on a replacement for the TBD Devastator torpedo bomber. In 1942 their team started a new project, the "Devastator II". On 31 October 1943, four days after the very large Midway-class aircraft carriers were ordered into production, Douglas received a contract for two prototypes, designated TB2D and named "Skypirate". The aircraft, too large for earlier decks, was designed for the Midway class.\n\n## Design\nThe TB2D was powered by a **Pratt & Whitney R-4360 Wasp Major** driving contra-rotating propellers. Underwing pylons were to carry four torpedoes, such as the Mark 13, or an equivalent bomb load; defence relied on wing cannon and 12.7 mm machine guns, including a power-operated dorsal turret. Very large for a single-engined aircraft, the TB2D would have been the largest carrier-borne aircraft of its day, carrying four times the weapon load of the **Grumman TBF Avenger**. Navy support remained limited, and a recommendation for cancellation was made as early as 20 May 1944, at the design and mock-up stage.\n\n## Testing\nThe two prototypes, BuNo 36933 and 36934, were ready for flight trials in 1945. The first XTB2D-1 flew on 13 March 1945; the second, with a fuselage lengthened by 58 cm, flew later that summer. Neither carried armament during testing. Trials went to schedule, but the collapse of Japanese forces in the Pacific and delays to the Midway class removed the need: the 23 pre-production aircraft on order were cancelled, trials were suspended and the two prototypes were scrapped in 1948.\n\n## Place in history\nThe Skypirate was one of the last aircraft designed as a dedicated torpedo bomber. With the end of the Second World War the concept had become outdated, and an aircraft tailored to a single type of carrier no longer had a reason to exist.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1942-01-01',
    '1945-03-13',
    NULL,
    550,
    2010,
    (SELECT id FROM manufacturer WHERE code = 'DOU'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Bombardier'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Douglas XTB2D Skypirate'), (SELECT id FROM tech WHERE name = 'Moteur à pistons en étoile')),
((SELECT id FROM airplanes WHERE name = 'Douglas XTB2D Skypirate'), (SELECT id FROM tech WHERE name = 'Hélices contrarotatives'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Douglas XTB2D Skypirate'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 14.02,
  wingspan          = 21.34,
  height            = 6.88,
  wing_area         = 56.2,
  empty_weight      = 8348,
  mtow              = 15767,
  service_ceiling   = 7500,
  climb_rate        = 7.1,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 3,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney R-4360-8 Wasp Major (3 000 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur en étoile',
  engine_type_en    = 'Radial piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **XTB2D-1** : deux prototypes (BuNo 36933 et 36934), le second au fuselage allongé de 58 cm\n- **Présérie** : 23 appareils commandés puis annulés après la guerre\n- **Skypirate** : nom officiel ; « Devastator II » désigne le projet',
  variants_en       = E'- **XTB2D-1**: two prototypes (BuNo 36933 and 36934), the second with a fuselage lengthened by 58 cm\n- **Pre-production**: 23 aircraft ordered, then cancelled after the war\n- **Skypirate**: official name; "Devastator II" refers to the project',

  -- Strate 4 : qualitatif
  nickname          = 'Skypirate',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Douglas_XTB2D_Skypirate',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Douglas_XTB2D_Skypirate',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'U.S. Navy',
  image_licence     = 'Public domain'
WHERE name = 'Douglas XTB2D Skypirate';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Douglas XTB2D Skypirate';

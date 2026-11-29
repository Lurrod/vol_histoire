-- Tupolev Tu-14
--
-- Photo : Tu-14 01 00089082.jpg
--   licence Public domain — SDASM Archives
--   https://commons.wikimedia.org/wiki/File:Tu-14_01_00089082.jpg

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
    'Tu-14',
    'Tu-14',
    'Tupolev Tu-14',
    'Tupolev Tu-14',
    'Battu par l''Il-28 comme bombardier, il porta la torpille pour l''aviation navale soviétique',
    'Beaten by the Il-28 as a bomber, it carried torpedoes for Soviet Naval Aviation',
    '/assets/airplanes/tu14-bosun.jpg',
    E'## Genèse\nLe Tu-14 naît d''un échec. Pour concurrencer l''**Iliouchine Il-28**, **Tupolev** avait dessiné le « 73 », un bombardier triréacteur : deux **Rolls-Royce Nene** sous les ailes et un **Derwent** dans la queue. L''arrivée du **Klimov VK-1**, version plus puissante du Nene, permet de supprimer le troisième moteur ; le projet devient le « 81 », auquel s''ajoute un radar de navigation PSBN qui exige un cinquième membre d''équipage. Les forces aériennes le refusent, et Tupolev retravaille l''avion pour n''en garder que trois.\n\n## Conception\nLes tourelles dorsale et ventrale disparaissent. Restent le pilote, un navigateur-bombardier et un mitrailleur logé dans son propre compartiment pressurisé, derrière une tourelle de queue KDU-81 à deux canons **NR-23** de 23 mm ; deux autres NR-23 sont fixés dans le nez, et la soute emporte jusqu''à 3 000 kg de bombes, de mines ou de torpilles. Construit à partir d''août 1949 avec des éléments des Tu-73S annulés, le prototype vole le 13 octobre 1949. Les essais d''État, du 23 janvier au 27 mai 1950, aboutissent à une acceptation sous conditions : corriger la tourelle, ajouter des sièges éjectables pour le pilote et le mitrailleur, un dégivrage à air chaud et un nouvel affût de canons. Les cinq premiers avions de présérie, bâtis avec des pièces de Tu-73S, n''en bénéficient pas.\n\n## Carrière opérationnelle\nL''un d''eux est confié à l''aviation de la Marine soviétique, qui l''évalue comme bombardier-torpilleur. Le sixième avion, qui intègre toutes les corrections et le siège éjectable demandé par la Marine pour le navigateur, est évalué en mai 1951 et recommandé pour la série sous le nom de **Tu-14T**. Il entre en service en 1952 : environ 150 exemplaires équipent les régiments de mines et torpilles de l''aviation navale jusqu''en 1959, sous le nom de code OTAN *Bosun*. Retirés, plusieurs servent ensuite de bancs d''essai, notamment pour des statoréacteurs. Une version de reconnaissance, le « 89 », vole le 23 mars 1951, mais les forces aériennes ont déjà choisi l''**Il-28R** et Tupolev ne la présente pas aux essais d''État.\n\n## Place dans l''histoire\nBattu par l''Il-28 auprès de l''aviation de bombardement, le Tu-14 trouve une seconde vie au-dessus de la mer, le temps d''une carrière de sept ans. Les sources divergent sur une éventuelle exportation : un auteur affirme que jusqu''à 50 Tu-14T d''occasion auraient été livrés à la Chine, mais aucune source russe, aucun document ni aucune photographie ne le confirme, et une confusion avec les **Tu-16** livrés à partir de 1958 est plausible.',
    E'## Genesis\nThe Tu-14 was born of a failure. To compete with the **Ilyushin Il-28**, **Tupolev** had drawn up the ''73'', a three-engined bomber: two **Rolls-Royce Nenes** under the wings and a **Derwent** in the tail. The arrival of the **Klimov VK-1**, a more powerful version of the Nene, made the third engine unnecessary; the project became the ''81'', to which a PSBN navigation radar was added, requiring a fifth crew member. The Air Force turned it down, and Tupolev reworked the aircraft to keep only three.\n\n## Design\nThe dorsal and ventral turrets disappeared. What remained were the pilot, a bombardier-navigator and a gunner in his own pressurised compartment, behind a KDU-81 tail turret with two 23 mm **NR-23** cannon; two more NR-23s were fixed in the nose, and the bomb bay carried up to 3,000 kg of bombs, mines or torpedoes. Built from August 1949 using parts of the cancelled Tu-73S, the prototype flew on 13 October 1949. State trials, from 23 January to 27 May 1950, ended in conditional acceptance: fix the turret, add ejection seats for the pilot and gunner, hot-air de-icing and a new gun mount. The first five pre-production aircraft, built with Tu-73S parts, did not receive these changes.\n\n## Operational career\nOne of them went to Soviet Naval Aviation, which evaluated it as a torpedo bomber. The sixth aircraft, incorporating every fix and the navigator''s ejection seat requested by the Navy, was evaluated in May 1951 and recommended for production as the **Tu-14T**. It entered service in 1952: about 150 equipped the mine-torpedo regiments of Naval Aviation until 1959, under the NATO reporting name *Bosun*. Once withdrawn, several became test beds, notably for ramjet engines. A reconnaissance version, the ''89'', flew on 23 March 1951, but the Air Force had already chosen the **Il-28R** and Tupolev did not submit it for State trials.\n\n## Place in history\nBeaten by the Il-28 for the bomber force, the Tu-14 found a second life over the sea, for a seven-year career. Sources diverge on a possible export: one author claims that up to 50 second-hand Tu-14Ts were delivered to China, but no Russian source, document or photograph confirms it, and confusion with the **Tu-16s** delivered from 1958 is plausible.',
    (SELECT id FROM countries WHERE code = 'RUS'),
    NULL,
    '1949-10-13',
    '1952-01-01',
    845,
    2870,
    (SELECT id FROM manufacturer WHERE code = 'TUP'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Bombardier'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Tu-14'), (SELECT id FROM tech WHERE name = 'Réacteur Klimov VK-1'));

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Tu-14'), (SELECT id FROM armement WHERE name = 'NR-23'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Tu-14'), (SELECT id FROM missions WHERE name = 'Attaque antinavire'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 21.95,
  wingspan          = 21.69,
  height            = NULL,
  wing_area         = NULL,
  empty_weight      = 14930,
  mtow              = 25350,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 3,

  -- Strate 2 : motorisation
  engine_name       = 'Klimov VK-1',
  engine_count      = 2,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 26.48,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 150,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **« 81 »** : désignation interne du prototype biréacteur à moteurs VK-1, premier vol le 13 octobre 1949\n- **Tu-14** : version de bombardier léger, non retenue par les forces aériennes\n- **Tu-14T** : bombardier-torpilleur de l''aviation navale, environ 150 exemplaires en service de 1952 à 1959\n- **Tu-14R (« 89 »)** : reconnaissance photographique de jour et de nuit, prototype seul, premier vol le 23 mars 1951\n- **« 93 »** : dérivé du Tu-14T à moteurs VK-5 ou VK-7, resté sur la planche à dessin',
  variants_en       = E'- **''81''**: in-house designation of the twin-engined VK-1 prototype, first flight on 13 October 1949\n- **Tu-14**: light bomber version, not accepted by the Air Force\n- **Tu-14T**: Naval Aviation torpedo bomber, about 150 in service from 1952 to 1959\n- **Tu-14R (''89'')**: day and night photo-reconnaissance version, prototype only, first flight on 23 March 1951\n- **''93''**: proposed Tu-14T derivative with VK-5 or VK-7 engines, never built',

  -- Strate 4 : qualitatif
  nickname          = 'Bosun',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Tupolev_Tu-14',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Tupolev_Tu-14',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'SDASM Archives',
  image_licence     = 'Public domain'
WHERE name = 'Tu-14';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Tu-14';

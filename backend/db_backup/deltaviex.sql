-- SNCASO-ONERA Deltaviex
--
-- Photo : Deltaviex (MAA).jpg
--   licence CC BY-SA 3.0 — Duch.seb
--   https://commons.wikimedia.org/wiki/File:Deltaviex_(MAA).jpg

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
    'SNCASO Deltaviex',
    'SNCASO Deltaviex',
    'SNCASO-ONERA Deltaviex',
    'SNCASO-ONERA Deltaviex',
    'Minuscule avion à ailes très fléchées de 3,4 m d''envergure, piloté par des jets d''air du compresseur',
    'A tiny aircraft with highly swept wings of 3.4 m span, controlled by jets of compressor air',
    '/assets/airplanes/sncaso-deltaviex.jpg',
    E'## Genèse\nAu début des années 1950, peu d''appareils opérationnels franchissent le mur du son autrement qu''en piqué, et la France étudie des voilures à très forte flèche. Le **Deltaviex**, dont le nom vient du projet Delta VX d''Alliet à l''ONERA, est conçu à partir de 1953 et construit par la **SNCASO** à Courbevoie. Il doit éprouver une idée précise : commander le roulis et le lacet non par des gouvernes classiques, mais par de fins jets d''air prélevés sur le compresseur du moteur.\n\n## Conception\nMalgré son nom, il n''a pas d''aile delta : ses ailes sont fortement fléchées, 70° au bord d''attaque et environ 40° au bord de fuite, et très minces. Leur envergure de 3,4 m (3,5 m selon une source) permet de le loger entier dans une soufflerie supersonique. Un turboréacteur **Turbomeca Marboré** de 3,92 kN souffle de l''air par des trous de 700 µm aux bords de fuite des volets et dans la dérive, qui n''a pas de gouverne. Le poste monoplace, d''abord à vitres ovales gênant la vue, est modifié au moins une fois, et le train tricycle est rétractable.\n\n## Essais\nLe premier vol a lieu le 30 avril 1954 à Brétigny-sur-Orge, avec Robert Fouquet : de simples « sauts de puce » qui révèlent l''instabilité de l''appareil. Le soufflage des volets est alors installé, et les vols reprennent le 21 septembre 1955. Le secret dure jusqu''à une présentation devant la presse le 8 novembre 1956 ; l''appareil est alors présenté en vol au président René Coty. L''avion passe ensuite dans les souffleries de Chalais-Meudon et de Modane, mais les sources divergent : l''une affirme qu''il n''a jamais volé pour de vrai, jugé trop instable et dangereux, sans siège éjectable.\n\n## Place dans l''histoire\nLe Deltaviex est resté un exemplaire unique. Il a servi à étudier les volets fluides et est présenté par certaines sources comme le premier système de commande actif au monde. L''appareil est vendu à un garagiste qui en fait son enseigne, puis retrouvé en 1984 par l''association Ailes Anciennes Toulouse, qui le restaure depuis 2015.',
    E'## Genesis\nIn the early 1950s few operational aircraft could pass the sound barrier other than in a dive, and France was studying very highly swept wings. The **Deltaviex**, whose name comes from the Delta VX design by Alliet at ONERA, was designed from 1953 and built by **SNCASO** at Courbevoie. It was to test one specific idea: controlling roll and yaw not with conventional control surfaces but with fine jets of air bled from the engine''s compressor.\n\n## Design\nDespite its name it had no delta wing: its wings were strongly swept, 70° on the leading edge and about 40° on the trailing edge, and very thin. Their span of 3.4 m (3.5 m according to one source) let the whole aircraft fit in a supersonic wind tunnel. A 3.92 kN **Turbomeca Marboré** turbojet blew air through 700 µm holes in the flap trailing edges and in the fin, which had no rudder. The single-seat cockpit, at first with oval windows that hampered the view, was modified at least once, and the tricycle undercarriage retracted.\n\n## Testing\nThe first flight took place on 30 April 1954 at Brétigny-sur-Orge with Robert Fouquet: mere "flea hops" that revealed the aircraft''s instability. Blown flaps were then fitted, and flights resumed on 21 September 1955. Secrecy lasted until a press event on 8 November 1956; the aircraft was then shown in flight to President René Coty. The aircraft then went to the wind tunnels at Chalais-Meudon and Modane, but the sources diverge: one claims it never truly flew, judged too unstable and dangerous, without an ejection seat.\n\n## Place in history\nThe Deltaviex remained a one-off. It was used to study fluidic flaps and, according to the French source, is described by some sources as the world''s first active control system. The airframe was sold to a garage owner who used it as a sign, then recovered in 1984 by the Ailes Anciennes Toulouse association, which has been restoring it since 2015.',
    (SELECT id FROM countries WHERE code = 'FRA'),
    '1953-01-01',
    '1954-04-30',
    NULL,
    400,
    300,
    (SELECT id FROM manufacturer WHERE code = 'SNCASO'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'SNCASO Deltaviex'), (SELECT id FROM tech WHERE name = 'Aile à forte flèche'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'SNCASO Deltaviex'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 7.1,
  wingspan          = 3.4,
  height            = 2.5,
  wing_area         = NULL,
  empty_weight      = 555,
  mtow              = 920,
  service_ceiling   = NULL,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Turbomeca Marboré II',
  engine_count      = 1,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 3.92,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **Deltaviex** : exemplaire unique, monoplace à ailes très fléchées et volets soufflés\n- **Cockpit modifié** : verrière à vitres ovales remplacée par un vitrage plus classique\n- **Dérive ventrale** : ajoutée à la place de la roulette de queue des premiers essais',
  variants_en       = E'- **Deltaviex**: sole example, single-seater with highly swept wings and blown flaps\n- **Modified cockpit**: oval-windowed canopy replaced by more conventional glazing\n- **Ventral fin**: added in place of the tail bumper wheel used in early tests',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/SNCASO_Deltaviex',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/SNCASO_Deltaviex',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Duch.seb',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'SNCASO Deltaviex';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'SNCASO Deltaviex';

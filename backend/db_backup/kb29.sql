-- Boeing KB-29 Superfortress
--
-- Photo : 91st Air Refueling Squadron KB-29P Superfortress formation 1951.jpg
--   licence Public domain — United States Air Force
--   https://commons.wikimedia.org/wiki/File:91st_Air_Refueling_Squadron_KB-29P_Superfortress_formation_1951.jpg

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
    'KB-29 Superfortress',
    'KB-29 Superfortress',
    'Boeing KB-29 Superfortress',
    'Boeing KB-29 Superfortress',
    'B-29 reconverti en ravitailleur, qui inaugure la perche rigide avec le KB-29P',
    'B-29 converted into a tanker, which introduced the rigid flying boom with the KB-29P',
    '/assets/airplanes/boeing-kb29.jpg',
    E'## Genèse\nAprès la Seconde Guerre mondiale, le ravitaillement en vol devient un enjeu stratégique, surtout aux États-Unis. Le **B-29 Superfortress**, construit à près de quatre mille exemplaires, est un candidat naturel au rôle de citerne volante et il est déjà en passe de devenir obsolète comme bombardier. L''usine Boeing de Wichita convertit donc des B-29 existants en **KB-29**. Les 509th et 43d Air Refueling Squadrons sont créés en 1948 pour mettre en œuvre les premiers.\n\n## Conception\nLe **KB-29M** utilise le système dit du tuyau bouclé : le ravitailleur déroule un câble lesté, l''avion à ravitailler un câble à grappin, les deux s''accrochent en vol et le tuyau est halé à bord. Le procédé, lourd, exige un équipage nombreux, aussi certains KB-29M reçoivent-ils le système à panier et sonde (*probe-and-drogue*), mis au point par Flight Refuelling Ltd en Grande-Bretagne pour les chasseurs monoplaces. Le **KB-29P** inaugure une perche rigide télescopique, pilotée par un opérateur grâce à ses gouvernes en V, que l''US Air Force adopte ensuite pour tous ses ravitailleurs.\n\n## Carrière opérationnelle\nEn mars 1949, des KB-29 ravitaillent à quatre reprises le B-50 **Lucky Lady II** lors de son tour du monde sans escale de 37 742 km. Pendant la guerre de Corée, le 6 juillet 1951, un KB-29 ravitaille trois RF-80A de reconnaissance partant pour la Corée du Nord, c''est le premier ravitaillement en vol au cours d''une mission de guerre. Mais les avions à hélices vont trop lentement : un chasseur ou un bombardier à réaction doit réduire sa vitesse et son altitude, et les F-86 sortent leur train comme aérofrein. Le KB-29P vole au 420th Air Refueling Squadron de RAF Sculthorpe au milieu des années 1950.\n\n## Place dans l''histoire\nLa carrière du KB-29 dure moins de dix ans, et il quitte le service en 1957. Il a pourtant servi de banc d''essai aux deux grandes méthodes du ravitaillement en vol, la perche rigide, qui équipe le **KC-97 Stratofreighter**, puis les **KC-135**, KC-10 et KC-46, et le panier. Un KB-29M modifié, l''YKB-29T, reçoit deux tuyaux supplémentaires en bout d''aile et sert de prototype au **KB-50D**.',
    E'## Genesis\nAfter the Second World War, aerial refuelling became a strategic issue, especially in the United States. The **B-29 Superfortress**, built in nearly four thousand examples, was a natural candidate for the flying tanker role and was already becoming obsolete as a bomber. Boeing''s Wichita plant therefore converted existing B-29s into **KB-29s**. The 509th and 43d Air Refueling Squadrons were created in 1948 to operate the first of them.\n\n## Design\nThe **KB-29M** used the looped-hose method: the tanker reeled out a weighted cable, the receiver a cable ending in a grapnel, the two snagged in flight and the hose was hauled aboard. The method was clumsy and needed a large crew, so some KB-29Ms were given the probe-and-drogue system developed by Flight Refuelling Ltd in Britain for single-seat fighters. The **KB-29P** introduced a rigid telescopic boom, flown by an operator through its V-shaped control surfaces, which the US Air Force then adopted for all its tankers.\n\n## Operational career\nIn March 1949 KB-29s refuelled the B-50 **Lucky Lady II** four times during her 37,742 km non-stop circumnavigation. During the Korean War, on 6 July 1951, a KB-29 refuelled three RF-80A reconnaissance aircraft leaving for North Korea, the first aerial refuelling during a wartime mission. But the propeller tankers were too slow: a jet fighter or bomber had to cut speed and altitude, and F-86s lowered their landing gear as an air brake. The KB-29P flew with the 420th Air Refueling Squadron at RAF Sculthorpe in the mid-1950s.\n\n## Place in history\nThe KB-29''s career lasted less than ten years, and it left service in 1957. Yet it was the testbed for the two main methods of aerial refuelling, the rigid boom, which equipped the **KC-97 Stratofreighter**, then the **KC-135**, KC-10 and KC-46, and the drogue. A modified KB-29M, the YKB-29T, received two extra hoses at the wingtips and served as the prototype for the **KB-50D**.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    NULL,
    '1948-01-01',
    640,
    3700,
    (SELECT id FROM manufacturer WHERE code = 'BOE'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Ravitailleur'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'KB-29 Superfortress'), (SELECT id FROM tech WHERE name = 'Moteur à pistons en étoile')),
((SELECT id FROM airplanes WHERE name = 'KB-29 Superfortress'), (SELECT id FROM tech WHERE name = 'Système de ravitaillement en vol')),
((SELECT id FROM airplanes WHERE name = 'KB-29 Superfortress'), (SELECT id FROM tech WHERE name = 'Perche de ravitaillement en vol'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'KB-29 Superfortress'), (SELECT id FROM missions WHERE name = 'Ravitaillement en vol'));

-- Conflits
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'KB-29 Superfortress'), (SELECT id FROM wars WHERE name = 'Guerre de Corée'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 36.6,
  wingspan          = 43.05,
  height            = 9.02,
  wing_area         = 161.3,
  empty_weight      = 31303,
  mtow              = 62823,
  service_ceiling   = 12000,
  climb_rate        = 2.5,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Wright R-3350 (2 200 ch)',
  engine_count      = 4,
  engine_type       = 'Moteur en étoile',
  engine_type_en    = 'Radial engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 282,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **KB-29M** : premier ravitailleur, système du tuyau bouclé puis panier et sonde, 92 exemplaires\n- **B-29MR** : appareil receveur associé au KB-29M, 74 exemplaires\n- **KB-29P** : version à perche rigide télescopique, 116 exemplaires\n- **YKB-29T** : KB-29M modifié avec deux tuyaux supplémentaires en bout d''aile, prototype du KB-50D',
  variants_en       = E'- **KB-29M**: first tanker, looped-hose then probe-and-drogue system, 92 built\n- **B-29MR**: receiver aircraft paired with the KB-29M, 74 built\n- **KB-29P**: version with a rigid telescopic boom, 116 built\n- **YKB-29T**: KB-29M modified with two extra hoses at the wingtips, prototype of the KB-50D',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Boeing_KB-29',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Boeing_KB-29_Superfortress',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'U.S. Air Force',
  image_licence     = 'Public domain'
WHERE name = 'KB-29 Superfortress';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'KB-29 Superfortress';

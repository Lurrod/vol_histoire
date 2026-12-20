-- Northrop YB-35 (XB-35)
--
-- Photo : XB35-8 300.jpg
--   licence Public domain — auteur non indiqué
--   https://commons.wikimedia.org/wiki/File:XB35-8_300.jpg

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
    'Northrop YB-35',
    'Northrop YB-35',
    'Northrop YB-35 (XB-35)',
    'Northrop YB-35 (XB-35)',
    'Une aile volante de 52 mètres à quatre hélices propulsives contrarotatives, vaincue par ses réducteurs',
    'A 52-metre flying wing with four contra-rotating pusher propellers, beaten by its gearboxes',
    '/assets/airplanes/northrop-yb35.jpg',
    E'## Genèse\n**Jack Northrop** fait de l''aile volante, sans fuselage ni empennage, l''axe de ses recherches depuis les années 1930. En avril 1941, l''US Army Air Forces lancent l''étude d''un bombardier intercontinental capable d''emporter 4 500 kg de bombes sur 16 000 km aller-retour, de quoi frapper l''Europe occupée si la Grande-Bretagne tombait. L''appel d''offres va d''abord à Boeing et Consolidated, ce qui donne le **Convair B-36**, puis Northrop est invité à participer à son tour. Le 22 novembre 1941, un contrat est signé pour un **XB-35**, avec une option pour un second prototype, et le 30 septembre 1943 treize exemplaires de présérie, les YB-35, sont commandés. Un modèle réduit au tiers, le **N-9M**, sert d''abord à tester la formule.\n\n## Conception\nL''équipage, le carburant et la charge de bombes se logent dans une aile de 52,43 m d''envergure, qui emploie un nouvel alliage d''aluminium d''Alcoa. Le pilotage en lacet se fait sans dérive, par des volets doubles en bout d''aile : ils s''ouvrent d''un seul côté pour freiner et faire virer l''avion. Quatre moteurs **Pratt & Whitney R-4360** de 3 000 ch entraînent chacun deux hélices contrarotatives à quatre pales, en position propulsive, par de longs arbres. L''armement prévu atteint vingt mitrailleuses de 12,7 mm ou canons de 20 mm dans six tourelles télécommandées.\n\n## Essais\nLe premier XB-35 vole le 25 juin 1946, de Hawthorne à Muroc. Moteurs et hélices, fournis par l''armée sans essai de compatibilité, vibrent de plus en plus et les hélices contrarotatives tombent souvent en panne ; après dix-neuf vols, Northrop cloue lui-même le premier avion au sol, et le second après huit vols. Les hélices classiques qui les remplacent réduisent nettement les performances. Seul le premier YB-35 vole, le 15 mai 1948 ; les essais prouvent qu''il est apte au vol, puis il reste garé plus d''un an avant d''être ferraillé le 20 juillet 1949.\n\n## Place dans l''histoire\nLe programme est abandonné pour ses difficultés techniques, ses retards, ses dépassements de budget et l''obsolescence des moteurs à pistons face au réacteur. Deux cellules sont converties en **Northrop YB-49** à huit réacteurs, d''autres en **YRB-49A** de reconnaissance ; onze des treize YB-35 commandés changent ainsi de motorisation. Jack Northrop accusera plus tard le secrétaire à l''Air Force, Stuart Symington, d''avoir fait annuler le programme parce qu''il refusait de fusionner avec Convair ; d''autres observateurs invoquent les problèmes de performance et le poids politique du B-36, dont une série d''un peu plus de 380 exemplaires sera construite.',
    E'## Genesis\n**Jack Northrop** had made the flying wing, with no fuselage or tail, the focus of his research since the 1930s. In April 1941 the US Army Air Forces launched a study for an intercontinental bomber able to carry 4,500 kg of bombs on a 16,000 km round trip, enough to strike occupied Europe if Britain fell. The invitation to tender went first to Boeing and Consolidated, which led to the **Convair B-36**, then Northrop was invited to take part in turn. On 22 November 1941 a contract was signed for an **XB-35**, with an option for a second prototype, and on 30 September 1943 thirteen pre-production YB-35s were ordered. A one-third scale model, the **N-9M**, was first used to test the formula.\n\n## Design\nCrew, fuel and bomb load were housed in a wing of 52.43 m span, built with a new Alcoa aluminium alloy. Yaw control had no fin, relying on double split flaps at the wingtips: opened on one side only, they brake the aircraft and turn it. Four 3,000 hp **Pratt & Whitney R-4360** engines each drove two four-blade contra-rotating propellers, in pusher position, through long shafts. Planned armament reached twenty 12.7 mm machine guns or 20 mm cannon in six remotely controlled turrets.\n\n## Testing\nThe first XB-35 flew on 25 June 1946, from Hawthorne to Muroc. The engines and propellers, supplied by the Army without compatibility trials, vibrated more and more and the contra-rotating propellers often failed; after nineteen flights Northrop itself grounded the first aircraft, and the second after eight. The conventional propellers that replaced them cut performance markedly. Only the first YB-35 flew, on 15 May 1948; the trials proved it airworthy, then it sat parked for over a year before being scrapped on 20 July 1949.\n\n## Place in history\nThe programme was abandoned for its technical difficulties, its delays, its cost overruns and the obsolescence of piston engines in the face of the jet. Two airframes were converted into the eight-jet **Northrop YB-49**, others into the **YRB-49A** reconnaissance aircraft; eleven of the thirteen YB-35s ordered thus changed powerplant. Jack Northrop later accused Air Force Secretary Stuart Symington of cancelling the programme because he refused to merge with Convair; other observers point to the performance problems and the political weight of the B-36, of which just over 380 would be built.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1941-11-22',
    '1948-05-15',
    NULL,
    629,
    12100,
    (SELECT id FROM manufacturer WHERE code = 'NOR'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Bombardier'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Northrop YB-35'), (SELECT id FROM tech WHERE name = 'Aile volante')),
((SELECT id FROM airplanes WHERE name = 'Northrop YB-35'), (SELECT id FROM tech WHERE name = 'Moteur à pistons en étoile'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Northrop YB-35'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 16.18,
  wingspan          = 52.43,
  height            = 6.19,
  wing_area         = 370,
  empty_weight      = 41277,
  mtow              = 94801,
  service_ceiling   = 12100,
  climb_rate        = 3.18,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 9,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney R-4360 Wasp Major (3 000 ch)',
  engine_count      = 4,
  engine_type       = 'Moteur en étoile',
  engine_type_en    = 'Radial engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = NULL,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **XB-35** : deux prototypes, premier vol le 25 juin 1946, ferraillés en août 1949\n- **YB-35** : treize avions de présérie commandés en 1943, un seul a volé\n- **YB-49 / YRB-49A** : conversions à réaction, à huit puis six réacteurs\n- **EB-35B / XB2T** : projets d''essai de turbopropulseur et de la Navy, annulés',
  variants_en       = E'- **XB-35**: two prototypes, first flight on 25 June 1946, scrapped in August 1949\n- **YB-35**: thirteen pre-production aircraft ordered in 1943, only one flew\n- **YB-49 / YRB-49A**: jet conversions, with eight then six jet engines\n- **EB-35B / XB2T**: turboprop test and US Navy projects, cancelled',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Northrop_YB-35',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Northrop_YB-35',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'Northrop YB-35';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Northrop YB-35';

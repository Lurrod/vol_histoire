-- General Dynamics–Grumman F-111B
--
-- Photo : F-111B prototype in flight c1965.jpg
--   licence Public domain — U.S. Navy
--   https://commons.wikimedia.org/wiki/File:F-111B_prototype_in_flight_c1965.jpg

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
    'F-111B',
    'F-111B',
    'General Dynamics–Grumman F-111B',
    'General Dynamics–Grumman F-111B',
    'Le F-111 de la Navy : un intercepteur de flotte à six missiles Phoenix, plombé par son poids',
    'The Navy''s F-111: a six-Phoenix fleet interceptor, dragged down by its weight',
    '/assets/airplanes/f111b.jpg',
    E'## Genèse\nAu début des années 1960, l''US Navy veut un intercepteur à long rayon d''action et grande endurance pour protéger ses groupes aéronavals contre les missiles antinavires lancés par les bombardiers soviétiques **Tu-16** et **Tu-22**. L''US Air Force, elle, cherche un avion de frappe capable de pénétrer à très basse altitude. Le 14 février 1961, le secrétaire à la Défense **Robert McNamara** ordonne d''étudier un appareil commun aux deux armées : c''est le programme **TFX**, fondé pour l''essentiel sur le besoin de l''Air Force. En novembre 1962, il retient la proposition de **General Dynamics** pour sa plus grande communauté entre versions, alors que le comité de sélection préférait Boeing.\n\n## Conception\nLe F-111B partage la cellule et les turbofans **Pratt & Whitney TF30** du F-111A, ainsi que l''équipage assis côte à côte dans une capsule éjectable. Son nez est raccourci de 2,59 m pour tenir sur les ascenseurs des porte-avions et son envergure allongée de 1,07 m pour durer plus longtemps sur zone ; l''aile à **géométrie variable** passe de 16 à 72,5° de flèche. Il emporte le radar Doppler **AN/AWG-9** et six missiles **AIM-54 Phoenix**, quatre sous les ailes et deux en soute. Faute d''expérience des avions embarqués, General Dynamics confie à **Grumman** l''assemblage et les essais.\n\n## Essais\nLe premier F-111B vole le 18 mai 1965, avec des sièges éjectables faute de capsule. Il souffre d''un excès de poids : les gains sur la cellule sont absorbés par la capsule et l''avion manque de puissance. En mars 1968, devant le Congrès, le vice-amiral **Thomas Connolly** affirme qu''« il n''y a pas assez de puissance dans toute la chrétienté » pour en faire l''avion voulu ; en mai, les commissions refusent de financer la série et, en juillet, le Pentagone arrête les travaux. Sept F-111B sont livrés jusqu''en février 1969 ; l''un d''eux mène sans difficulté des essais sur l''USS **Coral Sea** en juillet 1968, et quatre servent à **Hughes** pour mettre au point le Phoenix.\n\n## Place dans l''histoire\nLes sept avions totalisent 1 748 heures en 1 173 vols ; deux sont perdus et un troisième gravement endommagé, et le dernier vol a lieu à la mi-1971. Leur héritier est le **F-14 Tomcat**, issu du modèle 303 que Grumman étudiait depuis 1966 : il reprend le radar AWG-9, les Phoenix, les TF30 et l''aile à géométrie variable, dans une cellule plus légère et plus manœuvrante. L''échec du F-111B montre les limites du chasseur commun voulu par McNamara : la Navy ne voulait pas d''un intercepteur de flotte qui était, au fond, un bombardier d''attaque de l''Air Force converti.',
    E'## Genesis\nIn the early 1960s the US Navy wanted a long-range, high-endurance interceptor to protect its carrier battle groups against anti-ship missiles launched by Soviet **Tu-16** and **Tu-22** bombers. The US Air Force, for its part, sought a strike aircraft able to penetrate at very low altitude. On 14 February 1961 Secretary of Defense **Robert McNamara** ordered the services to study a single aircraft for both: this was the **TFX** programme, based largely on the Air Force requirement. In November 1962 he picked **General Dynamics**'' proposal for its greater commonality between versions, although the selection board had preferred Boeing.\n\n## Design\nThe F-111B shared the airframe and **Pratt & Whitney TF30** turbofans of the F-111A, as well as the side-by-side crew seating in an escape capsule. Its nose was 2.59 m shorter to fit carrier elevators and its span 1.07 m longer for more time on station; the **variable-geometry** wing swept from 16 to 72.5 degrees. It carried the **AN/AWG-9** pulse-Doppler radar and six **AIM-54 Phoenix** missiles, four under the wings and two in the weapons bay. Lacking experience with carrier aircraft, General Dynamics teamed with **Grumman** for assembly and testing.\n\n## Testing\nThe first F-111B flew on 18 May 1965, with ejection seats as the capsule was not yet ready. It suffered from excess weight: savings on the airframe were eaten up by the capsule, and the aircraft was underpowered. In March 1968, before Congress, Vice Admiral **Thomas Connolly** declared that "there isn''t enough power in all Christendom" to make it the aircraft the Navy wanted; in May the committees refused to fund production and in July the Pentagon stopped work. Seven F-111Bs were delivered by February 1969; one completed carrier trials aboard USS **Coral Sea** without issue in July 1968, and four were used by **Hughes** to develop the Phoenix.\n\n## Place in history\nThe seven aircraft logged 1,748 hours over 1,173 flights; two were lost and a third badly damaged, and the last flight took place in mid-1971. Their heir was the **F-14 Tomcat**, derived from the Model 303 Grumman had been studying since 1966: it took over the AWG-9 radar, the Phoenix, the TF30s and the swing wing, in a lighter and more manoeuvrable airframe. The F-111B''s failure showed the limits of McNamara''s common fighter: the Navy did not want a fleet air defence fighter that was, in essence, a converted Air Force strike bomber.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1961-02-14',
    '1965-05-18',
    NULL,
    2655,
    5150,
    (SELECT id FROM manufacturer WHERE code = 'GD'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Intercepteur'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'F-111B'), (SELECT id FROM tech WHERE name = 'Aile à géométrie variable')),
((SELECT id FROM airplanes WHERE name = 'F-111B'), (SELECT id FROM tech WHERE name = 'Radar AN/AWG-9')),
((SELECT id FROM airplanes WHERE name = 'F-111B'), (SELECT id FROM tech WHERE name = 'Moteurs à turbofan')),
((SELECT id FROM airplanes WHERE name = 'F-111B'), (SELECT id FROM tech WHERE name = 'Réacteur à postcombustion')),
((SELECT id FROM airplanes WHERE name = 'F-111B'), (SELECT id FROM tech WHERE name = 'Poste de pilotage côte à côte')),
((SELECT id FROM airplanes WHERE name = 'F-111B'), (SELECT id FROM tech WHERE name = 'Système navalisé'));

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'F-111B'), (SELECT id FROM armement WHERE name = 'AIM-54 Phoenix'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'F-111B'), (SELECT id FROM missions WHERE name = 'Interception')),
((SELECT id FROM airplanes WHERE name = 'F-111B'), (SELECT id FROM missions WHERE name = 'Patrouille aérienne de combat')),
((SELECT id FROM airplanes WHERE name = 'F-111B'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 20.98,
  wingspan          = 21.3,
  height            = 4.8,
  wing_area         = 60.9,
  empty_weight      = 20910,
  mtow              = 39900,
  service_ceiling   = 19800,
  climb_rate        = 108,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney TF30-P-12',
  engine_count      = 2,
  engine_type       = 'Turbofan avec postcombustion',
  engine_type_en    = 'Afterburning turbofan',
  thrust_dry        = 47.8,
  thrust_wet        = 90.1,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 7,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **F-111B n° 1 à 3** : prototypes initiaux, à sièges éjectables\n- **F-111B n° 4 et 5** : prototypes à cellule allégée, avec capsule éjectable\n- **F-111B n° 6 et 7** : présérie à TF30-P-12, fuselage allongé d''environ 0,6 m\n- **Entrées d''air Triple Plow I et II** : redessinées en 1965-1966 contre le décrochage des réacteurs',
  variants_en       = E'- **F-111B Nos. 1 to 3**: initial prototypes, with ejection seats\n- **F-111B Nos. 4 and 5**: prototypes with lightened airframes and escape capsule\n- **F-111B Nos. 6 and 7**: near-production aircraft with TF30-P-12 engines, fuselage about 0.6 m longer\n- **Triple Plow I and II intakes**: redesigned in 1965-1966 to cure engine stalls',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/General_Dynamics–Grumman_F-111B',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/General_Dynamics–Grumman_F-111B',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'U.S. Navy',
  image_licence     = 'Public domain'
WHERE name = 'F-111B';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'F-111B';

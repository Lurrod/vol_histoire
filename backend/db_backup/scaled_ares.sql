-- Scaled Composites Model 151 ARES
--
-- Photo : Scaled Composites ARES 151.jpg
--   licence CC BY-SA 3.0 — Resplendent
--   https://commons.wikimedia.org/wiki/File:Scaled_Composites_ARES_151.jpg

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
    'Scaled Composites ARES',
    'Scaled Composites ARES',
    'Scaled Composites Model 151 ARES',
    'Scaled Composites Model 151 ARES',
    'Démonstrateur d''appui rapproché volontairement dissymétrique, bâti autour de son canon de 25 mm',
    'Deliberately asymmetric close support demonstrator, built around its 25 mm cannon',
    '/assets/airplanes/scaled-ares.jpg',
    E'## Genèse\nEn 1981, deux aviateurs de l''**US Army**, **Jim Kreutz** et **Milo Burroughs**, jugent insuffisants les avions d''appui rapproché qui soutiennent l''armée de terre et étudient un avion d''attaque du champ de bataille à bas coût. Il lui faut une excellente maniabilité à très basse altitude et une bonne résistance au décrochage. **Burt Rutan** les rejoint : un **Long-EZ** modifié sert de démonstrateur technologique, puis, un responsable du Pentagone ayant promis d''évaluer l''avion s''il était construit, Rutan en bâtit un démonstrateur en 1986. Après le rachat de **Scaled Composites** à Beechcraft, il l''achève sur les fonds de la société ; baptisé **ARES** (*Agile Responsive Effective Support*), l''avion vole le 19 février 1990 aux mains de **Doug Shane**.\n\n## Conception\nL''ARES garde la formule canard du projet initial : le plan avant, en flèche inversée de 7 degrés, atteint son incidence critique avant l''aile et protège l''avion du décrochage. Le turbopropulseur propulsif des premières esquisses cède la place à un turboréacteur double flux **Pratt & Whitney Canada JT15D** de 13,1 kN, car l''hélice était exposée aux projections de la roue avant. Le canon rotatif **GAU-12/U** de 25 mm loge à droite du nez, dans un creux qui piège les gaz de tir et compense le recul ; l''entrée d''air, placée à gauche pour ne pas les avaler, rend l''avion dissymétrique, au fuselage décalé de 7,6 cm. Monté avec un désaxage de 8 degrés, le réacteur retrouve l''axe grâce à une tuyère courbe en composite.\n\n## Essais\nL''ARES totalise plus de 250 heures de vol et atteint ses objectifs de performances et d''autonomie. En 1991, sous contrat de l''**US Air Force**, son canon de 25 mm est installé et donne satisfaction aux essais, mais l''avion reste un projet privé. Après une apparition au cinéma dans *Aces: Iron Eagle III*, grimé en chasseur fictif Me 263, il devient un banc d''essai de recherche proposé aux clients. Stocké en décembre 2000 à Mojave, il revole le 7 mars 2008, une fois Scaled Composites devenue filiale de **Northrop Grumman**.\n\n## Place dans l''histoire\nGrâce à sa faible charge alaire, l''ARES vire à 32 degrés par seconde sous 6 g et à 36 degrés par seconde sous 7 g, pour une structure limitée à 8 g. Ses commandes de vol entièrement mécaniques et une régulation carburant de secours lui laissent le contrôle même en cas de panne électrique, et ses équipements viennent presque tous du commerce, jusqu''à sa pompe hydraulique de Piper Malibu. Il réalise l''idée de ses concepteurs : un avion d''appui rapproché simple, bon marché et construit autour de son canon.',
    E'## Genesis\nIn 1981 two **US Army** aviators, **Jim Kreutz** and **Milo Burroughs**, judged the close air support aircraft available to the Army inadequate and studied a low-cost battlefield attack aircraft. It needed excellent manoeuvrability at very low altitude and good stall resistance. **Burt Rutan** joined them: a modified **Long-EZ** served as a technology demonstrator, then, after a Pentagon official promised to evaluate the aircraft if it were built, Rutan built a demonstrator in 1986. After buying **Scaled Composites** back from Beechcraft, he completed it with company funds; named **ARES** (Agile Responsive Effective Support), the aircraft first flew on 19 February 1990 with **Doug Shane** at the controls.\n\n## Design\nThe ARES kept the canard layout of the original project: the foreplane, swept forward 7 degrees, reaches its critical angle of attack before the wing and so protects the aircraft from stalling. The pusher turboprop of the early sketches gave way to a **Pratt & Whitney Canada JT15D** turbofan of 13.1 kN, because the propeller was vulnerable to debris thrown up by the nosewheel. The 25 mm **GAU-12/U** rotary cannon sits to the right of the nose, in a recess that traps the gun gases and cancels the recoil; the intake, placed on the left so as not to swallow them, makes the aircraft asymmetric, with the fuselage offset by 7.6 cm. Mounted 8 degrees off axis, the engine is turned back to the centreline by a curved composite tailpipe.\n\n## Testing\nThe ARES went on to log more than 250 flight hours and met its performance and range specifications. In 1991, under a **US Air Force** contract, its 25 mm cannon was installed and performed well in testing, but the aircraft remained a private project. After appearing in the film *Aces: Iron Eagle III*, disguised as a fictional Me 263 fighter, it became a research test bed offered to customers. Stored at Mojave in December 2000, it flew again on 7 March 2008, once Scaled Composites had become a **Northrop Grumman** subsidiary.\n\n## Place in history\nThanks to its low wing loading, the ARES turns at 32 degrees per second at 6 g and 36 degrees per second at 7 g, with a structure limited to 8 g. Its fully mechanical flight controls and a backup fuel control keep it controllable even if the electrical system fails, and almost all its equipment comes off the shelf, down to the hydraulic pump of a Piper Malibu. It realises an idea its designers championed: a close support aircraft that is simple, cheap and built around its gun.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1981-01-01',
    '1990-02-19',
    NULL,
    750,
    2200,
    (SELECT id FROM manufacturer WHERE code = 'SCA'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Scaled Composites ARES'), (SELECT id FROM tech WHERE name = 'Aile en flèche avec canards')),
((SELECT id FROM airplanes WHERE name = 'Scaled Composites ARES'), (SELECT id FROM tech WHERE name = 'Matériaux composites'));

-- Armement
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'Scaled Composites ARES'), (SELECT id FROM armement WHERE name = 'GAU-12 Equalizer')),
((SELECT id FROM airplanes WHERE name = 'Scaled Composites ARES'), (SELECT id FROM armement WHERE name = 'AIM-9 Sidewinder')),
((SELECT id FROM airplanes WHERE name = 'Scaled Composites ARES'), (SELECT id FROM armement WHERE name = 'Hydra 70'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Scaled Composites ARES'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 8.97,
  wingspan          = 10.67,
  height            = 3.0,
  wing_area         = 17.49,
  empty_weight      = 1308,
  mtow              = 2767,
  service_ceiling   = 10670,
  climb_rate        = NULL,
  g_limit_pos       = 8,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Pratt & Whitney Canada JT15D-5',
  engine_count      = 1,
  engine_type       = 'Turboréacteur double flux',
  engine_type_en    = 'Turbofan',
  thrust_dry        = 13.1,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **Long-EZ modifié** : premier démonstrateur technologique de l''étude d''avion d''attaque à bas coût\n- **Projet initial** : formule canard à aile basse, turbopropulseur propulsif et canon rotatif de 30 mm\n- **Model 151 ARES** : exemplaire unique à turboréacteur double flux JT15D, premier vol le 19 février 1990\n- **Configuration armée** (1991) : canon GAU-12/U de 25 mm installé et essayé sous contrat de l''US Air Force',
  variants_en       = E'- **Modified Long-EZ**: first technology demonstrator of the low-cost attack aircraft study\n- **Original project**: low-wing canard layout, pusher turboprop and 30 mm rotary cannon\n- **Model 151 ARES**: single example with a JT15D turbofan, first flight on 19 February 1990\n- **Armed configuration** (1991): 25 mm GAU-12/U cannon installed and tested under a US Air Force contract',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Scaled_Composites_ARES',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Resplendent',
  image_licence     = 'CC BY-SA 3.0'
WHERE name = 'Scaled Composites ARES';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Scaled Composites ARES';

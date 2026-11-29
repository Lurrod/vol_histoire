-- Soukhoï Su-47 Berkut
--
-- Photo : Suchoi Su 47 MAKS Airshow 2019 (2019-08-30) 169 (cropped).jpg
--   licence CC0 — Krassotkin
--   https://commons.wikimedia.org/wiki/File:Suchoi_Su_47_MAKS_Airshow_2019_(2019-08-30)_169_(cropped).jpg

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
    'Su-47',
    'Su-47',
    'Soukhoï Su-47 Berkut',
    'Sukhoi Su-47 Berkut',
    'Démonstrateur russe à aile en flèche inversée, banc d''essai des techniques du Su-57',
    'A Russian forward-swept-wing demonstrator that tested technologies for the Su-57',
    '/assets/airplanes/su47-berkut.jpg',
    E'## Genèse\nLe projet est lancé en 1983 à la demande de l''armée de l''Air soviétique. Après la chute de l''URSS, l''État gèle son financement et **Soukhoï** le poursuit sur ses fonds propres. Désigné d''abord S-32 puis S-37, l''avion est rebaptisé Su-47 en 2002 et reçoit le surnom officiel de *Berkout*, l''aigle royal. Le **TsAGI** connaissait de longue date les atouts de l''aile en flèche inversée, étudiée dès les années 1940 avec le Tsybine LL et le **Junkers Ju 287** capturé.\n\n## Conception\nDémonstrateur technologique, le Su-47 sert de banc d''essai aux matériaux composites, aux commandes de vol électriques et à de nouvelles techniques de cellule. Son aile en flèche inversée garde ses extrémités hors du décrochage aux grands angles d''attaque : les ailerons restent efficaces même quand l''écoulement décolle du reste de l''aile. En contrepartie, l''aile se tord sous la charge ; ses revêtements composites sont drapés pour contrer cette torsion. Pour réduire les coûts, il reprend l''avant du fuselage, les dérives et le train de la famille **Su-27**, et adopte comme le **Su-37** une formule à trois plans : canards, ailes, empennages horizontaux. Deux réacteurs **Soloviev D-30F11** de 153 kN avec postcombustion le propulsent ; une soute interne et la place d''un radar avancé sont prévues.\n\n## Essais\nLe Su-47 vole pour la première fois le 25 septembre 1997. Très agile aux vitesses subsoniques, il change rapidement d''angle d''attaque et de trajectoire tout en restant manœuvrant en supersonique ; il est d''abord limité à Mach 1,6. Des tuyères orientables de ±20° en tangage et en lacet devaient compléter cette agilité. L''unique exemplaire se montre régulièrement au salon **MAKS** jusqu''en 2007, puis réapparaît par surprise en août 2019 à Joukovski, sa dernière présentation publique connue.\n\n## Place dans l''histoire\nLa série n''a jamais vu le jour et la formule n''a pas été reprise : l''aile en flèche inversée n''est avantageuse qu''aux vitesses transsoniques, alors qu''une aile en flèche classique l''emporte en supersonique. Comme son homologue américain, le **Grumman X-29**, le Su-47 a pourtant rempli son rôle de démonstrateur : plusieurs de ses techniques ont servi au **Su-35** de quatrième génération et au **Su-57** de cinquième génération.',
    E'## Genesis\nThe project was launched in 1983 on the orders of the Soviet Air Force. After the fall of the USSR, government funding was frozen and **Sukhoi** carried on with its own money. First designated S-32 and then S-37, the aircraft was renamed Su-47 in 2002 and given the official nickname *Berkut*, the golden eagle. **TsAGI** had long known the advantages of the forward-swept wing, studied as early as the 1940s with the Tsibin LL and the captured **Junkers Ju 287**.\n\n## Design\nA technology demonstrator, the Su-47 served as a test bed for composite materials, fly-by-wire controls and new airframe technologies. Its forward-swept wing keeps its tips from stalling at high angles of attack: the ailerons remain effective even when the airflow separates from the rest of the wing. The price is a wing that twists under load; its composite skins are laid up to counter that twist. To cut costs, it borrowed the forward fuselage, fins and landing gear of the **Su-27** family and, like the **Su-37**, adopted a three-surface layout: canards, wings and tailplanes. Two **Soloviev D-30F11** engines rated at 153 kN with afterburner power it; an internal weapons bay and space for an advanced radar were provided.\n\n## Testing\nThe Su-47 first flew on 25 September 1997. Highly agile at subsonic speeds, it could change its angle of attack and flight path very quickly while remaining manoeuvrable at supersonic speed; it was initially limited to Mach 1.6. Thrust-vectoring nozzles moving ±20° in pitch and yaw were meant to add to this agility. The sole example appeared regularly at the **MAKS** air show until 2007, then made a surprise return in August 2019 at Zhukovsky, its last known public appearance.\n\n## Place in history\nSeries production never materialised and the configuration was not pursued: the forward-swept wing pays off only at transonic speeds, while a conventional swept wing is superior at supersonic speeds. Like its American counterpart, the **Grumman X-29**, the Su-47 nonetheless did its job as a demonstrator: several of its technologies went into the fourth-generation **Su-35** and the fifth-generation **Su-57**.',
    (SELECT id FROM countries WHERE code = 'RUS'),
    '1983-01-01',
    '1997-09-25',
    NULL,
    2200,
    3300,
    (SELECT id FROM manufacturer WHERE code = 'SUK'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Su-47'), (SELECT id FROM tech WHERE name = 'Aile en flèche inversée')),
((SELECT id FROM airplanes WHERE name = 'Su-47'), (SELECT id FROM tech WHERE name = 'Commande de vol électrique (fly-by-wire)')),
((SELECT id FROM airplanes WHERE name = 'Su-47'), (SELECT id FROM tech WHERE name = 'Matériaux composites')),
((SELECT id FROM airplanes WHERE name = 'Su-47'), (SELECT id FROM tech WHERE name = 'Réacteur à postcombustion'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Su-47'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 22.6,
  wingspan          = 16.7,
  height            = 6.4,
  wing_area         = 56,
  empty_weight      = NULL,
  mtow              = 34000,
  service_ceiling   = 18000,
  climb_rate        = 233,
  g_limit_pos       = 9,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Soloviev D-30F11',
  engine_count      = 2,
  engine_type       = 'Turboréacteur double flux avec postcombustion',
  engine_type_en    = 'Afterburning turbofan',
  thrust_dry        = 93.1,
  thrust_wet        = 153,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **S-32** : désignation du projet lancé en 1983 pour l''armée de l''Air soviétique\n- **S-37** : désignation de l''appareil à son premier vol, le 25 septembre 1997\n- **Su-47 Berkut** : nom adopté en 2002 pour l''unique exemplaire\n- **Tuyères orientables** : poussée vectorielle de ±20° prévue pour les essais',
  variants_en       = E'- **S-32**: designation of the project launched in 1983 for the Soviet Air Force\n- **S-37**: designation of the aircraft at its first flight on 25 September 1997\n- **Su-47 Berkut**: name adopted in 2002 for the sole example\n- **Thrust-vectoring nozzles**: ±20° vectoring planned for testing',

  -- Strate 4 : qualitatif
  nickname          = 'Berkut',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Soukhoï_Su-47_Berkut',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Sukhoi_Su-47',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Krassotkin',
  image_licence     = 'CC0'
WHERE name = 'Su-47';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Su-47';

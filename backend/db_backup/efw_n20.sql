-- EFW N-20.10 Aiguillon
--
-- Photo : N-20.10 Aiguillon from behind.jpg
--   licence Public domain — Sandstein
--   https://commons.wikimedia.org/wiki/File:N-20.10_Aiguillon_from_behind.jpg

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
    'EFW N-20 Aiguillon',
    'EFW N-20 Aiguillon',
    'EFW N-20.10 Aiguillon',
    'EFW N-20.10 Aiguillon',
    'Chasseur suisse à quatre réacteurs noyés dans l''aile, qui ne quitta le sol que par sauts de puce',
    'Swiss fighter with four engines buried in its wing that only ever left the ground in brief hops',
    '/assets/airplanes/efw-n20-aiguillon.jpg',
    E'## Genèse\nAu lendemain de la Seconde Guerre mondiale, la fabrique fédérale d''avions d''Emmen, l''**Eidgenössisches Flugzeugwerk Emmen**, étudie le premier projet suisse de chasseur à réaction. L''industrie du pays n''ayant aucune expérience des avions à réaction, le programme avance par étapes : maquettes de soufflerie, puis un planeur en bois et toile à l''échelle 3/5, le **N-20.01**, qui vole le 17 avril 1948 avant d''être détruit à l''atterrissage le 1er juillet 1949 à Emmen. Suit l''**N-20.02 Arbalète**, de même taille, propulsé par quatre petits **Turbomeca Piméné** : il vole le 16 novembre 1951, se montre maniable et atteint 750 km/h.\n\n## Conception\nL''**Aiguillon** grandeur nature est un quadriréacteur à aile en flèche, doté d''une dérive suggérée par **Theodore von Kármán**. Ses quatre turboréacteurs à double flux sont noyés dans la voilure ; leur flux froid alimente des tunnels où une chambre de combustion doit fournir un surcroît de poussée, et peut être dévié par de larges fentes à l''intrados et à l''extrados pour servir de volets ou d''inverseurs de poussée. Deux moteurs peuvent être coupés en vol pour gagner en autonomie, et l''armement, canons, roquettes ou bombes, doit loger dans une soute amovible. Faute du moteur suisse attendu de **Sulzer**, EFW convertit en 1948 le turbopropulseur **Armstrong Siddeley Mamba** en remplaçant son réducteur d''hélice par un compresseur basse pression : c''est le **Swiss Mamba SM-1**, construit à six exemplaires.\n\n## Essais\nLe prototype N-20.10 est achevé en 1952. Le 8 avril, lors d''un essai de roulage, ses quatre SM-1 le soulèvent brièvement du sol, mais il ne dépassera jamais le stade de quelques sauts de puce. Chaque moteur ne délivre que 6,2 kN, loin des 14,7 kN attendus du SM-5 définitif, et la vitesse maximale espérée reste théorique : les sources divergent entre 1 000 et 1 095 km/h. Les essais du moteur sous un **de Havilland Mosquito** s''arrêtent après cinquante-trois vols, quand on découvre que les collages du Mosquito se désagrègent. Le développement du moteur et de l''avion est abandonné peu après, et le bimoteur **N-20.20 Harpon**, prévu avec des réacteurs classiques Avon ou Sapphire, n''est jamais achevé.\n\n## Place dans l''histoire\nLe N-20 montre l''audace d''une industrie qui, sans expérience du vol à réaction, s''attaque d''emblée à une formule très ambitieuse : moteurs à double flux, flux secondaire dévié pour la portance et le freinage, réacteurs qu''on éteint en croisière. Un Sulzer D-45 et un Swiss Mamba de rechange sont conservés ; l''Arbalète et l''Aiguillon sont exposés au Flieger Flab Museum de Dübendorf.',
    E'## Genesis\nAfter the Second World War the Swiss Federal Aircraft Factory at Emmen, the **Eidgenössisches Flugzeugwerk Emmen**, worked on Switzerland''s first indigenous jet fighter project. As the country''s industry had no experience of jet aircraft, the programme advanced in stages: wind tunnel models, then a 3/5-scale wood-and-fabric glider, the **N-20.01**, which flew on 17 April 1948 before being destroyed in a landing accident at Emmen on 1 July 1949. It was followed by the similar-sized **N-20.02 Arbalète** (''Crossbow''), powered by four small **Turbomeca Piméné** turbojets: it flew on 16 November 1951, showed good manoeuvrability and reached 750 km/h.\n\n## Design\nThe full-scale **Aiguillon** (''Stinger'') was a four-engined swept-wing aircraft, with a fin suggested by **Theodore von Kármán**. Its four turbofans were buried in the wing; their bypass air fed tunnels in which a combustion chamber was to provide extra thrust, and could be deflected through large slots in the upper and lower wing surfaces to act as flaps or thrust reversers. Two engines could be shut down in flight to extend range, and the armament, cannon, rockets or bombs, was to be carried in a detachable weapons bay. Without the Swiss engine expected from **Sulzer**, EFW converted the **Armstrong Siddeley Mamba** turboprop in 1948, replacing its propeller reduction gear with a low-pressure compressor: this was the **Swiss Mamba SM-1**, of which six were built.\n\n## Testing\nThe N-20.10 prototype was completed in 1952. On 8 April, during a taxi test, its four SM-1s lifted it briefly off the ground, but it never went beyond a few such hops. Each engine delivered only 6.2 kN, far from the 14.7 kN expected of the definitive SM-5, and the hoped-for top speed remained theoretical: sources differ between 1,000 and 1,095 km/h. Engine trials under a **de Havilland Mosquito** stopped after fifty-three flights, when the Mosquito''s glued joints were found to be coming apart. Development of the engine and the aircraft was abandoned soon afterwards, and the twin-engined **N-20.20 Harpon**, planned with conventional Avon or Sapphire turbojets, was never completed.\n\n## Place in history\nThe N-20 shows the boldness of an industry that, with no experience of jet flight, went straight for a very ambitious formula: bypass engines, bypass air deflected for lift and braking, engines shut down in cruise. A Sulzer D-45 and a spare Swiss Mamba survive; the Arbalète and the Aiguillon are displayed at the Flieger Flab Museum in Dübendorf.',
    (SELECT id FROM countries WHERE code = 'CHE'),
    NULL,
    '1952-04-08',
    NULL,
    1000,
    500,
    (SELECT id FROM manufacturer WHERE code = 'EFW'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Chasseur'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'EFW N-20 Aiguillon'), (SELECT id FROM tech WHERE name = 'Aile en flèche')),
((SELECT id FROM airplanes WHERE name = 'EFW N-20 Aiguillon'), (SELECT id FROM tech WHERE name = 'Moteurs à turbofan'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'EFW N-20 Aiguillon'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 12.5,
  wingspan          = 12.6,
  height            = 3.13,
  wing_area         = 54,
  empty_weight      = NULL,
  mtow              = 8709,
  service_ceiling   = 11000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Swiss Mamba SM-1 (Armstrong Siddeley Mamba converti par EFW)',
  engine_count      = 4,
  engine_type       = 'Turboréacteur double flux',
  engine_type_en    = 'Turbofan',
  thrust_dry        = 6.2,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 0,
  variants          = E'- **N-20.01** : planeur en bois à l''échelle 3/5, premier vol le 17 avril 1948, détruit le 1er juillet 1949\n- **N-20.02 Arbalète** : avion d''essai à échelle réduite, quatre Turbomeca Piméné, premier vol le 16 novembre 1951, 750 km/h\n- **N-20.10 Aiguillon** : prototype grandeur nature à quatre Swiss Mamba SM-1, brefs sauts à partir du 8 avril 1952\n- **N-20.20 Harpon** : projet bimoteur à Rolls-Royce Avon ou Armstrong Siddeley Sapphire, jamais achevé',
  variants_en       = E'- **N-20.01**: 3/5-scale wooden glider, first flight on 17 April 1948, destroyed on 1 July 1949\n- **N-20.02 Arbalète**: sub-scale test aircraft, four Turbomeca Piménés, first flight on 16 November 1951, 750 km/h\n- **N-20.10 Aiguillon**: full-scale prototype with four Swiss Mamba SM-1s, brief hops from 8 April 1952\n- **N-20.20 Harpon**: twin-engined project with Rolls-Royce Avon or Armstrong Siddeley Sapphire engines, never completed',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/EFW_N-20_Aiguillon',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/EFW_N-20',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Sandstein',
  image_licence     = 'Public domain'
WHERE name = 'EFW N-20 Aiguillon';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'EFW N-20 Aiguillon';

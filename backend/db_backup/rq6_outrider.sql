-- Alliant Techsystems RQ-6 Outrider
--
-- Photo : Alliant RQ-6A Outrider (8-22-2022).jpg
--   licence CC BY-SA 4.0 — ZLEA
--   https://commons.wikimedia.org/wiki/File:Alliant_RQ-6A_Outrider_(8-22-2022).jpg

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
    'Alliant RQ-6 Outrider',
    'Alliant RQ-6 Outrider',
    'Alliant Techsystems RQ-6 Outrider',
    'Alliant Techsystems RQ-6 Outrider',
    'Drone tactique à deux Humvees et un C-130, abandonné en 1999 au profit du Shadow',
    'Tactical drone that fitted two Humvees and one C-130, dropped in 1999 for the Shadow',
    '/assets/airplanes/rq6-outrider.jpg',
    E'## Genèse\nLe 2 mai 1996, **Alliant Techsystems** obtient un contrat de 53 millions de dollars pour un système de surveillance et d''acquisition d''objectifs à courte portée, destiné à fournir presque en temps réel des informations sur le champ de bataille. Le besoin est commun à l''**US Army**, à l''**US Navy** et au **Corps des Marines**. L''ensemble doit tenir dans deux véhicules légers avec une remorque et rentrer dans un seul **C-130 Hercules**. Le vecteur est le **Hellfox**, drone de la société Mission Technologies, qui a volé en décembre 1995. Le contrat initial porte sur six systèmes complets, avec quatre drones et deux stations roulantes chacun, plus huit drones de rechange.\n\n## Conception\nL''Outrider se présente comme un biplan à ailes en tandem reliées par une cloison de bout d''aile, une formule qui donne une bonne portance pour une faible traînée. Son train tricycle est fixe, mais un parachute permet une récupération d''urgence. Guidé par GPS, il est autonome et peut revenir seul à son point de départ s''il perd la liaison avec son poste de commande. Le fuselage doit être refait en aluminium, le Hellfox en composites laissant une trace électromagnétique trop visible.\n\n## Essais\nLe programme accumule les retards. Le premier vol a lieu en mars 1997, mais le prototype est trop lourd pour son moteur McCulloch 4318F et ses performances restent insuffisantes. Une nouvelle version, au fuselage un peu allongé et à moteur rotatif UEL AR-801R, vole en novembre 1997. Un système complet est livré à l''Army en avril 1998. En octobre 1998, la Navy et les Marines se retirent d''un programme jugé coûteux et peu performant, et lancent celui qui mènera au **RQ-8 Fire Scout**.\n\n## Place dans l''histoire\nL''appareil reçoit la désignation RQ-6A début 1999, mais l''Army décide de le comparer au **RQ-7A Shadow 200** d''AAI, qui offre de meilleures possibilités. Le programme est abandonné fin 1999, après la construction de 20 Outrider, dont 10 RQ-6A. L''Army lui préfère ainsi le Shadow, et le programme prend fin sans que l''Outrider ait été mis en service.',
    E'## Genesis\nOn 2 May 1996 **Alliant Techsystems** won a $53 million contract for a short-range surveillance and target-acquisition system, meant to provide near-real-time battlefield information. The need was shared by the **US Army**, the **US Navy** and the **Marine Corps**. The whole system had to fit in two light vehicles with a trailer and in a single **C-130 Hercules**. The air vehicle was the **Hellfox**, a drone from Mission Technologies that had flown in December 1995. The initial contract covered six complete systems, each with four drones and two ground stations, plus eight spare drones.\n\n## Design\nThe Outrider is a biplane with tandem wings joined by a wingtip partition, a layout giving good lift with low drag. Its tricycle undercarriage is fixed, but a parachute allows an emergency recovery. GPS-guided, it is autonomous and can return alone to its starting point if it loses the link to its control station. The fuselage had to be redone in aluminium, because the composite Hellfox left too visible an electromagnetic trace.\n\n## Testing\nThe programme piled up delays. The first flight took place in March 1997, but the prototype was too heavy for its McCulloch 4318F engine and its performance fell short. A new version, with a slightly longer fuselage and a UEL AR-801R rotary engine, flew in November 1997. A complete system was delivered to the Army in April 1998. In October 1998 the Navy and the Marines withdrew from a programme judged costly and underperforming, and started the one that led to the **RQ-8 Fire Scout**.\n\n## Place in history\nThe aircraft received the designation RQ-6A in early 1999, but the Army decided to compare it with AAI''s **RQ-7A Shadow 200**, which offered better capabilities. The programme was dropped at the end of 1999, after 20 Outriders had been built, 10 of them RQ-6A. The Army thus preferred the Shadow, and the programme ended without the Outrider entering service.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1996-05-02',
    '1997-03-01',
    NULL,
    200,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'ATK'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'Annulé',
    'Cancelled'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Alliant RQ-6 Outrider'), (SELECT id FROM missions WHERE name = 'Reconnaissance tactique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 3.0,
  wingspan          = 3.4,
  height            = 1.55,
  wing_area         = NULL,
  empty_weight      = 136,
  mtow              = NULL,
  service_ceiling   = 4600,
  climb_rate        = 8.1,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'McCulloch 4318F (50 ch), puis UEL AR-801R rotatif',
  engine_count      = 1,
  engine_type       = 'Moteur à pistons',
  engine_type_en    = 'Piston engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1996,
  production_end    = 1999,
  units_built       = 20,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **Outrider (prototype)** : premier modèle à moteur McCulloch 4318F, trop lourd, premier vol en mars 1997\n- **Outrider remotorisé** : fuselage légèrement allongé et moteur rotatif UEL AR-801R, vol en novembre 1997\n- **RQ-6A** : désignation officielle de 1999, dix exemplaires sur les vingt construits',
  variants_en       = E'- **Outrider (prototype)**: first model with the McCulloch 4318F engine, too heavy, first flew in March 1997\n- **Re-engined Outrider**: slightly longer fuselage and UEL AR-801R rotary engine, flew in November 1997\n- **RQ-6A**: official 1999 designation, ten of the twenty built',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/RQ-6_Outrider',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Alliant_RQ-6_Outrider',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'ZLEA',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Alliant RQ-6 Outrider';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Alliant RQ-6 Outrider';

-- Aeroplani Caproni Trento F.5
--
-- Photo : Caproni Trento F-5 I-FACT.jpg
--   licence CC BY-SA 4.0 — Lestocq
--   https://commons.wikimedia.org/wiki/File:Caproni_Trento_F-5_I-FACT.jpg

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
    'Caproni Trento F.5',
    'Caproni Trento F.5',
    'Aeroplani Caproni Trento F.5',
    'Aeroplani Caproni Trento F.5',
    'Biplace d''entraînement à réaction tout en bois, dessiné par Stelio Frati pour relancer Caproni',
    'All-wooden jet trainer designed by Stelio Frati to revive the Caproni firm',
    '/assets/airplanes/caproni-trento-f5.jpg',
    E'## Genèse\nAu sortir de la Seconde Guerre mondiale, le groupe **Caproni** s''effondre et ne surmonte pas les difficultés économiques de l''après-guerre. L''une des rares sociétés du groupe encore en activité, **Aeroplani Caproni Trento**, installée près de Trente et jusque-là vouée à l''entretien d''avions, décide en 1951 de concevoir un petit avion d''entraînement à réaction pour relancer l''entreprise. Le dessin en est confié à **Stelio Frati**, qui s''appuie sur son expérience des planeurs. Construit entièrement sur fonds privés, l''appareil ne répond à aucun programme officiel.\n\n## Conception\nLe F.5, à ne pas confondre avec le chasseur Caproni Vizzola F.5 de 1939, est un monoplan à aile basse trapézoïdale, construit entièrement en bois ; seule la partie inférieure du fuselage reçoit un revêtement métallique pour la protéger du jet. Un petit turboréacteur **Turbomeca Palas** de 1,5 kN, logé à la base du fuselage, est alimenté par deux prises d''air latérales et souffle sous le fuselage arrière. Instructeur et élève sont assis en tandem sous une verrière largable, et le train tricycle est escamotable. L''avion monte à 3 000 m en 11 minutes et sa vitesse maximale atteint 360 km/h.\n\n## Essais\nLe prototype effectue son premier vol le 20 mai 1952 à Milan-Linate, sous l''immatriculation provisoire I-RAIA, aux mains d''**Ernesto Zanlucchi** ; le même jour, **Vico Rosaspina** y enchaîne un programme de voltige qui révèle une excellente maniabilité, et l''avion atteint sans difficulté 520 km/h en piqué avec deux personnes à bord. Les services officiels voient pourtant un défaut dans sa structure en bois, économique et facile à réparer, et la version métallique envisagée n''est pas menée à terme. L''Aeronautica Militare achète néanmoins l''unique prototype, matricule MM553, et l''évalue à Guidonia et à Ciampino ; une commission britannique l''essaie aussi, et son pilote l''endommage à l''atterrissage. Réparé et réimmatriculé I-FACT, il participe en 1954 au Tour aérien de Sicile, mais aucune commande ne suit.\n\n## Place dans l''histoire\nLes sources divergent sur son rang : premier avion à réaction conçu en Italie après la guerre pour les unes, second derrière le **Fiat G.80** pour les autres. Il illustre en tout cas la tentative d''un constructeur ruiné pour renaître avec un produit moderne et bon marché. Rayé des effectifs à Pratica di Mare, le F.5 passe au Museo del Volo de Turin, puis est cédé à l''automne 1990 au musée de l''Aéronautique Gianni Caproni de Trente, où il est toujours exposé.',
    E'## Genesis\nAfter the Second World War the **Caproni** group collapsed, unable to survive the post-war economic problems. One of the few group companies still operating, **Aeroplani Caproni Trento**, based near Trento and until then devoted to aircraft maintenance, decided in 1951 to design a small jet trainer to revive the business. The design was entrusted to **Stelio Frati**, who drew on his glider work. Built entirely with private funds, the aircraft answered no official requirement.\n\n## Design\nThe F.5, not to be confused with the 1939 Caproni Vizzola F.5 fighter, was a low-wing monoplane with a tapered wing, built entirely of wood; only the lower fuselage was metal-skinned to protect it from the jet exhaust. A small 1.5 kN **Turbomeca Palas** turbojet, housed low in the fuselage, was fed by two side intakes and exhausted under the rear fuselage. Instructor and student sat in tandem under a jettisonable canopy, and the tricycle undercarriage was retractable. The aircraft climbed to 3,000 m in 11 minutes and had a top speed of 360 km/h.\n\n## Testing\nThe prototype made its first flight on 20 May 1952 at Milan-Linate, under the temporary registration I-RAIA, flown by **Ernesto Zanlucchi**; the same day **Vico Rosaspina** flew a full aerobatic programme in it that showed excellent manoeuvrability, and the aircraft easily reached 520 km/h in a dive with two people on board. Officialdom nevertheless saw its wooden structure, cheap and easy to repair, as a drawback, and the planned metal version was never completed. The Italian Air Force still bought the sole prototype, serial MM553, and evaluated it at Guidonia and Ciampino; a British commission also tried it, its pilot damaging it on landing. Repaired and re-registered I-FACT, it took part in the 1954 Tour of Sicily air rally, but no order followed.\n\n## Place in history\nSources differ on its rank: the first jet aircraft designed in post-war Italy according to some, the second after the **Fiat G.80** according to others. Either way, it illustrates a ruined manufacturer''s attempt to revive itself with a modern, inexpensive product. Struck off charge at Pratica di Mare, the F.5 went to the Museo del Volo in Turin, then in autumn 1990 to the Gianni Caproni Museum of Aeronautics in Trento, where it is still displayed.',
    (SELECT id FROM countries WHERE code = 'ITA'),
    '1951-01-01',
    '1952-05-20',
    NULL,
    360,
    NULL,
    (SELECT id FROM manufacturer WHERE code = 'CAP'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Annulé',
    'Cancelled'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Caproni Trento F.5'), (SELECT id FROM missions WHERE name = 'Entraînement au combat')),
((SELECT id FROM airplanes WHERE name = 'Caproni Trento F.5'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 6.6,
  wingspan          = 7.85,
  height            = NULL,
  wing_area         = 10.0,
  empty_weight      = 470,
  mtow              = 750,
  service_ceiling   = 8000,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Turbomeca Palas',
  engine_count      = 1,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 1.5,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **I-RAIA** : immatriculation provisoire du premier vol, le 20 mai 1952 à Milan-Linate\n- **MM553** : matricule après l''achat par l''Aeronautica Militare, essais à Guidonia et Ciampino\n- **I-FACT** : immatriculation après réparation, Tour aérien de Sicile en 1954\n- **Version métallique** : projetée, jamais réalisée',
  variants_en       = E'- **I-RAIA**: temporary registration for the first flight, on 20 May 1952 at Milan-Linate\n- **MM553**: serial after purchase by the Italian Air Force, trials at Guidonia and Ciampino\n- **I-FACT**: registration after repair, 1954 Tour of Sicily air rally\n- **Metal version**: planned, never built',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Caproni_Trento_F.5',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Caproni_Trento_F-5',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Lestocq',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Caproni Trento F.5';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Caproni Trento F.5';

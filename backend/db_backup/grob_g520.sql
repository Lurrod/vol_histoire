-- Grob G 520 Egrett
--
-- Photo : G520 EGRETT.jpg
--   licence CC BY-SA 4.0 — Juergen Schiffmann
--   https://commons.wikimedia.org/wiki/File:G520_EGRETT.jpg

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
    'Grob G 520',
    'Grob G 520',
    'Grob G 520 Egrett',
    'Grob G 520 Egrett',
    'Un turbopropulseur tout composite de 33 m d''envergure bâti pour surveiller depuis la stratosphère',
    'An all-composite turboprop with a 33 m wingspan built to watch from the stratosphere',
    '/assets/airplanes/grob-g520-egrett.jpg',
    E'## Genèse\nDans les années 1980, l''armée de l''air allemande et l''US Air Force expriment un besoin commun : une plateforme de surveillance d''altitude et de longue durée pour vérifier les traités et surveiller l''environnement. Le programme, appelé **LAPAS** en Allemagne et **Senior Guardian** aux États-Unis, tente d''abord d''obtenir le **Lockheed TR-1** (U-2), sans succès. Un avion neuf est alors développé par **Grob Aircraft**, **E-Systems** et **Garrett**, dont les noms forment celui d''**Egrett**.\n\n## Conception\nGrob dessine la cellule, E-Systems fournit l''avionique et Garrett le turbopropulseur **TPE331-14F** de 750 ch, doté de grands silencieux d''échappement pour réduire les signatures sonore et infrarouge. Le G 520 est un monoplan à aile médiane entièrement en composite, de 13,82 m de long pour 33 m d''envergure ; ses ailes à très grand allongement fléchissent beaucoup en vol. Son fuselage modulaire laisse sa partie basse hors de la structure : douze compartiments, dont une soute centrale détachable, emportent jusqu''à 850 kg de capteurs ou d''instruments scientifiques.\n\n## Essais et carrière\nLe prototype **D-450 Egrett I** vole le 24 juin 1987, piloté par Einar Enevoldson. En septembre 1988, il établit trois records mondiaux : 15 000 m atteints en 40 minutes 47 secondes, 16 239 m en vol horizontal et 16 329 m sans charge utile. Deux appareils de présérie, les D-500 Egrett II, suivent en 1989 et 1990 ; l''avion est certifié le 13 septembre 1991. En 1992, l''armée de l''air allemande commande neuf Egrett II, mais le contrat est annulé en 1993 : l''affaire Amigo, qui éclabousse l''ancien ministre-président bavarois Max Streibl, et la fin de la guerre froide pèsent sur le budget. Cinq monoplaces ont alors été achevés.\n\n## Place dans l''histoire\nLe seul biplace G 520T est utilisé par le DLR, l''agence aérospatiale allemande, puis vendu en 1997 à Airborne Research Australia, qui s''en sert pour des programmes scientifiques jusqu''en 2007. Grob le rachète en 2013 et le présente à Farnborough en 2014. En 2018, un G 520 équipé d''un système de remorquage réalise le remorquage de planeur le plus haut connu, celui du **Perlan II**. Grob promeut depuis une version modernisée, le **G 520NG**, pilotable à distance, comme alternative plus abordable aux drones de la classe du **RQ-4 Global Hawk**.',
    E'## Genesis\nIn the 1980s the German Air Force and the US Air Force shared a requirement for a long-endurance, high-altitude surveillance platform for treaty verification and environmental monitoring. The programme, called **LAPAS** in Germany and **Senior Guardian** in the United States, first tried to obtain the **Lockheed TR-1** (U-2), without success. A new aircraft was then developed by **Grob Aircraft**, **E-Systems** and **Garrett**, whose names combine into **Egrett**.\n\n## Design\nGrob drew the airframe, E-Systems supplied the avionics and Garrett the 750 hp **TPE331-14F** turboprop, fitted with large exhaust mufflers to reduce acoustic and infrared signatures. The G 520 is an all-composite mid-wing monoplane, 13.82 m long with a 33 m wingspan; its very high aspect ratio wings flex considerably in flight. Its modular fuselage keeps the lower section out of the structure: twelve compartments, including a detachable central bay, carry up to 850 kg of sensors or scientific instruments.\n\n## Testing and career\nThe **D-450 Egrett I** prototype flew on 24 June 1987, piloted by Einar Enevoldson. In September 1988 it set three world records: 15,000 m reached in 40 minutes 47 seconds, 16,239 m in level flight and 16,329 m without payload. Two pre-production aircraft, the D-500 Egrett IIs, followed in 1989 and 1990; the aircraft was certified on 13 September 1991. In 1992 the German Air Force ordered nine Egrett IIs, but the contract was cancelled in 1993: the Amigo affair, which tarnished former Bavarian Minister-President Max Streibl, and the end of the Cold War weighed on the budget. Five single-seaters had been completed by then.\n\n## Place in history\nThe sole two-seat G 520T was used by the DLR, the German aerospace centre, then sold in 1997 to Airborne Research Australia, which flew scientific programmes with it until 2007. Grob bought it back in 2013 and showed it at Farnborough in 2014. In 2018 a G 520 fitted with a towing system made the highest glider tow on record, carrying the **Perlan II**. Grob has since promoted a modernised version, the **G 520NG**, which can be flown remotely, as a more affordable alternative to drones in the class of the **RQ-4 Global Hawk**.',
    (SELECT id FROM countries WHERE code = 'DEU'),
    NULL,
    '1987-06-24',
    '1991-09-13',
    469,
    3670,
    (SELECT id FROM manufacturer WHERE code = 'GROB'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Reconnaissance'),
    'En service',
    'In service'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Grob G 520'), (SELECT id FROM tech WHERE name = 'Matériaux composites')),
((SELECT id FROM airplanes WHERE name = 'Grob G 520'), (SELECT id FROM tech WHERE name = 'Moteurs à turbopropulseurs'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Grob G 520'), (SELECT id FROM missions WHERE name = 'Reconnaissance stratégique'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 13.82,
  wingspan          = 33.0,
  height            = 5.66,
  wing_area         = 39.67,
  empty_weight      = 3300,
  mtow              = 4700,
  service_ceiling   = 15240,
  climb_rate        = 7.3,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Honeywell (Garrett) TPE331-14F (750 ch)',
  engine_count      = 1,
  engine_type       = 'Turbopropulseur',
  engine_type_en    = 'Turboprop',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 6,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 3,
  variants          = E'- **D-450 Egrett I** : prototype unique, premier vol le 24 juin 1987\n- **D-500 Egrett II** : deux appareils de présérie achevés en 1989 et 1990, dont le Strato 1 de Grob\n- **G 520** : version de série monoplace, cinq exemplaires\n- **G 520T** : version biplace, exemplaire unique, avec poste d''opérateur à l''arrière\n- **G 520NG** : version modernisée pilotable à distance, proposée à partir de 2014',
  variants_en       = E'- **D-450 Egrett I**: single prototype, first flew on 24 June 1987\n- **D-500 Egrett II**: two pre-production aircraft completed in 1989 and 1990, including Grob''s Strato 1\n- **G 520**: single-seat production version, five built\n- **G 520T**: two-seat version, one built, with an operator station at the rear\n- **G 520NG**: modernised version that can be flown remotely, offered from 2014',

  -- Strate 4 : qualitatif
  nickname          = 'Egrett',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Grob_G_520',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Grob_G_520',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Juergen Schiffmann',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'Grob G 520';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Grob G 520';

-- Curtiss XBT2C-1
--
-- Photo : Curtiss XBT2C-1 No 3 in flight c1945.jpg
--   licence Public domain — U.S. Navy
--   https://commons.wikimedia.org/wiki/File:Curtiss_XBT2C-1_No_3_in_flight_c1945.jpg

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
    'Curtiss XBT2C',
    'Curtiss XBT2C',
    'Curtiss XBT2C-1',
    'Curtiss XBT2C-1',
    'Un Helldiver remanié à 2 500 ch, avec un opérateur radar dans le fuselage, écarté pour le Skyraider',
    'A reworked Helldiver with 2,500 hp and a radar operator in the fuselage, passed over for the Skyraider',
    '/assets/airplanes/curtiss-xbt2c.jpg',
    E'## Genèse\nJusqu''en 1944, l''US Navy range ses bombardiers embarqués en deux familles, bombardiers en piqué et torpilleurs, chacune avec son équipage de deux ou trois hommes. L''expérience de la guerre montre qu''un pilote peut viser seul bombes et torpilles et que les moteurs plus puissants dispensent du mitrailleur arrière : un seul type peut remplir les deux rôles, ce qui libère de la place pour des chasseurs dans le groupe aérien. **Curtiss** propose d''abord en août 1944 un **Helldiver** monoplace à moteur plus fort, refusé car l''amélioration ne justifie pas d''interrompre la production. Six mois plus tard, sa seconde offre est retenue : le 29 janvier 1945, la Navy émet la spécification SD-394A et commande dix prototypes le mois suivant.\n\n## Conception\nLe **XBT2C** reprend la moitié des pièces du **SB2C Helldiver**, mais reçoit un **Wright R-3350** de 2 500 ch, une hélice quadripale de 4,17 m, une verrière en goutte d''eau et un fuselage plus fin. À la différence de ses concurrents, il emporte un second homme, assis à l''arrière face à la queue, qui exploite un radar de recherche AN/APS-4 logé dans une nacelle sous l''aile droite et capable de détecter un navire à 48 km. Il emporte aussi un ventilateur de refroidissement du moteur, imposé par la Navy sur le modèle d''appareils japonais, ce qui supprime les volets de capot. L''armement prévu comprend deux canons de 20 mm, une bombe de 910 kg ou une torpille en soute et des roquettes sous les ailes.\n\n## Essais\nLe premier vol a lieu le 7 août 1945. Neuf appareils sont terminés ; le dixième fournit ses ailes et son capot à un prototype de SB2C. Livrés à la Navy en 1946, ils sont évalués jusqu''en 1947. Lors des essais comparatifs de lancement de torpilles, le XBT2C est jugé inférieur au **Douglas XBT2D**, et moins facile à entretenir que l''**Avenger**. Les essais d''appontage montrent que, chargé, il ne prend pas assez de vitesse après une remise de gaz tardive pour monter ou virer à gauche et dégager le pont.\n\n## Place dans l''histoire\nTous les exemplaires sont ferraillés à la fin des années 1940. La Navy choisit le XBT2D, devenu l''**A-1 Skyraider**, et le **Martin AM Mauler**, deux monoplaces plus simples qui ne portent pas de radariste. Le XBT2C n''a jamais été employé en opération ; il reste un jalon de la fusion des rôles de bombardier en piqué et de torpilleur en un seul type d''avion à gros moteur en étoile, formule que ses rivaux adoptent avec succès.',
    E'## Genesis\nUntil 1944 the US Navy split its carrier bombers into two families, dive bombers and torpedo bombers, each with a crew of two or three. Wartime experience showed that one pilot could aim bombs and torpedoes alone and that more powerful engines made a rear gunner unnecessary: a single type could fill both roles, freeing room for fighters in the air group. In August 1944 **Curtiss** first proposed a single-seat **Helldiver** with a stronger engine, turned down because the gain did not justify interrupting production. Six months later its second offer was accepted: on 29 January 1945 the Navy issued specification SD-394A and ordered ten prototypes the following month.\n\n## Design\nThe **XBT2C** shared about half its parts with the **SB2C Helldiver**, but received a **Wright R-3350** of 2,500 hp, a four-blade 4.17 m propeller, a bubble canopy and a slimmer fuselage. Unlike its competitors it carried a second crewman, seated at the rear facing the tail, who operated an AN/APS-4 search radar housed in a pod under the starboard wing, able to detect a ship at 48 km. It also had an engine cooling fan, demanded by the Navy on the model of Japanese aircraft, which did away with cowl flaps. Planned armament comprised two 20 mm cannon, a 910 kg bomb or a torpedo in the bay, and rockets under the wings.\n\n## Testing\nThe first flight took place on 7 August 1945. Nine aircraft were completed; the tenth supplied its wings and cowling to an SB2C prototype. Delivered to the Navy in 1946, they were evaluated until 1947. In comparative torpedo-drop trials the XBT2C was judged inferior to the **Douglas XBT2D**, and harder to maintain than the **Avenger**. Carrier landing trials showed that, when loaded, it did not accelerate enough after a late wave-off to climb or turn left clear of the deck.\n\n## Place in history\nAll the aircraft were scrapped in the late 1940s. The Navy chose the XBT2D, which became the **A-1 Skyraider**, and the **Martin AM Mauler**, two simpler single-seaters with no radar operator. The XBT2C never saw operational use; it remains a milestone in the merging of the dive-bomber and torpedo-bomber roles into a single type of large radial-engined aircraft, a formula its rivals adopted successfully.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1945-01-29',
    '1945-08-07',
    NULL,
    562,
    2309,
    (SELECT id FROM manufacturer WHERE code = 'CW'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Bombardier'),
    'Annulé',
    'Cancelled'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Curtiss XBT2C'), (SELECT id FROM tech WHERE name = 'Moteur à pistons en étoile')),
((SELECT id FROM airplanes WHERE name = 'Curtiss XBT2C'), (SELECT id FROM tech WHERE name = 'Système navalisé'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Curtiss XBT2C'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 11.94,
  wingspan          = 14.5,
  height            = 3.68,
  wing_area         = 38.6,
  empty_weight      = 5565,
  mtow              = 8628,
  service_ceiling   = 8600,
  climb_rate        = 13.2,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 2,

  -- Strate 2 : motorisation
  engine_name       = 'Wright R-3350-24 Duplex-Cyclone (2 500 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur en étoile',
  engine_type_en    = 'Radial engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 9,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **XBT2C-1** : neuf prototypes terminés sur les dix commandés\n- **Projet monoplace de 1944** : version du Helldiver à moteur R-3350, refusée en août 1944\n- **SB2C Helldiver** : appareil dont le XBT2C reprend la moitié des pièces',
  variants_en       = E'- **XBT2C-1**: nine prototypes completed out of the ten ordered\n- **1944 single-seat proposal**: Helldiver version with an R-3350 engine, rejected in August 1944\n- **SB2C Helldiver**: the aircraft from which the XBT2C took about half its parts',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Curtiss_XBT2C',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Curtiss_XBT2C',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'U.S. Navy',
  image_licence     = 'Public domain'
WHERE name = 'Curtiss XBT2C';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Curtiss XBT2C';

-- General Atomics Altus (ERAST)
--
-- Photo : Altus II aircraft flying over southern California desert (EC98-44684-1).jpg
--   licence Public domain — NASA Armstrong Flight Research Center / NASA/General Atomics
--   https://commons.wikimedia.org/wiki/File:Altus_II_aircraft_flying_over_southern_California_desert_(EC98-44684-1).jpg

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
    'General Atomics Altus',
    'General Atomics Altus',
    'General Atomics Altus (ERAST)',
    'General Atomics Altus (ERAST)',
    'Cousin civil du Predator, un drone scientifique qui a tenu plus de vingt-six heures en vol',
    'A civil cousin of the Predator, a science drone that stayed aloft for more than twenty-six hours',
    '/assets/airplanes/ga-altus.jpg',
    E'## Genèse\nL''Altus (« haut », en latin) est un drone de recherche scientifique construit par **General Atomics Aeronautical Systems**. C''est une variante civile du **GNAT-750** et du **MQ-1 Predator** : son envergure est un peu plus grande, et il emporte, à la place de l''équipement de reconnaissance militaire, des instruments de mesure atmosphérique, jusqu''à 150 kg dans un compartiment avant. Cet emplacement laisse l''air prélevé à l''abri de la chaleur et des polluants du moteur. Deux exemplaires sont construits : l''**Altus I**, pour la Naval Postgraduate School, avec un turbocompresseur à un étage, et l''**Altus II**, pour la NASA dans le cadre du projet **ERAST**, avec un turbocompresseur à deux étages.\n\n## Conception\nL''Altus mesure 7,2 m de long pour 16,5 m d''envergure et pèse 966 kg au maximum. Son moteur est un quatre-cylindres à essence **Rotax 912** de 100 ch, suralimenté par un turbocompresseur de Thermo-Mechanical Systems, qui entraîne une hélice propulsive bipale. Il vole à 190 km/h au plus, avec un plafond annoncé de 20 000 m et une autonomie d''environ 24 heures selon l''altitude.\n\n## Essais\nL''Altus II vole pour la première fois le 1er mai 1996 et monte à 37 000 pieds en août. En octobre, il participe en Oklahoma à une étude de mesure du rayonnement atmosphérique (ARM-UAV) pour le département de l''Énergie et établit un record d''endurance pour un drone : plus de vingt-six heures. L''Altus I, achevé début 1997, atteint 43 500 pieds le 15 août 1997, un record pour un drone à moteur à pistons et turbocompresseur à un étage. Après une refonte (turbocompresseur à deux étages, réservoir agrandi, refroidissement renforcé), l''Altus II revient en vol à l''été 1998 ; le 5 mars 1999, il tient trois heures à 55 000 pieds ou plus, avec un maximum de 57 300 pieds. Au printemps 1999, il mesure à 50 000 pieds, au large de Kauai, des cirrus qui pèsent sur le climat.\n\n## Place dans l''histoire\nL''Altus II servait de banc d''essai à un futur véhicule de haute altitude capable de rester de 12 à 72 heures en l''air avec 150 kg d''instruments. En septembre 2001, il sert de plateforme à une démonstration de détection des foyers d''incendie, dont les images devaient parvenir presque en temps réel aux responsables des secours. À l''été 2002, il porte l''étude ACES de la NASA, consacrée aux champs électriques et magnétiques des orages. Aucune mission plus récente n''est documentée.',
    E'## Genesis\nThe Altus (Latin for "high") is a scientific research drone built by **General Atomics Aeronautical Systems**. It is a civil variant of the **GNAT-750** and the **MQ-1 Predator**: its wingspan is slightly longer, and in place of military reconnaissance equipment it carries atmospheric instruments, up to 150 kg in a nose compartment. That location keeps the air being sampled away from engine heat and pollutants. Two were built: the **Altus I**, for the Naval Postgraduate School, with a single-stage turbocharger, and the **Altus II**, for NASA under the **ERAST** project, with a two-stage turbocharger.\n\n## Design\nThe Altus is 7.2 m long with a 16.5 m span and weighs up to 966 kg. Its engine is a four-cylinder petrol **Rotax 912** of 100 hp, boosted by a turbocharger from Thermo-Mechanical Systems, driving a two-bladed pusher propeller. It flies at up to 190 km/h, with a stated ceiling of 20,000 m and an endurance of about 24 hours depending on altitude.\n\n## Testing\nThe Altus II first flew on 1 May 1996 and climbed to 37,000 ft in August. In October it took part in Oklahoma in an atmospheric radiation measurement study (ARM-UAV) for the Department of Energy and set an endurance record for a drone of more than twenty-six hours. The Altus I, completed in early 1997, reached 43,500 ft on 15 August 1997, a record for a piston-engined drone with a single-stage turbocharger. After a rebuild (two-stage turbocharger, larger fuel tank, extra intercooling) the Altus II returned to flight in the summer of 1998; on 5 March 1999 it held 55,000 ft or more for three hours, reaching a maximum of 57,300 ft. In the spring of 1999 it measured, at 50,000 ft off Kauai, high-level cirrus clouds that affect the climate.\n\n## Place in history\nThe Altus II served as a test-bed for a future high-altitude vehicle able to stay aloft for 12 to 72 hours with 150 kg of instruments. In September 2001 it was the platform for a demonstration of wildfire hot-spot detection, with images meant to reach firefighting commanders in near real time. In the summer of 2002 it carried NASA''s ACES study of the electrical and magnetic fields of thunderstorms. No more recent mission is documented.',
    (SELECT id FROM countries WHERE code = 'USA'),
    NULL,
    '1996-05-01',
    NULL,
    190,
    740,
    (SELECT id FROM manufacturer WHERE code = 'GA'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'General Atomics Altus'), (SELECT id FROM tech WHERE name = 'Conception aérodynamique pour haute altitude')),
((SELECT id FROM airplanes WHERE name = 'General Atomics Altus'), (SELECT id FROM tech WHERE name = 'Système de prélèvement atmosphérique'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'General Atomics Altus'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 7.2,
  wingspan          = 16.5,
  height            = NULL,
  wing_area         = 12.2,
  empty_weight      = NULL,
  mtow              = 966,
  service_ceiling   = 19812,
  climb_rate        = NULL,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = NULL,

  -- Strate 2 : motorisation
  engine_name       = 'Rotax 912 (100 ch, double turbocompresseur)',
  engine_count      = 1,
  engine_type       = 'Moteur à plat',
  engine_type_en    = 'Flat engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = 1996,
  production_end    = 1997,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 2,
  variants          = E'- **Altus I** : turbocompresseur à un étage, pour la Naval Postgraduate School ; 43 500 pieds en 1997\n- **Altus II** : turbocompresseur à deux étages après 1998, pour la NASA (projet ERAST) ; plus de 26 heures de vol et 57 300 pieds\n- Dérivé du **GNAT-750** et du **MQ-1 Predator**',
  variants_en       = E'- **Altus I**: single-stage turbocharger, for the Naval Postgraduate School; 43,500 ft in 1997\n- **Altus II**: two-stage turbocharger after 1998, for NASA (ERAST project); more than 26 hours aloft and 57,300 ft\n- Derived from the **GNAT-750** and the **MQ-1 Predator**',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/General_Atomics_Altus',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'NASA / General Atomics',
  image_licence     = 'Public domain'
WHERE name = 'General Atomics Altus';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'General Atomics Altus';

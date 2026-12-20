-- LWD Żuraw
--
-- Photo : LWD Żuraw MLP 01.jpg
--   licence CC BY-SA 4.0 — Zala
--   https://commons.wikimedia.org/wiki/File:LWD_%C5%BBuraw_MLP_01.jpg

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
    'LWD Żuraw',
    'LWD Żuraw',
    'LWD Żuraw',
    'LWD Żuraw',
    'Avion de liaison polonais à triple empennage, écarté au profit du Yak-12',
    'Polish liaison aircraft with a triple tail, set aside in favour of the Yak-12',
    '/assets/airplanes/lwd-zuraw.jpg',
    E'## Genèse\nLe **LWD Żuraw** (« grue » en polonais) est un avion de liaison et d''usage général conçu en 1949 par les **Lotnicze Warsztaty Doświadczalne** (Ateliers expérimentaux d''aviation) pour l''aviation militaire polonaise. Son chef de projet est **Tadeusz Sołtyk** ; c''est le dernier appareil dessiné par les LWD.\n\n## Conception\nMonoplan monomoteur à aile haute, le Żuraw vise le décollage et l''atterrissage courts : l''aile porte des becs et des volets, s''amincit près de la verrière pour dégager la vue et est légèrement en flèche vers l''avant. Autre particularité, un empennage triple : deux petites dérives s''ajoutent à la dérive centrale pour améliorer la stabilité aux grands angles d''attaque. Faute de moteur plus puissant, l''avion reçoit le seul étoile disponible, un **Shvetsov M-11FR** de 160 ch construit sous licence. La cellule se révèle 160 kg plus lourde que prévu et le moteur trop faible.\n\n## Essais\nLe prototype vole le 16 mai 1951, piloté par Antoni Szymański. Peint aux couleurs de l''armée de l''Air polonaise, il ne sert jamais dans ses rangs : confié la même année à l''Institut de l''aviation (Instytut Lotnictwa) pour obtenir l''agrément, il y est utilisé quelques années, puis reçoit en 1952 l''immatriculation civile SP-GLB. Malgré un décollage court et une faible vitesse de décrochage, ses performances restent médiocres et aucune commande ne suit. Des moteurs plus puissants, le WN-3 ou l''**Ivchenko AI-14**, sont envisagés avant que le projet ne soit abandonné.\n\n## Place dans l''histoire\nLa Pologne ayant acheté la licence du **Yakovlev Yak-12M**, le Żuraw reste un exemplaire unique. Retiré du service en 1960, il est donné en 1963 au Musée de l''aviation polonaise de Cracovie, où il est toujours conservé.',
    E'## Genesis\nThe **LWD Żuraw** ("crane" in Polish) is a utility and liaison aircraft designed in 1949 by the **Lotnicze Warsztaty Doświadczalne** (Aircraft Experimental Workshops) for the Polish military air arm. Its chief designer was **Tadeusz Sołtyk**, and it was the last aircraft designed by the LWD.\n\n## Design\nA single-engined high-wing monoplane, the Żuraw aimed at short take-off and landing: the wing carries slats and flaps, is thinner near the canopy to give a good view, and is slightly swept forward. Another oddity is the triple tail: two small fins are added to the central one to improve stability at high angles of attack. For lack of a more powerful engine, the aircraft received the only radial available, a licence-built **Shvetsov M-11FR** of 160 hp. The airframe turned out 160 kg heavier than expected and the engine too weak.\n\n## Testing\nThe prototype first flew on 16 May 1951, piloted by Antoni Szymański. Painted in Polish Air Force colours, it never served with it: passed the same year to the Aviation Institute (Instytut Lotnictwa) for certification, it was used there for a few years and received the civil registration SP-GLB in 1952. Despite a short take-off and a low stall speed, its performance remained poor and no order followed. More powerful engines, the WN-3 or the **Ivchenko AI-14**, were considered before the project was dropped.\n\n## Place in history\nPoland having bought a licence for the **Yakovlev Yak-12M**, the Żuraw remained a one-off. Withdrawn from use in 1960, it was given in 1963 to the Polish Aviation Museum in Kraków, where it is still preserved.',
    (SELECT id FROM countries WHERE code = 'POL'),
    '1949-01-01',
    '1951-05-16',
    NULL,
    175,
    950,
    (SELECT id FROM manufacturer WHERE code = 'LWD'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Transport'),
    'Retiré',
    'Retired'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'LWD Żuraw'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 8.26,
  wingspan          = 11.7,
  height            = 2.56,
  wing_area         = 21,
  empty_weight      = 899,
  mtow              = 1157,
  service_ceiling   = 2500,
  climb_rate        = 2.1,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Shvetsov M-11FR (160 ch)',
  engine_count      = 1,
  engine_type       = 'Moteur en étoile',
  engine_type_en    = 'Radial engine',
  thrust_dry        = NULL,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = '- **LWD Żuraw** : prototype unique, premier vol le 16 mai 1951, immatriculé SP-GLB en 1952',
  variants_en       = '- **LWD Żuraw**: sole prototype, first flight on 16 May 1951, registered SP-GLB in 1952',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = NULL,
  wikipedia_en      = 'https://en.wikipedia.org/wiki/LWD_Żuraw',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Zala',
  image_licence     = 'CC BY-SA 4.0'
WHERE name = 'LWD Żuraw';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'LWD Żuraw';

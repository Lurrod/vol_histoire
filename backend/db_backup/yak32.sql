-- Yakovlev Yak-32
--
-- Photo : Yakovlev Yak-32 on the MAKS-2009.jpg
--   licence Public domain — Doomych
--   https://commons.wikimedia.org/wiki/File:Yakovlev_Yak-32_on_the_MAKS-2009.jpg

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
    'Yak-32',
    'Yak-32',
    'Yakovlev Yak-32',
    'Yakovlev Yak-32',
    'Monoplace dérivé du Yak-30, présenté par Yakovlev comme le premier avion de sport à siège éjectable',
    'Single-seat Yak-30 derivative, billed by Yakovlev as the first sport aircraft with an ejection seat',
    '/assets/airplanes/yakovlev-yak32.jpg',
    E'## Genèse\nEn 1959, **Yakovlev** prépare le **Yak-30**, son candidat au concours d''avion d''entraînement à réaction des pays du pacte de Varsovie. Le bureau en développe en parallèle une version monoplace, désignée Yak-104PS puis **Yak-32**, avec une double ambition : en faire à la fois un avion de sport à réaction et un avion léger d''attaque au sol. Le pari commercial est audacieux : aucun monoplace à réaction n''est alors proposé à une clientèle civile, et il faudra attendre la version à réaction du **Bede BD-5**, dans les années 1970, pour en voir un autre. Yakovlev le présente comme le premier avion de sport au monde équipé d''un siège éjectable.\n\n## Conception\nLa cellule est celle du Yak-30, ramenée à une seule place, avec le même réacteur **Toumanski RU-19-300** de 10,51 kN. L''avion vide pèse 1 555 kg, plafonne à 11 500 m et atteint 767 km/h à cette altitude ; son autonomie est d''un peu plus de deux heures. La version d''attaque, le Yak-32Sh, devait recevoir une avionique plus élaborée et emporter réservoirs largables, bombes jusqu''à 500 kg, jusqu''à quatre paniers de roquettes S-5, quatre missiles air-air **K-13**, quatre roquettes ARS-240 ou quatre nacelles canons à 250 coups. En 1971, l''un des Yak-32 reçoit un RU19P-300 modifié pour tenir plus longtemps le vol sur le dos ; ainsi désigné Yak-32P, il se montre aussi bon en vol que l''original.\n\n## Essais\nTrois prototypes sont construits en 1960 et 1961, en même temps que les quatre Yak-30, sous les indicatifs 32, 60 et 70. À la journée de l''aviation de Touchino de 1961, l''appareil numéroté 70 et un Yak-30 donnent des démonstrations de voltige. Les Yak-32 établissent ensuite plusieurs records du monde de leur catégorie ; leur poussée avait été déclarée à la Fédération aéronautique internationale à 800 kg, en dessous de la réalité. Mais l''échec du Yak-30, battu en août 1961 par le **L-29 Delfín**, scelle aussi son sort : aucune version n''entre en production.\n\n## Place dans l''histoire\nBaptisé *Mantis* par l''OTAN, le Yak-32 reste une curiosité : un avion de sport à réaction pensé en URSS, à une époque où les monoplaces de ce genre n''existaient nulle part ailleurs, et qui restent rares au XXIe siècle. Un exemplaire conservé par Yakovlev est exposé à Khodinka, aux couleurs rouge et blanc du bureau d''études.',
    E'## Genesis\nIn 1959 **Yakovlev** was preparing the **Yak-30**, its entry in the Warsaw Pact jet trainer competition. In parallel the bureau developed a single-seat version, designated Yak-104PS and then **Yak-32**, with a twofold ambition: to make it both a sporting jet and a light ground-attack aircraft. The commercial bet was bold: no single-seat jet was then offered to civilian customers, and another would not appear until the jet version of the **Bede BD-5** in the 1970s. Yakovlev presented it as the world''s first sport aircraft fitted with an ejection seat.\n\n## Design\nThe airframe was that of the Yak-30, reduced to a single seat, with the same 10.51 kN **Tumansky RU-19-300** turbojet. Empty, the aircraft weighed 1,555 kg; it had a ceiling of 11,500 m, reached 767 km/h at that altitude and had an endurance of just over two hours. The attack version, the Yak-32Sh, was to have more sophisticated avionics and to carry drop tanks, bombs of up to 500 kg, up to four S-5 rocket pods, four **K-13** air-to-air missiles, four ARS-240 rockets or four gun pods with 250 rounds each. In 1971 one of the Yak-32s received an RU19P-300 modified for longer inverted flight; designated Yak-32P, it handled just as well as the original.\n\n## Testing\nThree prototypes were built in 1960 and 1961, alongside the four Yak-30s, with the callsigns 32, 60 and 70. At the 1961 Aviation Day at Tushino, aircraft 70 and a Yak-30 gave aerobatic displays. The Yak-32s went on to set several world class records; their thrust had been declared to the Fédération Aéronautique Internationale as 800 kg, below the real figure. But the failure of the Yak-30, beaten by the **L-29 Delfín** in August 1961, also sealed its fate: no version entered production.\n\n## Place in history\nGiven the NATO name *Mantis*, the Yak-32 remains a curiosity: a sporting jet conceived in the Soviet Union at a time when single-seaters of this kind existed nowhere else, and which remain rare in the 21st century. One example preserved by Yakovlev is displayed at Khodinka, in the bureau''s red and white house colours.',
    (SELECT id FROM countries WHERE code = 'RUS'),
    NULL,
    '1960-01-01',
    NULL,
    767,
    965,
    (SELECT id FROM manufacturer WHERE code = 'YAK'),
    (SELECT id FROM generation WHERE generation = 2),
    (SELECT id FROM type WHERE name = 'Entraîneur'),
    'Annulé',
    'Cancelled'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Yak-32'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 10.14,
  wingspan          = 9.38,
  height            = 3.4,
  wing_area         = 14.3,
  empty_weight      = 1555,
  mtow              = 2250,
  service_ceiling   = 11500,
  climb_rate        = 18,
  g_limit_pos       = 7,
  g_limit_neg       = -5,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Toumanski RU-19-300',
  engine_count      = 1,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 10.51,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 3,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **Yak-104PS** : désignation d''origine de la version monoplace du Yak-30\n- **Yak-32** : avion de sport à réaction à siège éjectable, trois prototypes (32, 60 et 70) construits en 1960-1961\n- **Yak-32Sh** : version d''attaque légère prévue, avec avionique plus élaborée, bombes, roquettes, missiles K-13 et nacelles canons\n- **Yak-32P** : prototype remotorisé en 1971 avec un RU19P-300 adapté au vol dos prolongé',
  variants_en       = E'- **Yak-104PS**: original designation of the single-seat version of the Yak-30\n- **Yak-32**: sporting jet with an ejection seat, three prototypes (32, 60 and 70) built in 1960-1961\n- **Yak-32Sh**: planned light attack version, with more sophisticated avionics, bombs, rockets, K-13 missiles and gun pods\n- **Yak-32P**: prototype re-engined in 1971 with an RU19P-300 adapted for prolonged inverted flight',

  -- Strate 4 : qualitatif
  nickname          = 'Mantis',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Yakovlev_Yak-32',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Yakovlev_Yak-32',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'Doomych',
  image_licence     = 'Public domain'
WHERE name = 'Yak-32';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Yak-32';

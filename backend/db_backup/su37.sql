-- Sukhoi Su-37
--
-- Photo : Sukhoi Su-37 (14260362128).jpg
--   licence Public domain — SDASM Archives
--   https://commons.wikimedia.org/wiki/File:Sukhoi_Su-37_(14260362128).jpg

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
    'Su-37',
    'Su-37',
    'Sukhoi Su-37',
    'Sukhoi Su-37',
    'Démonstrateur à poussée vectorielle du Su-27M, célèbre pour son « kulbit » en meeting',
    'Thrust-vectoring Su-27M demonstrator, famous for its airshow ''kulbit'' somersault',
    '/assets/airplanes/sukhoi-su37.jpg',
    E'## Genèse\n**Soukhoï** étudie la poussée vectorielle dès 1983, quand le gouvernement soviétique lui confie le développement du **Su-27M**. Sous l''impulsion de son directeur général **Mikhaïl Simonov**, le bureau privilégie des tuyères axisymétriques, à rebours des tuyères bidimensionnelles étudiées en Occident. Dès 1988, les essais des Su-27M montrent que les pilotes perdent le contrôle de l''avion aux grands angles d''attaque, où les gouvernes deviennent inefficaces à basse vitesse. Les ingénieurs décident donc d''équiper de réacteurs à poussée vectorielle le onzième Su-27M, le T10M-11, jusque-là banc d''essai radar.\n\n## Conception\nAchevé début 1995, l''avion reçoit d''abord des AL-31FP provisoires, puis en juillet des **AL-37FU** dont les tuyères s''orientent de 15° vers le haut ou le bas, ensemble ou séparément. D''apparence proche du Su-27M à plans canard, il innove à bord : commandes de vol électriques numériques couplées à la poussée vectorielle, radar **N011M Bars** qui suit vingt cibles et en engage huit et siège incliné à 30° pour mieux supporter le facteur de charge. Codé 711, il vole pour la première fois le 2 avril 1996 à Joukovski, aux mains d''**Ievgueni Frolov**.\n\n## Essais\nRebaptisé Su-37, l''avion fait ses débuts internationaux au salon de Farnborough en septembre 1996 avec la « super cobra » : il se cabre à 180° et vole un instant queue en avant. La figure évolue en **kulbit**, une boucle complète dont le rayon se réduit à la longueur de l''avion. Ses détracteurs y voient surtout une perte d''énergie dangereuse en combat. Vedette du Bourget 1997, où il n''a pourtant volé que le dernier jour, il tourne ensuite de Moscou à Dubaï et Santiago du Chili en quête d''un client. Ses moteurs en fin de vie sont alors remplacés par des AL-31F sans tuyères orientables, et les essais reprennent en octobre 2000. Le 19 décembre 2002, au cours d''une manœuvre sous fort facteur de charge, son empennage horizontal gauche se rompt, usé par six ans de dépassements répétés des charges de calcul ; l''avion s''écrase à Chatoura, et le pilote **Iouri Vachouk** s''éjecte sain et sauf.\n\n## Place dans l''histoire\nProposé au Brésil et à la Corée du Sud, le Su-37 ne trouve aucun acheteur et reste un exemplaire unique ; les sources divergent sur un second appareil qui aurait volé en 1998. Ses technologies essaiment pourtant : le **Su-30MKI** financé par l''Inde reprend ses plans canard, son radar N011M et la poussée vectorielle. Ses essais montrent aussi que celle-ci peut compenser la suppression des plans canard, choix retenu pour le **Su-35** modernisé qui vole en février 2008.',
    E'## Genesis\n**Sukhoi** began researching thrust vectoring in 1983, when the Soviet government tasked it with developing the **Su-27M**. Driven by its general director **Mikhail Simonov**, the bureau favoured axisymmetric nozzles, unlike the two-dimensional nozzles studied in the West. From 1988, Su-27M flight tests showed that pilots lost control of the aircraft at high angles of attack, where the control surfaces became ineffective at low speed. Engineers therefore decided to fit thrust-vectoring engines to the eleventh Su-27M, T10M-11, until then a radar test bed.\n\n## Design\nCompleted in early 1995, the aircraft first received interim AL-31FP engines, then in July **AL-37FUs** whose nozzles could deflect 15° up or down, together or differentially. Outwardly close to the canard-equipped Su-27M, it innovated inside: digital fly-by-wire linked to the thrust vectoring, an **N011M Bars** radar able to track twenty targets and engage eight and a seat reclined at 30° to improve g tolerance. Coded 711, it first flew on 2 April 1996 at Zhukovsky, flown by **Yevgeni Frolov**.\n\n## Testing\nRedesignated Su-37, the aircraft made its international debut at the Farnborough Airshow in September 1996 with the ''Super Cobra'': it pitched up 180° and flew tail-first for a moment. The manoeuvre evolved into the **kulbit**, a full loop with a turning radius no greater than the length of the aircraft. Critics saw it mainly as a dangerous loss of energy in combat. The star of the 1997 Paris Air Show, despite flying only on the last day, it then toured from Moscow to Dubai and Santiago in search of a customer. Its time-expired engines were later replaced by AL-31Fs without movable nozzles, and testing resumed in October 2000. On 19 December 2002, during a high-g manoeuvre, its port tailplane broke off, weakened by six years of repeatedly exceeding the design loads; the aircraft crashed at Shatura, and pilot **Yuri Vashuk** ejected safely.\n\n## Place in history\nOffered to Brazil and South Korea, the Su-37 found no buyer and remained a one-off; sources differ on a second aircraft said to have flown in 1998. Its technologies nonetheless spread: the India-funded **Su-30MKI** took up its canards, N011M radar and thrust vectoring. Its tests also showed that thrust vectoring could make up for deleting the canards, the choice made for the modernised **Su-35**, which flew in February 2008.',
    (SELECT id FROM countries WHERE code = 'RUS'),
    NULL,
    '1996-04-02',
    NULL,
    2500,
    3300,
    (SELECT id FROM manufacturer WHERE code = 'SUK'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Recherche'),
    'Retiré',
    'Retired'
);

-- Technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'Su-37'), (SELECT id FROM tech WHERE name = 'Moteurs à poussée vectorielle')),
((SELECT id FROM airplanes WHERE name = 'Su-37'), (SELECT id FROM tech WHERE name = 'Commande de vol électrique (fly-by-wire)')),
((SELECT id FROM airplanes WHERE name = 'Su-37'), (SELECT id FROM tech WHERE name = 'Radar N011M Bars')),
((SELECT id FROM airplanes WHERE name = 'Su-37'), (SELECT id FROM tech WHERE name = 'Aile en flèche avec canards')),
((SELECT id FROM airplanes WHERE name = 'Su-37'), (SELECT id FROM tech WHERE name = 'Siège incliné')),
((SELECT id FROM airplanes WHERE name = 'Su-37'), (SELECT id FROM tech WHERE name = 'Réacteur à postcombustion'));

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Su-37'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 21.94,
  wingspan          = 14.7,
  height            = 6.36,
  wing_area         = 62,
  empty_weight      = 18500,
  mtow              = 34000,
  service_ceiling   = 18800,
  climb_rate        = 230,
  g_limit_pos       = 9,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'Saturn AL-37FU',
  engine_count      = 2,
  engine_type       = 'Turbofan avec postcombustion',
  engine_type_en    = 'Afterburning turbofan',
  thrust_dry        = 83,
  thrust_wet        = 142,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 1,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = NULL,
  variants          = E'- **T10M-11** : onzième Su-27M, banc d''essai radar avant sa conversion\n- **Configuration 1995** : réacteurs provisoires AL-31FP, des AL-31F munis des tuyères orientables AL-100\n- **Su-37 (1996-2000)** : réacteurs AL-37FU à poussée vectorielle, radar N011M Bars et écrans à cristaux liquides\n- **Configuration 2000-2002** : AL-31F de série sans tuyères orientables, commandes de vol et avionique russes mises à jour',
  variants_en       = E'- **T10M-11**: eleventh Su-27M, a radar test bed before its conversion\n- **1995 configuration**: interim AL-31FP engines, AL-31Fs fitted with AL-100 vectoring nozzles\n- **Su-37 (1996-2000)**: AL-37FU thrust-vectoring engines, N011M Bars radar and liquid-crystal displays\n- **2000-2002 configuration**: standard AL-31Fs without movable nozzles, updated flight controls and Russian avionics',

  -- Strate 4 : qualitatif
  nickname          = 'Terminator',

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Soukhoï_Su-37',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Sukhoi_Su-37',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = 'San Diego Air & Space Museum Archives',
  image_licence     = 'Public domain'
WHERE name = 'Su-37';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Su-37';

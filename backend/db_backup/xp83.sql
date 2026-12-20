-- Bell XP-83
--
-- Photo : XP83 01.jpg
--   licence Public domain — auteur non indiqué
--   https://commons.wikimedia.org/wiki/File:XP83_01.jpg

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
    'Bell XP-83',
    'Bell XP-83',
    'Bell XP-83',
    'Bell XP-83',
    'Un chasseur d''escorte à réaction aux grands réservoirs, battu par le P-80 en dehors du rayon d''action',
    'A jet escort fighter with big fuel tanks, outclassed by the P-80 in everything but range',
    '/assets/airplanes/bell-xp83.jpg',
    E'## Genèse\nLes premiers chasseurs à réaction consomment le carburant à un rythme tel que leur rayon d''action et leur endurance restent très limités. En mars 1944, l''armée de l''air américaine (**United States Army Air Forces**) demande à **Bell** un chasseur plus endurant et passe officiellement commande de deux prototypes le 31 juillet 1944. Bell travaillait depuis 1943 sur un intercepteur, le « Model 40 » ; il le redessine en chasseur d''escorte à long rayon d''action, en gardant la disposition générale du **P-59 Airacomet**.\n\n## Conception\nLes deux turboréacteurs **General Electric J33-GE-5** sont placés dans les emplantures d''ailes, ce qui laisse un fuselage large et volumineux aux réservoirs et à l''armement. Ce fuselage tout métal, de type semi-monocoque, contient 4 350 l de carburant, et deux réservoirs largables de 950 l peuvent s''y ajouter. La cabine est pressurisée, sous une petite verrière bulle très basse ; l''armement prévu est de six mitrailleuses de 12,7 mm dans le nez.\n\n## Essais\nLes essais en soufflerie avaient signalé une instabilité directionnelle, mais la dérive agrandie qui devait y remédier n''était pas prête à temps. Le premier prototype vole le 25 février 1945, piloté par **Jack Woolams**, chef pilote d''essai de Bell : l''avion se révèle agréable mais manque de puissance, et les vrilles sont évitées tant qu''une dérive plus grande n''est pas montée. Ses vitesses d''atterrissage sont très élevées, faute d''aérofreins, avec un profil très fin et un régime minimal assez haut pour éviter les extinctions : les pilotes doivent faire des approches longues et plates. En 1946, le premier prototype devient banc d''essai de statoréacteurs, avec un poste d''ingénieur derrière le pilote ; le 14 septembre 1946, l''un des statoréacteurs prend feu et le pilote « Slick » Goodlin et l''ingénieur Charles Fay doivent sauter en parachute. Le second prototype, à dérive modifiée et ailerons assistés, vole le 19 octobre.\n\n## Place dans l''histoire\nHors le rayon d''action, le XP-83 est inférieur au **Lockheed P-80 Shooting Star**, ce qui conduit à l''annulation du programme en 1947. Comme la plupart des chasseurs à réaction de première génération, il souffre d''un manque de puissance, et les progrès rapides des turboréacteurs l''éclipsent très vite. Il n''a jamais été produit en série ; le second prototype est ferraillé en 1947.',
    E'## Genesis\nEarly jet fighters burned fuel at such a rate that their range and endurance were severely limited. In March 1944 the **United States Army Air Forces** asked **Bell** for a fighter with greater endurance and formally ordered two prototypes on 31 July 1944. Bell had been working since 1943 on an interceptor, the "Model 40"; it redesigned it as a long-range escort fighter while keeping the general layout of the **P-59 Airacomet**.\n\n## Design\nThe two **General Electric J33-GE-5** turbojets sit in the wing roots, leaving a large, bulky fuselage free for fuel and armament. This all-metal semi-monocoque fuselage holds 4,350 litres of fuel, and two 950-litre drop tanks could be added. The cabin is pressurised, under a small, very low bubble canopy; the planned armament was six 12.7 mm machine guns in the nose.\n\n## Testing\nWind tunnel tests had pointed to directional instability, but the larger fin meant to cure it was not ready in time. The first prototype flew on 25 February 1945, piloted by Bell''s chief test pilot **Jack Woolams**: it proved pleasant to fly but underpowered, and spins were avoided until a larger fin was fitted. Landing speeds were very high, with no air brakes, a very clean profile and a minimum thrust setting high enough to prevent flame-outs, so pilots had to fly long, flat approaches. In 1946 the first prototype became a ramjet test-bed, with an engineer''s station behind the pilot; on 14 September 1946 one of the ramjets caught fire and pilot "Slick" Goodlin and engineer Charles Fay had to bail out. The second prototype, with a modified fin and boosted ailerons, flew on 19 October.\n\n## Place in history\nApart from range, the XP-83 was inferior to the **Lockheed P-80 Shooting Star**, which led to the programme''s cancellation in 1947. Like most first-generation jet fighters, it suffered from a lack of power, and rapid advances in turbojets soon eclipsed it. It never entered production; the second prototype was scrapped in 1947.',
    (SELECT id FROM countries WHERE code = 'USA'),
    '1944-07-31',
    '1945-02-25',
    NULL,
    840,
    2780,
    (SELECT id FROM manufacturer WHERE code = 'BEL'),
    (SELECT id FROM generation WHERE generation = 1),
    (SELECT id FROM type WHERE name = 'Chasseur'),
    'Annulé',
    'Cancelled'
);

-- Missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'Bell XP-83'), (SELECT id FROM missions WHERE name = 'Essais en vol'));

-- Enrichissement : strates 1 (fiche technique), 2 (motorisation),
-- 3 (production) et 6 (médias). Filiations : voir zz_backfill_relations.sql.
BEGIN;

UPDATE airplanes SET
  -- Strate 1 : fiche technique étendue
  length            = 13.67,
  wingspan          = 16.15,
  height            = 4.65,
  wing_area         = 40.0,
  empty_weight      = 6398,
  mtow              = 12474,
  service_ceiling   = 14000,
  climb_rate        = 28.7,
  g_limit_pos       = NULL,
  g_limit_neg       = NULL,
  combat_radius     = NULL,
  crew              = 1,

  -- Strate 2 : motorisation
  engine_name       = 'General Electric XJ33-GE-5',
  engine_count      = 2,
  engine_type       = 'Turboréacteur',
  engine_type_en    = 'Turbojet',
  thrust_dry        = 17.8,
  thrust_wet        = NULL,

  -- Strate 3 : production & service
  production_start  = NULL,
  production_end    = NULL,
  units_built       = 2,
  unit_cost_usd     = NULL,
  unit_cost_year    = NULL,
  operators_count   = 1,
  variants          = E'- **XP-83 n° 1** : premier prototype (44-84990), transformé en 1946 en banc d''essai de statoréacteurs avec un poste d''ingénieur\n- **XP-83 n° 2** : second prototype, doté d''une dérive modifiée et d''une commande d''ailerons assistée\n- **XF-83** : désignation ultérieure des deux appareils',
  variants_en       = E'- **XP-83 No. 1**: first prototype (44-84990), converted in 1946 into a ramjet test-bed with an engineer''s station\n- **XP-83 No. 2**: second prototype, with a modified fin and boosted ailerons\n- **XF-83**: later designation of both aircraft',

  -- Strate 4 : qualitatif
  nickname          = NULL,

  -- Strate 6 : médias externes et attribution de la photo
  wikipedia_fr      = 'https://fr.wikipedia.org/wiki/Bell_XP-83',
  wikipedia_en      = 'https://en.wikipedia.org/wiki/Bell_XP-83',
  youtube_showcase  = NULL,
  manufacturer_page = NULL,
  image_credit      = NULL,
  image_licence     = 'Public domain'
WHERE name = 'Bell XP-83';

COMMIT;

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'Bell XP-83';

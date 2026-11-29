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
    'AMX International AMX',
    'AMX International AMX',
    'AMX International AMX (Aeronautica Militare)',
    'AMX International AMX (Italian Air Force)',
    'Avion d''appui tactique léger italo-brésilien de 4e génération',
    '4th-generation light tactical support aircraft jointly developed by Italy and Brazil',
    '/assets/airplanes/amx-International-amx.jpg',
    'L''AMX est un avion d''attaque tactique subsonique monoréacteur développé conjointement par Aeritalia, Aermacchi (tous deux devenus Leonardo) et Embraer à partir de 1977 pour remplacer les G.91 et F-104G italiens et les AT-26 brésiliens sur les missions d''appui-feu et de reconnaissance tactique. Le programme baptisé "AMX" (Aeritalia-Macchi-Experimental) voit la création du consortium AMX International en 1980, avec une répartition industrielle de 54 % pour l''Italie et 46 % pour le Brésil, chaque pays assemblant ses propres cellules. Propulsé par un unique Rolls-Royce Spey Mk.807 construit sous licence en Italie par FiatAvio, l''AMX offre une cellule simple, robuste, bas coût d''exploitation et un système de navigation/attaque numérique avancé pour son époque (radar FIAR Pointer, nav-attaque INS + GPS, pod Litening). Il emporte deux canons M61 Vulcan 20 mm dans la version italienne (un seul DEFA 554 30 mm dans la version brésilienne) et jusqu''à 3 800 kg d''armement air-sol sur cinq points d''emport. L''Aeronautica Militare a reçu 110 monoplaces AMX et 26 biplaces AMX-T affectés aux 32° Stormo (Amendola), 51° Stormo (Istrana) et 2° Stormo (Rivolto). Engagé en Guerre du Kosovo 1999 (première opération de l''AMX), en Guerre civile libyenne 2011 et en Afghanistan 2009-2014 (mission ISAF), il est progressivement retiré depuis 2019 au profit du F-35A.',
    'The AMX is a subsonic single-engine tactical attack aircraft jointly developed by Aeritalia, Aermacchi (both now Leonardo) and Embraer from 1977 to replace Italian G.91 and F-104G aircraft and Brazilian AT-26s on close air support and tactical reconnaissance missions. The programme, dubbed "AMX" (Aeritalia-Macchi-Experimental), led to the creation of the AMX International consortium in 1980, with industrial shares split 54% for Italy and 46% for Brazil, each country assembling its own airframes. Powered by a single Rolls-Royce Spey Mk.807 license-built in Italy by FiatAvio, the AMX delivers a simple, robust, low-operating-cost airframe and an advanced-for-its-era digital navigation/attack suite (FIAR Pointer radar, INS + GPS nav-attack, Litening pod). It carries two 20 mm M61 Vulcan cannons in the Italian variant (a single 30 mm DEFA 554 in the Brazilian one) and up to 3,800 kg of air-to-ground armament on five hardpoints. The Aeronautica Militare received 110 single-seat AMX and 26 AMX-T two-seaters assigned to 32° Stormo (Amendola), 51° Stormo (Istrana) and 2° Stormo (Rivolto). Engaged in Kosovo War 1999 (first AMX operation), Libyan Civil War 2011 and Afghanistan 2009-2014 (ISAF mission), it has been progressively retired since 2019 in favour of the F-35A.',
    (SELECT id FROM countries WHERE code = 'ITA'),
    '1977-04-01',
    '1984-05-15',
    '1989-05-01',
    914.0,
    2800.0,
    (SELECT id FROM manufacturer WHERE code = 'AIT'),
    (SELECT id FROM generation WHERE generation = 4),
    (SELECT id FROM type WHERE name = 'Appui aérien'),
    'Retiré',
    'Retired'
);

-- Insertion des technologies
INSERT INTO airplane_tech (id_airplane, id_tech) VALUES
((SELECT id FROM airplanes WHERE name = 'AMX International AMX'), (SELECT id FROM tech WHERE name = 'Aile en flèche')),
((SELECT id FROM airplanes WHERE name = 'AMX International AMX'), (SELECT id FROM tech WHERE name = 'Système de navigation inertielle')),
((SELECT id FROM airplanes WHERE name = 'AMX International AMX'), (SELECT id FROM tech WHERE name = 'Système de contre-mesures électroniques')),
((SELECT id FROM airplanes WHERE name = 'AMX International AMX'), (SELECT id FROM tech WHERE name = 'Pod désignateur laser')),
((SELECT id FROM airplanes WHERE name = 'AMX International AMX'), (SELECT id FROM tech WHERE name = 'Système de contrôle de vol numérique'));

-- Insertion des armements
INSERT INTO airplane_armement (id_airplane, id_armement) VALUES
((SELECT id FROM airplanes WHERE name = 'AMX International AMX'), (SELECT id FROM armement WHERE name = 'M61 Vulcan')),
((SELECT id FROM airplanes WHERE name = 'AMX International AMX'), (SELECT id FROM armement WHERE name = 'AIM-9 Sidewinder')),
((SELECT id FROM airplanes WHERE name = 'AMX International AMX'), (SELECT id FROM armement WHERE name = 'GBU-12 Paveway II')),
((SELECT id FROM airplanes WHERE name = 'AMX International AMX'), (SELECT id FROM armement WHERE name = 'GBU-16 Paveway II')),
((SELECT id FROM airplanes WHERE name = 'AMX International AMX'), (SELECT id FROM armement WHERE name = 'Mk 82')),
((SELECT id FROM airplanes WHERE name = 'AMX International AMX'), (SELECT id FROM armement WHERE name = 'Mk 83'));

-- Insertion des guerres
INSERT INTO airplane_wars (id_airplane, id_wars) VALUES
((SELECT id FROM airplanes WHERE name = 'AMX International AMX'), (SELECT id FROM wars WHERE name = 'Guerre de Yougoslavie')),
((SELECT id FROM airplanes WHERE name = 'AMX International AMX'), (SELECT id FROM wars WHERE name = 'Guerre d''Afghanistan'));

-- Insertion des missions
INSERT INTO airplane_missions (id_airplane, id_mission) VALUES
((SELECT id FROM airplanes WHERE name = 'AMX International AMX'), (SELECT id FROM missions WHERE name = 'Frappe tactique')),
((SELECT id FROM airplanes WHERE name = 'AMX International AMX'), (SELECT id FROM missions WHERE name = 'Reconnaissance armée')),
((SELECT id FROM airplanes WHERE name = 'AMX International AMX'), (SELECT id FROM missions WHERE name = 'Reconnaissance stratégique'));

-- [auto:005] enrichment block — generated by sync-enrichment-to-backups.js
UPDATE airplanes SET
  length = 13.23, wingspan = 8.87, height = 4.55, wing_area = 21.00,
  empty_weight = 6700, mtow = 13000, service_ceiling = 13000, climb_rate = 52,
  combat_radius = 550, crew = 1, g_limit_pos = 8.0, g_limit_neg = -3.0,
  engine_name = 'Rolls-Royce Spey Mk.807', engine_count = 1,
  engine_type = 'Turbofan', engine_type_en = 'Turbofan',
  thrust_dry = 49.1, thrust_wet = NULL,
  production_start = 1988, production_end = 1999, units_built = 200,
  operators_count = 2,
  wikipedia_fr = 'https://fr.wikipedia.org/wiki/AMX_International_AMX',
  wikipedia_en = 'https://en.wikipedia.org/wiki/AMX_International_AMX'
WHERE name = 'AMX International AMX';

-- [auto:006] enrichment block — generated by sync-enrichment-to-backups.js
UPDATE airplanes SET
  unit_cost_usd = 20000000, unit_cost_year = 1990,
  manufacturer_page = 'https://www.leonardo.com/',
  variants    = E'- **AMX A-11 Ghibli** (Italie) : monoplace d''attaque, 2 canons M61 Vulcan\n- **AMX A-1** (Brésil) : variante brésilienne, 1 canon DEFA 554\n- **AMX-T / A-1B** : biplace d''entraînement opérationnel, 26 exemplaires AMI\n- **AMX ACOL** : upgrade avionique complet 2005-2010 (GPS, IFF Mode 5, Link-16, glass cockpit)',
  variants_en = E'- **AMX A-11 Ghibli** (Italy) : single-seat strike, 2 M61 Vulcan cannons\n- **AMX A-1** (Brazil) : Brazilian variant, 1 DEFA 554 cannon\n- **AMX-T / A-1B** : two-seat operational trainer, 26 airframes for AMI\n- **AMX ACOL** : full avionics upgrade 2005-2010 (GPS, IFF Mode 5, Link-16, glass cockpit)'
WHERE name = 'AMX International AMX';

-- [auto:007] enrichment block — generated by sync-enrichment-to-backups.js
UPDATE airplanes SET
  description = E'## Genèse\nEn 1977, l''Aeronautica Militare cherche un successeur au **Fiat G.91** d''appui rapproché et aux F-104 de reconnaissance. **Aeritalia** et **Aermacchi** lui proposent ensemble un petit avion d''attaque subsonique ; le développement démarre officiellement en avril 1978. Le Brésil, qui veut remplacer ses MB-326, rejoint le programme au début des années 1980, et le consortium **AMX International** répartit le travail entre Aeritalia (46,5 %), Embraer (29,7 %) et Aermacchi (22,8 %).\n\n## Conception\nL''AMX est bâti autour d''un réacteur **Rolls-Royce Spey** sans postcombustion, produit sous licence en Italie, d''un système de navigation et d''attaque numérique et, sur la version italienne, de deux canons M61 de 20 mm. Il doit voler bas et loin avec sa charge de bombes. Le premier prototype décolle de Turin le 15 mai 1984 ; le 1er juin, à son cinquième vol, il s''écrase peu après le décollage et son pilote, **Manlio Quarantelli**, meurt de ses blessures en août.\n\n## Carrière opérationnelle\nL''Italie reçoit 136 appareils, 110 monoplaces et 26 biplaces AMX-T, baptisés **Ghibli** (A-11). Le 103° Gruppo du 51° Stormo, à Istrana, est équipé le premier en 1989, puis viennent des unités à Amendola, Rivolto et Villafranca. En 1995, six AMX du 103° Gruppo rejoignent *Deny Flight* au-dessus de la Bosnie ; en 1999, pendant la **guerre de Yougoslavie**, une douzaine d''entre eux attaquent les forces yougoslaves avec des bombes Mk 82 munies de kits de guidage infrarouge israéliens Opher. La modernisation **ACOL**, lancée en 2005 pour 55 avions, ajoute une centrale inertielle laser, de nouveaux écrans et la bombe JDAM.\n\nEn **Afghanistan**, quatre AMX relèvent les Tornado en novembre 2009 et opèrent dans l''ouest du pays jusqu''en juin 2014 : reconnaissance, analyse de quelque 1 300 objectifs dès 2010, frappes comme la destruction de relais radio talibans dans les districts de Bakwa et Gulistan. En **Libye**, en 2011, les AMX du 32° Stormo d''Amendola rejoignent *Unified Protector* en cours de campagne, semble-t-il à la place des Typhoon italiens, faute de menace aérienne ; l''avion y emploie pour la première fois la nacelle Litening avec des bombes Paveway et JDAM. Dans la **guerre contre l''État islamique**, quatre AMX italiens opèrent depuis Ahmed Al Jaber, au Koweït, du 14 juin 2016 au 26 mars 2019 : ils y volent plus de 6 000 heures de reconnaissance tactique avec la nacelle RecceLite pour l''opération *Prima Parthica*.\n\n## Place dans l''histoire\nLe 13° Gruppo d''Amendola quitte l''AMX en 2013 pour le F-35A. La dernière unité, le 132° Gruppo du 51° Stormo, lui fait ses adieux à Istrana le 5 avril 2024, après plus de 240 000 heures de vol en trente-cinq ans, dont environ 18 500 en opérations. Les derniers exemplaires rejoignent ensuite l''aéroport de Piacenza, destinés à une collection historique.',
  description_en = E'## Genesis\nIn 1977 the Aeronautica Militare needed a successor to the **Fiat G.91** in close air support and to its reconnaissance F-104s. **Aeritalia** and **Aermacchi** jointly proposed a small subsonic attack aircraft, and development formally began in April 1978. Brazil, which wanted to replace its MB-326s, joined in the early 1980s, and the **AMX International** consortium split the work between Aeritalia (46.5%), Embraer (29.7%) and Aermacchi (22.8%).\n\n## Design\nThe AMX was built around a non-afterburning **Rolls-Royce Spey** turbofan, licence-built in Italy, a digital navigation and attack system and, on the Italian version, two 20 mm M61 cannon. It was meant to fly low and far with a full bomb load. The first prototype took off from Turin on 15 May 1984; on 1 June, on its fifth flight, it crashed shortly after take-off and its pilot, **Manlio Quarantelli**, died of his injuries in August.\n\n## Operational career\nItaly received 136 aircraft, 110 single-seaters and 26 AMX-T two-seaters, named **Ghibli** (A-11). The 103° Gruppo of 51° Stormo at Istrana was the first unit equipped, in 1989, followed by squadrons at Amendola, Rivolto and Villafranca. In 1995 six 103° Gruppo jets joined *Deny Flight* over Bosnia; in 1999, during the **Yugoslav wars**, about a dozen attacked Yugoslav forces with Mk 82 bombs fitted with Israeli Opher infrared guidance kits. The **ACOL** upgrade, launched in 2005 for 55 aircraft, added a laser inertial system, new displays and the JDAM.\n\nIn **Afghanistan**, four AMXs took over from the Tornados in November 2009 and flew in the west of the country until June 2014: reconnaissance, analysis of some 1,300 targets by 2010, and strikes such as the destruction of Taliban radio relays in the Bakwa and Gulistan districts. Over **Libya** in 2011, the 32° Stormo jets from Amendola joined *Unified Protector* while it was under way, apparently in place of the Italian Typhoons since there was no air threat; the type used the Litening pod with Paveway and JDAM bombs there for the first time. In the **war against the Islamic State**, four Italian AMXs flew from Ahmed Al Jaber, Kuwait, from 14 June 2016 to 26 March 2019, logging more than 6,000 hours of tactical reconnaissance with the RecceLite pod for Operation *Prima Parthica*.\n\n## Place in history\nAmendola''s 13° Gruppo gave up the AMX in 2013 to convert to the F-35A. The last unit, 51° Stormo''s 132° Gruppo, bade it farewell at Istrana on 5 April 2024, after more than 240,000 flight hours in thirty-five years, about 18,500 of them on operations. The final aircraft then went to Piacenza air base, earmarked for a historic collection.'
WHERE name = 'AMX International AMX';

-- [auto:011] enrichment block — generated by sync-enrichment-to-backups.js
UPDATE airplanes SET youtube_showcase = 'https://www.youtube.com/watch?v=qJ1eD1b6ygE'
WHERE name = 'AMX International AMX';

-- [auto:006] furtivité (strate 4).
-- 'aucune' = aucune mesure de réduction de signature radar, valeur explicite
-- et non « inconnu ». Filiations : voir zz_backfill_relations.sql.
UPDATE airplanes SET stealth_level = 'aucune' WHERE name = 'AMX International AMX';

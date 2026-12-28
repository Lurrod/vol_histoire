-- 011 — Fiches nationales réunies à la fiche générale.
--
-- Quinze fiches décrivaient le même avion vu d'un seul pays (« MiG-29
-- Allemand », « Panavia Tornado Italien »…). La section « Pays utilisateurs »
-- (010) le dit désormais dans la fiche générale :
--   • quatre deviennent la fiche générale qui manquait (elles gardent leur id,
--     donc leur adresse, leurs favoris et leurs liaisons) ;
--   • onze rejoignent la fiche générale existante : favoris et dates clés la
--     suivent, puis la fiche est supprimée. Leurs anciennes adresses
--     redirigent (backend/utils/merged-sheets.js).
--
-- À jouer APRÈS 001 et AVANT charger-fiches.js : celui-ci créerait sinon les
-- quatre fiches générales à côté des anciennes (le script les réunit alors
-- aussi). Rejouable : un second passage n'écrit rien.

BEGIN;

UPDATE airplanes SET
  name = 'Alpha Jet',
  name_en = 'Alpha Jet',
  complete_name = 'Dassault-Breguet/Dornier Alpha Jet',
  complete_name_en = 'Dassault-Breguet/Dornier Alpha Jet',
  little_description = 'Avion d''école et d''appui léger franco-allemand, monture de la Patrouille de France',
  little_description_en = 'Franco-German trainer and light attack jet, flown by the Patrouille de France',
  country_id = (SELECT id FROM countries WHERE code = 'FRA'),
  id_manufacturer = (SELECT id FROM manufacturer WHERE code = 'DAS'),
  type = (SELECT id FROM type WHERE name = 'Entraîneur'),
  date_operationel = '1979-05-01',
  status = 'En service',
  status_en = 'In service',
  variants = E'- **Alpha Jet A** : version d''attaque de la Luftwaffe (retirée en 1998)\n- **Alpha Jet E** : version entraînement Armée de l''air française\n- **Alpha Jet MS1/MS2** : export Égypte\n- **Alpha Jet NGEA** : modernisation radar APX-R',
  variants_en = E'- **Alpha Jet A** : Luftwaffe attack variant (retired in 1998)\n- **Alpha Jet E** : French Air Force trainer\n- **Alpha Jet MS1/MS2** : Egyptian export\n- **Alpha Jet NGEA** : APX-R radar upgrade',
  description = E'## Genèse\nÀ la fin des années 1960, la France cherche un avion d''école à réaction et la Luftwaffe un remplaçant pour ses **Fiat G.91R** d''appui léger. Paris et Bonn signent un accord de développement commun en juillet 1969, et le projet TA501 de **Breguet**, **Dassault** et **Dornier** l''emporte le 23 juillet 1970. Échaudés par les pertes du F-104 Starfighter, un monoréacteur, les Allemands imposent deux moteurs. Le premier prototype vole à Istres le 26 octobre 1973, le deuxième à Oberpfaffenhofen en janvier 1974.\n\n## Conception\nD''une même cellule biplace, mue par deux **Larzac 04**, naissent deux avions. L''Alpha Jet E français, au nez arrondi, forme les pilotes. L''Alpha Jet A allemand, au nez effilé, emporte sous le fuselage un canon **Mauser BK-27** de 27 mm, un système d''attaque avec radar Doppler et des points d''emport supplémentaires. Chaque pays assemble les siens ; la Belgique et l''Égypte montent aussi une partie des leurs.\n\n## Carrière opérationnelle\nEn France, l''Alpha Jet entre en service en mai 1979 : l''armée de l''air en reçoit 176 jusqu''en 1985 et la **Patrouille de France** l''adopte. Pendant la **guerre froide**, les 175 avions allemands arment trois escadres, le **JaboG 49** à Fürstenfeldbruck, le **JaboG 43** à Oldenburg et le **JaboG 41** à Husum, chargées de l''appui rapproché à très basse altitude face à une percée blindée du pacte de Varsovie. En 1991, dix-huit d''entre eux sont déployés en Turquie pour couvrir cet allié de l''OTAN face à l''Irak.\n\nC''est en Afrique que l''Alpha Jet combat. Dans la **guerre du Sahara occidental**, le Maroc engage les siens contre le Polisario et en perd un en décembre 1985. Le Nigeria en envoie au Liberia à partir de 1990 avec la force ouest-africaine ECOMOG, pour environ 3 000 missions de combat ; remis en état à partir de 2013, ils frappent ensuite Boko Haram, et l''un d''eux est abattu par des bandes armées le 18 juillet 2021.\n\n## Place dans l''histoire\nLa Luftwaffe retire ses avions de 1992 à 1998 ; cinquante partent au Portugal, environ vingt-cinq en Thaïlande, douze au centre d''essais britannique DERA. La Belgique arrête les siens en 2019. La France ne forme plus d''élèves dessus depuis 2023, mais le garde à Cazaux et à la Patrouille de France.',
  description_en = E'## Genesis\nIn the late 1960s France wanted a jet trainer and the Luftwaffe a replacement for its **Fiat G.91R** light attack aircraft. Paris and Bonn signed a joint development agreement in July 1969, and the TA501 design from **Breguet**, **Dassault** and **Dornier** was selected on 23 July 1970. Stung by its losses of single-engined F-104 Starfighters, Germany insisted on two engines. The first prototype flew at Istres on 26 October 1973, the second at Oberpfaffenhofen in January 1974.\n\n## Design\nOne two-seat airframe, powered by two **Larzac 04s**, gave rise to two aircraft. The French Alpha Jet E, with its rounded nose, trains pilots. The German Alpha Jet A, with its pointed nose, carries a **Mauser BK-27** 27 mm cannon under the fuselage, an attack system with Doppler radar and extra hardpoints. Each country assembled its own; Belgium and Egypt also put some of theirs together.\n\n## Operational career\nIn France the Alpha Jet entered service in May 1979: the air force received 176 up to 1985 and the **Patrouille de France** adopted it. During the **Cold War**, the 175 German aircraft equipped three wings, **JaboG 49** at Fürstenfeldbruck, **JaboG 43** at Oldenburg and **JaboG 41** at Husum, tasked with low-level close air support against a Warsaw Pact armoured thrust. In 1991 eighteen of them were deployed to Turkey to protect that NATO ally against Iraq.\n\nIt was in Africa that the Alpha Jet saw combat. In the **Western Sahara War**, Morocco used its aircraft against the Polisario Front and lost one in December 1985. Nigeria sent some to Liberia from 1990 with the West African ECOMOG force, flying about 3,000 combat missions; returned to flying condition from 2013, they went on to strike Boko Haram, and one was shot down by armed gangs on 18 July 2021.\n\n## Place in history\nThe Luftwaffe retired its aircraft between 1992 and 1998; fifty went to Portugal, about twenty-five to Thailand and twelve to the British test establishment DERA. Belgium stopped flying the type in 2019. France has not trained students on it since 2023, but keeps it at Cazaux and with the Patrouille de France.'
 WHERE name = 'Alpha Jet Allemand'
   AND NOT EXISTS (SELECT 1 FROM airplanes WHERE name = 'Alpha Jet');

UPDATE airplanes SET
  name = 'Eurofighter Typhoon',
  name_en = 'Eurofighter Typhoon',
  complete_name = 'Eurofighter EF2000 Typhoon',
  complete_name_en = 'Eurofighter EF2000 Typhoon',
  little_description = 'Chasseur multirôle conçu par quatre pays européens, du ciel balte à la Libye',
  little_description_en = 'Multirole fighter designed by four European nations, from Baltic skies to Libya',
  description = E'## Genèse\nEn 1983, le Royaume-Uni, l''Allemagne, la France, l''Italie et l''Espagne lancent ensemble un futur chasseur européen. La France s''en retire en 1985 et développera seule le **Rafale**. La fin de la guerre froide manque d''arrêter les quatre autres : le ministre allemand **Volker Rühe** réclame un avion moins cher et propose de ramener sa commande de 250 à 140 exemplaires. Le premier prototype vole pourtant en Bavière le 27 mars 1994, et le contrat du 30 janvier 1998 prévoit 620 avions : 232 pour le Royaume-Uni, 180 pour l''Allemagne, 121 pour l''Italie, 87 pour l''Espagne. L''avion prend la même année le nom de Typhoon.\n\n## Conception\nDelta-canard instable, il ne vole que grâce à ses commandes électriques ; ses deux **EJ200** lui permettent de tenir le vol supersonique sans postcombustion. Chaque partenaire fabrique les mêmes pièces pour tous les avions et assemble les siens. Né pour la supériorité aérienne, il gagne l''attaque au sol par étapes : le programme britannique **Centurion** lui confie en 2019 les armes du Tornado GR4, et le missile **Meteor** équipe les flottes. Le radar à antenne active **Captor-E** arrive sur les avions du Koweït et du Qatar avant ceux des pays fondateurs.\n\n## Carrière opérationnelle\nLes livraisons commencent en 2003. L''Italie est la première à le déclarer opérationnel, le 16 décembre 2005 ; la RAF lui confie l''alerte en juin 2007. Pendant l''**intervention en Libye**, les Typhoon britanniques mènent leur première mission de combat le 21 mars 2011 et leur première attaque au sol le 12 avril, tandis que les italiens patrouillent comme intercepteurs. Dans la **guerre contre l''État islamique**, ceux de la RAF opèrent depuis Chypre à partir de décembre 2015 et tirent en 2021 leurs premiers Storm Shadow ; les italiens font de la reconnaissance depuis le Koweït à partir de 2019. Dans la **guerre civile syrienne**, ils escortent les frappes du 14 avril 2018, et l''un d''eux abat un drone près d''Al-Tanf le 14 décembre 2021. Dans la **guerre civile yéménite**, les Typhoon saoudiens bombardent pour la coalition ; les britanniques frappent les Houthis le 12 janvier 2024, puis de nouveau en 2025. L''Allemagne n''a jamais engagé les siens au combat : ils gardent le ciel balte depuis 2009 et celui de la Roumanie depuis 2021.\n\n## Place dans l''histoire\nL''Autriche, l''Arabie saoudite, Oman, le Koweït et le Qatar l''ont acheté, la Turquie l''a commandé : 769 avions au total à la mi-2026. Les plus anciens, ceux de la Tranche 1, sont peu à peu remplacés par des avions neufs. L''Allemagne compte garder le Typhoon au-delà de 2055 ; le Royaume-Uni et l''Italie préparent son successeur avec le Japon, le programme **GCAP**.',
  description_en = E'## Genesis\nIn 1983 the United Kingdom, Germany, France, Italy and Spain jointly launched a future European fighter. France withdrew in 1985 and went on to develop the **Rafale** alone. The end of the Cold War nearly stopped the other four: German minister **Volker Rühe** demanded a cheaper aircraft and proposed cutting his order from 250 to 140. The first prototype nevertheless flew in Bavaria on 27 March 1994, and the contract of 30 January 1998 covered 620 aircraft: 232 for the United Kingdom, 180 for Germany, 121 for Italy and 87 for Spain. That same year it was named Typhoon.\n\n## Design\nAn unstable canard-delta, it can only fly thanks to its fly-by-wire controls; its two **EJ200s** let it hold supersonic flight without afterburner. Each partner builds the same parts for every aircraft and assembles its own. Born as an air superiority fighter, it gained ground attack step by step: Britain''s **Project Centurion** gave it the weapons of the Tornado GR4 in 2019, and the **Meteor** missile now equips the fleets. The **Captor-E** AESA radar reached the aircraft of Kuwait and Qatar before those of the founding nations.\n\n## Operational career\nDeliveries began in 2003. Italy was the first to declare it operational, on 16 December 2005; the RAF gave it quick reaction alert in June 2007. During the **intervention in Libya**, British Typhoons flew their first combat mission on 21 March 2011 and their first ground attack on 12 April, while Italian ones patrolled as interceptors. In the **war against the Islamic State**, RAF aircraft flew from Cyprus from December 2015 and fired their first Storm Shadows in 2021; Italian ones flew reconnaissance from Kuwait from 2019. In the **Syrian civil war** they escorted the strikes of 14 April 2018, and one shot down a drone near al-Tanf on 14 December 2021. In the **Yemeni civil war**, Saudi Typhoons bombed for the coalition; British ones struck the Houthis on 12 January 2024 and again in 2025. Germany has never sent its aircraft into combat: they have guarded Baltic skies since 2009 and Romania''s since 2021.\n\n## Place in history\nAustria, Saudi Arabia, Oman, Kuwait and Qatar bought it and Turkey has ordered it: 769 aircraft in all by mid-2026. The oldest, from Tranche 1, are gradually being replaced by new-build jets. Germany plans to keep the Typhoon beyond 2055; the United Kingdom and Italy are preparing its successor with Japan, the **GCAP** programme.'
 WHERE name = 'Eurofighter Typhoon Anglais'
   AND NOT EXISTS (SELECT 1 FROM airplanes WHERE name = 'Eurofighter Typhoon');

UPDATE airplanes SET
  name = 'F-35B Lightning II',
  name_en = 'F-35B Lightning II',
  complete_name = 'Lockheed Martin F-35B Lightning II',
  complete_name_en = 'Lockheed Martin F-35B Lightning II',
  little_description = 'Version du F-35 à décollage court et atterrissage vertical, héritière du Harrier',
  little_description_en = 'Short take-off, vertical landing version of the F-35, heir to the Harrier',
  country_id = (SELECT id FROM countries WHERE code = 'USA'),
  date_operationel = '2015-07-31',
  description = E'## Genèse\nLe **Joint Strike Fighter** doit fournir trois avions d''une même famille. Le F-35B est celui des Marines américains et de la Royal Navy, qui veulent un successeur au **Harrier** capable d''opérer sans catapulte. Le Royaume-Uni, seul partenaire de « niveau 1 », apporte 2,5 milliards de dollars, environ 10 % du développement ; Londres hésite pourtant, choisit en octobre 2010 le F-35C à catapulte, puis revient au F-35B en mai 2012. La version est aussi la plus difficile à mettre au point : en 2003, une tonne de trop oblige à alléger toute la cellule. Le premier exemplaire vole le 11 juin 2008 et se pose à la verticale le 18 mars 2010.\n\n## Conception\nLe F-35B associe la cellule furtive et la fusion de capteurs du programme à une propulsion unique : le réacteur **F135** entraîne par un arbre une soufflante **LiftFan** de **Rolls-Royce**, placée derrière le cockpit, tandis que la tuyère arrière pivote vers le bas. Cette soufflante prend la place d''environ un tiers du carburant du F-35A, et la cellule est limitée à 7 g.\n\n## Carrière opérationnelle\nLes Marines, premiers clients avec 353 avions prévus, reçoivent le premier à Yuma le 16 novembre 2012 et déclarent le type opérationnel le 31 juillet 2015. Dans la **guerre d''Afghanistan**, le 27 septembre 2018, des F-35B partis de l''USS *Essex* mènent la première frappe au combat d''un F-35 américain.\n\nAu Royaume-Uni, le **617e escadron**, les « Dambusters », renaît sur F-35B en avril 2018 à Marham. Le 16 juin 2019, en pleine **guerre civile syrienne**, deux de ses avions partis d''Akrotiri patrouillent au-dessus de la Syrie, première mission opérationnelle britannique du type. En 2021, huit appareils du 617 et dix des Marines embarquent sur le HMS *Queen Elizabeth* et reprennent la lutte contre l''État islamique ; le 17 novembre, l''un d''eux tombe en mer au décollage, une protection d''entrée d''air oubliée, et le pilote s''éjecte. En novembre 2025, avec vingt-quatre F-35B sur le HMS *Prince of Wales*, le groupe aéronaval atteint sa pleine capacité.\n\nL''Italie assemble à Cameri le premier F-35B construit hors des États-Unis, présenté le 5 mai 2017 ; ceux de sa marine volent depuis le porte-avions *Cavour*. Le Japon reçoit ses premiers avions en 2025, et Singapour en a commandé douze.\n\n## Place dans l''histoire\nLe F-35B donne un avion furtif à des navires sans catapulte. Il rend aussi au Royaume-Uni l''aviation embarquée à voilure fixe perdue en décembre 2010, avec le retrait des Harrier.',
  description_en = E'## Genesis\nThe **Joint Strike Fighter** was to provide three aircraft from one family. The F-35B is the one for the US Marine Corps and the Royal Navy, which wanted a successor to the **Harrier** able to operate without catapults. The United Kingdom, the only "Level 1" partner, contributed $2.5 billion, about 10% of development costs; even so, London wavered, choosing the catapult-launched F-35C in October 2010 before returning to the F-35B in May 2012. This version was also the hardest to get right: in 2003 it was a tonne overweight and the whole airframe had to be lightened. The first example flew on 11 June 2008 and landed vertically on 18 March 2010.\n\n## Design\nThe F-35B combines the programme''s stealthy airframe and sensor fusion with a unique propulsion system: the **F135** engine drives, through a shaft, a **Rolls-Royce** **LiftFan** behind the cockpit while the rear nozzle swivels downward. The fan takes up the space of about a third of the F-35A''s fuel, and the airframe is limited to 7 g.\n\n## Operational career\nThe Marines, the first customer with 353 aircraft planned, received their first at Yuma on 16 November 2012 and declared the type operational on 31 July 2015. In the **War in Afghanistan**, on 27 September 2018, F-35Bs from USS *Essex* carried out the first combat strike by a US F-35.\n\nIn the United Kingdom, No. **617 Squadron**, the "Dambusters", re-formed on the F-35B at Marham in April 2018. On 16 June 2019, during the **Syrian Civil War**, two of its aircraft from Akrotiri flew a patrol over Syria, the type''s first British operational mission. In 2021 eight 617 Squadron jets and ten from the Marines embarked on HMS *Queen Elizabeth* and flew against the Islamic State again; on 17 November one went into the sea on take-off because an engine intake cover had been left in place, and the pilot ejected. In November 2025, with twenty-four F-35Bs aboard HMS *Prince of Wales*, the carrier strike group reached full operating capability.\n\nAt Cameri, Italy assembled the first F-35B built outside the United States, rolled out on 5 May 2017; its navy flies the type from the carrier *Cavour*. Japan received its first aircraft in 2025, and Singapore has ordered twelve.\n\n## Place in history\nThe F-35B gives a stealth aircraft to ships without catapults. It also gave the United Kingdom back the fixed-wing carrier aviation it lost in December 2010, when the Harrier was retired.'
 WHERE name = 'F-35B Lightning II Anglais'
   AND NOT EXISTS (SELECT 1 FROM airplanes WHERE name = 'F-35B Lightning II');

UPDATE airplanes SET
  name = 'F-104S Starfighter',
  name_en = 'F-104S Starfighter',
  complete_name = 'Aeritalia F-104S Starfighter',
  complete_name_en = 'Aeritalia F-104S Starfighter',
  little_description = 'Dernière version du Starfighter, construite en Italie et armée du missile Sparrow',
  little_description_en = 'Last version of the Starfighter, built in Italy and armed with the Sparrow missile',
  description = E'## Genèse\nL''Aeronautica Militare vole sur F-104G, construits sous licence par **Fiat**, depuis le début des années 1960. Pour l''interception tout temps, il lui faut un missile à guidage radar : Lockheed reprend ses études de « Super Starfighter », et l''Italie choisit le F-104S le 26 janvier 1966.\n\n## Conception\nLe F-104S reçoit le réacteur **J79-GE-19**, qui donne 79,6 kN avec postcombustion, et le radar NASARR R-21G, capable de guider le **Sparrow AIM-7**. La version d''interception sacrifie le canon M61 à l''électronique du missile ; celle de chasse-bombardement le conserve. Deux F-104G de Fiat modifiés servent de prototypes, le premier volant le 22 décembre 1966 ; le premier avion de série, construit par **Aeritalia**, vole le 30 décembre 1968.\n\n## Carrière opérationnelle\nLe 22e Gruppo du 51e Stormo est équipé le premier, à la mi-1969. L''Italie reçoit 205 F-104S jusqu''en 1979 ; la Turquie en achète une quarantaine, livrés à partir de 1974 et retirés au milieu des années 1990. Pendant la **guerre froide**, les appareils en alerte QRA (12e Gruppo à Gioia del Colle, 10e Gruppo à Grazzanise et d''autres) décollent pour escorter les Tu-16, Tu-95 et Il-76 soviétiques au-dessus de l''Adriatique, de la mer Ionienne et de la Tyrrhénienne, notamment au large de l''Albanie.\n\nÀ partir de 1986, la modernisation ASA dote 147 avions d''un radar FIAR capable de voir vers le bas et du missile **Aspide** ; l''AIM-9L devient leur arme principale. La dernière, ASA-M, engagée à la fin des années 1990, ajoute GPS et nouvelle centrale inertielle à 49 monoplaces et 15 biplaces TF-104G. Cette longévité a un prix : jusqu''en 1997, l''Italie a perdu 137 de ses F-104, toutes versions confondues, soit 38 % de sa flotte.\n\n## Place dans l''histoire\nLes F-104S ASA-M quittent la première ligne en octobre 2004, au 10e Gruppo du 9e Stormo de Grazzanise : l''Italie est le dernier pays à les y avoir employés. Pour attendre l''**Eurofighter Typhoon**, Rome loue 34 F-16 américains (programme *Peace Caesar*), rendus en 2012. Quatre Starfighter volent encore au centre d''essais de l''armée de l''air jusqu''au dernier vol militaire, le 27 juillet 2005 à Pratica di Mare.',
  description_en = E'## Genesis\nThe Aeronautica Militare had flown licence-built **Fiat** F-104Gs since the early 1960s. All-weather interception called for a radar-guided missile, so Lockheed revived its "Super Starfighter" studies, and Italy selected the F-104S on 26 January 1966.\n\n## Design\nThe F-104S received the **J79-GE-19** engine, rated at 79.6 kN with afterburner, and the NASARR R-21G radar, able to guide the **AIM-7 Sparrow**. The interceptor version gave up its M61 cannon to make room for the missile electronics; the fighter-bomber kept it. Two modified Fiat F-104Gs served as prototypes, the first flying on 22 December 1966, and the first production aircraft, built by **Aeritalia**, flew on 30 December 1968.\n\n## Operational career\nThe 22nd Gruppo of the 51st Stormo was the first unit equipped, in mid-1969. Italy took delivery of 205 F-104Ss up to 1979, and Turkey bought about forty, delivered from 1974 and retired in the mid-1990s. During the **Cold War**, aircraft on QRA (the 12th Gruppo at Gioia del Colle, the 10th Gruppo at Grazzanise and others) scrambled to escort Soviet Tu-16s, Tu-95s and Il-76s over the Adriatic, Ionian and Tyrrhenian seas, notably off Albania.\n\nFrom 1986 the ASA upgrade gave 147 aircraft a FIAR look-down radar and the **Aspide** missile, while the AIM-9L became their main weapon. The final ASA-M update, launched in the late 1990s, added GPS and a new inertial system to 49 single-seaters and 15 TF-104G two-seaters. Such longevity came at a cost: by 1997 Italy had lost 137 of its F-104s of all versions, or 38% of the fleet.\n\n## Place in history\nThe F-104S ASA-M left front-line service in October 2004 with the 10th Gruppo of the 9th Stormo at Grazzanise, making Italy the last country to fly it in that role. To bridge the gap to the **Eurofighter Typhoon**, Rome leased 34 American F-16s under *Peace Caesar*, returned in 2012. Four Starfighters kept flying with the air force test centre until the last military flight, at Pratica di Mare on 27 July 2005.'
 WHERE name = 'F-104S Starfighter Italien'
   AND NOT EXISTS (SELECT 1 FROM airplanes WHERE name = 'F-104S Starfighter');

CREATE TEMP TABLE correspondances (avant text, apres text) ON COMMIT DROP;
INSERT INTO correspondances (avant, apres) VALUES
    ('Alpha Jet Allemand', 'Alpha Jet'),
    ('Eurofighter Typhoon Anglais', 'Eurofighter Typhoon'),
    ('F-35B Lightning II Anglais', 'F-35B Lightning II'),
    ('F-104S Starfighter Italien', 'F-104S Starfighter'),
    ('AMX A-1 Brésilien', 'AMX International AMX'),
    ('Eurofighter Typhoon Allemand', 'Eurofighter Typhoon'),
    ('Eurofighter Typhoon Italien', 'Eurofighter Typhoon'),
    ('F-104 Starfighter Allemand', 'F-104 Starfighter'),
    ('F-35 Lightning II Italien', 'F-35 Lightning II'),
    ('F-4 Phantom II Allemand', 'F-4 Phantom II'),
    ('MiG-21 Allemand', 'MiG-21'),
    ('MiG-23 Allemand', 'MiG-23'),
    ('MiG-29 Allemand', 'MiG-29'),
    ('Panavia Tornado Allemand', 'Panavia Tornado'),
    ('Panavia Tornado Italien', 'Panavia Tornado');

-- Fiche générale absente ou renommée : tout annuler plutôt que de laisser
-- l'ancienne fiche en place avec une migration notée comme jouée.
DO $$
DECLARE orphelines text;
BEGIN
  SELECT string_agg(c.avant || ' → ' || c.apres, ', ') INTO orphelines
    FROM correspondances c JOIN airplanes o ON o.name = c.avant
   WHERE NOT EXISTS (SELECT 1 FROM airplanes n WHERE n.name = c.apres);
  IF orphelines IS NOT NULL THEN RAISE EXCEPTION 'Fiche générale introuvable : %', orphelines; END IF;
END $$;

CREATE TEMP TABLE reunies ON COMMIT DROP AS
SELECT o.id AS ancien, n.id AS nouveau
  FROM correspondances c
  JOIN airplanes o ON o.name = c.avant
  JOIN airplanes n ON n.name = c.apres;

INSERT INTO favorites (user_id, airplane_id, created_at)
SELECT f.user_id, r.nouveau, min(f.created_at)
  FROM favorites f JOIN reunies r ON r.ancien = f.airplane_id
 GROUP BY f.user_id, r.nouveau
ON CONFLICT DO NOTHING;

UPDATE timeline_events e SET airplane_id = r.nouveau FROM reunies r WHERE e.airplane_id = r.ancien;
UPDATE war_events e SET airplane_id = r.nouveau FROM reunies r WHERE e.airplane_id = r.ancien;
UPDATE airplanes a SET predecessor_id = r.nouveau FROM reunies r WHERE a.predecessor_id = r.ancien AND a.id <> r.nouveau;
UPDATE airplanes a SET successor_id = r.nouveau FROM reunies r WHERE a.successor_id = r.ancien AND a.id <> r.nouveau;
UPDATE airplanes a SET rival_id = r.nouveau FROM reunies r WHERE a.rival_id = r.ancien AND a.id <> r.nouveau;

-- Armes, missions, technologies, conflits et pays de l'ancienne fiche partent
-- avec elle (ON DELETE CASCADE) : les fichiers zz portent ceux de la nouvelle.
DELETE FROM airplanes WHERE id IN (SELECT ancien FROM reunies);

INSERT INTO schema_migrations (name) VALUES ('011_fiches_nationales') ON CONFLICT DO NOTHING;

COMMIT;

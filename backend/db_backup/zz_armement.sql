-- zz_armement.sql — armes, pages armement et liaisons appareil-arme. FICHIER
-- GÉNÉRÉ par tools/lots/armement_build.py depuis tools/lots/armement/*.json : ne
-- pas éditer à la main.
--
-- Joué en dernier, APRÈS les fiches (ou les migrations 001 et 007). Source
-- unique des liaisons : celles qui n'y figurent pas sont supprimées. Rejouable :
-- un second passage n'écrit rien.

BEGIN;

CREATE TEMP TABLE v_armes (name text, country text, name_en text, description text, description_en text, category text, maker text, service_year smallint, mass_kg numeric, range_km numeric, caliber_mm numeric, fire_rate integer, history text, history_en text, sources text, image_url text, image_credit text, image_licence text, image_source text, image_width smallint, image_height smallint) ON COMMIT DROP;
INSERT INTO v_armes (name, country, name_en, description, description_en, category, maker, service_year, mass_kg, range_km, caliber_mm, fire_rate, history, history_en, sources, image_url, image_credit, image_licence, image_source, image_width, image_height) VALUES
  ('A-Darter', NULL, NULL, 'Missile air-air à courte portée et guidage infrarouge, sud-africain et brésilien', 'South African and Brazilian short-range infrared air-to-air missile', 'air-air', 'Denel Dynamics', NULL, 89, 10, 166, NULL, 'L''A-Darter est un missile air-air à courte portée développé par l''Afrique du Sud, avec Denel Dynamics, et le Brésil, avec Mectron, devenu SIATT, et d''autres industriels. Son autodirecteur infrarouge à deux bandes peut être pointé par le viseur de casque, et la poussée orientable lui permet de virer très serré, jusqu''à engager une cible située derrière l''avion tireur.

Le programme, lancé en 1995, a connu de longs retards liés au financement puis aux difficultés de Denel. Des missiles d''entraînement ont commencé à être livrés à l''armée de l''air sud-africaine en 2024.', 'The A-Darter is a short-range air-to-air missile developed by South Africa, through Denel Dynamics, and Brazil, through Mectron, now SIATT, and other firms. Its two-colour infrared seeker can be cued by a helmet-mounted sight, and thrust vectoring lets it turn very tightly, even to engage a target behind the launch aircraft.

The programme, started in 1995, suffered long delays caused by funding and later by Denel''s financial trouble. Practice missiles began to be delivered to the South African Air Force in 2024.', 'https://en.wikipedia.org/wiki/A-Darter', '/assets/weapons/a-darter.jpg?v=ad0242fd', 'M.ASIF AMIN', 'CC0', 'https://commons.wikimedia.org/wiki/File:A-darter.jpg', 1280, 198),
  ('AAM-1', 'JPN', NULL, 'Missile air-air japonais à courte portée, guidage infrarouge', 'Japanese short-range infrared air-to-air missile', 'air-air', 'Mitsubishi Heavy Industries', 1969, 80, 5, 150, NULL, 'L''AAM-1 est un missile air-air japonais à courte portée, guidé par la chaleur dégagée par la cible. Mitsubishi l''a développé à partir de l''AIM-9B Sidewinder américain et l''a produit à partir de 1969, à environ 400 exemplaires.

Un peu plus court et plus léger que l''AIM-9E, qui arrivait alors au Japon, il offrait des performances inférieures tout en coûtant nettement plus cher que le Sidewinder acheté aux États-Unis. Les commandes ont cessé en 1972 et les derniers exemplaires ont été retirés en 1986.', 'The AAM-1 is a Japanese short-range air-to-air missile that homes on the heat given off by its target. Mitsubishi developed it from the American AIM-9B Sidewinder and produced about 400 from 1969 onwards.

Slightly shorter and lighter than the AIM-9E, which was then entering Japanese service, it performed less well while costing considerably more than a Sidewinder bought from the United States. Procurement stopped in 1972 and the last examples were withdrawn in 1986.', 'https://en.wikipedia.org/wiki/AAM-1_(Japanese_missile)', '/assets/weapons/aam-1.jpg?v=f0693501', 'Hunini', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:JASDF_AAM-1_Dummy.JPG', 1280, 578),
  ('AAM-3', 'JPN', NULL, 'Missile japonais à courte portée, guidage infrarouge et ultraviolet', 'Japanese short-range missile with infrared and ultraviolet homing', 'air-air', 'Mitsubishi Heavy Industries', 1991, 91, 13, 127, NULL, 'L''AAM-3, ou missile Type 90, est le missile japonais de combat rapproché destiné à succéder à l''AIM-9 Sidewinder. Étudié à partir de 1974, il n''entre en développement complet qu''en 1986 et en service en 1991.

Son autodirecteur conçu par NEC observe la cible dans deux longueurs d''onde, infrarouge et ultraviolet, ce qui le rend très résistant aux leurres. De grands plans canard échancrés améliorent sa manœuvrabilité. Son prix, près du double de celui du Sidewinder, l''a empêché de le remplacer complètement.', 'The AAM-3, or Type 90 missile, is Japan''s dogfight missile, developed to succeed the AIM-9 Sidewinder. Studied from 1974, it entered full development only in 1986 and service in 1991.

Its NEC seeker watches the target in two wavebands, infrared and ultraviolet, which makes it highly resistant to decoys. Large notched canards improve manoeuvrability. Costing nearly twice as much as a Sidewinder, it could not replace it completely.', 'https://en.wikipedia.org/wiki/AAM-3', '/assets/weapons/aam-3.jpg?v=15088d78', 'Hunini', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:JASDF_AAM-3_in_Hamamatsu_Air_Base_20140928.JPG', 1280, 388),
  ('AAM-4', 'JPN', NULL, 'Missile air-air japonais à moyenne portée, guidage radar actif', 'Japanese medium-range air-to-air missile with active radar homing', 'air-air', 'Mitsubishi Electric', 1999, 222, 85, 203, NULL, 'L''AAM-4, ou missile air-air de type 99, est une arme japonaise conçue pour combattre au-delà de la portée visuelle et remplacer l''AIM-7 Sparrow à guidage semi-actif. En service depuis 1999, il est guidé à mi-course par centrale inertielle et liaison de données, puis par son propre radar. Il peut aussi intercepter des missiles de croisière, mais seulement de face.

La version AAM-4B, produite à partir de 2010, a été le premier missile air-air au monde équipé d''un autodirecteur à antenne active à balayage électronique. Elle porte plus loin que le modèle d''origine.', 'The AAM-4, or Type 99 air-to-air missile, is a Japanese weapon designed for combat beyond visual range and to replace the semi-active AIM-7 Sparrow. In service since 1999, it is guided in mid-course by inertial navigation and a datalink, then by its own radar. It can also intercept cruise missiles, but only head-on.

The AAM-4B variant, in production from 2010, was the world''s first air-to-air missile with an active electronically scanned array seeker. It reaches farther than the original model.', 'https://en.wikipedia.org/wiki/AAM-4', '/assets/weapons/aam-4.jpg?v=bb63bc54', 'Hunini', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:JASDF_AAM-4B_at_Gifu_Air_Base_October_25,_2015.JPG', 1280, 488),
  ('AAM-5', 'JPN', NULL, 'Missile air-air japonais à courte portée, guidage infrarouge à imagerie', 'Japanese short-range air-to-air missile with imaging infrared guidance', 'air-air', 'Mitsubishi Heavy Industries', 2004, 95, 35, 130, NULL, 'L''AAM-5, ou missile Type 04, est un missile air-air à courte portée développé par Mitsubishi pour la force aérienne d''autodéfense japonaise. Étudié à partir de 1991 pour remplacer l''AAM-3, il est en service depuis 2004.

Il se dirige grâce à un autodirecteur à imagerie infrarouge et à une centrale inertielle, qui permet d''accrocher la cible après le tir. Le pilote peut aussi désigner avec son viseur de casque un adversaire situé loin de l''axe de l''avion. La poussée orientable lui donne une grande agilité. La version AAM-5B améliore l''autodirecteur et sa résistance aux leurres.', 'The AAM-5, or Type 04 missile, is a short-range air-to-air missile developed by Mitsubishi for the Japan Air Self-Defense Force. Work began in 1991 to replace the AAM-3, and it has been in service since 2004.

It is guided by an imaging infrared seeker and an inertial system that allows it to lock on after launch. The pilot can also use a helmet-mounted sight to designate an opponent well off the aircraft''s axis. Thrust vectoring gives it great agility. The AAM-5B version improves the seeker and its resistance to decoys.', 'https://en.wikipedia.org/wiki/AAM-5_(missile)', '/assets/weapons/aam-5.jpg?v=89b1e2c1', 'Hunini', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:JASDF_AAM-5_Kai_left_side_view_at_Gifu_Air_Base_November_19,_2017.jpg', 1280, 574),
  ('AIM-120 AMRAAM', 'USA', NULL, 'Missile air-air à moyenne et longue portée, guidage radar actif', 'Medium to long-range air-to-air missile with active radar homing', 'air-air', 'Hughes Aircraft', 1991, 161.5, 90, 178, NULL, 'L''AMRAAM succède à l''AIM-7 Sparrow comme principal missile américain de combat au-delà de la portée visuelle. Il emporte son propre radar : après un vol guidé par inertie, avec d''éventuelles mises à jour transmises par l''avion, il termine seul vers sa cible, et le pilote n''a plus à l''illuminer.

En service depuis 1991, il remporte sa première victoire en décembre 1992 contre un MiG-25 irakien. Il a ensuite été utilisé au-dessus de la Bosnie, du Kosovo, de la Syrie et du sous-continent indien. Les versions successives, jusqu''à l''AIM-120D, ont surtout allongé sa portée.', 'AMRAAM replaced the AIM-7 Sparrow as the main American missile for combat beyond visual range. It carries its own radar: after flying on inertial guidance, with optional updates sent by the aircraft, it homes on the target by itself, and the pilot no longer has to illuminate it.

In service since 1991, it scored its first victory in December 1992 against an Iraqi MiG-25. It was later used over Bosnia, Kosovo, Syria and the Indian subcontinent. Successive versions, up to the AIM-120D, have mainly extended its range.', 'https://en.wikipedia.org/wiki/AIM-120_AMRAAM', '/assets/weapons/aim-120-amraam.jpg?v=7a2eb968', 'Balon Greyjoy', 'CC0', 'https://commons.wikimedia.org/wiki/File:20180328_AIM-120_Udvar-Hazy.jpg', 1280, 485),
  ('AIM-174B', 'USA', NULL, 'Missile air-air à très longue portée dérivé du missile surface-air SM-6', 'Very long-range air-to-air missile derived from the SM-6 surface-to-air missile', 'air-air', 'Raytheon', NULL, 830, 240, 343, NULL, 'L''AIM-174B, surnommé Gunslinger, est la version tirée d''avion du missile naval antiaérien SM-6 de Raytheon, privée de son accélérateur de lancement. Il associe un guidage inertiel à un autodirecteur radar en fin de course. L''US Navy l''a révélé en 2024 et l''emploie sur le F/A-18E/F.

Il comble un manque ouvert par le retrait de l''AIM-54 Phoenix en 2004 et doit permettre d''atteindre de loin des cibles comme des ravitailleurs ou des avions radar. La marine confirme environ 240 km de portée, certaines estimations allant bien au-delà. Aucun emploi au combat n''est documenté.', 'The AIM-174B, nicknamed Gunslinger, is the air-launched version of Raytheon''s SM-6 naval air defence missile, without its launch booster. It combines inertial guidance with a radar seeker for the final phase. The US Navy revealed it in 2024 and uses it on the F/A-18E/F.

It fills a gap left by the retirement of the AIM-54 Phoenix in 2004 and is meant to reach distant targets such as tankers or airborne early warning aircraft. The Navy confirms a range of about 240 km, with some estimates going well beyond. No combat use is documented.', 'https://en.wikipedia.org/wiki/AIM-174B_Gunslinger', '/assets/weapons/aim-174b.jpg?v=0257ce25', 'Hunini', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:U.S._NAVY_AIM-174B_Air-to-air_missile_right_front_view_at_MCAS_Iwakuni_May_4,_2025_01.jpg', 1280, 375),
  ('AIM-26 Falcon', 'USA', NULL, 'Missile air-air Falcon agrandi, à tête nucléaire ou classique', 'Enlarged Falcon air-to-air missile, nuclear or conventional', 'air-air', 'Hughes', 1961, 92, 9.7, 290, NULL, 'L''AIM-26 est une version agrandie du missile Falcon de Hughes. Destiné à l''interception des bombardiers lourds soviétiques, à une époque où les missiles manquaient de précision, il recevait une petite charge nucléaire. C''est le seul missile air-air guidé américain à tête nucléaire produit en série. Il se guide sur l''écho du radar du chasseur.

Entré en service en 1961 sur le F-102, il est complété par une version à charge classique, pour éviter d''employer l''arme atomique au-dessus d''un territoire ami. Retiré aux États-Unis en 1972, l''AIM-26B classique a poursuivi sa carrière en Suisse, en Suède sous le nom de Rb 27 et en Finlande.', 'The AIM-26 is an enlarged version of Hughes'' Falcon missile. Meant to intercept Soviet heavy bombers at a time when missiles lacked accuracy, it was given a small nuclear warhead. It is the only guided American air-to-air missile with a nuclear warhead to be produced. It homes on the reflection of the fighter''s radar.

It entered service in 1961 on the F-102, and a conventional version followed to avoid using a nuclear weapon over friendly territory. Retired by the United States in 1972, the conventional AIM-26B served on in Switzerland, in Sweden as the Rb 27 and in Finland.', 'https://en.wikipedia.org/wiki/AIM-26_Falcon', '/assets/weapons/aim-26-falcon.jpg?v=93e7081f', 'Ank Kumar', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:AIM-26A_Falcon_Air_to_Air_missile_at_Swiss_Air_Force_Museum,_Dubendorf_(Ank_Kumar)_01.jpg', 1280, 572),
  ('AIM-4 Falcon', 'USA', NULL, 'Premier missile air-air guidé de l''US Air Force', 'The US Air Force''s first guided air-to-air missile', 'air-air', 'Hughes Aircraft', 1956, 54, 9.7, 163, NULL, 'Développé par Hughes à partir de 1946, le Falcon devait d''abord défendre les bombardiers avant de devenir l''arme des intercepteurs chargés d''abattre ceux de l''adversaire. Il entre en service en 1956, en versions à guidage radar semi-actif ou infrarouge.

Dépourvu de fusée de proximité, il n''explose qu''au contact. Contre les chasseurs agiles du Viêt Nam, son autodirecteur lent à refroidir le rend très décevant : cinq victoires seulement, et les F-4D reviennent au Sidewinder. Sur les intercepteurs F-102 et F-106, il reste en service jusqu''en 1988.', 'Developed by Hughes from 1946, the Falcon was first meant to defend bombers before becoming the weapon of interceptors tasked with shooting down enemy ones. It entered service in 1956 with either semi-active radar or infrared guidance.

Without a proximity fuze, it exploded only on contact. Against agile fighters over Vietnam, its slow-cooling seeker made it very disappointing: only five kills, and F-4D crews went back to the Sidewinder. On F-102 and F-106 interceptors it served until 1988.', 'https://en.wikipedia.org/wiki/AIM-4_Falcon', '/assets/weapons/aim-4-falcon.jpg?v=2b88c09d', 'Wilson44691', 'CC0', 'https://commons.wikimedia.org/wiki/File:AIM_4_HAFB_Museum.jpg', 1280, 407),
  ('AIM-47 Falcon', 'USA', NULL, 'Missile air-air expérimental à très longue portée pour intercepteurs Mach 3', 'Experimental very long-range air-to-air missile for Mach 3 interceptors', 'air-air', 'Hughes', NULL, 371, 161, 343, NULL, 'Développé par Hughes à partir de la fin des années 1950 sous le nom de GAR-9, l''AIM-47 Falcon devait armer l''intercepteur XF-108 avec le radar AN/ASG-18. Après l''abandon de cet avion, le programme passa au Lockheed YF-12, qui l''emportait en soute. Le missile combinait un guidage radar semi-actif et un guidage infrarouge terminal.

Lors des essais, six cibles furent atteintes en sept tirs. Il n''a jamais été mis en service : le F-12 fut annulé en 1966. Ses travaux ont servi de base à l''AIM-54 Phoenix du F-14 Tomcat.', 'Developed by Hughes from the late 1950s as the GAR-9, the AIM-47 Falcon was meant to arm the XF-108 interceptor together with the AN/ASG-18 radar. After that aircraft was cancelled, the programme moved to the Lockheed YF-12, which carried it internally. The missile combined semi-active radar guidance with terminal infrared homing.

In trials, seven firings produced six kills. It never entered service: the F-12 was cancelled in 1966. The work served as a basis for the AIM-54 Phoenix of the F-14 Tomcat.', 'https://en.wikipedia.org/wiki/AIM-47_Falcon', '/assets/weapons/aim-47-falcon.jpg?v=1f7cd113', 'U.S. Air Force', 'Public domain', 'https://commons.wikimedia.org/wiki/File:AIM-47.jpg', 1224, 619),
  ('AIM-54 Phoenix', 'USA', NULL, 'Missile air-air à très longue portée, guidage radar actif en phase finale', 'Very long-range air-to-air missile with active radar terminal homing', 'air-air', 'Hughes', 1974, 443, 135, 381, NULL, 'Le Phoenix fut conçu dans les années 1960 pour défendre les porte-avions américains contre les raids de bombardiers soviétiques armés de missiles de croisière. Prévu pour le F-111B, abandonné en 1968, il passa au F-14 Tomcat, dont le radar permettait d''engager plusieurs cibles à la fois. En fin de course, son propre radar prenait le relais.

La marine américaine ne l''a que très peu tiré, sans destruction confirmée. L''Iran, seul client étranger, l''a en revanche employé contre l''Irak, avec de nombreuses victoires revendiquées. Les États-Unis l''ont retiré en 2004.', 'The Phoenix was designed in the 1960s to defend US carriers against raids by Soviet bombers armed with cruise missiles. Intended for the F-111B, cancelled in 1968, it moved to the F-14 Tomcat, whose radar could engage several targets at once. In the final phase the missile''s own radar took over.

The US Navy fired it very rarely, with no confirmed kill. Iran, the only foreign customer, used it against Iraq and claimed many victories. The United States retired it in 2004.', 'https://en.wikipedia.org/wiki/AIM-54_Phoenix', '/assets/weapons/aim-54-phoenix.jpg?v=3a03e689', 'The Wordsmith', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Phoenix_missile_at_Grumman_Memorial_Park.jpg', 1280, 750),
  ('AIM-7 Sparrow', 'USA', NULL, 'Missile air-air à moyenne portée, guidage radar semi-actif', 'Medium-range air-to-air missile with semi-active radar homing', 'air-air', 'Raytheon', 1958, 231, 70, 203, NULL, 'Le Sparrow fut, de la fin des années 1950 aux années 1990, le principal missile occidental de combat au-delà de la portée visuelle. La version à guidage radar semi-actif de Raytheon, en service à partir de 1958, suit l''écho du radar de l''avion tireur, qui doit garder la cible éclairée.

Au Vietnam, sa fiabilité fut décevante : moins d''un tir sur dix aboutit à une victoire. Les versions F et M corrigèrent beaucoup de ces défauts. Il a aussi servi dans la guerre du Golfe et, depuis le sol, en Ukraine.', 'From the late 1950s to the 1990s the Sparrow was the West''s main air-to-air missile for combat beyond visual range. Raytheon''s semi-active radar version, in service from 1958, homes on the echo of the launch aircraft''s radar, which must keep the target illuminated.

In Vietnam its reliability was disappointing: fewer than one shot in ten brought a victory. The F and M versions fixed many of these faults. It also saw use in the Gulf War and, launched from the ground, in Ukraine.', 'https://en.wikipedia.org/wiki/AIM-7_Sparrow', '/assets/weapons/aim-7-sparrow.jpg?v=9e2f503a', 'Wilson44691', 'CC0', 'https://commons.wikimedia.org/wiki/File:AIM_7_HAFB_Museum.jpg', 1280, 396),
  ('AIM-9 Sidewinder', 'USA', NULL, 'Missile air-air américain à courte portée, guidage infrarouge', 'American short-range air-to-air missile, infrared guidance', 'air-air', 'US Naval Weapons Center', 1956, 85, 35, 127, NULL, 'Conçu à partir de la fin des années 1940 par le centre d''essais de la marine américaine à China Lake, le Sidewinder entre en service en 1956. Son autodirecteur suit la chaleur de la cible. Les premières versions ne pouvaient attaquer que par l''arrière ; à partir de l''AIM-9L, le missile engage aussi de face.

Le 24 septembre 1958, des F-86 de Taïwan obtiennent avec lui la première victoire aérienne par missile. Un exemplaire non explosé permit aux Soviétiques d''en tirer le K-13. Peu efficace au Vietnam, il réussit bien mieux aux Malouines en 1982. Plus de 110 000 exemplaires ont été produits et la version AIM-9X reste en service.', 'Designed from the late 1940s at the US Navy''s China Lake weapons centre, the Sidewinder entered service in 1956. Its seeker follows the heat of the target. Early versions could attack only from behind; from the AIM-9L onwards, the missile can also engage head-on.

On 24 September 1958, Taiwanese F-86s used it to score the first air victory by a missile. One unexploded example let the Soviets derive the K-13 from it. It performed poorly in Vietnam and far better in the Falklands in 1982. More than 110,000 have been built and the AIM-9X version remains in service.', 'https://en.wikipedia.org/wiki/AIM-9_Sidewinder', '/assets/weapons/aim-9-sidewinder.jpg?v=6d574da2', 'David Monniaux modified by FOX 52', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:AIM_9L_Sidewinder_(modified)_copy.jpg', 1280, 817),
  ('AIM-92 Stinger', 'USA', NULL, 'Version air-air du missile portatif Stinger, à guidage infrarouge', 'Air-to-air version of the shoulder-launched Stinger, with infrared homing', 'air-air', NULL, NULL, 16, 8, 70, NULL, 'L''AIM-92, ou Air-to-Air Stinger, adapte le missile antiaérien portatif FIM-92 à l''emport par des hélicoptères et des drones. Le missile est celui du fantassin : léger, il se guide seul sur la chaleur de la cible après le tir et vise les objectifs volant à basse altitude, jusqu''à environ 8 km.

Les drones Predator en ont été armés au-dessus de l''Irak. Le 23 décembre 2002, l''un d''eux a tiré un Stinger sur un MiG-25 irakien, l''a manqué et a été abattu : c''est le premier combat aérien entre un drone et un avion classique.', 'The AIM-92, or Air-to-Air Stinger, adapts the FIM-92 shoulder-launched anti-aircraft missile for helicopters and drones. The missile is the infantry one: light, it homes on the target''s heat by itself after launch and is meant for low-flying targets out to about 8 km.

Predator drones carried it over Iraq. On 23 December 2002 one of them fired a Stinger at an Iraqi MiG-25, missed and was shot down, in the first air combat between a drone and a conventional aircraft.', 'https://en.wikipedia.org/wiki/Air-to-Air_Stinger', '/assets/weapons/aim-92-stinger.jpg?v=9f6c4f3e', 'Hornet Driver', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Stinger_Schnittmodell.JPG', 1280, 372),
  ('AIR-2 Genie', 'USA', NULL, 'Roquette air-air américaine non guidée à charge nucléaire', 'American unguided air-to-air rocket with a nuclear warhead', 'air-air', 'Douglas', 1957, 373, NULL, 445, NULL, 'La Genie répondait à la crainte de raids massifs de bombardiers soviétiques, que canons et roquettes classiques n''auraient pu arrêter. Cette roquette de Douglas, sans guidage, comptait sur le rayon d''action d''une charge nucléaire de 1,5 kilotonne pour se passer de précision. Elle volait à environ Mach 3,3, et l''avion tireur devait virer aussitôt pour s''éloigner. En service à partir de 1957, elle n''a été tirée qu''une fois avec sa charge, au Nevada, le 19 juillet 1957. Plus de 3 000 exemplaires ont été construits ; le Canada en a aussi mis en œuvre.', 'The Genie answered fears of massed Soviet bomber raids that guns and conventional rockets could not have stopped. This unguided Douglas rocket relied on the blast radius of a 1.5 kiloton nuclear warhead to make accuracy unnecessary. It flew at about Mach 3.3, and the launching aircraft had to turn away immediately. In service from 1957, it was fired live only once, over Nevada on 19 July 1957. More than 3,000 were built, and Canada also operated it.', 'https://en.wikipedia.org/wiki/AIR-2_Genie', '/assets/weapons/air-2-genie.jpg?v=ac7e8cd5', 'Bill Abbott', 'CC BY-SA 2.0', 'https://commons.wikimedia.org/wiki/File:Compeletely_inert_practice_Genie_round_(ATR-2N)_on_MF-9_trailer_(5122735330).jpg', 1280, 622),
  ('ASRAAM', 'GBR', NULL, 'Missile air-air britannique à courte portée, à imagerie infrarouge', 'British short-range air-to-air missile with imaging infrared seeker', 'air-air', 'MBDA UK', 1998, 88, 25, 166, NULL, 'L''ASRAAM naît dans les années 1980 d''une coopération surtout britannique et allemande, destinée à remplacer le Sidewinder. L''Allemagne quitte le programme en 1989 et le Royaume-Uni poursuit seul. La Royal Air Force le reçoit en 1998.

Son autodirecteur forme une image infrarouge de la cible et peut l''accrocher après le tir. Le moteur, plus gros que celui du Sidewinder, lui permet de dépasser Mach 3 et d''atteindre plus de 25 km, pour frapper avant que l''adversaire ne soit à portée. Il a aussi servi de base à la famille de missiles sol-air CAMM.', 'ASRAAM began in the 1980s as a mainly British and German project to replace the Sidewinder. Germany left the programme in 1989 and Britain carried on alone. The Royal Air Force received the missile in 1998.

Its seeker forms an infrared image of the target and can lock on after launch. A rocket motor larger than the Sidewinder''s takes it beyond Mach 3 and out to more than 25 km, so that it can strike before the opponent gets within range. It also provided the basis for the CAMM family of surface-to-air missiles.', 'https://en.wikipedia.org/wiki/ASRAAM', '/assets/weapons/asraam.jpg?v=336ea293', NULL, 'Public domain', 'https://commons.wikimedia.org/wiki/File:AIM-132_ASRAAM_Mockup_on_a_eurofighter.jpg', 1280, 298),
  ('Aspide', 'ITA', NULL, 'Missile italien à moyenne portée, air-air et sol-air, dérivé du Sparrow', 'Italian medium-range air-to-air and surface-to-air missile derived from the Sparrow', 'air-air', 'Selenia', 1977, 220, 40, 203, NULL, 'L''Aspide est un missile italien à moyenne portée développé dans les années 1970 par Selenia pour remplacer les AIM-7 Sparrow, construits sous licence, qui armaient les intercepteurs F-104S. Proche du Sparrow par son allure, il se guide sur l''écho du radar de tir, avec un autodirecteur bien plus précis et moins sensible au brouillage, une charge et un moteur nouveaux.

Il a aussi été employé comme missile sol-air, depuis la terre ou des navires. La Chine en a tiré sa propre famille, dont le PL-11. En combat aérien, il a depuis cédé la place à l''AIM-120 AMRAAM et au Meteor.', 'The Aspide is an Italian medium-range missile developed in the 1970s by Selenia to replace the licence-built AIM-7 Sparrows carried by F-104S interceptors. Similar in appearance to the Sparrow, it homes on the echo of the launch radar, with a far more accurate seeker that is less vulnerable to jamming, and a new warhead and motor.

It has also been used as a surface-to-air missile, from land and ships. China developed its own family from it, including the PL-11. In air combat it has since given way to the AIM-120 AMRAAM and the Meteor.', 'https://en.wikipedia.org/wiki/Aspide', '/assets/weapons/aspide.jpg?v=4da11add', 'Martin Garcia from Lima, Peru', 'CC BY 2.0', 'https://commons.wikimedia.org/wiki/File:Misil_Aspide.jpg', 1280, 514),
  ('Astra Mk1', 'IND', NULL, 'Missile air-air indien à longue portée, guidage radar actif', 'Indian beyond-visual-range air-to-air missile with active radar homing', 'air-air', 'DRDO', 2019, 154, 110, 178, NULL, 'L''Astra est le premier missile air-air à portée au-delà de la vue conçu en Inde, par l''organisme de recherche militaire DRDO, et produit par Bharat Dynamics. Lancé officiellement en 2004, le programme connut des échecs qui imposèrent deux refontes, dont il sortit nettement allégé.

Après le tir, il navigue par inertie avec des corrections transmises par l''avion, puis son radar embarqué prend le relais pour l''approche finale. Intégré d''abord au Su-30MKI, il est en service depuis 2019. Il a ouvert la voie à des versions Mk2 et Mk3 à plus longue portée.', 'Astra is the first beyond-visual-range air-to-air missile designed in India, by the DRDO defence research organisation, and it is built by Bharat Dynamics. Officially launched in 2004, the programme suffered failures that forced two redesigns, from which the missile emerged much lighter.

After launch it flies on inertial navigation with updates from the aircraft, then its own radar takes over for the final approach. First integrated on the Su-30MKI, it has been in service since 2019. It paved the way for longer-ranged Mk2 and Mk3 versions.', 'https://en.wikipedia.org/wiki/Astra_(missile)', '/assets/weapons/astra-mk1.jpg?v=0a9baa57', 'Rajan Manickavasagam', 'CC BY 2.0', 'https://commons.wikimedia.org/wiki/File:AstraMk1Missile.jpg', 1280, 322),
  ('Derby', 'ISR', NULL, 'Missile air-air israélien à guidage radar actif', 'Israeli air-to-air missile with active radar homing', 'air-air', 'Rafael', 1998, 118, 50, 160, NULL, 'Le Derby est un missile air-air au-delà de la portée visuelle développé par la société israélienne Rafael, en service depuis 1998. Il partage le diamètre et le pylône d''emport du Python 4, missile à guidage infrarouge, mais utilise un autodirecteur à radar actif.

Léger, avec environ 118 kg, il s''adapte à de nombreux chasseurs et porte jusqu''à une cinquantaine de kilomètres. Sa version I-Derby ER, présentée en 2015, ajoute une seconde impulsion du moteur et dépasse 100 km.', 'The Derby is a beyond-visual-range air-to-air missile developed by the Israeli company Rafael, in service since 1998. It shares the diameter and pylon of the Python 4, an infrared-guided missile, but uses an active radar seeker.

Light at about 118 kg, it fits many fighters and reaches around 50 km. The I-Derby ER version, unveiled in 2015, adds a second motor pulse and goes beyond 100 km.', 'https://www.flightglobal.com/rafael-unveils-open-secret-derby-missile-a-decade-late/37255.article
https://www.airforce-technology.com/projects/derby-bvr-air-to-air-missile/
https://ainonline.com/aviation-news/defense/2015-06-17/rafael-unveils-long-range-derby-missile', '/assets/weapons/derby.jpg?v=9e49b567', 'aick', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Israelimissiles.jpg', 1280, 474),
  ('EREN', 'TUR', NULL, 'Munition rôdeuse turque à turboréacteur, capable d''abattre des drones', 'Turkish turbojet loitering munition able to destroy drones', 'air-air', 'Roketsan', NULL, 35, 100, NULL, NULL, 'EREN est une munition rôdeuse rapide que la société turque Roketsan a présentée au salon IDEF 2025. Propulsée par un petit turboréacteur, elle peut patienter en vol environ 15 minutes avant d''attaquer. Elle est prévue contre des drones lents et des cibles au sol peu blindées, depuis un aéronef, un véhicule blindé ou un conteneur.

Elle pèse environ 35 kg au lancement et sa portée annoncée est de 100 km. En février 2026, Baykar a indiqué qu''un drone Akıncı avait détruit avec elle un drone cible au-dessus de la mer Noire.', 'EREN is a fast loitering munition that the Turkish company Roketsan unveiled at the IDEF 2025 exhibition. Powered by a small turbojet, it can wait in flight for about 15 minutes before attacking. It is intended for use against slow drones and lightly armoured ground targets, launched from aircraft, armoured vehicles or containers.

It weighs about 35 kg at launch and has a stated range of 100 km. In February 2026, Baykar reported that an Akıncı drone had used it to destroy a target drone over the Black Sea.', 'https://turdef.com/article/idef25-roketsan-unveils-eren-multirole-loitering-munition
https://www.janes.com/defence-intelligence-insights/defence-news/defence/akinci-uav-shoots-down-aerial-target-with-eren-missile
https://www.anews.com.tr/world/2026/02/21/bayraktar-akinci-destroys-target-uav-in-air-to-air-test-by-using-eren-munition/amp', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Fatir', 'IRN', NULL, 'Missile air-air iranien à courte portée dérivé du Sidewinder', 'Iranian short-range air-to-air missile derived from the Sidewinder', 'air-air', NULL, NULL, NULL, NULL, NULL, NULL, 'Le Fatir, aussi transcrit Fatter, est un missile air-air iranien à courte portée et à guidage infrarouge. Il dérive de l''AIM-9 Sidewinder américain, et associe un corps de missile de ce type à une électronique iranienne.

L''armée de l''air iranienne a fait état de tirs d''essai en 2008, et son commandant a annoncé en 2009 le lancement prochain d''une production en série. Peu d''autres informations sont disponibles sur cet engin.', 'The Fatir, also spelled Fatter, is an Iranian short-range infrared-guided air-to-air missile. It is derived from the American AIM-9 Sidewinder, and combines a missile body of that type with Iranian avionics.

The Iranian air force reported test firings in 2008, and in 2009 its commander announced that mass production would soon begin. Little other information is available about the weapon.', 'https://en.wikipedia.org/wiki/Fatter', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Firestreak', 'GBR', NULL, 'Missile air-air britannique de première génération, guidage infrarouge', 'British first-generation infrared-guided air-to-air missile', 'air-air', 'de Havilland Propellers', 1957, 136, 6.4, 223, NULL, 'Le Firestreak est un missile à autodirecteur infrarouge passif développé par de Havilland au début des années 1950. Il se tirait depuis l''arrière de la cible, puis se guidait seul sur la chaleur de ses réacteurs. Une fusée de proximité déclenchait sa charge à fragmentation.

Mis en service en 1957, il fut le premier missile de ce type de la RAF et de la Fleet Air Arm. Plus lourd que le Sidewinder américain et complexe à mettre en œuvre, car son électronique à lampes devait être refroidie, il est resté jusqu''en 1988, au retrait des derniers Lightning de la RAF.', 'Firestreak was a passive infrared homing missile developed by de Havilland in the early 1950s. It was fired from behind the target and then homed by itself on the heat of its engines, with a proximity fuze setting off its fragmentation warhead.

Entering service in 1957, it was the first weapon of its kind for the RAF and the Fleet Air Arm. Heavier than the American Sidewinder and awkward to operate, since its valve electronics needed cooling, it lasted until 1988, when the last RAF Lightnings retired.', 'https://en.wikipedia.org/wiki/De_Havilland_Firestreak', '/assets/weapons/firestreak.jpg?v=50904463', 'Hugh Llewelyn from Keynsham, UK', 'CC BY-SA 2.0', 'https://commons.wikimedia.org/wiki/File:De_Havilland_Firestreak_(50119286677).jpg', 1280, 458),
  ('Gökdoğan', 'TUR', NULL, 'Missile air-air turc à guidage radar actif au-delà de la vue', 'Turkish active radar air-to-air missile for beyond visual range', 'air-air', 'TÜBİTAK SAGE', 2024, NULL, 65, NULL, NULL, 'Le Gökdoğan est un missile air-air turc destiné au combat au-delà de la portée visuelle, développé par l''institut public TÜBİTAK SAGE dans le programme Göktuğ, lancé en 2013. Il doit remplacer l''AIM-120 américain sur les avions turcs.

Une liaison de données le recale en vol avant que son propre radar actif ne prenne le relais. Testé à partir de 2018, il est entré en dotation en juillet 2024 et a une portée officielle de plus de 65 km. Il est aussi prévu pour les drones de combat.', 'Gökdoğan is a Turkish air-to-air missile for combat beyond visual range, developed by the state institute TÜBİTAK SAGE under the Göktuğ programme launched in 2013. It is meant to replace the American AIM-120 on Turkish aircraft.

A data link updates it in flight before its own active radar takes over. Flight-tested from 2018, it entered the inventory in July 2024 and has an official range of more than 65 km. It is also planned for combat drones.', 'https://en.wikipedia.org/wiki/G%C3%96KTU%C4%9E', '/assets/weapons/gokdogan.jpg?v=9764270c', 'CeeGee', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:G%C3%B6ktu%C4%9F.jpg', 1280, 392),
  ('IRIS-T', NULL, NULL, 'Missile air-air à courte portée à imagerie infrarouge, programme européen', 'European short-range air-to-air missile with imaging infrared guidance', 'air-air', 'Diehl Defence', 2005, 87, 25, 127, NULL, 'L''IRIS-T est un missile de combat rapproché issu d''un programme mené par l''Allemagne avec notamment l''Italie, la Suède, la Grèce et la Norvège, pour succéder au Sidewinder. Son autodirecteur forme une image infrarouge de la cible et résiste mieux aux leurres. La poussée orientable lui donne une grande agilité, au point de pouvoir engager un objectif situé derrière le tireur.

L''Allemagne, qui avait découvert les qualités du R-73 soviétique après la réunification, a lancé ce projet dans les années 1990. Le missile est livré depuis 2005 et a donné naissance à des versions sol-air.', 'IRIS-T is a dogfight missile from a programme led by Germany with Italy, Sweden, Greece and Norway among the partners, to replace the Sidewinder. Its seeker builds an infrared image of the target and resists decoys better. Thrust vectoring makes it very agile, able even to engage a target behind the launching aircraft.

Germany, which had discovered the qualities of the Soviet R-73 after reunification, started the project in the 1990s. Deliveries began in 2005, and surface-to-air versions followed.', 'https://en.wikipedia.org/wiki/IRIS-T', '/assets/weapons/iris-t.jpg?v=d256bffe', 'Boevaya mashina', 'CC BY-SA 3.0 de', 'https://commons.wikimedia.org/wiki/File:DATM-2000_IRIS-T_dummy_trolley_Schleswig_AB_2025.JPG', 1216, 802),
  ('MAA-1 Piranha', 'BRA', NULL, 'Missile air-air brésilien à courte portée, guidage infrarouge', 'Brazilian short-range infrared-guided air-to-air missile', 'air-air', 'Mectron', 1993, 88, 10, 152, NULL, 'Le Piranha est le premier missile air-air mis au point par le Brésil, pour remplacer l''AIM-9 Sidewinder. L''étude commence en 1976 à l''Institut d''aéronautique et d''espace et s''accélère après la guerre des Malouines. La faillite du fabricant de l''autodirecteur la retarde, avant que Mectron la mène à terme dans les années 1990.

Il se dirige vers la chaleur de la cible et n''a plus besoin de l''avion tireur après le lancement. Il a été exporté en Colombie et au Pakistan. Une version MAA-1B améliorée a été développée ensuite.', 'The Piranha is the first air-to-air missile developed by Brazil, intended to replace the AIM-9 Sidewinder. Work began in 1976 at the Institute of Aeronautics and Space and picked up after the Falklands War. The bankruptcy of the seeker maker delayed it, until Mectron completed it in the 1990s.

It homes on the target''s heat and needs no further help from the launch aircraft once fired. It has been exported to Colombia and Pakistan. An improved MAA-1B version was developed afterwards.', 'https://en.wikipedia.org/wiki/MAA-1_Piranha', NULL, NULL, NULL, NULL, NULL, NULL),
  ('MICA EM', 'FRA', NULL, 'Missile air-air français à guidage radar actif', 'French air-to-air missile with active radar guidance', 'air-air', 'Matra', 1996, 112, 80, 160, NULL, 'Le MICA, développé par Matra à partir de 1982 et mis en service en 1996, sert à la fois au combat rapproché et à l''interception au-delà de la portée visuelle. Il a été conçu pour remplacer le Super 530 et le Magic II.

La version EM porte un petit radar qui guide seul le missile en fin de course ; auparavant, il suit sa navigation inertielle, mise à jour par liaison de données. Une fois tiré, il n''exige plus que l''avion éclaire la cible. Une tuyère orientable renforce sa manœuvrabilité.', 'Developed by Matra from 1982 and in service since 1996, the MICA serves both for close combat and for interception beyond visual range. It was designed to replace the Super 530 and the Magic II.

The EM version carries a small radar that guides the missile on its own in the final phase; before that it follows inertial navigation, updated by data link. Once fired, it does not need the aircraft to keep illuminating the target. Thrust vectoring increases its agility.', 'https://en.wikipedia.org/wiki/MICA_(missile)', '/assets/weapons/mica-em.jpg?v=a3251a6f', 'David Monniaux', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:MICA_EM_missile.jpg', 1013, 432),
  ('MICA IR', 'FRA', NULL, 'Missile air-air français à autodirecteur infrarouge à imagerie', 'French air-to-air missile with an imaging infrared seeker', 'air-air', 'Matra', 1996, 112, 80, 160, NULL, 'Le MICA IR partage le corps et le moteur de la version radar, mais se dirige sur l''image thermique de sa cible. Développé par Matra et mis en service en 1996, il couvre le combat rapproché comme l''interception à moyenne portée et remplace notamment le Magic II.

Comme il n''émet aucune onde radar, son approche est discrète. Sur le Rafale, son autodirecteur peut aussi transmettre des images infrarouges au système de l''avion et servir ainsi de capteur supplémentaire avant le tir.', 'The MICA IR shares its body and motor with the radar version but homes on the thermal image of its target. Developed by Matra and in service since 1996, it covers both close combat and medium-range interception, replacing the Magic II among others.

On the Rafale, its seeker can also feed infrared images to the aircraft''s systems, acting as an additional sensor before launch. A thrust vectoring unit on the rocket motor makes the missile very agile, and it can lock on after being fired.', 'https://en.wikipedia.org/wiki/MICA_(missile)', '/assets/weapons/mica-ir.jpg?v=25304c62', 'David Monniaux', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:MICA_P1220883.jpg', 1280, 343),
  ('Matra R530', 'FRA', NULL, 'Missile air-air français à guidage radar semi-actif ou infrarouge', 'French air-to-air missile with semi-active radar or infrared guidance', 'air-air', 'Matra', 1962, 192, 20, 263, NULL, 'Le R530 de Matra, en service à partir de 1962, existait avec un guidage radar semi-actif, où le missile suit l''écho du radar de l''avion tireur, ou avec un guidage infrarouge. Il a armé notamment le Mirage III, le Mirage F1 et les Crusader de la marine française.

En novembre 1966, un Mirage III israélien a abattu avec lui un MiG-19 égyptien. Pendant la guerre des Six Jours, il s''est en revanche montré peu fiable : à basse altitude, les échos du sol gênaient le radar et il n''a obtenu aucune victoire.', 'Matra''s R530, in service from 1962, came with either semi-active radar guidance, in which the missile follows the echo of the launching aircraft''s radar, or infrared guidance. It armed the Mirage III, the Mirage F1 and the French Navy''s Crusaders, among others.

In November 1966 an Israeli Mirage III used it to shoot down an Egyptian MiG-19. During the Six-Day War, however, it proved unreliable: at low altitude ground echoes hampered the radar and it scored no kills.', 'https://en.wikipedia.org/wiki/R.530', '/assets/weapons/matra-r530.jpg?v=84497a7f', 'Tpe.g5.stan', 'CC0', 'https://commons.wikimedia.org/wiki/File:Missile_matra.jpeg', 1280, 441),
  ('Matra R550 Magic', 'FRA', NULL, 'Missile air-air français à courte portée, guidage infrarouge', 'French short-range infrared-guided air-to-air missile', 'air-air', 'Matra', 1968, 89, 10, 157, NULL, 'Matra conçoit le Magic à partir de 1965 pour concurrencer l''AIM-9 Sidewinder, tout en restant compatible avec ses lanceurs. Ce missile léger remplace le lourd R.530 pour le combat rapproché et se guide sur la chaleur de la cible.

Le Magic 2, arrivé en 1986, peut attaquer sous n''importe quel angle, et plus seulement par l''arrière. Environ 11 300 exemplaires des deux versions ont été produits. Il a combattu en Angola avec l''Afrique du Sud, et un Mirage 2000 grec a abattu avec un Magic 2 un F-16 turc en 1996.', 'Matra designed the Magic from 1965 to compete with the AIM-9 Sidewinder while remaining compatible with its launchers. This light missile replaced the heavy R.530 for close combat and homes on the target''s heat.

The Magic 2, introduced in 1986, can attack from any angle and no longer only from behind. About 11,300 of both versions were built. It saw combat over Angola with South Africa, and in 1996 a Greek Mirage 2000 used a Magic 2 to shoot down a Turkish F-16.', 'https://en.wikipedia.org/wiki/R.550_Magic', '/assets/weapons/matra-r550-magic.jpg?v=71516f32', 'Vishak Pillai', 'CC BY 3.0', 'https://commons.wikimedia.org/wiki/File:Matra_Magic_II_missile.JPG', 1152, 575),
  ('Matra Super 530D', 'FRA', NULL, 'Missile air-air français à moyenne portée, guidage radar semi-actif', 'French medium-range air-to-air missile with semi-active radar homing', 'air-air', 'Matra', 1988, 270, 40, 263, NULL, 'Le Super 530D est un missile air-air français à moyenne portée, dérivé amélioré du R.530. Il se guide sur l''écho que la cible renvoie quand le radar du chasseur l''illumine. Par rapport au Super 530F, il reçoit un corps allongé en acier inoxydable, un moteur à deux régimes de poussée plus puissant et un autodirecteur numérique reprogrammable, plus efficace contre les cibles volant bas.

Entré en service en 1988 avec le Mirage 2000, il est annoncé capable d''intercepter à très haute altitude. Le MICA lui succède.', 'The Super 530D is a French medium-range air-to-air missile, an improved development of the R.530. It homes on the echo reflected by the target while the fighter''s radar illuminates it. Compared with the Super 530F, it has a longer stainless steel body, a more powerful dual-thrust motor and a reprogrammable digital seeker that performs better against low-flying targets.

It entered service in 1988 with the Mirage 2000 and is credited with interceptions at very high altitude. The MICA is its successor.', 'https://en.wikipedia.org/wiki/Super_530', '/assets/weapons/matra-super-530d.jpg?v=66a00497', 'André Gustavo Stumpf from Brasília, Brasil', 'CC BY 2.0', 'https://commons.wikimedia.org/wiki/File:MATRA_530_(4892761750).jpg', 1280, 366),
  ('Matra Super 530F', 'FRA', NULL, 'Missile air-air français à moyenne portée du Mirage F1, guidage radar semi-actif', 'French medium-range air-to-air missile of the Mirage F1, semi-active radar homing', 'air-air', 'Matra', 1979, 245, 25, 263, NULL, 'Le Super 530F est un missile air-air français à moyenne portée, évolution du R.530. Il suit l''écho de la cible illuminée par le radar de l''avion tireur et emporte une charge à fragmentation d''environ 30 kg. Il est entré en service en 1979 sur le Mirage F1.

L''aviation irakienne l''a employé contre l''Iran pendant la guerre entre les deux pays. En septembre 1983, un Mirage F1 irakien a aussi abattu avec ce missile un F-100F turc entré dans l''espace aérien de l''Irak, un incident révélé trente ans plus tard.', 'The Super 530F is a French medium-range air-to-air missile developed from the R.530. It follows the echo of a target illuminated by the launch aircraft''s radar and carries a fragmentation warhead of about 30 kg. It entered service in 1979 on the Mirage F1.

The Iraqi Air Force used it against Iran during the war between the two countries. In September 1983 an Iraqi Mirage F1 also used it to shoot down a Turkish F-100F that had entered Iraqi airspace, an incident revealed thirty years later.', 'https://en.wikipedia.org/wiki/Super_530', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Meteor', NULL, NULL, 'Missile air-air européen à longue portée propulsé par un statoréacteur', 'European long-range air-to-air missile with ramjet propulsion', 'air-air', 'MBDA', 2016, NULL, 100, NULL, NULL, 'Le Meteor est un missile air-air européen à guidage radar actif, destiné au combat au-delà de la portée visuelle. MBDA dirige le partenariat industriel de six pays qui l''a développé pour armer le Rafale, l''Eurofighter Typhoon et le Gripen.

Sa particularité est un statoréacteur à propergol solide, un moteur qui utilise l''air ambiant : il permet d''atteindre Mach 4 et fournit encore de la poussée en cours de trajectoire. Sa portée annoncée dépasse 100 kilomètres. L''armée de l''air suédoise a été la première à le mettre en service, sur le Gripen, en juillet 2016.', 'Meteor is a European active radar guided air-to-air missile for combat beyond visual range. MBDA leads the six-nation industrial partnership that developed it to arm the Rafale, the Eurofighter Typhoon and the Gripen.

Its distinctive feature is a solid-fuel ramjet, an engine that uses the surrounding air: it allows speeds of up to Mach 4 and still provides thrust in mid-course. Its reported range exceeds 100 kilometres. The Swedish Air Force was the first to bring it into service, on the Gripen, in July 2016.', 'https://saab.com/newsroom/press-releases/2016/gripen-leads-the-world-with-new-operational-capabilities
https://en.wikipedia.org/wiki/Meteor_(missile)', '/assets/weapons/meteor.jpg?v=e2232977', 'Boevaya mashina', 'CC BY-SA 3.0 de', 'https://commons.wikimedia.org/wiki/File:MBDA_Meteor_missile_at_ILA-2026.JPG', 1280, 358),
  ('PL-10', 'CHN', NULL, 'Missile air-air chinois à courte portée, guidage infrarouge à imagerie', 'Chinese short-range air-to-air missile with imaging infrared guidance', 'air-air', 'LOEC', 2015, NULL, NULL, 160, NULL, 'Le PL-10 est le missile air-air chinois à courte portée le plus récent, étudié à partir de 2004 et entré en service en 2015. Son autodirecteur infrarouge forme une image de la cible et résiste mieux aux leurres.

Asservi au viseur de casque, il peut être tiré sur un avion situé très à côté de l''axe du tireur. Des gouvernes et une tuyère orientable lui donnent une grande manœuvrabilité. Des analystes le jugent comparable aux missiles européens ASRAAM et IRIS-T.', 'The PL-10 is China''s latest short-range air-to-air missile, designed from 2004 and in service since 2015. Its infrared seeker forms an image of the target and is harder to fool with decoys.

Slaved to a helmet sight, it can be fired at an aircraft far off the shooter''s nose. Control surfaces and a vectoring nozzle give it great agility. Analysts consider it comparable to the European ASRAAM and IRIS-T missiles.', 'https://en.wikipedia.org/wiki/PL-10', '/assets/weapons/pl-10.jpg?v=ea225b20', '颐园居', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:PL-10_Air-to-air_missile_20250921.jpg', 1267, 713),
  ('PL-11', 'CHN', NULL, 'Missile air-air chinois à moyenne portée, guidage radar semi-actif', 'Chinese medium-range air-to-air missile, semi-active radar guidance', 'air-air', NULL, NULL, NULL, NULL, NULL, NULL, 'Le PL-11 est un missile air-air chinois à moyenne portée dérivé de l''Aspide italien. La Chine entendait produire l''Aspide sous licence, mais le fournisseur italien retira son soutien après 1989.

Le missile se guide sur l''écho du radar de l''avion tireur, qui doit éclairer la cible jusqu''à l''impact. Son développement est daté du début des années 1990, et il a armé des versions du chasseur J-8. Des variantes améliorées sont évoquées, dont une à autodirecteur radar actif, mais elles sont mal documentées. Le PL-12 lui a succédé.', 'The PL-11 is a Chinese medium-range air-to-air missile derived from the Italian Aspide. China intended to build the Aspide under licence, but the Italian supplier withdrew its support after 1989.

The missile homes on the echo of the launching aircraft''s radar, which must keep illuminating the target until impact. Its development dates from the early 1990s, and it armed versions of the J-8 fighter. Improved variants are mentioned, including one with an active radar seeker, but they are poorly documented. The PL-12 succeeded it.', 'https://en.wikipedia.org/wiki/PL-11_(missile)
https://ausairpower.net/APA-PLA-AAM.html', NULL, NULL, NULL, NULL, NULL, NULL),
  ('PL-12', 'CHN', NULL, 'Missile air-air chinois à moyenne portée, guidage radar actif', 'Chinese medium-range air-to-air missile with active radar homing', 'air-air', NULL, 2005, 180, 100, NULL, NULL, 'Le PL-12 est un missile air-air chinois destiné au combat au-delà de la portée visuelle. Développé à partir de 1997 avec l''aide de bureaux d''études russes, il est entré en service en 2005.

L''avion lui transmet des corrections à mi-course par liaison de données, puis le missile termine seul son interception grâce à son propre radar. La version nationale porte à environ 70 à 100 km, la version d''exportation SD-10 un peu moins. Il est jugé comparable à l''AIM-120 américain et le PL-15 lui succède.', 'The PL-12 is a Chinese air-to-air missile for combat beyond visual range. Developed from 1997 with help from Russian design bureaus, it entered service in 2005.

The launch aircraft sends it mid-course updates over a data link, then the missile completes the interception on its own with its radar. The domestic version reaches about 70 to 100 km, the SD-10 export version somewhat less. It is considered comparable to the American AIM-120 and is being succeeded by the PL-15.', 'https://en.wikipedia.org/wiki/PL-12', '/assets/weapons/pl-12.jpg?v=09787836', 'Z3144228', 'CC0', 'https://commons.wikimedia.org/wiki/File:PL-12AE_air-to-air_missile.jpg', 1280, 360),
  ('PL-15', 'CHN', NULL, 'Missile air-air chinois à longue portée et autodirecteur radar actif', 'Chinese long-range air-to-air missile with active radar homing', 'air-air', 'CAMA', 2016, 210, 200, 203, NULL, 'Le PL-15, CH-AA-10 pour l''OTAN, est le principal missile à longue portée de l''aviation de combat chinoise. Conçu à Luoyang par l''académie des missiles aéroportés, il est propulsé par un moteur à poudre à double impulsion, dépasse Mach 5 et se guide au radar actif. Sa portée est estimée entre 200 et 300 km ; la version d''exportation PL-15E est donnée pour environ 145 km.

En service vers 2016, il a connu le feu en mai 2025 avec le Pakistan contre l''Inde. Le Pakistan affirme avoir ainsi abattu plusieurs avions indiens.', 'The PL-15, NATO''s CH-AA-10, is the main long-range missile of Chinese combat aircraft. Designed in Luoyang by the China Airborne Missile Academy, it has a dual-pulse solid motor, exceeds Mach 5 and homes by active radar. Its range is estimated at 200 to 300 km, while the PL-15E export version is quoted at about 145 km.

In service from around 2016, it saw combat in May 2025 with Pakistan against India. Pakistan says it shot down several Indian aircraft with it.', 'https://en.wikipedia.org/wiki/PL-15', '/assets/weapons/pl-15.jpg?v=76613918', '颐园居', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:PL-15_20250921.jpg', 1280, 800),
  ('PL-17', 'CHN', NULL, 'Missile air-air chinois à très longue portée', 'Chinese very-long-range air-to-air missile', 'air-air', 'Shanghai Academy of Spaceflight Technology', 2024, NULL, 400, NULL, NULL, 'Le PL-17, CH-AA-12 pour l''OTAN, est un missile chinois conçu pour abattre à très grande distance les avions de soutien de grande valeur, ravitailleurs et avions radar. Long d''environ six mètres, bien plus que ses semblables, il emporte davantage de propergol et suit une trajectoire en cloche. Il navigue par inertie et satellite, puis emploie un autodirecteur combinant radar actif et capteurs passifs. Sa portée, non officielle, est généralement donnée à environ 400 km. Repéré sur un J-16 en 2016, il serait en service depuis 2024.', 'The PL-17, CH-AA-12 to NATO, is a Chinese missile designed to shoot down high-value support aircraft, such as tankers and radar planes, at very long distance. About six metres long, far more than comparable missiles, it carries more propellant and flies a lofted path. It navigates by inertia and satellite, then uses a seeker combining active radar and passive sensors. Its unofficial range is usually put at about 400 km. First spotted on a J-16 in 2016, it is believed to have entered service in 2024.', 'https://en.wikipedia.org/wiki/PL-17', NULL, NULL, NULL, NULL, NULL, NULL),
  ('PL-2', 'CHN', NULL, 'Missile air-air chinois à guidage infrarouge, issu du K-13 soviétique', 'Chinese infrared-guided air-to-air missile based on the Soviet K-13', 'air-air', NULL, NULL, NULL, 10, 127, NULL, 'Le PL-2 descend indirectement de l''AIM-9B Sidewinder américain. En 1958, pendant la crise du détroit de Taïwan, un J-5 chinois rentra avec un Sidewinder non explosé planté dans sa cellule. La Chine ne parvint pas à le copier et le transmit à l''URSS, qui en tira le K-13 et partagea ensuite ses données.

La reproduction du K-13 a commencé en 1962, mais la Révolution culturelle a repoussé la production en série à 1970. Une version PL-2B, inspirée de l''AIM-9E, a suivi au début des années 1980.', 'The PL-2 descends indirectly from the American AIM-9B Sidewinder. In 1958, during the Taiwan Strait crisis, a Chinese J-5 returned with an unexploded Sidewinder lodged in its airframe. China failed to copy it and passed it to the USSR, which derived the K-13 and later shared its data.

Work on reproducing the K-13 began in 1962, but the Cultural Revolution delayed series production until 1970. A PL-2B version, based on the AIM-9E, followed in the early 1980s.', 'https://en.wikipedia.org/wiki/PL-2', '/assets/weapons/pl-2.jpg?v=58c81e06', 'Gary Todd from Xinzheng, China', 'CC0', 'https://commons.wikimedia.org/wiki/File:Air-to-Air_Missiles_(9885762603).jpg', 1280, 446),
  ('PL-5', 'CHN', NULL, 'Missile air-air chinois à courte portée, guidage infrarouge', 'Chinese short-range infrared-guided air-to-air missile', 'air-air', 'EOTDC de Luoyang', NULL, 83, 16, 127, NULL, 'Le PL-5 succède au PL-2, lui-même issu du K-13 soviétique, proche du Sidewinder américain. Développé à partir de 1966 par le centre électro-optique de Luoyang, il n''entre en production qu''en 1982. Un guidage radar avait d''abord été envisagé, avant le choix de l''infrarouge.

Les versions se succèdent : PL-5B, puis PL-5C au milieu des années 1980, puis PL-5E-II au début des années 1990, avec un autodirecteur amélioré. Les chasseurs chinois récents lui préfèrent des missiles plus modernes, mais il reste utilisé, notamment à l''exportation.', 'The PL-5 succeeded the PL-2, itself derived from the Soviet K-13, a relative of the American Sidewinder. Developed from 1966 by the Luoyang electro-optics centre, it did not enter production until 1982. Radar guidance was considered before infrared was chosen.

Versions followed one another: the PL-5B, the PL-5C in the mid-1980s, then the PL-5E-II in the early 1990s with an improved seeker. Recent Chinese fighters favour newer missiles, but it remains in use, notably with export customers.', 'https://en.wikipedia.org/wiki/PL-5', '/assets/weapons/pl-5.jpg?v=f657675a', 'Carlos E. Perez S.L', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Misil_aire-aire_de_corto_alcance_(SRAAM)_PiLi-5_(PL-5)_-_(inertes_para_entrenamiento).jpg', 1280, 705),
  ('PL-7', 'CHN', NULL, 'Missile air-air chinois à courte portée, version du Magic français', 'Chinese short-range air-to-air missile, a version of the French Magic', 'air-air', 'Factory 331 Zhuzhou', NULL, 89, 14, 157, NULL, 'Le PL-7 est la version chinoise du missile français Matra R.550 Magic. C''est un missile air-air de combat rapproché à guidage infrarouge : son autodirecteur suit la chaleur émise par la cible. Conçu sous la direction de Wu Shendao, il a été produit à l''usine 331 de Zhuzhou, spécialisée dans les moteurs d''aviation.

Il a été exporté, notamment vers l''Iran, qui en aurait reçu au moins 400. Pendant la deuxième guerre du Congo, entre 1998 et 2001, des Hawk zimbabwéens auraient été modifiés pour l''emporter.', 'The PL-7 is the Chinese version of the French Matra R.550 Magic. It is a close-combat air-to-air missile with infrared guidance: its seeker follows the heat given off by the target. Designed under Wu Shendao, it was produced at Factory 331 in Zhuzhou, which specialises in aero engines.

It was exported, notably to Iran, which reportedly received at least 400. During the Second Congo War, between 1998 and 2001, Zimbabwean Hawks were reportedly modified to carry it.', 'https://en.wikipedia.org/wiki/PL-7', NULL, NULL, NULL, NULL, NULL, NULL),
  ('PL-8', 'CHN', NULL, 'Missile air-air à courte portée, version chinoise du Python 3 israélien', 'Short-range air-to-air missile, Chinese licence version of the Israeli Python 3', 'air-air', 'Xi''an Eastern Machinery', 1989, 120, 15, 160, NULL, 'Le PL-8 (PiLi-8) est la version chinoise, produite sous licence, du missile israélien Python 3 de Rafael. Impressionnée par les performances de ce dernier, la Chine a lancé le programme en septembre 1983. Le transfert de technologie s''est achevé en 1989 et le missile entièrement fabriqué en Chine a été certifié au printemps de la même année.

Il se guide sur la chaleur dégagée par sa cible et peut l''attaquer sous tous les angles. L''usine Xi''an Eastern Machinery en a été le principal fournisseur.', 'The PL-8 (PiLi-8) is the Chinese licence-built version of Rafael''s Python 3 missile from Israel. China, impressed by the original''s performance, formally started the programme in September 1983. Technology transfer was completed in 1989, and the fully Chinese-built missile received state certification that spring.

It homes on the heat given off by its target and can attack from any direction. The Xi''an Eastern Machinery Factory was its main supplier.', 'https://en.wikipedia.org/wiki/Python_(missile)', NULL, NULL, NULL, NULL, NULL, NULL),
  ('PL-9', 'CHN', NULL, 'Missile air-air chinois à courte portée, guidage infrarouge', 'Chinese short-range infrared air-to-air missile', 'air-air', 'Luoyang Electro-Optics Technology Development Centre', 1989, 123, 15, 157, NULL, 'Le PL-9 est un missile air-air chinois à courte portée guidé par infrarouge. Le programme, lancé en 1986, a associé la cellule des missiles PL-5 et PL-7 à l''autodirecteur du PL-8. La production en série a débuté en 1989.

Son capteur refroidi peut accrocher une cible située nettement hors de l''axe de l''avion, jusqu''à environ 40 degrés. Des versions améliorées ont suivi, notamment le PL-9C, de portée accrue, et le missile a aussi été décliné en arme sol-air sous le nom de DK-9. Exporté dans plusieurs pays, il a pour successeur le PL-10.', 'The PL-9 is a Chinese short-range infrared-guided air-to-air missile. The programme, started in 1986, combined the airframe of the PL-5 and PL-7 with the seeker of the PL-8. Batch production began in 1989.

Its cooled sensor can lock onto a target well off the aircraft''s axis, up to about 40 degrees. Improved versions followed, notably the longer-ranged PL-9C, and the missile was also adapted as a surface-to-air weapon called DK-9. Exported to several countries, it was succeeded by the PL-10.', 'https://en.wikipedia.org/wiki/PL-9', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Python 3', 'ISR', NULL, 'Missile air-air israélien à courte portée et guidage infrarouge', 'Israeli short-range infrared-guided air-to-air missile', 'air-air', 'Rafael', 1978, 120, 15, 160, NULL, 'Le Python 3 succède aux missiles Shafrir développés par Rafael pour réduire la dépendance d''Israël envers l''étranger. Il apporte une portée et une vitesse accrues, et surtout la capacité d''attaquer une cible sous tous les angles en se guidant sur sa chaleur.

Il s''est illustré au-dessus du Liban en 1982, où il est crédité de 35 avions abattus, certaines sources en comptant 50. La Chine l''a ensuite produit sous licence sous le nom de PL-8.', 'The Python 3 followed the Shafrir missiles that Rafael developed to reduce Israel''s reliance on foreign suppliers. It brought greater range and speed and, above all, the ability to attack a target from any direction by homing on its heat.

It proved itself over Lebanon in 1982, where it is credited with 35 aircraft destroyed, although some sources give 50. China later built it under licence as the PL-8.', 'https://en.wikipedia.org/wiki/Python_(missile)', '/assets/weapons/python-3.jpg?v=9a4a74ce', 'KGyST', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Rafael_Python_3_3.jpg', 1280, 432),
  ('Python 4', 'ISR', NULL, 'Missile air-air à courte portée compatible avec le viseur de casque', 'Short-range air-to-air missile compatible with a helmet-mounted sight', 'air-air', 'Rafael', NULL, 120, 15, 160, NULL, 'Développé par Rafael à partir du milieu des années 1980 et entré en service dans les années 1990, le Python 4 améliore le Python 3. Son autodirecteur infrarouge peut être désigné par un viseur monté sur le casque : le pilote choisit sa cible en la regardant, sans pointer tout l''avion vers elle.

L''autodirecteur est aussi conçu pour mieux résister aux leurres thermiques lancés par l''adversaire. Le missile attaque sous tous les angles et a été exporté dans plusieurs pays, dont la Thaïlande, le Chili et Singapour.', 'Developed by Rafael from the mid-1980s and in service in the 1990s, the Python 4 improved on the Python 3. Its infrared seeker can be cued by a helmet-mounted sight, so the pilot selects a target by looking at it, without pointing the whole aircraft towards it.

The seeker is also designed to better resist the heat decoys released by an opponent. The missile can attack from any direction and has been exported to several countries, including Thailand, Chile and Singapore.', 'https://en.wikipedia.org/wiki/Python_(missile)', '/assets/weapons/python-4.jpg?v=9c33ecbe', 'KGyST', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Rafael_Python_4.jpg', 1280, 658),
  ('Python 5', 'ISR', NULL, 'Missile air-air à imagerie infrarouge, verrouillable après le tir', 'Imaging infrared air-to-air missile able to lock on after launch', 'air-air', 'Rafael', NULL, 105, 20, 160, NULL, 'Dernier missile à courte portée de la famille Python, mis en chantier par Rafael dans les années 1990 et présenté au salon du Bourget en 2003. Son autodirecteur associe une caméra et un capteur infrarouge à imagerie : il peut s''accrocher à sa cible après le tir, y compris si elle se trouve très loin de l''axe de l''avion, voire derrière lui.

Il a été employé pour la première fois au combat en 2006, lorsque des F-16 israéliens ont abattu deux drones du Hezbollah. En mai 2021, il a aussi détruit un drone du Hamas.', 'The latest short-range missile of the Python family, developed by Rafael from the 1990s and displayed at the 2003 Paris Air Show. Its seeker combines electro-optical and imaging infrared sensing: it can lock on to its target after launch, even when the target is far off the aircraft''s nose or behind it.

It was first used in combat in 2006, when Israeli F-16s shot down two Hezbollah drones. In May 2021 it also destroyed a Hamas drone.', 'https://en.wikipedia.org/wiki/Python_(missile)', '/assets/weapons/python-5.jpg?v=3a9fab90', 'MathKnight', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Python5-missile001.jpg', 1280, 384),
  ('R-13M', 'RUS', NULL, 'Missile air-air soviétique à courte portée, guidage infrarouge amélioré', 'Soviet short-range air-to-air missile with improved infrared guidance', 'air-air', 'Vympel', NULL, 90, NULL, 127, NULL, 'Le R-13M, désigné AA-2C « Advanced Atoll » par l''OTAN, est la version modernisée du K-13, missile issu à la fin des années 1950 de la copie de l''AIM-9 Sidewinder américain. Étudié à la fin des années 1960 par le bureau Vympel, il se guide sur la chaleur émise par sa cible.

Par rapport au modèle précédent, il reçoit une fusée de proximité neuve, davantage de propergol pour porter plus loin, une meilleure maniabilité et un chercheur plus sensible refroidi à l''azote. Il équivalait à peu près à l''AIM-9G de la marine américaine et ne permettait pas encore d''attaquer une cible sous tous les angles.', 'The R-13M, known to NATO as the AA-2C "Advanced Atoll", is the upgraded version of the K-13, a missile reverse engineered from the American AIM-9 Sidewinder in the late 1950s. Developed by the Vympel bureau in the late 1960s, it homes on the heat given off by its target.

Compared with the earlier model it has a new proximity fuze, more propellant for longer range, better manoeuvrability and a more sensitive nitrogen-cooled seeker. It was roughly equivalent to the US Navy''s AIM-9G and still could not attack a target from all angles.', 'https://en.wikipedia.org/wiki/K-13_(missile)', '/assets/weapons/r-13m.jpg?v=0a8e75d9', 'MKFI', 'Public domain', 'https://commons.wikimedia.org/wiki/File:R-13M_harjoitusohjus_Keski-Suomen_ilmailumuseo_1.JPG', 1280, 311),
  ('R-23R', 'RUS', NULL, 'Missile air-air à moyenne portée, guidage radar semi-actif', 'Medium-range air-to-air missile with semi-active radar homing', 'air-air', 'Vympel', 1974, 222, 35, 223, NULL, 'Développé par Vympel à partir du milieu des années 1960 pour armer le MiG-23, le R-23 devait d''abord combattre des cibles de la taille d''un bombardier, y compris à plus haute altitude que le tireur. La version R-23R suit l''écho du radar de l''avion lanceur sur la cible. Elle entre en service en janvier 1974.

Les Soviétiques avaient entre-temps entrepris de copier un AIM-7 Sparrow américain ; la comparaison fit retenir leur propre missile, jugé meilleur en portée et face au brouillage. Il a servi au Liban en 1982, avec des résultats contestés, puis pendant la guerre entre l''Iran et l''Irak.', 'Vympel developed the R-23 from the mid-1960s to arm the MiG-23, initially for use against bomber-sized targets, including ones flying higher than the launch aircraft. The R-23R version homes on the reflections of the launching fighter''s radar from the target. It entered service in January 1974.

In the meantime the Soviets had started copying an American AIM-7 Sparrow; comparing the two, they kept their own design for its better range and resistance to countermeasures. It was used over Lebanon in 1982, with disputed results, and later in the Iran-Iraq War.', 'https://en.wikipedia.org/wiki/R-23_(missile)', '/assets/weapons/r-23r.jpg?v=74ed8b79', 'George Chernilevsky', 'Public domain', 'https://commons.wikimedia.org/wiki/File:Missile_R-23R_2008_G1.jpg', 1280, 789),
  ('R-23T', 'RUS', NULL, 'Missile air-air à moyenne portée, guidage infrarouge', 'Medium-range air-to-air missile with infrared homing', 'air-air', 'Vympel', 1974, 215, 15, 223, NULL, 'Version infrarouge du R-23, le R-23T entre en service en 1974 avec le modèle à guidage radar. Le projet initial prévoyait un autodirecteur unique combinant les deux modes, solution abandonnée faute de pouvoir la réaliser.

Son autodirecteur, refroidi à l''azote liquide, devait accrocher la cible avant le tir, à l''aide du radar ou du capteur infrarouge de l''avion. Extérieurement, seul son nez plus court et plus arrondi le distingue de la version radar. Sa portée dépendait fortement de l''altitude et de la position de la cible.', 'The R-23T is the infrared version of the R-23 and entered service in 1974 alongside the radar-guided model. The original plan was a single seeker combining both guidance modes, which proved unfeasible.

Its seeker, cooled by liquid nitrogen, had to lock on to the target before launch, using the aircraft''s radar or infrared search and track sensor. Externally, only its shorter, more rounded nose set it apart from the radar version. Its range depended heavily on altitude and on which way the target was facing.', 'https://en.wikipedia.org/wiki/R-23_(missile)', '/assets/weapons/r-23t.jpg?v=2d750cde', 'George Chernilevsky', 'Public domain', 'https://commons.wikimedia.org/wiki/File:Missile_R-23T_2008_G1.jpg', 1280, 814),
  ('R-24R', 'RUS', NULL, 'Version améliorée du R-23, missile air-air à guidage radar semi-actif', 'Improved R-23, air-to-air missile with semi-active radar homing', 'air-air', 'Vympel', 1981, 243, 50, 223, NULL, 'Mis à l''étude en 1975 pour les MiG-23ML et MLD, le R-24 remplace le R-23 et entre en service en 1981. Plus lourd, doté d''une charge plus puissante et d''un moteur plus grand, il peut aussi viser des chasseurs qui manœuvrent.

La version R-24R est guidée par l''écho radar et peut accrocher sa cible après le tir, ce qui évite les interférences du radar de l''avion lanceur. Sa portée dépasse d''environ 30 % celle du modèle précédent. Des MiG-23 syriens ont abattu avec lui deux drones jordaniens en juin 2017.', 'Development of the R-24 began in 1975 for the MiG-23ML and MLD, and it entered service in 1981 as the successor to the R-23. Heavier, with a larger warhead and a bigger rocket motor, it could also engage manoeuvring fighters.

The R-24R version homes on radar reflections and can lock on after launch, which avoids interference from the launching aircraft''s own radar. Its range is about 30 % greater than that of its predecessor. Syrian MiG-23s used it to shoot down two Jordanian drones in June 2017.', 'https://en.wikipedia.org/wiki/R-23_(missile)', '/assets/weapons/r-24r.jpg?v=88fc052d', 'George Chernilevsky', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:MiG-23MLD_2007_G4.jpg', 1280, 346),
  ('R-24T', 'RUS', NULL, 'Version améliorée du R-23T, missile air-air à guidage infrarouge', 'Improved R-23T, air-to-air missile with infrared homing', 'air-air', 'Vympel', 1981, 235, 15, 223, NULL, 'Le R-24T est la version infrarouge du R-24, entré en service en 1981 pour les MiG-23 modernisés. Il reçoit un autodirecteur nettement plus sensible que celui du R-23T, mais doit toujours accrocher sa cible avant le tir.

À basse altitude, sa portée reste proche de celle du R-23. À haute altitude, il peut engager une cible qui s''éloigne de beaucoup plus loin. En avril 1985, un R-24T tiré par un MiG-23 cubain en Angola est passé entre deux moteurs d''un C-130 sud-africain sans exploser.', 'The R-24T is the infrared version of the R-24, which entered service in 1981 on upgraded MiG-23s. It has a far more sensitive seeker than the R-23T, but still needs to lock on to its target before launch.

At low altitude its range remains close to that of the R-23. At high altitude it can engage a target flying away from much farther off. In April 1985 an R-24T fired by a Cuban MiG-23 over Angola passed between two engines of a South African C-130 without exploding.', 'https://en.wikipedia.org/wiki/R-23_(missile)', '/assets/weapons/r-24t.jpg?v=8f9eb5d9', 'George Chernilevsky', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:MiG-23MLD_2008_G2.jpg', 1280, 396),
  ('R-27R', 'RUS', NULL, 'Missile air-air soviétique à moyenne portée, guidage radar semi-actif', 'Soviet medium-range air-to-air missile with semi-active radar homing', 'air-air', 'Vympel', 1983, 253, 73, 230, NULL, 'Le R-27R, AA-10 « Alamo-A » pour l''OTAN, est la version à guidage radar semi-actif d''une famille conçue par Vympel à la fin de la guerre froide pour le combat au-delà de la portée visuelle. Le radar de l''avion tireur éclaire la cible et le missile se dirige sur l''écho.

Il peut être employé par tous les temps et permet de changer de cible en vol. La même cellule existe avec d''autres autodirecteurs et une variante à moteur allongé, le R-27ER. Il a servi dans la guerre entre l''Érythrée et l''Éthiopie et des deux côtés depuis l''invasion de l''Ukraine en 2022.', 'The R-27R, AA-10 "Alamo-A" to NATO, is the semi-active radar homing version of a family designed by Vympel late in the Cold War for combat beyond visual range. The launch aircraft''s radar illuminates the target and the missile homes on the echo.

It can be used in any weather and allows targets to be redesignated in flight. The same airframe exists with other seekers, and there is an extended-range version, the R-27ER. The R-27 family saw action in the war between Eritrea and Ethiopia and on both sides after the 2022 invasion of Ukraine.', 'https://en.wikipedia.org/wiki/R-27_(air-to-air_missile)', '/assets/weapons/r-27r.jpg?v=5f1678e2', 'George Chernilevsky', 'Public domain', 'https://commons.wikimedia.org/wiki/File:Missile_R-27R_2007_G1.jpg', 1280, 373),
  ('R-27T', 'RUS', NULL, 'Version à guidage infrarouge du missile air-air à moyenne portée R-27', 'Infrared-guided version of the R-27 medium-range air-to-air missile', 'air-air', 'Vympel', 1983, 253, 63, 230, NULL, 'Le R-27T, AA-10 « Alamo-B » pour l''OTAN, reprend la cellule du R-27 avec un autodirecteur infrarouge. Il se guide passivement sur la chaleur de la cible, ce qui permet à un chasseur de tirer sans que son adversaire soit alerté par un radar de guidage.

Le chercheur doit accrocher la cible avant le tir et l''arme ne s''emploie pas dans les nuages ni trop près du soleil. Outre son usage entre avions, les Houthis du Yémen ont adapté des R-27T au tir depuis le sol, notamment contre des appareils de la coalition menée par l''Arabie saoudite en 2018.', 'The R-27T, AA-10 "Alamo-B" to NATO, combines the R-27 airframe with an infrared seeker. It homes passively on the heat of the target, so a fighter can fire without its opponent being warned by a guidance radar.

The seeker must lock on before launch, and the weapon cannot be used in cloud or too close to the sun. Besides its air-to-air role, Yemen''s Houthis have adapted R-27T missiles for launch from the ground, notably against aircraft of the Saudi-led coalition in 2018.', 'https://en.wikipedia.org/wiki/R-27_(air-to-air_missile)', '/assets/weapons/r-27t.jpg?v=ade842cb', 'Vitaly V. Kuzmin', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:R-27T_medium-to-long-range_air-to-air_missile_in_Park_Patriot_02.jpg', 1280, 601),
  ('R-33', 'RUS', NULL, 'Missile air-air soviétique à longue portée du MiG-31', 'Soviet long-range air-to-air missile of the MiG-31', 'air-air', 'Vympel', 1981, 490, 120, 380, NULL, 'Le R-33, AA-9 Amos pour l''OTAN, est l''arme principale de l''intercepteur MiG-31, développé avec lui par le bureau Vympel. Il devait atteindre des cibles rapides et de grande taille, comme le SR-71 ou les bombardiers américains. Après une navigation inertielle, il se guide sur l''écho du radar Zaslon de l''avion, capable de diriger plusieurs missiles sur des cibles distinctes. Les essais d''État s''achèvent en 1980 et il est adopté en 1981. La portée de la version d''origine est de 120 km. Une variante R-33S porte une charge nucléaire.', 'The R-33, AA-9 Amos to NATO, is the main weapon of the MiG-31 interceptor, developed alongside it by the Vympel bureau. It was meant to reach large, fast targets such as the SR-71 or American bombers. After inertial midcourse flight, it homes on the echo of the aircraft''s Zaslon radar, which can guide several missiles at separate targets. State trials ended in 1980 and it was adopted in 1981. The original version has a range of 120 km. An R-33S variant carries a nuclear warhead.', 'https://en.wikipedia.org/wiki/R-33_(missile)', '/assets/weapons/r-33.jpg?v=246ef25b', 'Vitaly V. Kuzmin', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:%D0%A0-33%D0%AD_%D0%B8_%D0%A0-27%D0%AD%D0%9F_-_%D0%9C%D0%90%D0%9A%D0%A1-2009.jpg', 1077, 1000),
  ('R-37', 'RUS', NULL, 'Missile air-air russe à très longue portée et guidage radar actif', 'Russian very long-range air-to-air missile with active radar guidance', 'air-air', 'Vympel', 2019, 510, 400, 380, NULL, 'Le R-37, AA-13 Axehead pour l''OTAN, dérive du R-33 du MiG-31. Il est destiné à abattre les avions ravitailleurs et les avions radar tout en laissant le tireur hors de portée de leur escorte. Il associe navigation inertielle et radar actif.

Conçu au début des années 1980, abandonné vers 1998 puis relancé vers 2006, il a donné le R-37M, en service depuis 2019, dont la portée atteindrait 300 à 400 km à plus de Mach 5. Des MiG-31 l''ont employé contre l''aviation ukrainienne à partir de 2022.', 'The R-37, NATO name AA-13 Axehead, was developed from the MiG-31''s R-33. It is meant to bring down tankers and radar aircraft while keeping the launching fighter out of reach of their escorts. It combines inertial navigation with active radar homing.

Designed in the early 1980s, dropped around 1998 and revived around 2006, it led to the R-37M, in service since 2019, with a reported range of 300 to 400 km at more than Mach 5. MiG-31s have used it against Ukrainian aircraft since 2022.', 'https://en.wikipedia.org/wiki/R-37_(missile)', '/assets/weapons/r-37.jpg?v=3095893b', 'Nickel nitride', 'CC0', 'https://commons.wikimedia.org/wiki/File:Army-2020-293.JPG', 1280, 884),
  ('R-3R', 'RUS', NULL, 'Version du K-13 à guidage radar semi-actif pour la haute altitude', 'Semi-active radar-guided version of the K-13 for high-altitude use', 'air-air', 'Vympel', 1967, 93, 8, 127, NULL, 'Le R-3R, AA-2B puis AA-2D pour l''OTAN selon les versions, est la variante à guidage radar semi-actif du K-13 : le radar de l''avion tireur éclaire la cible et le missile se dirige sur l''écho. Les travaux ont commencé en 1962 pour obtenir une arme utilisable à haute altitude, à la manière de l''AIM-9C de la marine américaine.

Les premiers tirs datent de 1963, mais la mise au point fut plus longue que celle des versions à infrarouge. Le missile n''entra en service qu''en 1967, avec le radar RP-22S qui lui était nécessaire, sur le MiG-21S puis sur les variantes suivantes du MiG-21.', 'The R-3R, known to NATO as the AA-2B and later AA-2D depending on the version, is the semi-active radar homing variant of the K-13: the launch aircraft''s radar illuminates the target and the missile homes on the echo. Work began in 1962 on a weapon usable at high altitude, similar to the US Navy''s AIM-9C.

First launches took place in 1963, but development took longer than for the infrared versions. The missile entered service only in 1967, together with the RP-22S radar it required, on the MiG-21S and then on later MiG-21 variants.', 'https://en.wikipedia.org/wiki/K-13_(missile)', '/assets/weapons/r-3r.jpg?v=918eceb0', 'Billyhill', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:R-60_R-3_Cutaway.JPG', 1280, 320),
  ('R-3S', 'RUS', NULL, 'Missile air-air à courte portée à guidage infrarouge, copie du Sidewinder', 'Short-range infrared air-to-air missile copied from the Sidewinder', 'air-air', 'Vympel', 1962, 75, 7, 127, NULL, 'En 1958, au-dessus du détroit de Taïwan, un Sidewinder américain se ficha sans exploser dans un MiG-17 chinois. Les Soviétiques obtinrent un exemplaire et le copièrent. Le R-3S, ou K-13A, entré en service en 1962, fut la première version produite en grande série. Il suit la chaleur de sa cible et exige environ un kilomètre de distance minimale.

Connu à l''OTAN sous le nom d''AA-2A « Atoll », il a été largement exporté et copié en Chine sous le nom de PL-2. Il a servi au Vietnam, dans la guerre indo-pakistanaise de 1971, en 1973 au Moyen-Orient et entre l''Iran et l''Irak.', 'In 1958, over the Taiwan Strait, an American Sidewinder lodged in a Chinese MiG-17 without exploding. The Soviets obtained an example and copied it. The R-3S, or K-13A, in service from 1962, was the first version built in large numbers. It follows the heat of its target and needs a minimum distance of about one kilometre.

Called AA-2A "Atoll" by NATO, it was widely exported and copied in China as the PL-2. The K-13 family saw action over Vietnam, in the 1971 Indo-Pakistani war, in the Middle East in 1973 and between Iran and Iraq.', 'https://en.wikipedia.org/wiki/K-13_(missile)', '/assets/weapons/r-3s.jpg?v=0cad78f4', 'cliff1066', 'CC BY 2.0', 'https://commons.wikimedia.org/wiki/File:K-13_(AA-2_%27Atoll%27).jpg', 1242, 606),
  ('R-4', 'RUS', NULL, 'Missile air-air lourd soviétique de l''intercepteur Tu-128', 'Heavy Soviet air-to-air missile of the Tu-128 interceptor', 'air-air', 'Bisnovat', 1963, 492.5, 25, 310, NULL, 'Développé à partir de 1959 sous la désignation K-80, le R-4 forme avec le radar Smertch l''armement unique de l''intercepteur Tu-128. Il entre en service vers 1963 en deux versions, l''une à guidage radar semi-actif, l''autre infrarouge, que la doctrine soviétique faisait tirer par paire pour augmenter les chances de coup au but.

Il pouvait partir jusqu''à 8 km sous la cible, atout précieux pour un avion qui montait lentement. Modernisé en 1973, il reste en service jusqu''en 1990.', 'Developed from 1959 as the K-80, the R-4 and the Smerch radar formed the sole armament of the Tu-128 interceptor. It entered service around 1963 in two versions, one with semi-active radar homing and the other infrared, which Soviet doctrine had fired in pairs to improve the chance of a hit.

It could be launched from as much as 8 km below the target, a valuable asset for a slow-climbing aircraft. Upgraded in 1973, it stayed in service until 1990.', 'https://en.wikipedia.org/wiki/R-4_(missile)', '/assets/weapons/r-4.jpg?v=68fb762b', 'Alf van Beem', 'Public domain', 'https://commons.wikimedia.org/wiki/File:Tupolev_Tu-128_at_Central_Air_Force_Museum_Monino_pic2.JPG', 1280, 450),
  ('R-40R', 'RUS', NULL, 'Missile air-air soviétique à longue portée, guidage radar semi-actif', 'Soviet long-range air-to-air missile, semi-active radar guidance', 'air-air', 'Vympel', 1970, 475, 80, 310, NULL, 'Le R-40, AA-6 Acrid pour l''OTAN, fut conçu à partir de 1962 par le bureau Bisnovat pour armer l''intercepteur MiG-25, destiné à contrer le bombardier américain XB-70. La version R-40R se guide sur l''écho du radar de l''avion tireur et peut attaquer une cible sous tous les angles.

C''est l''un des plus gros missiles air-air produits en série, avec de grandes gouvernes pour manœuvrer en haute altitude. La défense aérienne soviétique prévoyait de le tirer par paire avec la version infrarouge. L''Irak l''a employé au combat : en 1991, un MiG-25 abattit un F/A-18 américain avec un R-40.', 'The R-40, AA-6 Acrid to NATO, was developed from 1962 by the Bisnovat bureau to arm the MiG-25 interceptor, which was meant to counter the American XB-70 bomber. The R-40R version homes on the echo of the launching aircraft''s radar and can attack a target from any aspect.

It is one of the largest production air-to-air missiles, with big control fins for manoeuvring at high altitude. Soviet air defence procedure was to fire it as a pair with the infrared version. Iraq used it in combat: in 1991 a MiG-25 shot down an American F/A-18 with an R-40.', 'https://en.wikipedia.org/wiki/R-40_(missile)', NULL, NULL, NULL, NULL, NULL, NULL),
  ('R-40T', 'RUS', NULL, 'Missile air-air soviétique à longue portée, guidage infrarouge', 'Soviet long-range air-to-air missile, infrared guidance', 'air-air', 'Vympel', 1970, 475, NULL, 310, NULL, 'Le R-40T est la version à guidage infrarouge du missile soviétique R-40, AA-6 Acrid pour l''OTAN, développé à partir de 1962 pour l''intercepteur MiG-25. Au lieu de suivre un écho radar, il se dirige sur la chaleur dégagée par la cible.

La défense aérienne soviétique prévoyait de tirer les missiles par deux, d''abord le R-40T puis le R-40R à guidage radar, pour éviter que l''autodirecteur infrarouge ne s''accroche à l''autre missile. Après la défection en 1976 d''un pilote avec son MiG-25, Vympel développa des versions améliorées, mieux protégées contre les leurres.', 'The R-40T is the infrared-guided version of the Soviet R-40 missile, AA-6 Acrid to NATO, developed from 1962 for the MiG-25 interceptor. Instead of following a radar echo, it homes on the heat given off by the target.

Soviet air defence procedure was to fire missiles in pairs, first the R-40T and then the radar-guided R-40R, so that the infrared seeker would not lock on to the other missile. After a pilot defected with his MiG-25 in 1976, Vympel developed improved versions with better resistance to countermeasures.', 'https://en.wikipedia.org/wiki/R-40_(missile)', NULL, NULL, NULL, NULL, NULL, NULL),
  ('R-55', 'RUS', NULL, 'Missile air-air à courte portée, évolution du K-5 à autodirecteur', 'Short-range air-to-air missile, a K-5 development with a homing seeker', 'air-air', NULL, 1967, NULL, NULL, NULL, NULL, 'Le R-55, désigné K-55 au stade du projet, modernise le missile K-5 (AA-1 Alkali). Il abandonne le guidage sur faisceau radar, difficile à exploiter pour un pilote seul, au profit des autodirecteurs du K-13, à radar semi-actif ou à infrarouge.

Apparu vers 1967, il est un peu plus lourd que son prédécesseur mais emporte une charge militaire plus petite. Il est resté en service jusque vers 1977, probablement retiré avec les derniers intercepteurs Su-9.', 'The R-55, known as K-55 during development, updated the K-5 missile (AA-1 Alkali). It dropped beam-riding guidance, hard to use for a lone pilot, in favour of the semi-active radar or infrared seekers of the K-13.

Appearing around 1967, it is slightly heavier than its predecessor but carries a smaller warhead. It stayed in service until about 1977, probably retired along with the last Su-9 interceptors.', 'https://en.wikipedia.org/wiki/K-5_(missile)', NULL, NULL, NULL, NULL, NULL, NULL),
  ('R-60', 'RUS', NULL, 'Missile air-air léger soviétique à courte portée, guidage infrarouge', 'Soviet lightweight short-range infrared air-to-air missile', 'air-air', 'Vympel', 1973, 44, 8, 120, NULL, 'Le R-60, AA-8 « Aphid » pour l''OTAN, est un petit missile air-air soviétique à guidage infrarouge conçu à la fin des années 1960, d''abord pour le MiG-23. Avec 44 kg seulement, il était l''un des plus légers et des plus maniables de son époque, efficace même à très courte distance.

En pratique, sa portée utile est d''environ 4 km. En 1978, des R-60 ont été tirés contre un avion de ligne sud-coréen égaré au-dessus de l''URSS. Il a ensuite combattu au Liban, entre l''Iran et l''Irak, en Angola et, en 1999, dans le ciel indien.', 'The R-60, AA-8 ''Aphid'' to NATO, is a small Soviet infrared air-to-air missile designed in the late 1960s, first for the MiG-23. At only 44 kg, it was one of the lightest and most agile of its time, effective even at very short range.

In practice its useful range is about 4 km. In 1978 R-60s were fired at a South Korean airliner that had strayed over the USSR. It later saw combat over Lebanon, in the Iran-Iraq War, in Angola and, in 1999, over India.', 'https://en.wikipedia.org/wiki/R-60_(missile)', '/assets/weapons/r-60.jpg?v=ddb490ab', 'Vitaly V. Kuzmin', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:R-60_short-range_air-to-air_missile_in_Park_Patriot_01.jpg', 1280, 853),
  ('R-73', 'RUS', NULL, 'Missile air-air à courte portée, guidage infrarouge, très manœuvrant', 'Highly agile short-range infrared air-to-air missile', 'air-air', 'Vympel', 1984, 105, 30, 165, NULL, 'Le R-73 a été conçu par le bureau Vympel pour remplacer le R-60 sur les chasseurs soviétiques, avec une mise en service en 1984. Son autodirecteur infrarouge refroidi peut accrocher une cible située loin de l''axe de l''avion, et le pilote la désigne en la regardant grâce à un viseur de casque.

Après la réunification allemande, l''examen des stocks est-allemands montra que les Occidentaux l''avaient sous-estimé face à leurs Sidewinder, ce qui relança leurs propres programmes. Il a été employé au combat, notamment par des appareils éthiopiens et érythréens, et l''Ukraine l''a adapté au tir depuis le sol ou depuis des drones navals.', 'The R-73 was designed by the Vympel bureau to replace the R-60 on Soviet fighters and entered service in 1984. Its cooled infrared seeker can lock on to a target far off the aircraft''s nose, and the pilot designates it by looking at it through a helmet-mounted sight.

After German reunification, examination of East German stocks showed that the West had underrated it compared with its own Sidewinder, which spurred new programmes. It has been used in combat, notably by Ethiopian and Eritrean aircraft, and Ukraine has adapted it for launch from the ground and from naval drones.', 'https://en.wikipedia.org/wiki/R-73_(missile)', '/assets/weapons/r-73.jpg?v=e6578617', 'Vitaly V. Kuzmin', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:R-73_short-range_air-to-air_missile_in_Park_Patriot_01.jpg', 1280, 715),
  ('R-74', 'RUS', NULL, 'Version améliorée du R-73, à plus longue portée', 'Improved, longer-ranged version of the R-73', 'air-air', 'Vympel', NULL, NULL, 40, 165, NULL, 'Le R-74 est l''évolution du missile à courte portée R-73. Son autodirecteur infrarouge couvre un angle plus large, jusqu''à 60 degrés de part et d''autre de l''axe, contre 40 pour le modèle d''origine, et sa portée atteint environ 40 km dans la version d''exportation RVV-MD.

La famille s''est poursuivie avec le R-74M, à électronique numérique reprogrammable, puis le R-74M2, à ailettes réduites pour tenir dans les soutes du Su-57 et mieux résistant aux contre-mesures. Ce dernier, qui vise à égaler les missiles occidentaux récents comme l''AIM-9X, a achevé ses essais en 2019.', 'The R-74 is a development of the R-73 short-range missile. Its infrared seeker covers a wider angle, up to 60 degrees either side of the axis, compared with 40 for the original, and range reaches about 40 km in the RVV-MD export version.

The family continued with the R-74M, with reprogrammable digital electronics, and then the R-74M2, with smaller fins to fit inside the Su-57''s bays and better resistance to countermeasures. The latter, meant to match recent Western missiles such as the AIM-9X, completed trials in 2019.', 'https://en.wikipedia.org/wiki/R-73_(missile)', '/assets/weapons/r-74.jpg?v=a2c03072', 'Mike1979 Russia', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:RVV-MD_Army-2022_2022-08-20_2339_%D0%BA%D0%BE%D0%BF%D0%B8%D1%8F.jpg', 1280, 384),
  ('R-77', 'RUS', NULL, 'Missile air-air soviétique puis russe à guidage radar actif', 'Soviet then Russian active radar homing air-to-air missile', 'air-air', 'Vympel', 1994, 175, 80, 200, NULL, 'Le R-77 est un missile air-air à longue allonge, au-delà de la portée visuelle, pendant de l''AIM-120 américain. Après un vol guidé par sa centrale inertielle, avec des mises à jour transmises par le chasseur, son propre radar prend le relais près de la cible. Le pilote peut alors se dégager.

Lancé en 1982, le programme a été très long, ralenti par la disparition de l''Union soviétique puis par le manque de crédits. C''est surtout la version d''exportation RVV-AE qui a été vendue, notamment à l''Inde et à la Chine. L''aviation russe a mis en service le R-77-1, de portée accrue, en 2015.', 'The R-77 is a beyond-visual-range air-to-air missile, the counterpart of the American AIM-120. After flying on its inertial system, with updates sent by the fighter, its own radar takes over near the target, leaving the pilot free to break away.

Started in 1982, the programme was very protracted, slowed by the collapse of the Soviet Union and then by lack of funds. It was mainly the export version, RVV-AE, that was sold, notably to India and China. The Russian air force brought the longer-ranged R-77-1 into service in 2015.', 'https://en.wikipedia.org/wiki/R-77', '/assets/weapons/r-77.jpg?v=912199ed', 'Allocer', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Vympel-R-77-maks2009.jpg', 1280, 973),
  ('R-8', 'RUS', NULL, 'Missile air-air soviétique pour avions intercepteurs', 'Soviet air-to-air missile for interceptor aircraft', 'air-air', NULL, NULL, NULL, NULL, NULL, NULL, 'Le R-8, désigné K-8 pendant son étude et AA-3 Anab par l''OTAN, est un missile air-air soviétique de moyenne portée destiné aux intercepteurs. Son développement a commencé en 1955.

Comme la plupart des missiles soviétiques, il existait avec un autodirecteur infrarouge ou radar semi-actif, ce dernier exigeant que l''avion éclaire la cible avec son radar. La première version était associée au radar du Su-11. Ses évolutions ont conduit au R-98, resté en service jusque dans les années 1980.', 'The R-8, called K-8 during development and AA-3 Anab by NATO, is a Soviet medium-range air-to-air missile built for interceptors. Its development began in 1955.

Like most Soviet missiles, it came with either an infrared or a semi-active radar seeker, the latter requiring the launch aircraft to illuminate the target with its radar. The first version was matched to the radar of the Su-11. Its successive upgrades led to the R-98, which stayed in service into the 1980s.', 'https://en.wikipedia.org/wiki/K-8_(missile)', NULL, NULL, NULL, NULL, NULL, NULL),
  ('R-98', 'RUS', NULL, 'Version améliorée à plus longue portée du missile soviétique R-8', 'Improved, longer-range version of the Soviet R-8 missile', 'air-air', NULL, 1965, 292, 23, 280, NULL, 'Le R-98, désigné R-8M2 à l''origine, est l''aboutissement du missile air-air soviétique R-8. Apparu en 1965, il offre une portée accrue et de meilleurs autodirecteurs, infrarouge ou radar semi-actif, adaptés aux intercepteurs Su-15 et Yak-28P.

Sa dernière version, le R-98M1, introduite à partir de 1973, résiste mieux aux contre-mesures. Il a été retiré avec les derniers Su-15. Le 1er septembre 1983, un missile de cette famille tiré par un Su-15 a abattu le vol civil Korean Air Lines 007.', 'The R-98, originally designated R-8M2, is the culmination of the Soviet R-8 air-to-air missile. Introduced in 1965, it offers more range and better seekers, infrared or semi-active radar, matched to the Su-15 and Yak-28P interceptors.

Its last version, the R-98M1, introduced from 1973, was better able to resist countermeasures. It was withdrawn with the last Su-15s. On 1 September 1983, a missile of this family fired by a Su-15 brought down the Korean Air Lines civil Flight 007.', 'https://en.wikipedia.org/wiki/K-8_(missile)', '/assets/weapons/r-98.jpg?v=a42c8130', 'George Chernilevsky', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Sukhoi_SU-15TM_2008_G2.jpg', 1280, 360),
  ('R-Darter', 'ZAF', NULL, 'Missile air-air sud-africain à autodirecteur radar actif', 'South African active radar-guided air-to-air missile', 'air-air', 'Kentron', 1995, 118, 80, 160, NULL, 'Le R-Darter est un missile sud-africain de combat au-delà de la portée visuelle, conçu par Kentron, devenu Denel Dynamics. Son autodirecteur radar actif le guide seul en fin de course. Il pèse 118 kg et porte à plus de 80 km.

Le programme a bénéficié d''une coopération avec Israël dans les années 1980, et l''engin ressemble beaucoup au Derby israélien. En service à partir de 1995, il arme les Cheetah C sud-africains et quitte le service avec eux en 2008. Son emploi par l''aviation pakistanaise a été signalé en 2010.', 'The R-Darter is a South African beyond-visual-range missile designed by Kentron, now Denel Dynamics. An active radar seeker lets it home on its own in the final phase. It weighs 118 kg and has a range of more than 80 km.

The programme benefited from cooperation with Israel in the 1980s, and the missile closely resembles the Israeli Derby. In service from 1995, it armed South African Cheetah C fighters and was retired with them in 2008. Use by Pakistan''s air force was reported in 2010.', 'https://en.wikipedia.org/wiki/R-Darter', NULL, NULL, NULL, NULL, NULL, NULL),
  ('RS-2US', 'RUS', NULL, 'Premier type de missile air-air soviétique guidé sur faisceau radar, évolution du K-5', 'Early Soviet beam-riding air-to-air missile, a development of the K-5', 'air-air', NULL, NULL, 83, 6, 200, NULL, 'Le RS-2US, ou K-5M, est une version améliorée du K-5, l''un des premiers missiles air-air soviétiques, que l''OTAN appelle AA-1 Alkali. Il suit le faisceau du radar de l''intercepteur, qui doit donc rester pointé sur la cible jusqu''à l''impact.

Produit à partir de 1959 et adapté au radar du Su-9, il atteint environ 6 km. La difficulté de ce guidage, surtout pour un pilote seul, le destinait essentiellement à l''attaque des bombardiers. La Chine a copié la famille sous le nom de PL-1.', 'The RS-2US, or K-5M, is an improved K-5, one of the first Soviet air-to-air missiles, known to NATO as AA-1 Alkali. It rides the beam of the interceptor''s radar, so the fighter has to keep it pointed at the target until impact.

Built from 1959 and matched to the radar of the Su-9, it reaches about 6 km. The difficulty of this form of guidance, especially for a lone pilot, made it mainly a weapon against bombers. China copied the family as the PL-1.', 'https://en.wikipedia.org/wiki/K-5_(missile)', '/assets/weapons/rs-2us.jpg?v=3b26dc21', 'Vitaly V. Kuzmin', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:AA_missiles_-_Air_Defense_History_Museum.jpg', 1280, 370),
  ('Red Top', 'GBR', NULL, 'Missile air-air britannique à guidage infrarouge', 'British infrared-guided air-to-air missile', 'air-air', 'Hawker Siddeley Dynamics', 1964, 154, 12, 230, NULL, 'Le Red Top, troisième missile air-air britannique mis en service, est d''abord une amélioration du Firestreak. Il en double à peu près la portée, reçoit un autodirecteur plus sensible et une charge plus lourde. Il devait permettre aux intercepteurs d''attaquer les nouveaux bombardiers supersoniques soviétiques, y compris de face dans certaines conditions.

En service de 1964 à 1988, il a équipé la Royal Air Force et l''aéronavale britannique, et a été exporté en Arabie saoudite et au Koweït. Il disparaît avec le retrait des derniers Lightning.', 'Red Top, the third British air-to-air missile to enter service, began as an improvement of the Firestreak. It roughly doubled the range and gained a more sensitive seeker and a heavier warhead. It was meant to let interceptors attack new Soviet supersonic bombers, including head-on under some conditions.

In service from 1964 to 1988, it equipped the Royal Air Force and the Fleet Air Arm and was exported to Saudi Arabia and Kuwait. It went out of service with the retirement of the last Lightnings.', 'https://en.wikipedia.org/wiki/Red_Top_(missile)', '/assets/weapons/red-top.jpg?v=58aa3951', 'Hugh Llewelyn from Keynsham, UK', 'CC BY-SA 2.0', 'https://commons.wikimedia.org/wiki/File:Hawker_Siddeley_Red_Top_(50119286952).jpg', 1280, 464),
  ('Shafrir 2', 'ISR', NULL, 'Missile air-air israélien à courte portée et guidage infrarouge', 'Israeli short-range air-to-air missile with infrared homing', 'air-air', 'Rafael', NULL, 93, NULL, NULL, NULL, 'Le Shafrir 2 est un missile de combat rapproché israélien à guidage infrarouge, deuxième modèle de la famille Shafrir, dont descendent les missiles Python de Rafael. Il se dirige vers la chaleur dégagée par l''avion visé.

Il s''est surtout illustré pendant la guerre du Kippour, en 1973. L''aviation israélienne en aurait alors tiré 176 et détruit 89 appareils égyptiens et syriens, soit environ un tir sur deux, un résultat élevé pour un missile de cette époque.', 'The Shafrir 2 is an Israeli dogfight missile with infrared homing, the second model of the Shafrir family from which Rafael''s Python missiles descend. It steers towards the heat given off by the target aircraft.

It made its name in the 1973 Yom Kippur War. The Israeli Air Force is reported to have fired 176 of them and destroyed 89 Egyptian and Syrian aircraft, about one hit for every two launches, a high figure for a missile of that period.', 'https://en.wikipedia.org/wiki/Python_(missile)', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Skyflash', 'GBR', NULL, 'Missile air-air britannique à guidage radar semi-actif, dérivé du Sparrow', 'British semi-active radar air-to-air missile derived from the Sparrow', 'air-air', 'BAe Dynamics', 1978, 193, 45, 203, NULL, 'Le Skyflash est un dérivé britannique de l''AIM-7 Sparrow américain, lancé au début des années 1970. Sa principale nouveauté est un autodirecteur Marconi dit monopulse inversé, plus précis, moins sensible au brouillage et capable de distinguer les cibles volant bas. L''avion tireur doit éclairer la cible au radar. Entré en service en 1978 sur les Phantom britanniques, il a ensuite armé le Tornado, ainsi que le Viggen suédois sous le nom de Rb 71. L''AMRAAM, qui permet de tirer et de dégager, l''a remplacé ; il est retiré en 2006.', 'The Skyflash is a British derivative of the American AIM-7 Sparrow, launched in the early 1970s. Its main innovation is a Marconi inverse monopulse seeker, more accurate, harder to jam and able to pick out low-flying targets. The launching aircraft must illuminate the target with its radar. It entered service in 1978 on British Phantoms, then armed the Tornado, and the Swedish Viggen as the Rb 71. The fire-and-forget AMRAAM replaced it, and it was retired in 2006.', 'https://en.wikipedia.org/wiki/Skyflash', '/assets/weapons/skyflash.jpg?v=8a45d569', 'Geni', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Skyflash_duxford2.jpg', 1280, 373),
  ('TC-1 Tien Chien I', 'TWN', NULL, 'Missile air-air taïwanais à courte portée, guidage infrarouge', 'Taiwanese short-range infrared air-to-air missile', 'air-air', 'NCSIST', 1993, NULL, NULL, NULL, NULL, 'Le Tien Chien I, ou « Épée du ciel », est le premier missile air-air conçu à Taïwan, par l''institut Chung-Shan. Développé au milieu des années 1980 et présenté en 1986, il entra en service dans l''aviation en 1993. Son autodirecteur infrarouge, sensible dans deux bandes, le rend autonome après le tir.

Très proche d''allure de l''AIM-9 Sidewinder américain, il joue le même rôle sur le chasseur national. Il a été décliné en missiles sol-air pour le système Antelope et en version navale.', 'Tien Chien I, or Sky Sword, is the first air-to-air missile designed in Taiwan, by the Chung-Shan institute. Developed in the mid-1980s and shown in 1986, it entered air force service in 1993. Its dual-band infrared seeker makes it autonomous after launch.

Similar in appearance to the American AIM-9 Sidewinder, it plays the same role on the home-built fighter. It was also turned into a surface-to-air missile for the Antelope system and a naval version.', 'https://en.wikipedia.org/wiki/Sky_Sword_I', '/assets/weapons/tc-1-tien-chien-i.jpg?v=594fd0c1', '玄史生', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Tien_Chien_I_Missile_Display_in_Chengkungling_20121006.jpg', 1280, 597),
  ('TC-2 Tien Chien II', 'TWN', NULL, 'Missile air-air taïwanais à guidage radar actif', 'Taiwanese air-to-air missile with active radar homing', 'air-air', 'NCSIST', NULL, 184, NULL, 190, NULL, 'Le Tien Chien II, ou Sky Sword II, est un missile air-air taïwanais au-delà de la portée visuelle, mis au point à partir des années 1990 par l''institut Chung-Shan. Il arme le chasseur national Ching-kuo.

Il combine navigation inertielle, liaison de données à mi-course et radar actif en phase finale, et peut engager plusieurs cibles. La famille comprend une version navale surface-air, le TC-2N, et une version antiradar, le TC-2A. La version TC-2C est annoncée à 100 km de portée.', 'The Tien Chien II, or Sky Sword II, is a Taiwanese beyond-visual-range air-to-air missile developed from the 1990s by the Chung-Shan institute. It arms the domestically built Ching-kuo fighter.

It combines inertial navigation, a mid-course data link and active radar for the final phase, and can engage several targets. The family includes a naval surface-to-air version, the TC-2N, and an anti-radiation version, the TC-2A. The TC-2C version is credited with a range of 100 km.', 'https://en.wikipedia.org/wiki/Sky_Sword_II', '/assets/weapons/tc-2-tien-chien-ii.jpg?v=dc621abb', 'RudolphChen', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:TC-2_Sky_Sword_II.jpg', 1280, 374),
  ('U-Darter', 'ZAF', NULL, 'Missile air-air sud-africain à courte portée, évolution du Darter', 'South African short-range air-to-air missile derived from the Darter', 'air-air', 'Kentron', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('V3B Kukri', 'ZAF', NULL, 'Missile air-air sud-africain à courte portée, désigné par viseur de casque', 'South African short-range air-to-air missile cued by a helmet sight', 'air-air', 'Kentron', NULL, NULL, NULL, NULL, NULL, 'Le V3B Kukri est un missile de combat rapproché sud-africain à guidage infrarouge, mis au point par Kentron. Les travaux commencent en 1975 pour dépasser le domaine de tir limité du V3A, et la production débute en 1979. Le pilote pouvait désigner la cible avec un viseur de casque.

Le V3B apporte un autodirecteur plus sensible au champ élargi, un moteur amélioré et un angle de désignation accru, mais ne s''attaque toujours qu''à une cible vue de l''arrière. Il a équipé les Mirage III et F1 et n''est plus en service.', 'The V3B Kukri is a South African dogfight missile with infrared guidance, developed by Kentron. Work began in 1975 to get beyond the limited firing envelope of the V3A, and production started in 1979. The pilot could designate the target with a helmet sight.

The V3B brought a more sensitive seeker with a wider look angle, an upgraded motor and a larger designation angle, but could still only attack a target from behind. It armed Mirage III and F1 fighters and is no longer in service.', 'https://mail.saairforce.co.za/the-airforce/weapons/66/v3b-kukri', NULL, NULL, NULL, NULL, NULL, NULL),
  ('V3C Darter', 'ZAF', NULL, 'Missile air-air sud-africain à courte portée à guidage infrarouge', 'South African short-range infrared-guided air-to-air missile', 'air-air', NULL, 1990, 89, 10, 157, NULL, 'Le V3C Darter est un missile air-air sud-africain à courte portée, développement local du R550 français doté d''un autodirecteur de conception locale, et très amélioré par rapport au V3B. Relié à un viseur de casque, il permettait au pilote d''accrocher une cible éloignée de l''axe de l''avion. Homologué sur les Mirage III, Mirage F1 et Cheetah, il est entré en service en 1990. Son développement s''est arrêté au profit du U-Darter, plus gros. Il n''est plus en service.', 'The V3C Darter is a South African short-range air-to-air missile, a local development of the French R550 with a locally designed seeker and a great improvement on the V3B. Linked to a helmet-mounted sight, it let the pilot lock on to a target well off the aircraft''s centreline. Cleared on the Mirage III, Mirage F1 and Cheetah, it entered service in 1990. Its development ended in favour of the larger U-Darter. It is no longer in service.', 'https://mail.saairforce.co.za/the-airforce/weapons/67/v3c-darter', NULL, NULL, NULL, NULL, NULL, NULL),
  ('AGM-114 Hellfire', 'USA', NULL, 'Missile air-sol américain antichar, guidage laser ou radar', 'American anti-armour air-to-surface missile, laser or radar guided', 'air-sol', 'Lockheed Martin', 1984, 47, 11, 178, NULL, 'Le Hellfire a été lancé en 1974 pour l''armée de terre américaine, qui cherchait un missile antichar tiré d''hélicoptère. La plupart des versions suivent le reflet d''un laser pointé sur la cible, depuis le tireur ou un autre observateur. La version AGM-114L Longbow, à radar, n''a plus besoin de guidage après le tir.

Entré en service en 1984, il est aussi devenu l''arme des drones armés pour des frappes de précision, notamment contre des chefs de groupes armés. Il a servi depuis la guerre du Golfe et peut également être tiré depuis des véhicules ou des navires.', 'The Hellfire was started in 1974 for the US Army, which wanted a helicopter-launched anti-tank missile. Most versions follow the reflection of a laser aimed at the target by the shooter or another observer. The radar-guided AGM-114L Longbow needs no further guidance after launch.

In service since 1984, it also became the weapon of armed drones for precision strikes, including against leaders of armed groups. It has been used since the Gulf War and can also be fired from vehicles or ships.', 'https://en.wikipedia.org/wiki/AGM-114_Hellfire', '/assets/weapons/agm-114-hellfire.jpg?v=1942e829', 'Hunini', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:AGM-114M_Hellfire_II_missile_(INERT)_mounted_on_JMSDF_SH-60K_(8479)_left_front_low-angle_view_at_Tateyama_Air_Base_July_21,_2024_02.jpg', 1280, 747),
  ('AGM-12 Bullpup', 'USA', NULL, 'Missile air-sol américain radiocommandé par le pilote', 'American air-to-ground missile radio-guided by the pilot', 'air-sol', 'Martin Marietta', 1959, NULL, 19, NULL, NULL, 'Le Bullpup naît en 1953 de l''expérience de Corée, où le bombardement classique échouait contre des cibles ponctuelles comme les ponts. Entré en service en 1959 dans la marine américaine, il est le premier missile air-sol de précision produit en masse.

Le pilote suit des fusées éclairantes à l''arrière de l''engin et le corrige par radio au moyen d''un petit manche, jusqu''à l''impact. Au Viêt Nam, cette contrainte exposait l''avion, et la charge des premières versions s''avéra trop faible, notamment contre le pont de Thanh Hóa en 1965. Le Maverick et les bombes guidées par laser ont pris la relève.', 'The Bullpup grew out of the Korean War, where conventional bombing had failed against point targets such as bridges. Development began in 1953, and it entered US Navy service in 1959 as the first mass-produced precision air-to-ground missile.

The pilot watched flares on the tail and steered it by radio with a small joystick until impact. In Vietnam this exposed the aircraft, and the warhead of the early versions proved too weak, notably against the Thanh Hóa Bridge in 1965. The Maverick and laser-guided bombs took over.', 'https://en.wikipedia.org/wiki/AGM-12_Bullpup', '/assets/weapons/agm-12-bullpup.jpg?v=0102d8c3', 'U.S. Air Force', 'Public domain', 'https://commons.wikimedia.org/wiki/File:AGM-12C_Bullpup-B_missile_on_display_at_NMUSAF.jpg', 1280, 641),
  ('AGM-130', 'USA', NULL, 'Bombe guidée américaine à propulsion-fusée pour frappes à distance', 'American rocket-boosted guided bomb for standoff strikes', 'air-sol', NULL, 1994, 1323, 75, 460, NULL, 'L''AGM-130 est en substance une bombe guidée GBU-15 à laquelle on a ajouté un moteur-fusée, pour tirer de plus loin et exposer moins l''avion aux défenses. Son développement débute en 1984.

Une caméra ou un capteur infrarouge transmet à l''équipage l''image de la cible par liaison de données : l''opérateur peut piloter l''arme, changer d''objectif ou la laisser finir seule. Un guidage par GPS a ensuite été ajouté. En 1999, des F-15E l''emploient contre des batteries antiaériennes en Irak ; la même année, l''arme sert aussi à l''OTAN contre un pont ferroviaire à Grdelica, en Serbie. L''US Air Force, seule utilisatrice, l''a retiré en 2013 après 502 exemplaires.', 'The AGM-130 is essentially a GBU-15 guided bomb with a rocket motor added, to be launched from farther away and expose the aircraft less to defences. Development began in 1984.

A camera or infrared sensor sends the crew a picture of the target over a data link: the operator can steer the weapon, switch targets or let it finish on its own. GPS guidance was added later. In 1999, F-15Es used it against air defence sites in Iraq; the same year NATO also used the weapon against a railway bridge at Grdelica in Serbia. The US Air Force, its only operator, retired it in 2013 after 502 were built.', 'https://en.wikipedia.org/wiki/AGM-130', '/assets/weapons/agm-130.jpg?v=d453fa3b', 'US Air Force', 'Public domain', 'https://commons.wikimedia.org/wiki/File:Agm130_sideview.jpg', 1000, 330),
  ('AGM-176 Griffin', 'USA', NULL, 'Petit missile de précision à faibles dégâts collatéraux', 'Small precision missile designed to limit collateral damage', 'air-sol', 'Raytheon', 2008, 20, 15, 140, NULL, 'Le Griffin est une petite munition de précision de Raytheon, construite à partir d''éléments du Javelin et du Sidewinder AIM-9X. Guidé par laser ou par GPS, il porte une faible charge afin de limiter les dégâts autour de la cible dans les conflits irréguliers.

Il existe en version sans moteur, larguée comme une bombe depuis la rampe d''un avion de transport, et en version propulsée tirée par des drones, des avions, des hélicoptères ou des patrouilleurs. Trois Griffin peuvent remplacer un missile Hellfire sur un drone. Les forces américaines l''ont employé au combat en Afghanistan.', 'The Griffin is a small precision munition from Raytheon, built with components from the Javelin and the AIM-9X Sidewinder. Guided by laser or GPS, it carries a small warhead to limit damage around the target in irregular warfare.

It comes as an unpowered version, dropped like a bomb from the ramp of a transport aircraft, and as a rocket-powered version fired by drones, aircraft, helicopters or patrol ships. Three Griffins can replace one Hellfire missile on a drone. US forces have used it in combat in Afghanistan.', 'https://en.wikipedia.org/wiki/AGM-176_Griffin', '/assets/weapons/agm-176-griffin.jpg?v=5dc05a61', 'DVIDSHUB', 'Public domain', 'https://commons.wikimedia.org/wiki/File:Griffin_Missile_Exercise_(Image_1_of_3)_(13602256573).jpg', 1200, 1000),
  ('AGM-65 Maverick', 'USA', NULL, 'Missile air-sol américain tactique à autoguidage', 'American tactical homing air-to-ground missile', 'air-sol', 'Hughes', 1972, 210, 22, 305, NULL, 'Le Maverick est conçu par Hughes à partir de 1966 pour remplacer le Bullpup, qui obligeait l''avion à rester face à la cible. Ses premières versions verrouillent l''image de l''objectif avant le tir puis s''y dirigent seules ; des variantes ultérieures utilisent l''infrarouge ou le laser. Il vise blindés, défenses antiaériennes, navires ou dépôts.

En service depuis 1972, il connaît le feu au Viêt Nam, puis pendant la guerre du Kippour, le conflit Iran-Irak et la guerre du Golfe. Exporté dans plus de trente pays, c''est le missile guidé de précision le plus produit en Occident.', 'Hughes designed the Maverick from 1966 to replace the Bullpup, which forced the launch aircraft to keep flying towards its target. Early versions lock on to the picture of the target before launch and then home on their own; later variants use infrared or laser guidance. It is used against armour, air defences, ships and depots.

In service since 1972, it saw combat in Vietnam, then in the Yom Kippur, Iran-Iraq and Gulf wars. Exported to more than thirty countries, it is the Western world''s most produced precision-guided missile.', 'https://en.wikipedia.org/wiki/AGM-65_Maverick', '/assets/weapons/agm-65-maverick.jpg?v=8b165e21', 'Rama', 'CC BY-SA 2.0 fr', 'https://commons.wikimedia.org/wiki/File:AGM-65_Maverick_MG_1382.jpg', 1280, 851),
  ('AGM-84E SLAM', 'USA', NULL, 'Missile de croisière américain d''attaque au sol dérivé du Harpoon', 'American land-attack cruise missile derived from the Harpoon', 'air-sol', 'McDonnell Douglas', 1990, 627, 111, 343, NULL, 'Le SLAM est un missile de croisière subsonique que McDonnell Douglas a tiré du missile antinavire Harpoon, pour frapper de jour comme de nuit des cibles fixes et des navires au port. Il associe navigation inertielle, GPS et autodirecteur infrarouge, l''image étant retransmise à un avion qui peut guider la phase finale.

Développé en 48 mois, il est engagé dès la guerre du Golfe : le 18 janvier 1991, des A-6E en tirent contre une centrale hydroélectrique irakienne. Il sert ensuite au-dessus de la Bosnie, avant d''être remplacé en 2000 par le SLAM-ER, à la portée presque doublée.', 'SLAM is a subsonic cruise missile that McDonnell Douglas derived from the Harpoon anti-ship missile, to strike fixed targets and ships in port by day or night. It combines inertial navigation, GPS and an infrared seeker, whose picture is relayed to an aircraft that can guide the final phase.

Developed in 48 months, it saw action in the Gulf War: on 18 January 1991, A-6Es fired it at an Iraqi hydroelectric plant. It was later used over Bosnia before being replaced in 2000 by the SLAM-ER, with nearly twice the range.', 'https://en.wikipedia.org/wiki/AGM-84E_Standoff_Land_Attack_Missile', '/assets/weapons/agm-84e-slam.jpg?v=53600cb1', 'Petty Officer 3rd Class Brian Fleske, U.S. Navy', 'Public domain', 'https://commons.wikimedia.org/wiki/File:Defense.gov_News_Photo_980220-N-0507F-001.jpg', 1280, 433),
  ('AGM-84H/K SLAM-ER', 'USA', NULL, 'Missile de croisière subsonique de précision, dérivé du Harpoon', 'Precision subsonic cruise missile derived from the Harpoon', 'air-sol', 'Boeing', 2000, 675, 270, 343, NULL, 'Le SLAM-ER est un missile de croisière destiné à frapper des cibles terrestres ou navales, fixes ou mobiles, jusqu''à 270 km. Il dérive du SLAM, lui-même issu du missile antinavire Harpoon. Il navigue par inertie et GPS, puis se guide à l''infrarouge ; une liaison de données permet à l''équipage de choisir le point d''impact ou de changer de cible en vol.

Produit par Boeing et opérationnel depuis juin 2000, il a été tiré en Irak et en Afghanistan, puis contre les Houthis en 2025.', 'SLAM-ER is a cruise missile meant to strike fixed or moving targets on land or at sea out to 270 km. It derives from SLAM, itself developed from the Harpoon anti-ship missile. It navigates by inertial guidance and GPS, then homes by infrared, while a data link lets the crew choose the aim point or switch targets in flight.

Built by Boeing and operational since June 2000, it has been fired in Iraq and Afghanistan, and against the Houthis in 2025.', 'https://en.wikipedia.org/wiki/AGM-84H/K_SLAM-ER', '/assets/weapons/agm-84h-k-slam-er.jpg?v=3ac74238', 'U.S. Navy photo by Mass Communication Specialist 3rd Class Jason Kofonow', 'Public domain', 'https://commons.wikimedia.org/wiki/File:AGM-84K_is_attached_to_VP-30_P-8A_at_NAS_Jacksonville_in_2014.JPG', 1280, 329),
  ('AKD-10', 'CHN', NULL, 'Missile antichar chinois lancé depuis les airs', 'Chinese air-launched anti-tank missile', 'air-sol', NULL, NULL, NULL, 7, NULL, NULL, 'L''AKD-10, aussi appelé Blue Arrow 10, est un missile antichar chinois tiré depuis les airs. Ses premières versions se guident sur la tache laser posée sur la cible ; des versions plus récentes pourraient employer un radar à ondes millimétriques.

Ses dimensions et ses performances sont proches de celles de l''AGM-114 Hellfire américain. Il ne faut pas le confondre avec le HJ-10, missile antichar chinois tiré depuis le sol. Une version améliorée, le BA-21, porterait plus loin.', 'The AKD-10, also known as Blue Arrow 10, is a Chinese air-launched anti-tank missile. Early versions home on a laser spot placed on the target, while later versions may use millimetre-wave radar.

In size and performance it is similar to the American AGM-114 Hellfire. It should not be confused with the HJ-10, a Chinese anti-tank missile launched from the ground. An improved version, the BA-21, reportedly reaches farther.', 'https://en.wikipedia.org/wiki/AKD-10', NULL, NULL, NULL, NULL, NULL, NULL),
  ('AKF-088C', 'CHN', NULL, 'Missile de croisière air-sol chinois tiré à distance de sécurité', 'Chinese stand-off air-to-ground cruise missile', 'air-sol', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('AR-1', 'CHN', NULL, 'Missile air-sol léger chinois à guidage laser, conçu pour les drones', 'Light Chinese laser-guided air-to-surface missile designed for drones', 'air-sol', 'CASC', NULL, 45, 8, 180, NULL, 'L''AR-1 est un missile air-sol léger chinois conçu pour armer des drones, notamment le CH-4. Développé au sein de la China Aerospace Science and Technology Corporation, il mesure environ 1,45 m pour 180 mm de diamètre et pèse 45 kg.

Destiné à la lutte antichar, il se dirige vers la tache laser posée sur la cible, qu''il peut accrocher à environ 8 km de distance horizontale. Il peut être tiré depuis une altitude de 5 000 m, ce qui permet au drone de rester à l''écart des armes légères.', 'The AR-1 is a light Chinese air-to-surface missile designed to arm drones, notably the CH-4. Developed within the China Aerospace Science and Technology Corporation, it is about 1.45 m long with a diameter of 180 mm and weighs 45 kg.

Intended for use against armour, it homes on a laser spot placed on the target, which it can lock on to at a horizontal distance of about 8 km. It can be fired from an altitude of 5,000 m, allowing the drone to stay out of reach of small arms.', 'http://www.xinhuanet.com//mil/2015-04/09/c_127673261_2.htm
https://www.uasvision.com/2015/03/23/iraqi-air-force-got-ch-4b-uav-from-china/', NULL, NULL, NULL, NULL, NULL, NULL),
  ('AR-2', 'CHN', NULL, 'Petit missile air-sol chinois pour drones armés', 'Small Chinese air-to-ground missile for armed drones', 'air-sol', NULL, NULL, 20, 8, NULL, NULL, 'L''AR-2 est un petit missile air-sol chinois dévoilé en 2017 et destiné à l''exportation. D''environ 20 kg, avec une charge de 5 kg et une portée annoncée de 8 km, il a été conçu pour les drones armés de la famille CH.

Sa légèreté, moins de la moitié du poids de l''AR-1, permet à un drone d''en emporter davantage pour traiter des objectifs de petite taille. L''Indonésie en a reçu un premier lot en 2021 pour ses drones CH-4.', 'The AR-2 is a small Chinese air-to-ground missile unveiled in 2017 and intended for export. Weighing about 20 kg, with a 5 kg warhead and a stated range of 8 km, it was designed for the CH family of armed drones.

At less than half the weight of the AR-1, it lets a drone carry more missiles to deal with small targets. Indonesia received a first batch in 2021 for its CH-4 drones.', 'https://quwa.org/daily-news/china-unveils-small-precision-guided-missile-ar-2
https://www.janes.com/defence-intelligence-insights/defence-news/indonesia-receives-first-batch-of-chinese-made-ar-2-missiles-for-its-ch-4-uavs', NULL, NULL, NULL, NULL, NULL, NULL),
  ('AR-4', 'CHN', NULL, 'Missile air-sol léger chinois pour drones armés', 'Light Chinese air-to-ground missile for armed drones', 'air-sol', NULL, NULL, 80, 20, NULL, NULL, 'L''AR-4 est un missile air-sol chinois d''environ 80 kg, rattaché à la famille des missiles AR conçus pour armer des drones. Il est destiné aux véhicules fortement blindés et aux ouvrages fortifiés, avec une charge à effet de souffle, de fragmentation et de pénétration.

La portée annoncée est de 20 kilomètres pour un tir depuis 7 000 mètres d''altitude. Il figure parmi les armements indiqués pour le drone TB-001. Les informations publiques restent limitées et son emploi au combat n''est pas documenté.', 'The AR-4 is a Chinese air-to-ground missile weighing about 80 kg, part of the AR family of missiles designed to arm drones. It is intended for use against heavily armoured vehicles and fortified structures, with a blast, fragmentation and penetration warhead.

The stated range is 20 kilometres when launched from an altitude of 7,000 metres. It is listed among the weapons of the TB-001 drone. Public information remains limited and no combat use is documented.', 'https://en.wikipedia.org/wiki/AR-1_(missile)
https://en.wikipedia.org/wiki/Tengden_TB-001', NULL, NULL, NULL, NULL, NULL, NULL),
  ('AS-20', 'FRA', NULL, 'Missile air-sol français radiocommandé à vue par le pilote', 'French air-to-surface missile radio-steered by sight by the pilot', 'air-sol', 'Nord Aviation', 1961, 143, 10, 250, NULL, 'L''AS-20 est un missile air-sol français mis au point à la fin des années 1950 à partir du missile air-air AA.20 de Nord Aviation, avec une charge plus forte et une fusée d''impact. Le pilote le dirige lui-même après le tir : il garde les feux arrière du missile alignés sur la cible et envoie ses corrections par radio à l''aide d''un petit manche.

Environ 8 000 exemplaires ont été construits. Comparable à l''AGM-12 Bullpup américain, il fut l''une des principales armes des Fiat G.91 allemands et italiens avant de céder la place à l''AS-30 en France.', 'The AS-20 is a French air-to-surface missile developed in the late 1950s from Nord Aviation''s AA.20 air-to-air missile, with a larger warhead and an impact fuze. The pilot steers it after launch, keeping the flares at the rear of the missile lined up with the target and sending corrections by radio with a small joystick.

About 8,000 were built. Comparable to the American AGM-12 Bullpup, it was one of the main weapons of German and Italian Fiat G.91s before giving way to the AS-30 in France.', 'https://en.wikipedia.org/wiki/AS-20', NULL, NULL, NULL, NULL, NULL, NULL),
  ('AS-30', 'FRA', NULL, 'Missile air-sol français télécommandé par radio', 'French radio-command guided air-to-surface missile', 'air-sol', 'Nord Aviation', 1960, 520, 11, 340, NULL, 'Construit par Nord Aviation, l''AS-30 est une version agrandie de l''AS-20, destinée aux objectifs importants comme les ponts et les abris fortifiés. Après le tir, le pilote devait suivre le missile des yeux et le corriger avec un petit manche, les ordres passant par radio, tout en continuant de piloter son avion. Ce type de guidage s''est révélé très difficile à employer.

En 1971, des Buccaneer sud-africains ont tiré des AS-30 contre le pétrolier Wafra, échoué, sans parvenir à le couler. La version AS-30L à guidage laser lui a succédé.', 'Built by Nord Aviation, the AS-30 was an enlarged AS-20 intended for high-value targets such as bridges and hardened shelters. After launch, the pilot had to watch the missile and steer it with a small joystick, sending commands by radio while still flying the aircraft. This kind of guidance proved very hard to use.

In 1971, South African Buccaneers fired AS-30s at the stranded tanker Wafra but failed to sink it. The laser-guided AS-30L succeeded it.', 'https://en.wikipedia.org/wiki/AS-30', '/assets/weapons/as-30.jpg?v=ea6166b4', 'Bricetofly', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:AS-30.jpg', 1280, 405),
  ('AS-30L', 'FRA', NULL, 'Missile air-sol français à guidage laser semi-actif', 'French semi-active laser guided air-to-surface missile', 'air-sol', 'Aérospatiale', 1988, 520, 12, 340, NULL, 'L''AS-30L reprend l''AS-30 en remplaçant la télécommande radio par un autodirecteur laser : le missile se dirige seul vers la tache laser posée sur l''objectif, depuis les airs ou le sol. Il permet d''attaquer avec précision, à distance de sécurité, des cibles défendues ou protégées.

L''Irak l''a tiré depuis ses Mirage F1 pendant la guerre contre l''Iran. La France en a lancé environ 60 pendant la guerre du Golfe et la campagne de Bosnie, avec un taux de réussite annoncé de 97 %, puis l''a encore employé en Libye en 2011.', 'The AS-30L is the AS-30 with its radio command guidance replaced by a laser seeker: the missile flies on its own to the laser spot placed on the target from the air or the ground. It allows defended or hardened targets to be attacked accurately from a safer distance.

Iraq fired it from Mirage F1s during the war with Iran. France launched about 60 during the Gulf War and the Bosnian campaign, with a claimed hit rate of 97 per cent, and used it again over Libya in 2011.', 'https://en.wikipedia.org/wiki/AS-30', NULL, NULL, NULL, NULL, NULL, NULL),
  ('AS.11', 'FRA', NULL, 'Version air-sol du missile filoguidé français SS.11', 'Air-to-surface version of the French SS.11 wire-guided missile', 'air-sol', 'Nord Aviation', 1956, 30, 3, 165, NULL, 'L''AS.11 est la version aérienne du missile antichar SS.11 de Nord Aviation. Le tireur le pilote à la main, à l''aide d''un petit manche : des ordres transitent par un fil déroulé derrière le missile, qu''il suit des yeux grâce à des fusées éclairantes. La version air-sol bénéficiait d''une visée stabilisée.

L''armée de l''air l''employa dès la guerre d''Algérie, notamment contre des grottes fortifiées, depuis des bimoteurs Dassault MD 311. Les États-Unis l''adoptèrent sous le nom AGM-22. Sa famille resta en service jusque dans les années 1980.', 'The AS.11 is the air-launched version of Nord Aviation''s SS.11 anti-tank missile. The operator steers it by hand with a small joystick: commands travel along a wire paid out behind the missile, which he follows visually thanks to flares. The air-to-surface version had a stabilised sight.

The French Air Force used it from the Algerian War onwards, notably against fortified caves, from twin-engined Dassault MD 311s. The United States adopted it as the AGM-22. The family stayed in service into the 1980s.', 'https://en.wikipedia.org/wiki/SS.11', '/assets/weapons/as-11.jpg?v=d2f228c0', 'Hugh Llewelyn from Keynsham, UK', 'CC BY-SA 2.0', 'https://commons.wikimedia.org/wiki/File:Aerospatiale_AS11_(50121972776).jpg', 1280, 681),
  ('AS.12', 'FRA', NULL, 'Missile filoguidé français, surtout employé contre les navires', 'French wire-guided missile, mainly used against ships', 'air-sol', 'Nord Aviation', 1960, 76, 7, 180, NULL, 'L''AS.12 est un missile air-surface français conçu par Nord Aviation entre 1955 et 1957, en agrandissant le SS.11 antichar pour gagner en portée et en charge. Il entre en service dans la marine française en 1960.

L''opérateur le dirige à vue jusqu''à la cible au moyen de deux fils qui se déroulent derrière le missile, des feux de queue l''aidant à le suivre. En 1982, des hélicoptères britanniques l''ont tiré aux Malouines, notamment contre le sous-marin argentin Santa Fe.', 'The AS.12 is a French air-to-surface missile designed by Nord Aviation between 1955 and 1957 as a scaled-up SS.11 anti-tank missile, with more range and a heavier warhead. It entered French Navy service in 1960.

The operator steers it by eye to the target through two wires that pay out behind the missile, with tail flares to help follow it. In 1982 British helicopters fired it in the Falklands, notably at the Argentine submarine Santa Fe.', 'https://en.wikipedia.org/wiki/SS.12/AS.12', '/assets/weapons/as-12.jpg?v=03c70f4e', 'Esquilo', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:SS.12.jpg', 1280, 485),
  ('Almas', 'IRN', NULL, 'Missile antiblindé iranien à courte portée pour drones et lanceurs au sol', 'Iranian short-range anti-armour missile for drones and ground launchers', 'air-sol', NULL, NULL, NULL, NULL, NULL, NULL, 'L''Almas est un missile antichar iranien conçu pour frapper les blindés par le dessus. Il existe en version emportée par les drones de la famille Ababil et en version tirée depuis le sol.

En janvier 2021, la presse iranienne a rapporté que des drones Ababil de l''armée avaient tiré des missiles Almas lors d''un exercice dans la province de Semnan. La version sol-sol a été dévoilée en juillet 2021 par les Gardiens de la révolution, avec une portée annoncée de 8 km.', 'The Almas is an Iranian anti-tank missile designed to strike armoured vehicles from above. It exists in a version carried by the Ababil family of drones and in a ground-launched version.

In January 2021, the Iranian press reported that army Ababil drones had fired Almas missiles during an exercise in Semnan province. The ground-launched version was unveiled in July 2021 by the Revolutionary Guard Corps, with a stated range of 8 km.', 'https://www.tehrantimes.com/news/456707/Iran-s-Army-fires-Azarakhsh-missile-in-large-scale-drone-exercise
https://defensemirror.com/news/34007/Iran_Tests_Top_attack_Anti_tank_Munition', NULL, NULL, NULL, NULL, NULL, NULL),
  ('BA-7', 'CHN', NULL, 'Missile air-sol chinois léger guidé par laser', 'Light Chinese laser-guided air-to-surface missile', 'air-sol', NULL, NULL, 47, 7, NULL, NULL, 'Le BA-7, ou Blue Arrow 7, est un missile air-sol chinois à guidage laser proposé à l''exportation, présenté comme une arme antichar. Il pèse environ 47 kg pour une portée maximale de 7 km.

Il est surtout connu comme l''armement des drones de la famille Wing Loong, qui peuvent ainsi surveiller une zone puis frapper eux-mêmes un véhicule ou un petit objectif désigné au laser. Des appareils égyptiens ont été montrés avec ce missile. Les caractéristiques publiées restent approximatives, faute de document officiel.', 'The BA-7, or Blue Arrow 7, is a Chinese laser-guided air-to-surface missile offered for export and described as an anti-tank weapon. It weighs about 47 kg and has a maximum range of 7 km.

It is best known as armament for the Wing Loong family of drones, which can watch an area and then strike a vehicle or small target marked by laser. Egyptian aircraft have been shown carrying it. Published figures remain approximate, as no official document is available.', 'https://www.strategypage.com/htmw/htairw/20120714.aspx
https://www.strategypage.com/htmw/htairfo/20140517.aspx
https://www.oryxspioenkop.com/2021/12/the-middle-easts-game-of-drones-egypts.html', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Barq', 'PAK', NULL, 'Missile air-sol pakistanais guidé par laser pour drones', 'Pakistani laser-guided air-to-surface missile for drones', 'air-sol', 'NESCOM', 2015, 45, 8, 180, NULL, 'Le Barq, ou Burq, c''est-à-dire « foudre », est un missile pakistanais à guidage laser semi-actif conçu par l''organisme NESCOM et produit par le groupe GIDS. Il vise des cibles fixes ou mobiles depuis des appareils à faible capacité d''emport, comme les drones de combat.

Révélé en 2015 lors d''un tir depuis le drone Burraq, il est employé au combat la même année contre des insurgés au Waziristan du Nord. Le modèle initial pèse 45 kg et porte à 8 km ; il a depuis donné naissance à une famille de variantes.', 'The Barq, or Burq, meaning "lightning", is a Pakistani semi-active laser-guided missile designed by the NESCOM organisation and produced by the GIDS group. It engages stationary or moving targets from platforms with a low payload capacity, such as combat drones.

Revealed in 2015 with a launch from the Burraq drone, it was used in combat the same year against insurgents in North Waziristan. The original model weighs 45 kg and reaches 8 km; it has since grown into a family of variants.', 'https://en.wikipedia.org/wiki/Burq', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Brimstone', 'GBR', NULL, 'Missile air-sol britannique à radar millimétrique et guidage laser', 'British air-to-surface missile with millimetre-wave radar and laser guidance', 'air-sol', 'MBDA', 2005, 50, 20, 180, NULL, 'Le Brimstone, produit par MBDA pour la Royal Air Force, a d''abord été conçu contre les formations de blindés : après le tir, son petit radar millimétrique trouve seul la cible, même en mouvement. Trois missiles tiennent sur un seul point d''emport.

Entré en service en 2005 sur Tornado, il a reçu en 2008, d''après l''expérience d''Afghanistan, un second mode de guidage laser qui permet de désigner précisément une cible et de limiter les dommages alentour. Il a été très employé en Afghanistan et en Libye.', 'The Brimstone, produced by MBDA for the Royal Air Force, was first designed against armoured formations: after launch, its small millimetre-wave radar finds the target on its own, even when it is moving. Three missiles fit on a single weapon station.

In service on the Tornado since 2005, it gained in 2008, following experience in Afghanistan, a second laser guidance mode that allows a specific target to be designated and limits damage around it. It was used extensively in Afghanistan and Libya.', 'https://en.wikipedia.org/wiki/Brimstone_(missile)', '/assets/weapons/brimstone.jpg?v=2639bb9c', 'Hugh Llewelyn from Keynsham, UK', 'CC BY-SA 2.0', 'https://commons.wikimedia.org/wiki/File:MBDA_Brimstone_(45372527695).jpg', 1280, 338),
  ('CM-400AKG', 'CHN', NULL, 'Missile air-surface supersonique chinois, contre navires ou radars', 'Chinese supersonic air-launched missile against ships or radars', 'air-sol', 'CASIC', 2012, 910, 240, 400, NULL, 'Le CM-400AKG est un missile à propergol solide dérivé d''une roquette guidée chinoise. Il croise à haute altitude puis plonge sur sa cible à une vitesse annoncée de Mach 4,5 à 5. Selon l''autodirecteur, radar passif, infrarouge ou télévision, il sert contre des radars, des navires ou des objectifs au sol.

Présenté en 2012 et acheté par le Pakistan, il a connu le feu en mai 2025, quand des JF-17 l''ont tiré contre une batterie antiaérienne indienne S-400. Le Pakistan affirme l''avoir détruite, l''Inde dément tout dégât.', 'The CM-400AKG is a solid-fuel missile derived from a Chinese guided rocket. It cruises high and then dives on its target at a claimed Mach 4.5 to 5. Depending on the seeker, passive radar, infrared or television, it is used against radars, ships or ground targets.

Unveiled in 2012 and bought by Pakistan, it saw combat in May 2025, when JF-17s fired it at an Indian S-400 air defence battery. Pakistan says it destroyed it; India denies any damage.', 'https://en.wikipedia.org/wiki/CM-400', NULL, NULL, NULL, NULL, NULL, NULL),
  ('CM-802AKG', 'CHN', NULL, 'Version d''exportation du missile air-sol chinois KD-88', 'Export version of the Chinese KD-88 air-to-surface missile', 'air-sol', 'Hongdu', NULL, NULL, 220, NULL, NULL, 'Le CM-802AKG est la version d''exportation du KD-88, missile air-sol chinois à distance de sécurité construit par Hongdu. Il dérive du missile antinavire aéroporté YJ-83, dont il reprend le corps en remplaçant le radar par un autodirecteur télévisuel ou à imagerie infrarouge, qui permet de viser des objectifs à terre. Par rapport à ses modèles, sa cellule redessinée emporte davantage de carburant et il dispose d''une liaison de données. Sa portée annoncée est de 220 km, contre environ 200 km pour le KD-88.', 'The CM-802AKG is the export version of the KD-88, a Chinese stand-off air-to-surface missile built by Hongdu. It derives from the air-launched YJ-83 anti-ship missile, keeping its body but replacing the radar with a television or imaging infrared seeker that can pick out targets on land. Compared with its predecessors, its redesigned airframe holds more fuel and it has a data link. Its quoted range is 220 km, against about 200 km for the KD-88.', 'https://en.wikipedia.org/wiki/KD-88', NULL, NULL, NULL, NULL, NULL, NULL),
  ('FT-8D', 'CHN', NULL, 'Petit projectile chinois guidé par laser pour drones armés', 'Small Chinese laser-guided projectile for armed drones', 'air-sol', NULL, NULL, NULL, NULL, NULL, NULL, 'La FT-8D est une petite arme chinoise guidée par laser destinée aux drones, que les sources qualifient tantôt de roquette, tantôt de missile. Elle se dirige vers la tache d''un désignateur laser.

Elle figure dans l''armement du drone serbe Pegaz, mis au point par l''Institut technique militaire et construit par Utva, qui peut en emporter deux. La Serbie a par ailleurs acquis auprès de la Chine des drones CH-92A, présentés avec des missiles FT-8 dont le ministère serbe de la Défense annonce la portée à 9 km.', 'The FT-8D is a small Chinese laser-guided weapon for drones, described by sources sometimes as a rocket and sometimes as a missile. It homes on the spot of a laser designator.

It is part of the armament of the Serbian Pegaz drone, developed by the Military Technical Institute and built by Utva, which can carry two. Serbia has also bought CH-92A drones from China, shown with FT-8 missiles for which the Serbian defence ministry quotes a range of 9 km.', 'https://en.wikipedia.org/wiki/Pegaz
https://aviationweek.com/defense/aircraft-propulsion/serbia-reveals-chinese-armed-uav-fleet', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Grom-1', 'YUG', NULL, 'Missile air-sol yougoslave dérivé du Kh-23 soviétique', 'Yugoslav air-to-surface missile derived from the Soviet Kh-23', 'air-sol', NULL, NULL, NULL, NULL, NULL, NULL, 'Le Grom-1 est la version yougoslave du missile tactique soviétique Kh-23, produite sous licence et apparue dans les années 1980. Comme son modèle, il est radiocommandé : après le tir, le pilote le guide vers la cible en lui transmettant des ordres par radio, ce qui l''oblige à garder l''objectif en vue jusqu''à l''impact.

Il était destiné aux avions d''attaque, en particulier au Soko J-22 Orao conçu avec la Roumanie. Une évolution serbe, Grom-B, a ensuite adopté un guidage par télévision.', 'The Grom-1 is the Yugoslav version of the Soviet Kh-23 tactical missile, produced under licence and introduced in the 1980s. Like the original, it is radio commanded: after launch the pilot steers it to the target by radio, which means keeping the objective in sight until impact.

It was meant for attack aircraft, in particular the Soko J-22 Orao designed jointly with Romania. A later Serbian development, the Grom-B, switched to television guidance.', 'https://en.wikipedia.org/wiki/Kh-23_Grom
https://en.wikipedia.org/wiki/Soko_J-22_Orao', NULL, NULL, NULL, NULL, NULL, NULL),
  ('IHA-122', 'TUR', NULL, 'Missile air-sol supersonique turc pour drones', 'Turkish supersonic air-to-surface missile for drones', 'air-sol', 'Roketsan', NULL, NULL, NULL, 122, NULL, 'L''IHA-122 est un missile air-sol supersonique destiné aux drones, produit par la société turque Roketsan. Il dérive de la famille d''engins de 122 mm de ce fabricant, dont la roquette guidée par satellite TRG-122, et reçoit un guidage laser ou un guidage par télévision.

En mars 2025, un Bayraktar TB3 a atteint avec lui une cible flottante à plus de 50 km dès le premier essai, tandis qu''un TB2 la désignait au laser.', 'The IHA-122 is a supersonic air-to-surface missile for drones, produced by the Turkish company Roketsan. It derives from that maker''s family of 122 mm weapons, including the satellite-guided TRG-122 rocket, and is given laser or television guidance.

In March 2025, a Bayraktar TB3 used it to hit a floating target more than 50 km away on its first attempt, while a TB2 marked the target with a laser.', 'https://www.calibredefence.co.uk/defence-in-brief-bayraktar-tb3-test-fires-iha-122-missile/
https://baykartech.com/en/press/bayraktar-tb3-ucav-scores-direct-hit-with-supersonic-missile
https://www.janes.com/defence-intelligence-insights/defence-news/weapons/roketsans-new-iha-122-variants-test-fired-from-akinci-uav', NULL, NULL, NULL, NULL, NULL, NULL),
  ('KD-88', 'CHN', NULL, 'Missile de croisière air-sol chinois guidé par télévision ou infrarouge', 'Chinese air-launched land-attack missile with TV or infrared guidance', 'air-sol', 'Hongdu', 2006, 600, 200, 360, NULL, 'Le KD-88 est un missile chinois d''attaque à distance de sécurité construit par Hongdu. Il reprend la cellule du missile antinavire YJ-83, mais remplace son autodirecteur par une caméra de télévision. Un turboréacteur le propulse à environ Mach 0,85. La version KD-88A utilise l''imagerie infrarouge, utile de nuit, pour l''approche finale.

En service depuis 2006, il peut être tiré par des chasseurs comme par des bombardiers. Il est proposé à l''exportation sous les noms TL-7 et TL-17.', 'The KD-88 is a Chinese stand-off attack missile built by Hongdu. It uses the airframe of the YJ-83 anti-ship missile but replaces its seeker with a television camera. A turbojet drives it at about Mach 0.85. The KD-88A version uses imaging infrared, useful at night, for the final approach.

In service since 2006, it can be launched by fighters and bombers alike. It is offered for export under the names TL-7 and TL-17.', 'https://en.wikipedia.org/wiki/KD-88', '/assets/weapons/kd-88.jpg?v=1979ae1d', '颐园居', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:KD-88A.jpg', 1107, 761),
  ('KUZGUN', 'TUR', NULL, 'Famille turque de munitions guidées modulaires', 'Turkish family of modular guided munitions', 'air-sol', 'TÜBİTAK SAGE', NULL, NULL, NULL, NULL, NULL, 'Kuzgun désigne une famille de munitions conçue par l''institut turc TÜBİTAK SAGE, pouvant être tirée depuis le sol, la mer ou les airs. Elle comprend une version planante, une version à moteur-fusée et une version à turboréacteur.

Toutes naviguent par satellite et par inertie. Pour la phase finale, plusieurs autodirecteurs sont proposés : laser, infrarouge à imagerie ou caméra de jour. Une variante réduite, Bozok, vise spécialement les drones. La version à moteur-fusée a été dévoilée au salon IDEF en 2021.', 'Kuzgun is a family of munitions designed by the Turkish institute TÜBİTAK SAGE that can be launched from land, sea or air. It includes a gliding version, a rocket-powered version and a turbojet-powered version.

All navigate by satellite and inertial guidance. Several seekers are offered for the final phase: laser, imaging infrared or daylight camera. A smaller variant, Bozok, is aimed specifically at drones. The rocket-powered version was unveiled at the IDEF exhibition in 2021.', 'https://en.wikipedia.org/wiki/Kuzgun_(rocket_family)', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Kh-15', 'RUS', NULL, 'Missile aéroporté soviétique à trajectoire balistique, très rapide', 'Very fast Soviet air-launched ballistic missile', 'air-sol', 'MKB Raduga', 1980, 1200, 300, 455, NULL, 'Le Kh-15 est un missile soviétique lancé par bombardier, proche dans son principe de l''AGM-69 américain. Développé par le bureau Raduga à partir du début des années 1970, il est d''abord une arme nucléaire tirée à distance de sécurité, puis reçoit des versions à charge classique.

Après le tir, il grimpe à environ 40 000 mètres puis plonge sur sa cible à près de Mach 5. Son moteur est à propergol solide. Des variantes prévoient un autodirecteur contre les radars ou contre les navires. Entré en service en 1980, son maintien en service était incertain en 2019.', 'The Kh-15 is a Soviet bomber-launched missile, similar in concept to the American AGM-69. Developed by the Raduga bureau from the early 1970s, it was first a stand-off nuclear weapon and later gained conventionally armed versions.

After launch it climbs to about 40,000 metres and then dives onto its target at close to Mach 5. It has a solid-fuel motor. Variants were planned with seekers for use against radars or ships. It entered service in 1980, and by 2019 it was uncertain whether it was still in use.', 'https://en.wikipedia.org/wiki/Kh-15', '/assets/weapons/kh-15.jpg?v=e9162274', 'George Chernilevsky', 'Public domain', 'https://commons.wikimedia.org/wiki/File:AS-16_Kickback_2008_G1.jpg', 1280, 773),
  ('Kh-23', 'RUS', NULL, 'Missile air-sol tactique soviétique radiocommandé', 'Soviet radio-commanded tactical air-to-surface missile', 'air-sol', 'Zvezda', 1973, 287, 10, 275, NULL, 'En 1965, le Nord-Vietnam demanda aux Soviétiques un missile air-sol comparable à l''AGM-12 Bullpup américain. Une première solution, le Kh-66, reprit la cellule d''un missile air-air et suivait le faisceau du radar, ce qui obligeait l''avion à piquer vers la cible. Le Kh-23 lui substitua une radiocommande, permettant le tir en vol horizontal.

Retardé par un problème de fumée qui brouillait la liaison, il entra en service en 1973. Destiné aux petites cibles terrestres ou navales, il fut produit sous licence en Roumanie et en Yougoslavie et ouvrit la voie au Kh-25.', 'In 1965 North Vietnam asked the Soviets for an air-to-surface missile comparable to the American AGM-12 Bullpup. A first answer, the Kh-66, reused an air-to-air missile airframe and rode the radar beam, forcing the aircraft to dive at the target. The Kh-23 replaced this with radio command, allowing launch in level flight.

Delayed by smoke that disrupted the link, it entered service in 1973. Intended for small land or naval targets, it was licence-built in Romania and Yugoslavia and led to the Kh-25.', 'https://en.wikipedia.org/wiki/Kh-23_Grom', '/assets/weapons/kh-23.jpg?v=a40333e5', 'George Chernilevsky', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Sukhoi_Su-17M3_2008_G12.jpg', 1280, 458),
  ('Kh-25ML', 'RUS', NULL, 'Missile air-sol léger soviétique à guidage laser', 'Soviet lightweight laser-guided air-to-surface missile', 'air-sol', 'Zvezda-Strela', 1975, 299, 11, 275, NULL, 'Le Kh-25ML, appelé AS-10 « Karen » par l''OTAN, est un missile air-sol léger soviétique. Il se guide sur la tache laser qui désigne la cible et porte une charge en tandem capable de percer environ un mètre de béton. Zvezda-Strela l''a tiré de la version à guidage laser du Kh-23 puis, vers la fin des années 1970, en a fait un missile modulaire dont on change la tête chercheuse selon la mission.

Des Su-25 soviétiques l''ont utilisé en Afghanistan à partir de 1986 contre des entrées de grottes. Il a ensuite servi en Tchétchénie, en Syrie et en Ukraine.', 'The Kh-25ML, known to NATO as the AS-10 ''Karen'', is a Soviet lightweight air-to-surface missile. It homes on the laser spot that marks the target and carries a tandem warhead able to penetrate about one metre of concrete. Zvezda-Strela derived it from the laser-guided version of the Kh-23 and, by the late 1970s, turned it into a modular missile whose seeker head can be changed to suit the mission.

Soviet Su-25s used it in Afghanistan from 1986 against cave entrances. It later saw action in Chechnya, Syria and Ukraine.', 'https://en.wikipedia.org/wiki/Kh-25', '/assets/weapons/kh-25ml.jpg?v=6fd1f9e1', 'Vitaly V. Kuzmin', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Kh-25ML_air-to-surface_missile_in_Park_Patriot_01.jpg', 1280, 854),
  ('Kh-29L', 'RUS', NULL, 'Missile air-sol soviétique à guidage laser semi-actif', 'Soviet air-to-surface missile with semi-active laser guidance', 'air-sol', 'Vympel', 1980, 660, 10, 380, NULL, 'Le Kh-29L, que l''OTAN appelle AS-14 Kedge, est un missile air-sol soviétique à charge lourde. Étudié à la fin des années 1970 par le bureau Molniya puis repris par Vympel, il entre en service en 1980.

Cette version se dirige vers la tache d''un faisceau laser pointé sur l''objectif. Sa charge d''environ 320 kg vise des cibles solides : ponts, dépôts, abris d''avions, pistes en béton, voire des navires. Sa portée reste courte, de l''ordre de 8 à 10 km. Largement exporté, il a été employé par des Su-24 et des Su-34 russes en Syrie en 2015.', 'The Kh-29L, known to NATO as AS-14 Kedge, is a Soviet air-to-surface missile with a heavy warhead. Designed in the late 1970s by the Molniya bureau and then taken over by Vympel, it entered service in 1980.

This version homes on the spot of a laser beam aimed at the target. Its warhead of about 320 kg is meant for sturdy objectives: bridges, depots, aircraft shelters, concrete runways and even ships. Its range is short, around 8 to 10 km. Widely exported, it was used by Russian Su-24s and Su-34s in Syria in 2015.', 'https://en.wikipedia.org/wiki/Kh-29', '/assets/weapons/kh-29l.jpg?v=da29b4cd', 'KGyST', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Kh-29L_(1).jpg', 1280, 794),
  ('Kh-29T', 'RUS', NULL, 'Missile air-sol soviétique à autoguidage par télévision', 'Soviet air-to-surface missile with television homing', 'air-sol', 'Vympel', 1980, 685, 12, 380, NULL, 'Le Kh-29T est la version à guidage télévisuel du missile air-sol soviétique Kh-29, appelé AS-14 Kedge par l''OTAN. Le pilote désigne sur l''image un objet bien contrasté, puis le missile s''y dirige seul, ce qui libère l''avion après le tir. Son autodirecteur provient du Kh-59.

En service à partir de 1980, il emporte une charge d''environ 320 kg contre des ponts, des dépôts, des abris bétonnés ou des navires. La portée est d''environ 12 km ; une variante allongée, le Kh-29TE, atteint 30 km. Le missile a été largement exporté, notamment en Chine et en Inde.', 'The Kh-29T is the television-guided version of the Soviet Kh-29 air-to-surface missile, called AS-14 Kedge by NATO. The pilot picks out a well-contrasted object on the screen and the missile then homes on it by itself, leaving the aircraft free after launch. Its seeker comes from the Kh-59.

In service from 1980, it carries a warhead of about 320 kg against bridges, depots, hardened shelters or ships. Range is about 12 km; a long-range variant, the Kh-29TE, reaches 30 km. The missile has been widely exported, notably to China and India.', 'https://en.wikipedia.org/wiki/Kh-29', '/assets/weapons/kh-29t.jpg?v=5ed48580', 'Vitaly V. Kuzmin', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Air-to-surface_guided_missile_Kh-29.jpg', 1280, 858),
  ('Kh-38', 'RUS', NULL, 'Famille russe de missiles air-sol à guidages interchangeables', 'Russian family of air-to-surface missiles with interchangeable seekers', 'air-sol', 'Tactical Missiles Corporation', 2012, 520, 70, 310, NULL, 'Le Kh-38 est une famille de missiles tirés à distance de sécurité, destinée à succéder aux Kh-25 et Kh-29. Une structure commune reçoit différents guidages, laser, radar actif, infrarouge ou satellite, et plusieurs types de charges. La version à guidage laser atteint environ 70 km.

Présenté au salon de Moscou en 2007 et tiré pour la première fois en 2010 depuis un Su-34, il a connu son baptême du feu en Syrie puis a servi en Ukraine. Il sert aussi de base aux bombes planantes Kh-36.', 'The Kh-38 is a family of stand-off missiles meant to succeed the Kh-25 and Kh-29. A common airframe takes different seekers, laser, active radar, infrared or satellite, and several kinds of warhead. The laser-guided version reaches about 70 km.

Shown at the Moscow air show in 2007 and first fired from a Su-34 in 2010, it first saw combat in Syria and has since been used in Ukraine. It also forms the basis of the Kh-36 glide bombs.', 'https://en.wikipedia.org/wiki/Kh-38', '/assets/weapons/kh-38.jpg?v=1e62e79f', 'Nickel nitride', 'CC0', 'https://commons.wikimedia.org/wiki/File:Army-2020-218.JPG', 1280, 489),
  ('Kh-47M2 Kinzhal', 'RUS', NULL, 'Missile balistique russe lancé par avion', 'Russian air-launched ballistic missile', 'air-sol', NULL, 2017, 4300, 480, NULL, NULL, 'Le Kinzhal (« poignard »), AS-24 Killjoy pour l''OTAN, est un missile balistique lancé par avion, qui reprend la conception du missile sol-sol Iskander. Il peut porter une charge conventionnelle ou nucléaire et atteindrait Mach 10.

Entré en service fin 2017 et présenté en 2018, il a été employé contre l''Ukraine dès mars 2022. Sa vitesse le rend difficile à intercepter, mais une batterie Patriot en a abattu un au-dessus de Kyiv en mai 2023. Des analystes contestent son caractère réellement hypersonique, faute de manœuvrer comme tel.', 'The Kinzhal ("dagger"), NATO name AS-24 Killjoy, is an air-launched ballistic missile that shares its design with the ground-launched Iskander. It can carry a conventional or nuclear warhead and reportedly reaches Mach 10.

In service since late 2017 and unveiled in 2018, it was used against Ukraine from March 2022. Its speed makes it hard to intercept, but a Patriot battery shot one down over Kyiv in May 2023. Some analysts question whether it is truly hypersonic, since it does not manoeuvre like a hypersonic weapon.', 'https://en.wikipedia.org/wiki/Kh-47M2_Kinzhal', '/assets/weapons/kh-47m2-kinzhal.jpg?v=516f109f', 'Boevaya mashina', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Kh-47M2_Kinzhal_Army-2022.jpg', 756, 256),
  ('Kh-59', 'RUS', NULL, 'Missile de croisière air-sol russe guidé par télévision en fin de course', 'Russian air-launched cruise missile with terminal television guidance', 'air-sol', 'MKB Raduga', 1980, 930, 115, 380, NULL, 'Le Kh-59 Ovod, AS-13 « Kingbolt » pour l''OTAN, a été développé par le bureau Raduga dans les années 1970 comme arme de précision tirée à distance. Il rejoint la zone de l''objectif par navigation inertielle, puis un opérateur à bord repère la cible sur l''image transmise par le missile et l''y verrouille.

La version Kh-59M reçoit un turboréacteur et une charge plus lourde, et la Kh-59MK vise les navires grâce à un radar. Livré notamment à la Chine, le Kh-59 a été employé par la Russie contre l''Ukraine à partir de 2022.', 'The Kh-59 Ovod, AS-13 ''Kingbolt'' to NATO, was developed by the Raduga design bureau in the 1970s as a stand-off precision weapon. It reaches the target area by inertial navigation, then an operator on board identifies the target on the image sent back by the missile and locks onto it.

The Kh-59M version gained a turbojet and a larger warhead, and the Kh-59MK attacks ships using radar. Supplied to China among others, the Kh-59 has been used by Russia against Ukraine since 2022.', 'https://en.wikipedia.org/wiki/Kh-59', '/assets/weapons/kh-59.jpg?v=a581ae19', 'Xchgall', 'CC0', 'https://commons.wikimedia.org/wiki/File:%D0%A5-59%D0%9C%D0%AD.JPG', 1280, 818),
  ('Mikholit', 'ISR', NULL, 'Petite munition guidée israélienne larguée par drone', 'Small Israeli guided munition released from drones', 'air-sol', 'Israel Aerospace Industries', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://osmp.ngo/model/mikholit/', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Mokopa', 'ZAF', NULL, 'Missile antichar sud-africain guidé par laser', 'South African laser-guided anti-armour missile', 'air-sol', 'Denel', NULL, 49.8, 10, 178, NULL, 'Le Mokopa, ou ZT-6, a été lancé en novembre 1996 par Denel parce qu''un embargo américain empêchait l''Afrique du Sud d''acheter le missile Hellfire. Destiné à l''hélicoptère Rooivalk, il suit la tache d''un désignateur laser et peut accrocher sa cible avant ou après le tir, ce qui réduit l''exposition du tireur. Sa portée de 10 km dépassait celle de la plupart de ses concurrents.

Les premiers tirs aériens datent de 1999. Faute de budget, l''armée de l''air sud-africaine a suspendu son intégration ; l''Algérie l''a commandé pour ses hélicoptères navals.', 'Mokopa, or ZT-6, was launched by Denel in November 1996 because an American embargo prevented South Africa from buying the Hellfire. Intended for the Rooivalk helicopter, it follows a laser designator''s spot and can lock on before or after launch, which reduces the shooter''s exposure. Its 10 km range exceeded that of most competitors.

Air firings began in 1999. For budget reasons the South African Air Force suspended integration; Algeria ordered it for its naval helicopters.', 'https://en.wikipedia.org/wiki/Mokopa', '/assets/weapons/mokopa.jpg?v=2a66b91a', 'KIZILSUNGUR at Turkish Wikipedia', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Ingwe_mokopa_umkhonto.JPG', 1280, 311),
  ('Nord SS.10', 'FRA', NULL, 'Missile antichar français filoguidé', 'French wire-guided anti-tank missile', 'air-sol', 'Nord Aviation', 1955, 15, 1.6, 165, NULL, 'Le SS.10, conçu par l''ingénieur Jean Bastien-Thiry, est l''un des premiers missiles antichars. Son étude part en 1948 du missile allemand X-7. Il entre en service dans l''armée française en 1955 : une arme légère et peu coûteuse, reliée au tireur par des fils.

L''opérateur le pilote à la main jusqu''à la cible, ce qui demande beaucoup d''adresse et de concentration. Environ 30 000 exemplaires sont construits jusqu''en 1962. Israël et les États-Unis l''ont aussi utilisé, avant de le remplacer par des modèles plus récents.', 'The SS.10, designed by the engineer Jean Bastien-Thiry, was one of the first anti-tank missiles. Work began in 1948 from the German X-7 missile. It entered French Army service in 1955 as a light, cheap weapon linked to its operator by wires.

The operator steered it by hand all the way to the target, which took considerable skill and concentration. About 30,000 were built up to 1962. Israel and the United States also used it before replacing it with newer designs.', 'https://en.wikipedia.org/wiki/SS.10', '/assets/weapons/nord-ss-10.jpg?v=e4b6aa9c', 'Mattias Billemyr / Marinmuseum (Swedish Naval Museum)', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Nord_SS.10_Swedish_Navy_001.png', 1280, 917),
  ('Popeye', 'ISR', NULL, 'Missile air-sol israélien lourd guidé par image télévisée ou infrarouge', 'Heavy Israeli air-to-surface missile with TV or infrared image guidance', 'air-sol', 'Rafael', 1985, 1360, 80, 533, NULL, 'Le Popeye a été conçu par la société israélienne Rafael pour frapper avec précision, à distance, des objectifs importants. Entré en service en 1985, il vole grâce à un moteur-fusée et navigue par inertie ; une liaison de données permet à l''équipage de suivre l''image d''une caméra, télévision ou infrarouge, et de le diriger jusqu''au but.

L''US Air Force l''adopta en 1988 sous la désignation AGM-142 Have Nap pour ses B-52, qui l''employèrent contre la Yougoslavie lors de l''opération Allied Force. Une version allégée, Popeye 2, a suivi.', 'The Popeye was designed by the Israeli company Rafael for precision stand-off strikes on important targets. In service from 1985, it is rocket powered and navigates inertially; a data link lets the crew watch the picture from a television or infrared camera and steer it to the aim point.

The US Air Force adopted it in 1988 as the AGM-142 Have Nap for its B-52s, which used it against Yugoslavia during Operation Allied Force. A lighter version, Popeye 2, followed.', 'https://www.designation-systems.net/dusrm/m-142.html
https://en.wikipedia.org/wiki/Popeye_(missile)
https://www.flightglobal.com/combat-debut-for-have-nap-missile/26190.article', '/assets/weapons/popeye.jpg?v=197fa3d2', 'US Air Force', 'Public domain', 'https://commons.wikimedia.org/wiki/File:AGM-142_Raptor.jpg', 1000, 263),
  ('Rampage', 'ISR', NULL, 'Missile air-sol supersonique israélien à longue distance', 'Israeli supersonic stand-off air-to-surface missile', 'air-sol', 'Israel Military Industries', NULL, 570, 250, 306, NULL, 'Le Rampage dérive de la roquette d''artillerie israélienne EXTRA, adaptée au tir depuis un avion par Israel Military Industries et Israel Aerospace Industries. Propulsé par un moteur-fusée et guidé par inertie et satellite, avec une liaison de données, il frappe des objectifs de valeur, comme des radars, des centres de communication, des dépôts d''armes ou des bases aériennes, depuis environ 150 à 250 km.

Dévoilé en 2018, il aurait été employé pour la première fois en Syrie en 2019. L''Inde l''a adopté après 2020 et l''a utilisé contre le Pakistan en 2025.', 'Rampage is derived from the Israeli EXTRA artillery rocket, adapted for air launch by Israel Military Industries and Israel Aerospace Industries. Rocket powered and guided by inertial and satellite navigation with a data link, it strikes high-value targets such as radars, communications centres, weapons depots or air bases from about 150 to 250 km.

Unveiled in 2018, it was reportedly first used in Syria in 2019. India adopted it after 2020 and used it against Pakistan in 2025.', 'https://en.wikipedia.org/wiki/Rampage_(missile)', '/assets/weapons/rampage.jpg?v=a4ba022d', 'Press Service of the President of the Republic of Azerbaijan', 'CC BY 4.0', 'https://commons.wikimedia.org/wiki/File:Ilham_Aliyev_viewed_the_4th_%E2%80%9CADEX%E2%80%9D_and_13th_%E2%80%9CSecurex_Caspian%E2%80%9D_exhibitions_38.jpg', 1124, 375),
  ('Rb 05A', 'SWE', NULL, 'Missile air-sol suédois à télécommande radio manuelle', 'Swedish air-to-surface missile with manual radio command guidance', 'air-sol', 'Saab', 1972, 305, 9, 300, NULL, 'Le Rb 05A est un missile à courte portée développé par Saab dans les années 1960 pour le Viggen et le Saab 105. Le pilote, ou un second membre d''équipage, suivait à l''œil le traceur du missile et le dirigeait avec un manche, par une liaison radio protégée du brouillage. Son moteur à propergols liquides ne laissait pas de fumée qui aurait gêné la visée.

Tiré à très basse altitude après une courte montée, il atteignait 9 km. Mis en service en 1972, il est resté jusqu''en 2005.', 'The Rb 05A was a short-range missile developed by Saab in the 1960s for the Viggen and the Saab 105. The pilot, or a second crewman, followed the missile''s tracer by eye and steered it with a stick over a jam-resistant radio link. Its liquid-fuel motor left no smoke to get in the way of aiming.

Launched from very low level after a short climb, it reached 9 km. It entered service in 1972 and stayed until 2005.', 'https://en.wikipedia.org/wiki/Saab_RB05', '/assets/weapons/rb-05a.jpg?v=305226b8', 'Flygvapenmuseum', 'CC BY 4.0', 'https://commons.wikimedia.org/wiki/File:Blind_RB05.jpg', 860, 393),
  ('Spike', 'ISR', NULL, 'Famille israélienne de missiles guidés, d''abord antichars', 'Israeli family of guided missiles, originally anti-tank', 'air-sol', 'Rafael', 1997, 14, 4, 130, NULL, 'Le Spike est une famille de missiles conçue par la firme israélienne Rafael, tirée par des fantassins, des véhicules, des hélicoptères, des navires ou des drones. Son autodirecteur à imagerie infrarouge lui permet de se diriger seul après le tir.

Certaines versions restent reliées au tireur par une fibre optique : il voit ce que voit le missile, peut changer de cible en vol ou frapper un objectif masqué au moment du tir. La portée va de 1,5 km à plusieurs dizaines de kilomètres selon le modèle. Une quarantaine de pays l''ont commandé.', 'Spike is a family of missiles designed by the Israeli firm Rafael, fired by infantry, vehicles, helicopters, ships or drones. Its imaging infrared seeker lets it guide itself after launch.

Some versions stay linked to the operator by an optical fibre: the operator sees what the missile sees, can switch targets in flight or strike one that was hidden at the moment of firing. Range runs from 1.5 km to several tens of kilometres depending on the model. Around forty countries have ordered it.', 'https://en.wikipedia.org/wiki/Spike_(missile)', '/assets/weapons/spike.jpg?v=0bf0c1d3', 'rhk111', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:2023-05-12_Spike_NLOS.jpg', 1280, 770),
  ('UMTAS', 'TUR', NULL, 'Missile antichar turc à longue portée pour aéronefs et drones', 'Turkish long-range anti-tank missile for aircraft and drones', 'air-sol', 'Roketsan', NULL, 37.5, 8, 160, NULL, 'L''UMTAS est un missile air-sol antichar turc de Roketsan, lancé fin 2003 pour doter l''hélicoptère de combat T129 d''un armement national. Sa production en série a suivi une qualification achevée en 2015.

Il porte à environ 8 km avec une charge en tandem capable de vaincre les blindages réactifs. La version à imagerie infrarouge permet de le tirer puis de l''oublier ou de corriger le point visé par liaison de données ; la L-UMTAS suit un faisceau laser. Il a donné la munition MAM-L.', 'UMTAS is a Turkish air-to-surface anti-tank missile by Roketsan, launched in late 2003 to give the T129 attack helicopter a domestic weapon. Series production followed qualification completed in 2015.

It reaches about 8 km and has a tandem warhead able to defeat reactive armour. The imaging infrared version can be fired and forgotten or have its aim point updated over a data link; the L-UMTAS follows a laser beam. It gave rise to the MAM-L munition.', 'https://en.wikipedia.org/wiki/UMTAS', '/assets/weapons/umtas.jpg?v=ced4432b', 'VoidWanderer', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Roketsan_display_in_Kyiv_01.jpg', 1280, 785),
  ('Vikhr', 'RUS', NULL, 'Missile antichar soviétique supersonique guidé par faisceau laser', 'Soviet supersonic anti-tank missile guided by laser beam riding', 'air-sol', 'KBP', 1985, 45, 10, 130, NULL, 'Le 9K121 Vikhr (« tourbillon »), AT-16 Scallion pour l''OTAN, est un missile antichar conçu par le bureau KBP. Après le tir, il se maintient dans un faisceau laser pointé sur la cible par l''appareil, ce qui le rend peu sensible au brouillage.

Sa charge à deux étages est prévue contre les blindés protégés par des briques réactives, et il peut aussi viser des cibles aériennes. Il arme des hélicoptères, des avions Su-25T et des navires, à une portée d''environ 10 km. Il a été montré au public à Farnborough en 1992.', 'The 9K121 Vikhr ("whirlwind"), NATO name AT-16 Scallion, is an anti-tank missile designed by the KBP bureau. After launch it keeps itself within a laser beam that the carrier aircraft points at the target, which makes it hard to jam.

Its two-stage warhead is intended to defeat armour protected by reactive blocks, and it can also engage air targets. It arms helicopters, Su-25T aircraft and ships, with a range of about 10 km. It was first shown in public at Farnborough in 1992.', 'https://en.wikipedia.org/wiki/9K121_Vikhr', '/assets/weapons/vikhr.jpg?v=d070d42f', 'Boevaya mashina', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Vikhr-1_mockup_at_ARMY-2022b.JPG', 1164, 608),
  ('YJ-63', 'CHN', NULL, 'Missile de croisière air-sol chinois à guidage électro-optique', 'Chinese air-launched land-attack cruise missile with electro-optical guidance', 'air-sol', 'CASIC', NULL, NULL, 200, NULL, NULL, 'Le YJ-63, aussi appelé KD-63, est un missile de croisière contre objectifs terrestres dérivé du missile antinavire YJ-6. Il reçoit un turboréacteur et un autodirecteur électro-optique : l''image transmise par liaison de données permet à un opérateur de le guider lui-même pendant la phase finale. Sa portée annoncée est d''environ 200 km, et sa version d''exportation porte le nom de C-603.', 'The YJ-63, also known as KD-63, is a land-attack cruise missile derived from the YJ-6 anti-ship missile. It has a turbojet engine and an electro-optical seeker: the picture sent back over a data link lets an operator steer it during the final phase of flight. Its quoted range is about 200 km, and the export version is named C-603.', 'https://en.wikipedia.org/wiki/YJ-6', NULL, NULL, NULL, NULL, NULL, NULL),
  ('AGM-119 Penguin', NULL, NULL, 'Missile antinavire norvégien à guidage infrarouge passif', 'Norwegian anti-ship missile with passive infrared guidance', 'antinavire', 'Kongsberg', 1972, 370, 55, 280, NULL, 'Le Penguin est un missile antinavire mis au point à partir du début des années 1960 par l''institut norvégien de recherche de défense et la firme Kongsberg, avec l''aide financière des États-Unis et de l''Allemagne de l''Ouest. Ce fut le premier missile antinavire de l''OTAN à chercher sa cible à l''infrarouge au lieu d''employer un radar actif, ce qui ne trahit pas son approche.

Produit en série depuis 1972, il a d''abord armé des patrouilleurs, puis des avions et des hélicoptères. Après le tir, il rejoint la zone visée par navigation inertielle. La version Mk 3, destinée aux avions, peut planer avant d''allumer son moteur.', 'The Penguin is an anti-ship missile developed from the early 1960s by the Norwegian Defence Research Establishment and Kongsberg, with financial support from the United States and West Germany. It was the first NATO anti-ship missile to find its target by infrared instead of active radar, so its approach gives no warning emission.

In series production since 1972, it first armed patrol boats, then aircraft and helicopters. After launch it flies to the target area by inertial navigation. The Mk 3, meant for aircraft, can glide before lighting its motor.', 'https://en.wikipedia.org/wiki/Penguin_(missile)', '/assets/weapons/agm-119-penguin.jpg?v=feaee525', 'Gulosten', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Penguin_MK3_(missile).jpg', 1280, 857),
  ('AGM-158C LRASM', 'USA', NULL, 'Missile antinavire furtif à longue portée capable de chercher sa cible seul', 'Long-range stealthy anti-ship missile able to find its target on its own', 'antinavire', 'Lockheed Martin', 2018, 1250, 370, NULL, NULL, 'Le LRASM est né d''un programme de la DARPA lancé en 2009 pour dépasser le missile Harpoon. Dérivé du missile de croisière furtif JASSM-ER, il est conçu pour repérer des navires et choisir sa cible avec peu d''aide extérieure, même sans GPS ni liaison de données, grâce à des capteurs passifs et à une caméra infrarouge.

Il approche à moyenne altitude puis descend au ras des flots pour échapper aux défenses. Lors d''un essai en 2013, il a atteint le bon navire parmi trois. Il est en service depuis 2018.', 'The LRASM grew out of a DARPA programme launched in 2009 to go beyond the Harpoon missile. Derived from the stealthy JASSM-ER cruise missile, it is designed to locate ships and select its target with little outside help, even without GPS or a data link, using passive sensors and an infrared imager.

It approaches at medium altitude, then drops to skim the sea to evade defences. In a 2013 test it hit the intended ship out of three. It has been in service since 2018.', 'https://en.wikipedia.org/wiki/AGM-158C_LRASM', '/assets/weapons/agm-158c-lrasm.jpg?v=9b404a72', 'U.S Navy', 'Public domain', 'https://commons.wikimedia.org/wiki/File:A_LRASM_at_NAS_Patuxent_River_2015_Aug._12,_2015.jpg', 1280, 469),
  ('AGM-84 Harpoon', 'USA', NULL, 'Missile antinavire américain à longue portée volant au ras de la mer', 'American long-range sea-skimming anti-ship missile', 'antinavire', 'McDonnell Douglas', 1977, NULL, 222, 343, NULL, 'Le Harpoon est né en 1965 d''un projet de missile contre les sous-marins en surface. La destruction du destroyer israélien Eilat par un missile soviétique en 1967 convainquit l''US Navy d''en faire une véritable arme antinavire, livrée à partir de 1977.

Un turboréacteur le porte au ras des vagues au-delà de l''horizon, puis son radar actif trouve la cible. Décliné pour avions, navires, sous-marins et batteries côtières, il a été adopté par de nombreux pays et a servi dans la guerre Iran-Irak puis en Ukraine.', 'The Harpoon grew out of a 1965 project for a missile against surfaced submarines. The sinking of the Israeli destroyer Eilat by a Soviet missile in 1967 persuaded the US Navy to turn it into a full anti-ship weapon, delivered from 1977.

A turbojet carries it just above the waves beyond the horizon, then its active radar finds the target. Built in versions for aircraft, ships, submarines and coastal batteries, it was adopted by many countries and has seen use in the Iran-Iraq War and in Ukraine.', 'https://en.wikipedia.org/wiki/Harpoon_(missile)', '/assets/weapons/agm-84-harpoon.jpg?v=47253320', 'Hugh Llewelyn from Keynsham, UK', 'CC BY-SA 2.0', 'https://commons.wikimedia.org/wiki/File:Boeing_Harpoon_(50119063321).jpg', 1280, 532),
  ('AM39 Exocet', 'FRA', NULL, 'Version aéroportée du missile antinavire français Exocet, à vol rasant', 'Air-launched version of the French sea-skimming Exocet anti-ship missile', 'antinavire', 'Aérospatiale', 1979, NULL, 70, 348, NULL, 'L''AM39 est la version aéroportée de l''Exocet, missile antinavire français né d''un projet de Nord Aviation puis repris par Aérospatiale. Il vole à un ou deux mètres au-dessus de la mer, guidé par inertie puis par son propre radar en fin de course, ce qui laisse à la cible très peu de temps pour réagir. Il porte entre 50 et 70 km selon l''altitude et la vitesse du porteur.

Mis en service dans la marine française en 1979, il s''est fait connaître en 1982 aux Malouines : des Super Étendard argentins coulèrent le destroyer HMS Sheffield et touchèrent le navire marchand Atlantic Conveyor, qui sombra à son tour.', 'The AM39 is the air-launched version of the Exocet, a French anti-ship missile begun by Nord Aviation and continued by Aérospatiale. It flies one or two metres above the sea, guided by inertial navigation and then by its own radar in the final stage, which leaves the target very little time to react. Its range is 50 to 70 km depending on the launch aircraft''s height and speed.

In service with the French Navy from 1979, it became widely known in the 1982 Falklands War, when Argentine Super Étendards sank the destroyer HMS Sheffield and hit the merchant ship Atlantic Conveyor, which also sank.', 'https://en.wikipedia.org/wiki/Exocet', '/assets/weapons/am39-exocet.jpg?v=7bfe97fd', 'David Monniaux', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Exocet_AM39_P1220892.jpg', 1280, 355),
  ('AS.34 Kormoran', 'DEU', NULL, 'Missile antinavire allemand à autoguidage radar', 'German anti-ship missile with radar homing', 'antinavire', 'Messerschmitt-Bölkow-Blohm', NULL, 600, 23, 344, NULL, 'Le Kormoran est un missile antinavire allemand étudié à partir de 1962, puis repris en 1967 par Messerschmitt-Bölkow-Blohm. Conçu surtout pour les eaux côtières, il garde une capacité secondaire contre des cibles terrestres. Une centrale inertielle le conduit à proximité de l''objectif, puis son radar actif prend le relais pour l''attaque finale.

La première version, produite à 350 exemplaires, porte à environ 23 km. Le Kormoran 2, en service dans la marine allemande à partir de 1991, reçoit une charge plus lourde, une électronique numérique, une meilleure résistance au brouillage et une portée de 35 km.', 'The Kormoran is a German anti-ship missile whose development began in 1962 and was taken over in 1967 by Messerschmitt-Bölkow-Blohm. Designed mainly for coastal waters, it keeps a secondary ability against land targets. An inertial system takes it close to the objective, then its active radar takes over for the final attack.

The first version, of which 350 were built, has a range of about 23 km. The Kormoran 2, in German Navy service from 1991, has a heavier warhead, digital electronics, better resistance to jamming and a range of 35 km.', 'https://en.wikipedia.org/wiki/AS.34_Kormoran', '/assets/weapons/as-34-kormoran.jpg?v=53a271e4', 'Alf van Beem', 'Public domain', 'https://commons.wikimedia.org/wiki/File:Kormoran_H_A7-2.jpg', 1280, 747),
  ('ASM-1', 'JPN', NULL, 'Missile antinavire aéroporté japonais à autodirecteur radar actif (Type 80)', 'Japanese air-launched anti-ship missile with active radar homing (Type 80)', 'antinavire', 'Mitsubishi Heavy Industries', 1980, 600, 50, 350, NULL, 'L''ASM-1, ou missile Type 80, a été développé par Mitsubishi pour la défense des côtes japonaises. Propulsé par un moteur-fusée à poudre, il vole à une vitesse subsonique, se dirige par inertie puis termine sa course au radar actif. Il peut aussi viser des objectifs terrestres comme des bâtiments ou des ponts.

Entré en service en 1980, il a servi de base à une famille complète : batteries côtières, missiles embarqués sur navires et modèles aéroportés ultérieurs. L''ASM-3 lui succède sans l''avoir entièrement remplacé.', 'The ASM-1, or Type 80 missile, was developed by Mitsubishi to defend Japan''s coasts. Driven by a solid-fuel rocket motor, it flies at subsonic speed, steers by inertial guidance and finishes its run on active radar. It can also attack land targets such as buildings and bridges.

Entering service in 1980, it became the basis of a whole family: coastal batteries, ship-launched missiles and later air-launched models. The ASM-3 is succeeding it without having fully replaced it.', 'https://en.wikipedia.org/wiki/Type_80_air-to-ship_missile', '/assets/weapons/asm-1.jpg?v=90e01ab7', 'Gala8357', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:ASM-1%E6%96%B0%E7%94%B0%E5%8E%9F.JPG', 1280, 464),
  ('ASM-2', 'JPN', NULL, 'Missile antinavire japonais aéroporté à guidage infrarouge', 'Japanese air-launched anti-ship missile with infrared guidance', 'antinavire', 'Mitsubishi Heavy Industries', 1995, 530, 170, 350, NULL, 'L''ASM-2, ou missile air-mer de type 93, est un missile antinavire japonais construit par Mitsubishi Heavy Industries. Il reprend des technologies du missile côtier de type 88 et se distingue par son autodirecteur à imagerie infrarouge, associé à une navigation inertielle. Propulsé par un turboréacteur, il pèse environ 530 kg et sa portée est donnée à 170 km. En service depuis 1995 dans la force aérienne d''autodéfense, il équipe notamment le F-2 et le F-4EJ Kai. L''ASM-3 doit le remplacer.', 'The ASM-2, or Type 93 air-to-ship missile, is a Japanese anti-ship missile built by Mitsubishi Heavy Industries. It reuses technology from the Type 88 coastal missile and stands out for its imaging infrared seeker, combined with inertial navigation. Powered by a turbojet, it weighs about 530 kg and its range is given as 170 km. In service since 1995 with the Air Self-Defense Force, it notably arms the F-2 and the F-4EJ Kai. The ASM-3 is due to replace it.', 'https://en.wikipedia.org/wiki/Type_93_air-to-ship_missile', '/assets/weapons/asm-2.jpg?v=6835dec8', 'Hunini', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:JASDF_ASM-2(Dummy)_at_Gifu_Air_Base_October_30,_2016.jpg', 1280, 720),
  ('ASM-3', 'JPN', NULL, 'Missile antinavire supersonique japonais à statoréacteur', 'Japanese supersonic ramjet anti-ship missile', 'antinavire', 'Mitsubishi Heavy Industries', 2021, 940, 400, NULL, NULL, 'L''ASM-3, développé par Mitsubishi Heavy Industries pour succéder aux missiles ASM-1 et ASM-2, est un antinavire propulsé par statoréacteur qui dépasse Mach 3. Il se dirige par navigation inertielle et satellitaire, puis par radar en fin de course.

Achevé en 2017, le modèle initial n''a pas été déployé : sa portée de 200 km a été jugée insuffisante face aux défenses antiaériennes des navires chinois. Une version allongée, l''ASM-3A, portant à environ 300 à 400 km, est entrée en service à partir de 2021.', 'The ASM-3, developed by Mitsubishi Heavy Industries to succeed the ASM-1 and ASM-2 missiles, is a ramjet-powered anti-ship weapon that exceeds Mach 3. It uses inertial and satellite navigation, then radar guidance in the final phase.

Completed in 2017, the original model was not deployed because its 200 km range was judged too short against the air defences of Chinese ships. An extended version, the ASM-3A, reaching about 300 to 400 km, began to be deployed in 2021.', 'https://en.wikipedia.org/wiki/ASM-3', '/assets/weapons/asm-3.jpg?v=1cb57b17', 'Hunini', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:JASDF_XASM-3-E_left_front_view_at_Gifu_Air_Base_November_19,_2017_01.jpg', 1280, 591),
  ('C-601', 'CHN', NULL, 'Missile de croisière antinavire air-surface, version export du YJ-6', 'Air-launched anti-ship cruise missile, export version of the YJ-6', 'antinavire', 'CASIC', 1986, 2440, 110, 760, NULL, 'Le C-601 est la désignation à l''exportation du YJ-6, premier missile antinavire aéroporté chinois mis en service à grande échelle. Il dérive du missile côtier HY-2, avec une cellule plus compacte adaptée à l''emport sous avion et un autodirecteur radar actif plus récent. L''OTAN le désigne CH-AS-1 Kraken.

Subsonique, propulsé par un moteur à carburant liquide et doté d''une charge lourde héritée du HY-2, il est entré en service en 1986.', 'C-601 is the export designation of the YJ-6, China''s first air-launched anti-ship missile to enter large-scale service. It was derived from the land-based HY-2, with a more compact airframe for carriage under an aircraft and a newer active radar seeker. NATO calls it CH-AS-1 Kraken.

Subsonic, powered by a liquid-fuel motor and carrying a heavy warhead inherited from the HY-2, it entered service in 1986.', 'https://en.wikipedia.org/wiki/YJ-6', '/assets/weapons/c-601.jpg?v=a06f5b54', 'Tyg728', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:C-601_Missile_20170919.jpg', 1280, 477),
  ('C-701', 'CHN', NULL, 'Petit missile antinavire chinois, variante d''exportation du YJ-7', 'Small Chinese anti-ship missile, export version of the YJ-7', 'antinavire', 'CASIC', NULL, 117, 25, 180, NULL, 'Le C-701 est un petit missile antinavire subsonique conçu par la troisième académie de la CASIC, dans les années 1990. L''emploi britannique du Sea Skua contre des patrouilleurs argentins aux Malouines avait convaincu les industriels chinois de l''intérêt de ce type d''arme.

Présenté au salon de Zhuhai en 1996, il reçoit des autodirecteurs interchangeables, à caméra, radar ou infrarouge. D''abord destiné au tir depuis des bateaux, il peut aussi être tiré d''aéronefs, avec une portée de 25 km. L''armée chinoise ne l''a pas adopté, mais l''Iran l''emploie et en a tiré le missile Kowsar.', 'The C-701 is a small subsonic anti-ship missile designed by CASIC''s Third Academy in the 1990s. British use of the Sea Skua against Argentinian patrol boats in the Falklands had persuaded Chinese industry of the value of such a weapon.

Shown at the Zhuhai air show in 1996, it takes interchangeable television, radar or infrared seekers. First intended for launch from boats, it can also be fired from aircraft, with a range of 25 km. China did not adopt it, but Iran uses it and derived the Kowsar missile from it.', 'https://en.wikipedia.org/wiki/YJ-7', NULL, NULL, NULL, NULL, NULL, NULL),
  ('C-704', 'CHN', NULL, 'Missile antinavire léger chinois, aussi employable contre des cibles au sol', 'Light Chinese anti-ship missile, also usable against land targets', 'antinavire', 'CASIC', 2006, 360, 38, 280, NULL, 'Le C-704 a été développé par le groupe aérospatial chinois CASIC à partir du petit missile C-701, dont il est une version agrandie. Les industriels chinois avaient retenu de la guerre des Malouines l''intérêt des petits missiles tirés d''hélicoptère contre des patrouilleurs.

Propulsé par un moteur-fusée et volant à basse altitude, il peut recevoir un autodirecteur radar, infrarouge ou télévision, et attaquer des navires comme des objectifs terrestres. Il est en service avant 2006. La marine du Bangladesh en a tiré quatre avec succès lors d''un exercice en 2013, et plusieurs autres pays l''ont adopté.', 'The C-704 was developed by the Chinese aerospace group CASIC as an enlarged version of its small C-701 missile. Chinese designers had drawn from the Falklands War the value of small helicopter-launched missiles against patrol craft.

Rocket powered and flying low, it can carry a radar, infrared or television seeker and attack both ships and land targets. It was in service before 2006. The Bangladeshi Navy fired four successfully during a 2013 exercise, and several other countries have adopted it.', 'https://en.wikipedia.org/wiki/C-704', NULL, NULL, NULL, NULL, NULL, NULL),
  ('C-705', 'CHN', NULL, 'Dérivé à turboréacteur du C-704, à plus longue portée', 'Turbojet-powered, longer-ranged derivative of the C-704', 'antinavire', 'CASIC', NULL, NULL, 170, NULL, NULL, 'Le C-705 est un développement direct du C-704 chinois. Il ressemble à une version miniature du missile C-602 et ajoute un petit turboréacteur au moteur-fusée, ce qui accroît nettement la portée : environ 75 km, et jusqu''à 170 km avec un propulseur d''appoint. Une variante air-sol, le C-705KD, existe aussi, avec plusieurs types d''autodirecteurs et une liaison permettant de corriger la trajectoire.

L''Indonésie l''a acheté en 2016. Deux tirs de démonstration y échouèrent la même année, puis le missile fut employé contre des cibles terrestres en 2026.', 'The C-705 is a direct development of the Chinese C-704. It resembles a miniature C-602 and adds a small turbojet to the rocket motor, which greatly extends its range: about 75 km, and up to 170 km with a booster. An air-to-surface variant, the C-705KD, also exists, with several seeker options and a data link for course corrections.

Indonesia bought it in 2016. Two demonstration firings there failed that year, and the missile was later used against land targets in 2026.', 'https://en.wikipedia.org/wiki/C-704', '/assets/weapons/c-705.jpg?v=194853c6', 'Indonesian Navy', 'Public domain', 'https://commons.wikimedia.org/wiki/File:C-705_missile_of_Indonesian_Navy_at_Batuporon_naval_base.jpg', 1280, 526),
  ('C-802A', 'CHN', NULL, 'Version d''exportation du missile antinavire chinois YJ-83', 'Export version of the Chinese YJ-83 anti-ship missile', 'antinavire', 'CASIC', NULL, NULL, 180, NULL, NULL, 'Le C-802A est la version d''exportation du YJ-83, un missile antinavire subsonique chinois ; sa variante aéroportée porte le nom de C-802AK. Il vole au ras des flots sous l''impulsion d''un petit turboréacteur et porte jusqu''à 180 km environ.

La famille du C-802 a été employée au combat : en juillet 2006, le Hezbollah a touché la corvette israélienne Hanit avec un missile C-802 doté d''un autodirecteur iranien modifié, tuant quatre marins.', 'The C-802A is the export version of the YJ-83, a Chinese subsonic anti-ship missile; its air-launched variant is called the C-802AK. Powered by a small turbojet, it skims the sea and reaches about 180 km.

The C-802 family has seen combat: in July 2006 Hezbollah hit the Israeli corvette Hanit with a C-802 fitted with an upgraded Iranian radar seeker, killing four sailors.', 'https://en.wikipedia.org/wiki/YJ-83', '/assets/weapons/c-802a.jpg?v=43981136', 'Tyg728', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:YJ-83J_Missile_20170902.jpg', 1280, 400),
  ('Hsiung Feng II', 'TWN', NULL, 'Missile antinavire taïwanais tiré de navires, de la côte ou d''avions', 'Taiwanese anti-ship missile launched from ships, shore or aircraft', 'antinavire', 'NCSIST', NULL, 685, 160, 400, NULL, 'Le Hsiung Feng II est un missile antinavire mis au point par l''institut taïwanais Chung-Shan (NCSIST). Sa navigation inertielle le mène jusqu''à proximité de la cible, puis il termine sa course avec deux autodirecteurs, radar actif et infrarouge, ce qui le rend plus difficile à leurrer.

Conçu pour les navires et les batteries côtières, il a reçu au début des années 1990 une version aéroportée, sans le propulseur d''appoint. Il équipe les frégates de la marine taïwanaise ainsi que des rampes fixes et mobiles. Une version à portée allongée, annoncée à 250 km, a été mise au point dans les années 2010.', 'The Hsiung Feng II is an anti-ship missile developed by Taiwan''s Chung-Shan institute (NCSIST). Inertial navigation takes it near the target, and it completes its flight with two seekers, active radar and infrared, which makes it harder to decoy.

Designed for ships and coastal batteries, it gained an air-launched version without the rocket booster in the early 1990s. It equips Taiwanese navy frigates as well as fixed and mobile launchers. An extended-range version, quoted at 250 km, was developed in the 2010s.', 'https://en.wikipedia.org/wiki/Hsiung_Feng_II', '/assets/weapons/hsiung-feng-ii.jpg?v=1facccdb', '玄史生', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Hsiung_Feng_II_Anti-Ship_Missile_Display_in_Chengkungling_20111009a.jpg', 1280, 734),
  ('K-10S', 'RUS', NULL, 'Gros missile antinavire soviétique supersonique, souvent à charge nucléaire', 'Large Soviet supersonic anti-ship missile, usually nuclear-armed', 'antinavire', 'MKB Raduga', 1961, 4533, 350, 1000, NULL, 'Étudié à partir de 1955 par le bureau Raduga, le K-10S est un missile d''environ 4,5 tonnes, à peu près de la taille d''un petit chasseur. Le Tu-16K-10 le portait à demi encastré dans sa soute. Sa portée permettait en théorie de tirer hors d''atteinte de la défense antiaérienne des navires.

Il volait d''abord à haute altitude, guidé par inertie et recalé par radio, puis descendait et terminait avec son propre radar. Le plus souvent armé d''une charge nucléaire, il reste en service de 1961 à 1994 sans jamais avoir été tiré au combat.', 'Developed from 1955 by the Raduga bureau, the K-10S weighed about 4.5 tonnes and was roughly the size of a small fighter. The Tu-16K-10 carried it semi-recessed in the bomb bay. Its range allowed it in theory to be launched from beyond reach of shipboard air defences.

It cruised at high altitude at first, on inertial guidance with radio updates, then descended and homed with its own radar. Usually nuclear-armed, it served from 1961 to 1994 and was never fired in combat.', 'https://en.wikipedia.org/wiki/K-10S', NULL, NULL, NULL, NULL, NULL, NULL),
  ('KS-1 Komet', 'RUS', NULL, 'Missile de croisière antinavire soviétique à turboréacteur, tiré par bombardier', 'Soviet turbojet anti-ship cruise missile launched by bombers', 'antinavire', 'Raduga', 1955, 3000, 100, 1200, NULL, 'Le KS-1 Komet, AS-1 Kennel pour l''OTAN, est un missile soviétique conçu surtout contre les navires. Il ressemble à un MiG-15 en réduction, sans cockpit ni train, propulsé par un turboréacteur. Après une phase de navigation inertielle, il se guide par radar semi-actif jusqu''à sa cible et porte environ 100 km.

Étudié à partir de 1947, il aurait été mis en service en 1955 sur Tu-4 puis sur Tu-16, et a été exporté en Égypte et en Indonésie. Il a été retiré en 1969, largement remplacé par des missiles plus récents.', 'The KS-1 Komet, NATO''s AS-1 Kennel, was a Soviet missile designed mainly against ships. It looked like a scaled-down MiG-15 without cockpit or undercarriage and was driven by a turbojet. After an inertial cruise phase it homed by semi-active radar, with a range of about 100 km.

Development began in 1947. It is believed to have entered service in 1955 on the Tu-4 and then the Tu-16, and was exported to Egypt and Indonesia. It was withdrawn in 1969, largely replaced by newer missiles.', 'https://en.wikipedia.org/wiki/KS-1_Komet', '/assets/weapons/ks-1-komet.jpg?v=3140be9c', 'Fastboy', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:KS-1_Kometa_(AS-1_%C2%ABKennel%C2%BB)_in_Amet-khan_Sultan_Museum.jpg', 1280, 517),
  ('KSR-2', 'RUS', NULL, 'Gros missile de croisière soviétique aéroporté, antinavire', 'Large Soviet air-launched anti-ship cruise missile', 'antinavire', 'Raduga', 1962, 4077, 200, 1000, NULL, 'Le KSR-2, AS-5 Kelt pour l''OTAN, a été conçu en 1958 pour succéder au KS-1 Komet et mis en service en 1962. Ce missile de près de neuf mètres à moteur-fusée était emporté par le bombardier Tu-16. Guidé par inertie, il utilisait un radar actif pour finir sa course sur un navire. Sa charge était généralement classique, mais il pouvait recevoir une charge nucléaire. Une variante, le KSR-11, visait les radars. En 1973, pendant la guerre du Kippour, les Tu-16 égyptiens auraient tiré 13 KSR-2 et 12 KSR-11.', 'The KSR-2, AS-5 Kelt to NATO, was designed in 1958 to succeed the KS-1 Komet and entered service in 1962. Nearly nine metres long and rocket-powered, it was carried by the Tu-16 bomber. Inertially guided, it used an active radar for the final run onto a ship. Its warhead was usually conventional, although it could take a nuclear one. A variant, the KSR-11, attacked radars. In 1973, during the Yom Kippur War, Egyptian Tu-16s reportedly fired 13 KSR-2 and 12 KSR-11 missiles.', 'https://en.wikipedia.org/wiki/KSR-2', '/assets/weapons/ksr-2.jpg?v=b9088248', 'Vitaly V. Kuzmin', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Museum_of_Long-Range_Aviation_(340-25).jpg', 1280, 689),
  ('KSR-5', 'RUS', NULL, 'Missile de croisière soviétique supersonique, surtout antinavire', 'Soviet supersonic cruise missile, mainly for use against ships', 'antinavire', NULL, 1969, 4500, 400, 920, NULL, 'Le KSR-5, ou Kh-26, appelé AS-6 Kingfish par l''OTAN, est un missile de croisière soviétique à longue portée, sorte de version réduite du Kh-22. Plus petit et moins visible au radar, il permettait aux bombardiers de frapper hors de portée de la défense antiaérienne.

Entré en service en 1969 et porté surtout par le Tu-16, il existait en versions conventionnelle antinavire, nucléaire et antiradar. Sa portée atteignait 400 km à haute altitude, à environ Mach 3. Après le retrait du Tu-16, beaucoup ont été transformés en cibles d''entraînement.', 'The KSR-5, or Kh-26, known to NATO as AS-6 Kingfish, was a Soviet long-range cruise missile, essentially a scaled-down Kh-22. Smaller and harder to detect on radar, it allowed bombers to strike from beyond the reach of air defences.

In service from 1969 and carried mainly by the Tu-16, it came in conventional anti-ship, nuclear and anti-radiation versions. Its range reached 400 km from high altitude, at about Mach 3. After the Tu-16 was retired, many were converted into training targets.', 'https://en.wikipedia.org/wiki/KSR-5', '/assets/weapons/ksr-5.jpg?v=1b3e4d80', 'Mike1979 Russia', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Raduga_KSR-5_VVS_museum.jpg', 1280, 388),
  ('Kh-22', 'RUS', NULL, 'Gros missile de croisière soviétique supersonique contre les porte-avions', 'Large Soviet supersonic cruise missile aimed at carrier groups', 'antinavire', 'Raduga', 1968, 5820, 600, 920, NULL, 'Le Kh-22 « Bourya », AS-4 « Kitchen » pour l''OTAN, est un grand missile conçu par le bureau Raduga pour frapper à distance les porte-avions et leur escorte, avec une charge classique ou nucléaire. Propulsé par un moteur-fusée à ergols liquides, il atteint environ Mach 4,6, en montant très haut avant de plonger ou en suivant un profil plus bas. Il est guidé par pilote automatique puis par radar.

Entré en service en 1968 avec le bombardier Tu-22K, il a connu son premier emploi au combat en 2022 en Ukraine, y compris contre des cibles terrestres où son imprécision a causé de lourdes pertes civiles.', 'The Kh-22 "Burya", AS-4 "Kitchen" to NATO, is a large missile designed by the Raduga bureau to strike aircraft carriers and their escorts from a distance, with a conventional or nuclear warhead. Powered by a liquid-fuel rocket, it reaches about Mach 4.6, either climbing very high before diving or following a lower profile. It is guided by autopilot and then by radar.

In service from 1968 with the Tu-22K bomber, it was first used in combat in Ukraine in 2022, including against land targets, where its inaccuracy caused heavy civilian losses.', 'https://en.wikipedia.org/wiki/Kh-22', '/assets/weapons/kh-22.jpg?v=3ee46253', 'George Chernilevsky', 'CC BY 4.0', 'https://commons.wikimedia.org/wiki/File:Kh-22NA_Kyiv_Museum_2018_G1.jpg', 1280, 512),
  ('Kh-31A', 'RUS', NULL, 'Missile antinavire supersonique à statoréacteur et autodirecteur radar actif', 'Supersonic ramjet anti-ship missile with an active radar seeker', 'antinavire', 'Zvezda', 1989, 610, 70, 360, NULL, 'Le Kh-31A, AS-17 Krypton pour l''OTAN, est la version antinavire du Kh-31, présenté comme le premier missile antinavire supersonique pouvant être tiré par un avion tactique. Un accélérateur à poudre le lance, puis son enveloppe vide devient la chambre de combustion d''un statoréacteur.

Guidé par inertie puis par radar actif, il rase la mer à l''approche de la cible et vise des bâtiments allant jusqu''à 4 500 tonnes. Développé par Zvezda, il est entré en service en 1989 et a notamment été acheté par l''Inde.', 'The Kh-31A, NATO''s AS-17 Krypton, is the anti-ship version of the Kh-31, described as the first supersonic anti-ship missile that tactical aircraft could launch. A solid booster gets it going, then its empty casing becomes the combustion chamber of a ramjet.

Steered by inertial guidance and then active radar, it skims the sea as it closes and targets vessels of up to 4,500 tons. Developed by Zvezda, it entered service in 1989 and was bought by India among others.', 'https://en.wikipedia.org/wiki/Kh-31', '/assets/weapons/kh-31a.jpg?v=cce642ae', 'Vitaly V. Kuzmin', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:International_Maritime_Defence_Show_2011_(375-73).jpg', 780, 341),
  ('Kh-35', 'RUS', NULL, 'Missile antinavire subsonique volant au ras des flots', 'Subsonic sea-skimming anti-ship missile', 'antinavire', 'Zvezda', 2003, 520, 130, 420, NULL, 'Le Kh-35 répondait au besoin soviétique d''un missile antinavire petit, peu coûteux et facile à installer, à l''image du Harpoon américain. Étudié par Zvezda à partir des années 1970 ou 1980, il connut des difficultés avec son radar miniaturisé. L''Inde en commanda la version d''exportation en 1994, ce qui relança le programme ; la Russie ne l''adopta qu''en 2003.

Un turboréacteur le propulse à vitesse subsonique. Guidé d''abord par inertie puis par son propre radar, il termine sa course à environ 4 mètres au-dessus de la mer. Il existe en versions lancées d''avion, d''hélicoptère, de navire et de batterie côtière.', 'The Kh-35 met a Soviet need for a small, cheap and easily installed anti-ship missile comparable to the American Harpoon. Designed by Zvezda from the 1970s or 1980s, it ran into trouble with its miniaturised radar. India ordered the export version in 1994, which revived the programme; Russia adopted it only in 2003.

A turbofan drives it at subsonic speed. Guided first by inertial navigation and then by its own radar, it finishes its flight about 4 metres above the sea. Aircraft, helicopter, ship and coastal battery versions exist.', 'https://en.wikipedia.org/wiki/Kh-35', '/assets/weapons/kh-35.jpg?v=d23f205c', 'Allocer', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Kh-35E_maq_maks2009.jpg', 1280, 347),
  ('Kh-35U', 'RUS', NULL, 'Version modernisée du Kh-35, à portée doublée', 'Upgraded Kh-35 with twice the range', 'antinavire', 'Zvezda', NULL, 550, 260, 420, NULL, 'Le Kh-35U est la modernisation du missile antinavire Kh-35. Il en conserve la silhouette, le diamètre et la charge militaire, mais sa portée passe de 130 à 260 km. Le guidage gagne aussi en souplesse : à la navigation inertielle s''ajoutent le positionnement par satellite et un autodirecteur capable d''écouter les émissions de la cible autant que de l''illuminer, avec une détection à environ 50 km.

Comme son prédécesseur, il vole au ras de la mer pour échapper aux radars des navires visés. La version d''exportation Kh-35UE avait achevé ses essais en 2021.', 'The Kh-35U is the upgraded form of the Kh-35 anti-ship missile. It keeps the same shape, diameter and warhead, but its range rises from 130 to 260 km. Guidance is also more flexible: satellite positioning is added to inertial navigation, and the seeker can home passively on the target''s emissions as well as illuminate it, with detection at about 50 km.

Like its predecessor, it skims the sea to avoid the radars of the ships under attack. The export version, the Kh-35UE, had completed testing by 2021.', 'https://en.wikipedia.org/wiki/Kh-35', '/assets/weapons/kh-35u.jpg?v=f72f35f9', 'Mike1979 Russia', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Kh-35UE_Army-2022_2022-08-20_2325.jpg', 1280, 688),
  ('Kh-41', 'RUS', NULL, 'Version aéroportée du missile antinavire supersonique P-270 Moskit', 'Air-launched version of the P-270 Moskit supersonic anti-ship missile', 'antinavire', 'Raduga', NULL, 4500, 250, 800, NULL, 'Le Kh-41 est la version aéroportée, apparue en 1993, du P-270 Moskit, missile antinavire supersonique conçu par le bureau Raduga dans les années 1970 d''abord pour les navires. Propulsé par statoréacteur, il vole à très basse altitude, navigue à l''inertie et termine sa course avec un radar actif, tout en manœuvrant fortement pour déjouer les défenses. Sa vitesse, de Mach 2 à 3, laisse peu de temps au navire visé. Depuis un avion, la portée annoncée atteint 250 km. Son emploi sur Su-33 n''est rapporté qu''avec réserve.', 'The Kh-41 is the air-launched version, which appeared in 1993, of the P-270 Moskit, a supersonic anti-ship missile designed by the Raduga bureau in the 1970s, first for warships. Ramjet-powered, it flies very low, navigates inertially and finishes with an active radar, manoeuvring hard to defeat defences. Its speed of Mach 2 to 3 leaves the target ship little time. Launched from an aircraft, its quoted range reaches 250 km. Its use on the Su-33 is only reported with caution.', 'https://en.wikipedia.org/wiki/P-270_Moskit', '/assets/weapons/kh-41.jpg?v=d5dc4679', 'Boevaya mashina', 'CC BY-SA 3.0 de', 'https://commons.wikimedia.org/wiki/File:3M80E_Moskit_SS-N-22_Sunburn_at_ARMY-2022.JPG', 973, 668),
  ('Marte Mk2A', 'ITA', NULL, 'Missile antinavire italien rasant à autodirecteur radar actif', 'Italian sea-skimming anti-ship missile with active radar homing', 'antinavire', 'Sistel', 1987, 310, 30, 316, NULL, 'Le Marte Mk2 est la version aéroportée à autodirecteur radar actif de la famille italienne Sea Killer. Subsonique, propulsé par un moteur-fusée à poudre, il vole au ras des flots avec une charge semi-perforante d''environ 70 kg et atteint une trentaine de kilomètres.

La famille est née dans les années 1960 chez Contraves Italiana, puis Sistel, comme arme navale. Une première version pour hélicoptères est entrée dans la marine italienne en 1977. Le Mk2, qui remplace le guidage par faisceau radar, a suivi en 1987.', 'The Marte Mk2 is the air-launched, active radar homing version of the Italian Sea Killer family. Subsonic and driven by a solid-fuel rocket, it skims the waves with a semi-armour-piercing warhead of about 70 kg and reaches some 30 km.

The family was born in the 1960s at Contraves Italiana, then Sistel, as a naval weapon. A first helicopter version joined the Italian Navy in 1977. The Mk2, which replaced beam-riding guidance, followed in 1987.', 'https://en.wikipedia.org/wiki/Sea_Killer_/_Marte', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Martel AJ-168', NULL, NULL, 'Missile antinavire franco-britannique guidé par télévision', 'Anglo-French television-guided anti-ship missile', 'antinavire', 'Hawker Siddeley et Matra', NULL, 550, 60, 400, NULL, 'Le Martel est un programme commun au Royaume-Uni et à la France, mené par Hawker Siddeley et Matra. Son nom contracte les mots missile, antiradar et télévision, les deux modes de guidage proposés. La version AJ 168, guidée par une caméra, sert contre les navires et n''a été employée que par les Britanniques.

Avec sa grande portée pour l''époque et sa lourde charge, il répondait à l''absence d''un missile antinavire à radar actif. Sa cellule a ensuite servi de base au Sea Eagle, propulsé par un turboréacteur pour aller plus loin.', 'The Martel was a joint British and French programme run by Hawker Siddeley and Matra. Its name contracts the words missile, anti-radiation and television, referring to its two guidance options. The AJ 168 version, guided by a camera, was meant for use against ships and was used only by the British.

With a long range for its time and a heavy warhead, it made up for the lack of an anti-ship missile with an active radar. Its airframe later formed the basis of the Sea Eagle, which used a turbojet to reach farther.', 'https://en.wikipedia.org/wiki/Martel_(missile)', '/assets/weapons/martel-aj-168.jpg?v=bb4a9b0a', 'Hugh Llewelyn from Keynsham, UK', 'CC BY-SA 2.0', 'https://commons.wikimedia.org/wiki/File:Hawker_Siddeley_Engins_Matra_AI-168_Martel_(50121973111).jpg', 1280, 432),
  ('Rb 04E', 'SWE', NULL, 'Missile antinavire suédois à autoguidage radar pour le Viggen', 'Swedish radar-homing anti-ship missile for the Viggen', 'antinavire', 'Saab', NULL, 600, 32, 500, NULL, 'La Suède demande en 1949 un missile antinavire aéroporté guidé par radar. Saab développe alors le Rb 04, tiré pour la première fois en 1955 et mis en service sur l''avion d''attaque Lansen. Le missile vole à ras des flots et cherche seul sa cible une fois lancé.

La version Rb 04E est adaptée au nouveau Viggen, avec une envergure réduite et un autodirecteur amélioré, très résistant au brouillage. Sa portée est d''environ 32 km. Jamais employé au combat, il fut mis en alerte en 1981 lorsqu''un sous-marin soviétique s''échoua près de la base navale de Karlskrona.', 'In 1949 Sweden asked for a radar-guided, air-launched anti-ship missile. Saab developed the Rb 04, first fired in 1955 and put into service on the Lansen attack aircraft. The missile skims the sea and finds its target on its own once launched.

The Rb 04E version was adapted to the new Viggen, with a shorter wingspan and an improved seeker highly resistant to jamming. Its range is about 32 km. Never used in combat, it was placed on alert in 1981 when a Soviet submarine ran aground near the Karlskrona naval base.', 'https://en.wikipedia.org/wiki/RB_04', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Rb 15F', 'SWE', NULL, 'Version aéroportée du missile antinavire suédois RBS 15', 'Air-launched version of the Swedish RBS 15 anti-ship missile', 'antinavire', 'Saab Bofors Dynamics', NULL, NULL, 70, 500, NULL, 'Préféré en 1979 au Harpoon américain, le RBS 15 est un missile antinavire suédois à turboréacteur, issu d''une évolution du missile aéroporté RB 04. Conçu d''abord pour les vedettes lance-missiles de la marine à partir de 1985, il a été décliné pour l''aviation sous le nom de RBS 15F, livré deux ans plus tard environ. Il navigue à l''inertie au ras de l''eau, puis trouve le navire avec son radar. La première génération porte à environ 70 km. Il a armé le Viggen puis le Gripen.', 'Chosen in 1979 over the American Harpoon, the RBS 15 is a Swedish turbojet anti-ship missile that grew out of a development of the air-launched RB 04. First built for the navy''s missile boats from 1985, it was adapted for the air force as the RBS 15F, delivered about two years later. It flies inertially just above the sea, then finds the ship with its radar. The first generation has a range of about 70 km. It armed the Viggen and later the Gripen.', 'https://en.wikipedia.org/wiki/RBS_15', '/assets/weapons/rb-15f.jpg?v=cac2b0a6', 'Rhk111', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:RBS-15F_Missile_at_ADAS_2018.jpg', 1280, 592),
  ('Sea Eagle', 'GBR', NULL, 'Missile antinavire britannique volant au ras des flots', 'British sea-skimming anti-ship missile', 'antinavire', 'BAe Dynamics', 1985, 580, 110, 400, NULL, 'Le Sea Eagle succède à la version antinavire du missile Martel, dont le guidage par télévision imposait à l''équipage de piloter l''arme jusqu''à la cible. Développé par BAe à partir de 1976, il reprend l''allure générale du Martel avec un turboréacteur, une portée accrue et un radar actif : après le tir, il se débrouille seul, en volant très bas pour échapper à la détection.

Entré en service en 1985 sur le Buccaneer de la RAF, il fut conçu pour mettre hors de combat de grands navires, jusqu''au porte-avions. L''Inde et l''Arabie saoudite l''ont aussi adopté.', 'The Sea Eagle succeeded the anti-ship version of the Martel missile, whose television guidance required the crew to steer the weapon to the target. Developed by BAe from 1976, it keeps the general look of the Martel but has a turbojet, longer range and an active radar: after launch it finds its own way, flying very low to avoid detection.

In service from 1985 on the RAF Buccaneer, it was designed to disable large ships, up to aircraft carriers. India and Saudi Arabia also adopted it.', 'https://en.wikipedia.org/wiki/Sea_Eagle_(missile)', '/assets/weapons/sea-eagle.jpg?v=806610a8', 'Hugh Llewelyn from Keynsham, UK', 'CC BY-SA 2.0', 'https://commons.wikimedia.org/wiki/File:BAe_Sea_Eagle_(50121972656).jpg', 1280, 351),
  ('YJ-12', 'CHN', NULL, 'Missile antinavire supersonique chinois à statoréacteur', 'Chinese supersonic ramjet anti-ship missile', 'antinavire', 'CASIC', 2011, NULL, 500, NULL, NULL, 'Le YJ-12 est un missile de croisière antinavire supersonique chinois, construit par le groupe CASIC. Son allure rappelle celle d''un Kh-31 allongé. Un statoréacteur lui donne une vitesse annoncée entre Mach 2,5 et 4. Guidé par satellite BeiDou avec recalages en vol, puis par radar actif en fin de course, il peut manœuvrer pour échapper aux défenses.

Sa présence au défilé de 2015 a indiqué sa mise en service. La version aéroportée a été suivie de variantes tirées de navires et de batteries côtières, et d''un modèle d''exportation, le CM-302, à portée plus courte.', 'The YJ-12 is a Chinese supersonic anti-ship cruise missile built by the CASIC group. It looks like a lengthened Kh-31. A ramjet gives it a reported speed of Mach 2.5 to 4. Guided by BeiDou satellite navigation with mid-course updates, then by active radar in the final stage, it can manoeuvre to evade defences.

Its appearance at the 2015 parade indicated that it was in service. The air-launched version was followed by ship-launched and coastal variants, and by an export model, the CM-302, with a shorter range.', 'https://en.wikipedia.org/wiki/YJ-12', NULL, NULL, NULL, NULL, NULL, NULL),
  ('YJ-15', 'CHN', NULL, 'Missile antinavire supersonique chinois à statoréacteur', 'Chinese supersonic ramjet anti-ship missile', 'antinavire', 'CASIC', 2025, NULL, 1200, NULL, NULL, 'Le YJ-15 est un missile de croisière antinavire chinois propulsé par statoréacteur, un moteur qui utilise la vitesse du vol pour comprimer l''air et soutient une allure très supersonique. Il semble dériver du YJ-12, déjà en service dans la marine, et se reconnaît à ses quatre entrées d''air.

Aperçu pendant les répétitions du défilé de 2025, il a été présenté officiellement le 3 septembre à Pékin. Ses performances ne sont connues que par des estimations. Il est associé aux destroyers Type 055 et au chasseur embarqué J-15.', 'The YJ-15 is a Chinese anti-ship cruise missile powered by a ramjet, an engine that uses the speed of flight to compress air and sustains a very high supersonic pace. It appears to derive from the YJ-12, already in naval service, and is recognisable by its four air intakes.

Seen during rehearsals for the 2025 parade, it was officially shown on 3 September in Beijing. Its performance is known only through estimates. It is associated with Type 055 destroyers and the J-15 carrier fighter.', 'https://en.wikipedia.org/wiki/YJ-15', NULL, NULL, NULL, NULL, NULL, NULL),
  ('YJ-21', 'CHN', NULL, 'Missile balistique antinavire hypersonique chinois', 'Chinese hypersonic anti-ship ballistic missile', 'antinavire', NULL, 2022, NULL, 1500, NULL, NULL, 'Le YJ-21 est un missile balistique antinavire chinois à vitesse hypersonique, destiné à frapper des navires à très grande distance. La portée avancée est d''environ 1 500 km et la vitesse de Mach 6 à 10, chiffres non vérifiés.

Tiré par les destroyers de type 055, il existe aussi en version aéroportée, appelée KD-21, portée par le bombardier H-6K, qui peut en emporter quatre. L''armée de l''air chinoise a montré cette version en 2025, et une variante d''exportation plus petite est proposée.', 'The YJ-21 is a Chinese hypersonic anti-ship ballistic missile meant to strike ships at very long range. The claimed range is about 1,500 km and the speed Mach 6 to 10, figures that have not been verified.

Fired by Type 055 destroyers, it also exists in an air-launched version, called KD-21, carried by the H-6K bomber, which can take four. The Chinese air force displayed this version in 2025, and a smaller export variant is being offered.', 'https://en.wikipedia.org/wiki/YJ-21', NULL, NULL, NULL, NULL, NULL, NULL),
  ('YJ-81', 'CHN', NULL, 'Missile antinavire chinois aéroporté dérivé du YJ-8', 'Chinese air-launched anti-ship missile derived from the YJ-8', 'antinavire', 'CASIC', NULL, NULL, NULL, NULL, NULL, 'Le YJ-81 est la version aéroportée du YJ-8, missile de croisière antinavire subsonique du groupe chinois CASIC. Par rapport au modèle tiré depuis un navire, il est dépourvu de l''accélérateur de départ.

Le YJ-8, approuvé en 1976, est fondé sur l''Exocet français ou en est largement copié. Bien plus petit et léger que les premiers missiles antinavires chinois, inspirés du P-15 soviétique, il conserve une portée et une vitesse comparables. Il vole à quelques mètres au-dessus de la mer, guidé par une centrale inertielle puis par un radar actif. Sa version d''exportation aéroportée est le C-801K.', 'The YJ-81 is the air-launched version of the YJ-8, a subsonic anti-ship cruise missile from the Chinese group CASIC. Unlike the ship-launched model, it has no booster.

The YJ-8, approved in 1976, is based on the French Exocet or largely copied from it. Much smaller and lighter than China''s first anti-ship missiles, derived from the Soviet P-15, it keeps a comparable range and speed. It flies a few metres above the sea, guided by an inertial system and then by active radar. Its air-launched export version is the C-801K.', 'https://en.wikipedia.org/wiki/YJ-8', '/assets/weapons/yj-81.jpg?v=ef127ae9', 'Tyg728', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:YJ-8_Missile_20220203.jpg', 1280, 367),
  ('YJ-83', 'CHN', NULL, 'Missile antinavire subsonique chinois à guidage radar actif', 'Chinese subsonic anti-ship missile with active radar homing', 'antinavire', 'CASIC', 1998, 800, 180, 360, NULL, 'Le YJ-83 est un missile antinavire subsonique chinois, entré en service en 1998 dans la marine. Une électronique et une centrale inertielle plus compactes que celles des missiles précédents lui ont permis d''atteindre environ 180 km.

Il rejoint sa cible au ras de la mer, propulsé par un turboréacteur, puis la recherche avec son radar. La version aéroportée YJ-83K est le missile antinavire standard de l''aéronavale chinoise ; la YJ-83KH reçoit un autodirecteur à imagerie infrarouge et porte à 230 km.', 'The YJ-83 is a Chinese subsonic anti-ship missile that entered naval service in 1998. More compact electronics and inertial equipment than on earlier missiles allowed it to reach about 180 km.

It flies low over the sea on turbojet power, then finds its target with its own radar. The air-launched YJ-83K is the standard anti-ship missile of Chinese naval aviation; the YJ-83KH has an imaging infrared seeker and reaches 230 km.', 'https://en.wikipedia.org/wiki/YJ-83', '/assets/weapons/yj-83.jpg?v=4fe3b2c9', 'Tyg728', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:YJ-83J_Missile_20170902.jpg', 1280, 383),
  ('AGM-122 Sidearm', 'USA', NULL, 'Missile antiradar léger obtenu par transformation d''anciens Sidewinder', 'Light anti-radiation missile converted from old Sidewinders', 'antiradar', 'Motorola', 1986, 88, 16.5, 127, NULL, 'L''AGM-122 Sidearm est un missile antiradar léger obtenu en transformant des AIM-9C, des Sidewinder à guidage radar retirés du service. Imaginé à China Lake et essayé en 1981, il se dirige sur les émissions d''un radar adverse, surtout ceux de l''artillerie antiaérienne et des missiles à courte portée, même lorsqu''ils se déplacent.

Environ 700 exemplaires ont été produits par Motorola entre 1986 et 1990. Moins performant que l''AGM-88 HARM mais bien moins coûteux, il pouvait aussi équiper des hélicoptères de combat du corps des Marines. Les stocks sont aujourd''hui épuisés.', 'The AGM-122 Sidearm is a light anti-radiation missile made by converting AIM-9C Sidewinders, radar-guided versions withdrawn from service. Conceived at China Lake and first tested in 1981, it homes on the emissions of hostile radars, mainly those of anti-aircraft guns and short-range missiles, even when they are moving.

About 700 were produced by Motorola between 1986 and 1990. Less capable than the AGM-88 HARM but far cheaper, it could also arm Marine Corps attack helicopters. Stocks have since been used up.', 'https://en.wikipedia.org/wiki/AGM-122_Sidearm', '/assets/weapons/agm-122-sidearm.jpg?v=5c579047', 'S. Wyatt', 'Public domain', 'https://commons.wikimedia.org/wiki/File:AGM-122_Sidearm_on_AH-1T_at_China_Lake_1981.jpg', 1280, 338),
  ('AGM-45 Shrike', 'USA', NULL, 'Premier missile antiradar américain en service au Vietnam, dérivé du Sparrow', 'American anti-radiation missile derived from the Sparrow, used in Vietnam', 'antiradar', 'Naval Weapons Center China Lake', 1965, 177, 16, 203, NULL, 'Le Shrike est un missile antiradar conçu au centre d''essais naval de China Lake en montant un autodirecteur sur le corps du missile Sparrow. Il se guide passivement sur les émissions des radars de défense antiaérienne.

La marine l''a engagé au Vietnam en 1965, puis l''armée de l''air sur les F-105 chargés de neutraliser les sites de missiles. Sa courte portée et sa faible charge limitaient ses résultats, mais son faible coût l''a maintenu aux côtés de l''AGM-78. La Royal Air Force l''a tiré depuis des Vulcan aux Malouines en 1982. Il a été retiré par les États-Unis en 1992.', 'The Shrike is an anti-radiation missile designed at the China Lake naval weapons centre by fitting a seeker head to the body of the Sparrow missile. It homes passively on the emissions of air defence radars.

The US Navy used it in Vietnam from 1965, followed by the Air Force on F-105s tasked with suppressing missile sites. Its short range and small warhead limited its results, but its low cost kept it in use alongside the AGM-78. The Royal Air Force fired it from Vulcans during the Falklands War in 1982. The United States retired it in 1992.', 'https://en.wikipedia.org/wiki/AGM-45_Shrike', '/assets/weapons/agm-45-shrike.jpg?v=b5b8fcf3', 'U.S. Air Force (STAFF SGT. SCOTT STEWART)', 'Public domain', 'https://commons.wikimedia.org/wiki/File:AGM-45_Shrike_on_cart.jpg', 1280, 826),
  ('AGM-78 Standard ARM', 'USA', NULL, 'Missile antiradar lourd tiré du missile naval sol-air Standard', 'Heavy anti-radiation missile based on the Standard naval surface-to-air missile', 'antiradar', 'General Dynamics', 1968, 620, 90, 343, NULL, 'L''AGM-78 fut créé à la fin des années 1960 pour pallier les limites de l''AGM-45 Shrike, à la charge faible, à la portée réduite et au guidage médiocre. General Dynamics partit du missile sol-air naval RIM-66 Standard, ce qui réduisit les coûts et permit des essais dès 1967. Il entra en service début 1968.

Il se dirige vers les émissions des radars adverses. La version B ajouta un autodirecteur à large bande et une mémoire : le missile continuait vers sa cible même si l''opérateur éteignait le radar. Employé au Vietnam par les avions chargés de neutraliser la défense antiaérienne, il fut retiré en 1988.', 'The AGM-78 was created in the late 1960s to overcome the limits of the AGM-45 Shrike, with its small warhead, short range and poor guidance. General Dynamics started from the RIM-66 Standard naval surface-to-air missile, which cut costs and allowed trials in 1967. It entered service in early 1968.

It homes on the emissions of enemy radars. The B version added a broadband seeker and a memory circuit, so that the missile carried on towards its target even if the operator switched the radar off. Used in Vietnam by aircraft suppressing air defences, it was retired in 1988.', 'https://en.wikipedia.org/wiki/AGM-78_Standard_ARM', '/assets/weapons/agm-78-standard-arm.jpg?v=cd064f7d', 'USAF', 'Public domain', 'https://commons.wikimedia.org/wiki/File:AGM-78_at_USAF_Museum_2009.jpg', 1280, 531),
  ('AGM-88 HARM', 'USA', NULL, 'Missile air-sol antiradar qui se dirige sur les émissions des radars', 'Air-to-surface anti-radiation missile that homes on radar emissions', 'antiradar', 'Texas Instruments', 1985, 361, 148, 254, NULL, 'Le HARM se guide sur les ondes émises par les radars de défense antiaérienne pour les détruire, avec une intervention minimale de l''équipage. Conçu par Texas Instruments pour remplacer les missiles Shrike et Standard ARM, il entre en service au milieu des années 1980, et sa production passe ensuite à Raytheon.

Employé contre la Libye dès 1986, puis massivement pendant la guerre du Golfe, en Yougoslavie et en Irak, il a aussi été fourni à l''Ukraine en 2022 et adapté à ses avions soviétiques. La version AGM-88E ajoute un radar pour les cibles qui cessent d''émettre.', 'The HARM homes on the waves sent out by air defence radars in order to destroy them, with minimal crew input. Designed by Texas Instruments to replace the Shrike and Standard ARM missiles, it entered service in the mid-1980s, and production later passed to Raytheon.

Used against Libya as early as 1986, then heavily in the Gulf War, over Yugoslavia and Iraq, it was also supplied to Ukraine in 2022 and adapted to its Soviet-built aircraft. The AGM-88E version adds a radar to deal with targets that stop transmitting.', 'https://en.wikipedia.org/wiki/AGM-88_HARM', '/assets/weapons/agm-88-harm.jpg?v=a375b91b', 'U.S.Air Force', 'Public domain', 'https://commons.wikimedia.org/wiki/File:AGM-88_HARM_in_hangar.jpg', 1280, 635),
  ('ALARM', 'GBR', NULL, 'Missile antiradar britannique capable d''attendre sa cible sous parachute', 'British anti-radar missile able to loiter under a parachute', 'antiradar', 'BAe Dynamics', 1990, 268, 93, 230, NULL, 'L''ALARM est un missile britannique destiné à détruire les radars de la défense aérienne adverse. Choisi en 1983 face à l''américain HARM, il a connu des retards dus surtout à son moteur et n''est entré en service qu''en 1990.

Sa particularité est un mode d''attente : le missile monte à environ 13 000 mètres et, si le radar visé cesse d''émettre, déploie un parachute et descend lentement. Dès que le radar se rallume, un second moteur le propulse vers lui. La RAF l''a employé pendant la guerre du Golfe, au Kosovo, en Irak et en Libye, avant de le retirer fin 2013. L''Arabie saoudite l''utilise aussi.', 'ALARM is a British missile designed to destroy the radars of enemy air defences. Chosen in 1983 over the American HARM, it suffered delays, mainly because of its motor, and did not enter service until 1990.

Its distinctive feature is a loiter mode: the missile climbs to about 13,000 metres and, if the target radar stops transmitting, opens a parachute and drifts slowly down. When the radar comes back on, a second motor drives it onto the target. The RAF used it in the Gulf War, Kosovo, Iraq and Libya before retiring it at the end of 2013. Saudi Arabia also operates it.', 'https://en.wikipedia.org/wiki/ALARM', '/assets/weapons/alarm.jpg?v=a4ab596f', 'Rwendland', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:ALARM_missile,_IWM_North.jpg', 1280, 356),
  ('CM-102', 'CHN', NULL, 'Missile antiradar chinois pour avions de combat et drones', 'Chinese anti-radiation missile for combat aircraft and drones', 'antiradar', 'CASIC', NULL, NULL, 100, NULL, NULL, 'Le CM-102 est un missile antiradar chinois produit par le groupe CASIC pour l''Armée populaire de libération. Ce type d''arme remonte le signal émis par un radar pour le détruire ; le CM-102 vise les radars de veille, de poursuite et de désignation de la défense antiaérienne.

Présenté en 2018, il a été observé en 2020 sous un chasseur J-11B. Il peut armer des chasseurs, des avions d''attaque et des drones, avec une portée annoncée de 100 km et une charge de 80 kg. Une version agrandie, le CM-103, s''attaque aussi aux navires et aux cibles terrestres.', 'The CM-102 is a Chinese anti-radiation missile produced by the CASIC group for the People''s Liberation Army. A weapon of this kind follows the signal emitted by a radar in order to destroy it; the CM-102 targets the search, tracking and targeting radars of air defences.

Revealed in 2018, it was seen in 2020 under a J-11B fighter. It can arm fighters, attack aircraft and drones, with a stated range of 100 km and an 80 kg warhead. An enlarged version, the CM-103, can also attack ships and land targets.', 'https://en.wikipedia.org/wiki/CM-102', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Kh-25MP', 'RUS', NULL, 'Missile antiradar léger soviétique de la famille modulaire Kh-25', 'Soviet lightweight anti-radiation missile of the modular Kh-25 family', 'antiradar', 'Zvezda-Strela', NULL, 315, 40, 275, NULL, 'Le Kh-25MP, que l''OTAN désigne AS-12 « Kegler », est la version antiradar de la famille modulaire Kh-25. Il se dirige passivement sur les émissions d''un radar adverse, avec deux têtes chercheuses au choix sensibles à des fréquences différentes. Il est issu du Kh-27, dont la cellule et le moteur ont servi de base à toute la famille, achevée fin 1978.

Le 2 août 1990, lors de l''invasion du Koweït, un Su-22 irakien en tira un contre une batterie antiaérienne Hawk installée sur l''île de Bubiyan, ce qui obligea ses opérateurs à couper le radar.', 'The Kh-25MP, designated AS-12 ''Kegler'' by NATO, is the anti-radiation version of the modular Kh-25 family. It homes passively on the emissions of an enemy radar, with a choice of two seeker heads sensitive to different frequencies. It grew out of the Kh-27, whose airframe and motor formed the basis of the whole family, completed at the end of 1978.

On 2 August 1990, during the invasion of Kuwait, an Iraqi Su-22 fired one at a Hawk surface-to-air battery on Bubiyan Island, forcing its operators to shut down the radar.', 'https://en.wikipedia.org/wiki/Kh-25', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Kh-27PS', 'RUS', NULL, 'Missile antiradar tactique soviétique, origine du Kh-25MP', 'Soviet tactical anti-radiation missile, forerunner of the Kh-25MP', 'antiradar', 'Zvezda-Strela', 1980, NULL, NULL, NULL, NULL, 'Le Kh-27, AS-12 « Kegler » pour l''OTAN, est le premier missile antiradar de la lignée du Kh-25. Il associe un autodirecteur radar passif, qui se guide sur les émissions adverses, à un pilote automatique. Les travaux ont commencé en 1972 à partir du missile Kh-66, et les essais officiels sur MiG-27 ont débuté en août 1975.

Entré en service en septembre 1980, il a remplacé en pratique le Kh-28, beaucoup plus lourd. Sa cellule, dotée d''un moteur plus puissant et d''un nouveau pilote automatique, a ensuite servi de base à la famille modulaire Kh-25.', 'The Kh-27, AS-12 ''Kegler'' to NATO, was the first anti-radiation missile of the Kh-25 line. It combines a passive radar seeker, which homes on enemy emissions, with an autopilot. Work began in 1972 on the basis of the Kh-66 missile, and state testing on a MiG-27 started in August 1975.

It entered service in September 1980 and in effect replaced the much heavier Kh-28. Its airframe, with a more powerful motor and a new autopilot, then became the basis of the modular Kh-25 family.', 'https://en.wikipedia.org/wiki/Kh-25', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Kh-28', 'RUS', NULL, 'Missile antiradar soviétique à propulsion liquide', 'Soviet liquid-fuelled anti-radiation missile', 'antiradar', 'Raduga', 1973, 720, 110, 430, NULL, 'Le Kh-28, appelé AS-9 Kyle par l''OTAN, est le premier missile antiradar soviétique destiné à l''aviation tactique. Étudié à partir de 1963, il n''entra en service qu''en 1973, la mise au point de son autodirecteur ayant été longue. Celui-ci se guide sur les émissions des radars de défense aérienne.

Lourd, encombrant et propulsé par des ergols liquides qu''il fallait charger juste avant le vol, il fut remplacé au début des années 1980 par le Kh-58, plus petit et à poudre.', 'The Kh-28, called AS-9 Kyle by NATO, is the first Soviet anti-radiation missile for tactical aircraft. Design began in 1963, but it only entered service in 1973 because its seeker took a long time to develop. It homes on the emissions of air defence radars.

Heavy, bulky and powered by liquid propellants that had to be loaded just before flight, it was replaced in the early 1980s by the smaller, solid-fuel Kh-58.', 'https://en.wikipedia.org/wiki/Kh-28', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Kh-31P', 'RUS', NULL, 'Missile antiradar supersonique à statoréacteur', 'Supersonic ramjet anti-radiation missile', 'antiradar', 'Zvezda', 1988, 600, 110, 360, NULL, 'Le Kh-31P est un missile antiradar destiné à neutraliser les radars des défenses antiaériennes. Son autodirecteur passif se guide sur leurs émissions. Lancé par un accélérateur à poudre puis propulsé par un statoréacteur, il vole à haute altitude, ce qui accroît sa vitesse et porte son allonge à environ 110 km.

Étudié par Zvezda à partir du milieu des années 1970, il a été tiré pour la première fois en 1982 et est entré en service en 1988. La Russie l''a utilisé contre l''Ukraine, et la Chine en a tiré une version, le KR-1.', 'The Kh-31P is an anti-radiation missile meant to knock out air-defence radars, homing passively on their emissions. Launched by a solid booster and then driven by a ramjet, it stays at high altitude, which raises its speed and stretches its range to about 110 km.

Zvezda began work on it in the mid-1970s, first fired it in 1982 and saw it enter service in 1988. Russia has used it against Ukraine, and China obtained a version called the KR-1.', 'https://en.wikipedia.org/wiki/Kh-31', '/assets/weapons/kh-31p.jpg?v=76c846a0', 'Vitaly V. Kuzmin', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:%D0%A5-31%D0%9F_-_%D0%9C%D0%90%D0%9A%D0%A1-2009_01.jpg', 1280, 729),
  ('Kh-58', 'RUS', NULL, 'Missile antiradar soviétique à longue portée', 'Soviet long-range anti-radiation missile', 'antiradar', 'Raduga', 1982, 650, 120, 380, NULL, 'Au début des années 1970, le bureau Raduga est chargé de remplacer le Kh-28 à carburant liquide par un missile à propergol solide pour le Su-24M. Le Kh-58 entre en service en 1982. Il navigue par inertie et se dirige vers les émissions du radar ennemi.

Sa portée dépend beaucoup de l''altitude de tir : environ 36 km à basse altitude, 120 km à 10 000 m. La version Kh-58U peut accrocher sa cible après le lancement. Employé par l''Irak contre l''Iran, il a aussi servi en Ukraine à partir de 2022.', 'In the early 1970s the Raduga bureau was tasked with replacing the liquid-fuelled Kh-28 with a solid-fuel missile for the Su-24M. The Kh-58 entered service in 1982. It navigates inertially and homes on the emissions of enemy radars.

Its range depends heavily on launch altitude: about 36 km from low level and 120 km from 10,000 m. The Kh-58U version can lock on after launch. Iraq used it against Iran, and it has also been used in Ukraine since 2022.', 'https://en.wikipedia.org/wiki/Kh-58', '/assets/weapons/kh-58.jpg?v=6e547e60', 'George Chernilevsky', 'Public domain', 'https://commons.wikimedia.org/wiki/File:Missile_Kh-58U_2008_G4.JPG', 1280, 763),
  ('LD-10', 'CHN', NULL, 'Missile antiradar chinois dérivé du missile air-air SD-10', 'Chinese anti-radiation missile derived from the SD-10 air-to-air missile', 'antiradar', NULL, NULL, NULL, NULL, NULL, NULL, 'Le LD-10 est un missile antiradar chinois, conçu pour attaquer des radars en se guidant sur leurs émissions. Il est dérivé du SD-10, la version d''exportation du missile air-air PL-12.

Le PL-12, dont le développement a commencé en 1997 avec une aide russe, est entré en service en 2005. Une version améliorée de ce missile posséderait d''ailleurs un mode de guidage passif utilisable en mission antiradar. Peu d''informations publiques existent sur le LD-10 lui-même.', 'The LD-10 is a Chinese anti-radiation missile, designed to attack radars by homing on their emissions. It is derived from the SD-10, the export version of the PL-12 air-to-air missile.

Development of the PL-12 began in 1997 with Russian assistance, and it entered service in 2005. An improved version of that missile is also reported to have a passive mode for anti-radiation missions. Little public information exists about the LD-10 itself.', 'https://en.wikipedia.org/wiki/PL-12', NULL, NULL, NULL, NULL, NULL, NULL),
  ('MAR-1', 'BRA', NULL, 'Missile antiradar brésilien à autodirecteur passif', 'Brazilian anti-radiation missile with a passive seeker', 'antiradar', 'Mectron', NULL, NULL, 100, 231, NULL, 'Le MAR-1 est un missile antiradar brésilien, destiné à neutraliser les radars de surveillance et de conduite de tir de la défense aérienne. Son autodirecteur passif repère leurs émissions. Développé à partir de 1997 par l''entreprise Mectron et le centre de recherche aéronautique militaire, il a longtemps été tenu secret.

Les États-Unis ayant refusé en 1999 de vendre certains composants, le Brésil a conçu lui-même l''autodirecteur et la centrale de navigation. En 2008, la vente de 100 missiles au Pakistan a été approuvée. Les essais en vol se sont poursuivis au moins jusqu''à la fin de 2012.', 'The MAR-1 is a Brazilian anti-radiation missile meant to neutralise air-defence surveillance and fire-control radars. Its passive seeker homes on their emissions. Developed from 1997 by the company Mectron and the air force''s aerospace research department, it was long kept secret.

After the United States refused in 1999 to sell certain components, Brazil designed the seeker and the navigation unit itself. In 2008 the sale of 100 missiles to Pakistan was approved. Flight trials continued at least until late 2012.', 'https://en.wikipedia.org/wiki/MAR-1', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Martel AS-37', NULL, NULL, 'Missile antiradar franco-britannique', 'Anglo-French anti-radiation missile', 'antiradar', 'Matra et Hawker Siddeley', NULL, 550, 60, 400, NULL, 'L''AS.37 est la version antiradar du Martel, programme franco-britannique de Matra et Hawker Siddeley. Il se dirige passivement vers les émissions du radar visé. La fréquence recherchée se réglait au sol, il fallait donc connaître avant le décollage le type de radar à attaquer.

Employé par les Britanniques et les Français, il a servi au Tchad en 1987 lors de l''opération Épervier : un Martel tiré par un Jaguar français a détruit un radar libyen de missiles SA-6. La France en a tiré ensuite le missile Armat, plus évolué.', 'The AS.37 is the anti-radiation version of the Martel, a French and British programme by Matra and Hawker Siddeley. It homes passively on the emissions of the targeted radar. The frequency band was set on the ground, so the type of radar to be attacked had to be known before take-off.

Used by both the British and the French, it saw action over Chad in 1987 during Operation Épervier, when a Martel fired by a French Jaguar destroyed a Libyan SA-6 missile radar. France later developed the more advanced Armat missile from it.', 'https://en.wikipedia.org/wiki/Martel_(missile)', '/assets/weapons/martel-as-37.jpg?v=ac4725b0', 'Hugh Llewelyn from Keynsham, UK', 'CC BY-SA 2.0', 'https://commons.wikimedia.org/wiki/File:Hawker_Siddeley_Engins_Matra_AS37AR_Martel_(50118450893).jpg', 1280, 485),
  ('Rudram-1', 'IND', NULL, 'Missile air-sol antiradar indien développé par la DRDO', 'Indian air-to-surface anti-radiation missile developed by DRDO', 'antiradar', 'DRDO', 2022, 600, 250, NULL, NULL, 'Le Rudram-1 est le premier missile antiradar de conception indienne, développé par l''agence de recherche DRDO à partir de 2012. Il vise les radars de surveillance, les stations de communication et les défenses aériennes en repérant leurs émissions radio. Une navigation inertielle recalée par satellite le guide en croisière, et il peut traiter des radars qui cessent d''émettre pour se cacher. Lancé d''un Su-30MKI, il a réussi un premier essai contre une cible en janvier 2019. Sa portée est donnée de 100 à 250 km.', 'Rudram-1 is the first anti-radiation missile of Indian design, developed by the DRDO research agency from 2012. It targets surveillance radars, communication stations and air defences by detecting their radio emissions. Satellite-corrected inertial navigation guides it in flight, and it can engage radars that shut down to hide. Launched from a Su-30MKI, it first struck a test target in January 2019. Its range is given as 100 to 250 km.', 'https://en.wikipedia.org/wiki/Rudram_(missile)', NULL, NULL, NULL, NULL, NULL, NULL),
  ('YJ-91', 'CHN', NULL, 'Missile antiradar chinois dérivé du Kh-31P russe', 'Chinese anti-radiation missile derived from the Russian Kh-31P', 'antiradar', NULL, NULL, NULL, 120, NULL, NULL, 'Le YJ-91 est un missile air-sol supersonique destiné à détruire des radars en se guidant sur leurs émissions. Il dérive du Kh-31P russe : la Chine a acheté en 1994 le droit de le fabriquer et aurait modifié l''autodirecteur selon ses besoins. Une variante, le YJ-91A, est destinée à l''attaque des navires.

Sa vitesse annoncée est de Mach 3,5 et sa portée va de 15 à 120 km. Il est employé par l''armée de l''air et l''aéronavale chinoises.', 'The YJ-91 is a supersonic air-to-surface missile meant to destroy radars by homing on their emissions. It derives from the Russian Kh-31P: China bought the right to build it in 1994 and reportedly modified the seeker for its own needs. A variant, the YJ-91A, is meant for attacking ships.

Its quoted speed is Mach 3.5 and its range runs from 15 to 120 km. It is used by the Chinese air force and naval aviation.', 'https://en.wikipedia.org/wiki/YJ-91', '/assets/weapons/yj-91.jpg?v=35328f2b', 'GDC', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:YJ_Missile_267449143_203586135314142_2173634333851344369_n.png', 880, 228),
  ('Laser chimique oxygène-iode (COIL)', 'USA', 'Chemical oxygen iodine laser (COIL)', 'Laser chimique infrarouge de grande puissance, essayé contre les missiles', 'High-power infrared chemical laser, tested against missiles', 'autre', 'Air Force Weapons Laboratory', NULL, NULL, NULL, NULL, NULL, 'Le laser chimique oxygène-iode tire son énergie d''une réaction chimique qui excite de l''oxygène ; celui-ci transfère son énergie à des atomes d''iode, qui émettent un faisceau infrarouge invisible. Sa puissance peut atteindre le mégawatt en continu.

Inventé par l''US Air Force à partir de 1975 et démontré en 1977, il a été retenu pour le programme de laser aéroporté. Le 11 février 2010, un Boeing 747 ainsi équipé a détruit un missile au large de la Californie lors d''un essai.', 'The chemical oxygen iodine laser draws its energy from a chemical reaction that produces excited oxygen, which passes its energy to iodine atoms that emit an invisible infrared beam. Its power can reach the megawatt level in continuous operation.

Invented at the US Air Force from 1975 and first demonstrated in 1977, it was chosen for the airborne laser programme. On 11 February 2010 a Boeing 747 fitted with it destroyed a missile off the Californian coast during a test.', 'https://en.wikipedia.org/wiki/Chemical_oxygen_iodine_laser', NULL, NULL, NULL, NULL, NULL, NULL),
  ('1000 lb GP', NULL, NULL, 'Bombe non guidée de 1 000 livres (454 kg)', '1,000 lb (454 kg) unguided general-purpose bomb', 'bombe', NULL, NULL, 454, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('2000 lb GP', NULL, NULL, 'Bombe non guidée de 2 000 livres (907 kg)', '2,000 lb (907 kg) unguided general-purpose bomb', 'bombe', NULL, NULL, 907, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('500 lb GP', NULL, NULL, 'Bombe non guidée de 500 livres (227 kg)', '500 lb (227 kg) unguided general-purpose bomb', 'bombe', NULL, NULL, 227, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('BAP 100', 'FRA', NULL, 'Arme française anti-piste larguée à basse altitude', 'French anti-runway weapon for low-level delivery', 'bombe', NULL, NULL, NULL, NULL, NULL, NULL, 'La BAP 100, pour bombe anti-piste de 100 mm, est une arme française conçue au milieu des années 1970 pour rendre une piste d''aérodrome inutilisable en un seul passage. Elle est entrée en service dans l''armée de l''air au début des années 1980. Les engins sont freinés par parachute puis accélérés par leur propre propulsion vers le sol, ce qui leur donne la vitesse nécessaire pour pénétrer le revêtement.

Quarante d''entre eux ont été employés par l''armée de l''air française lors du raid sur la base de Ouadi Doum en 1986.', 'The BAP 100, for 100 mm anti-runway bomb, is a French weapon designed in the mid-1970s to put an airfield runway out of use in a single pass. It entered service with the French Air Force in the early 1980s. The projectiles are braked by parachute and then driven into the ground by their own propulsion, which gives them the speed needed to penetrate the surface.

Forty of them were used by the French Air Force in the 1986 raid on the Ouadi Doum air base.', 'https://en.wikipedia.org/wiki/BAP_100', NULL, NULL, NULL, NULL, NULL, NULL),
  ('BE-100', NULL, NULL, 'Bombe d''aviation emportée par des avions d''attaque roumains', 'Aircraft bomb carried by Romanian attack aircraft', 'bombe', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('BE-50', NULL, NULL, 'Bombe lisse de 50 kg employée par les avions roumains', '50 kg unguided bomb used by Romanian aircraft', 'bombe', NULL, NULL, 50, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('BINC-300', 'BRA', NULL, 'Bombe incendiaire brésilienne au napalm, classe 200 kg', 'Brazilian napalm incendiary bomb, 200 kg class', 'bombe', NULL, NULL, 209, NULL, NULL, NULL, 'La BINC-300 est une bombe incendiaire brésilienne au napalm. Elle est destinée à des objectifs qui prennent facilement feu : dépôts de munitions ou de carburant, parcs de véhicules, avions au sol et raffineries.

Son corps est un réservoir en acier hermétiquement fermé, renforcé là où il subit les efforts du vol sous un avion. Elle mesure un peu moins de trois mètres de long pour 40 centimètres de diamètre et pèse environ 209 kg.', 'The BINC-300 is a Brazilian incendiary bomb filled with napalm. It is intended for targets that catch fire easily: ammunition or fuel depots, vehicle parks, aircraft on the ground and refineries.

Its body is a hermetically sealed steel tank, reinforced where it has to withstand the loads of flight under an aircraft. It is just under three metres long, 40 centimetres in diameter and weighs about 209 kg.', 'https://en.wikipedia.org/wiki/BINC-300', NULL, NULL, NULL, NULL, NULL, NULL),
  ('BL755', 'GBR', NULL, 'Bombe britannique à sous-munitions antichars', 'British anti-armour cluster bomb', 'bombe', 'Hunting Engineering', 1973, 264, NULL, NULL, NULL, 'La BL755 est une bombe à sous-munitions destinée à attaquer les colonnes blindées soviétiques. Son corps contient 147 petites charges antichars, dispersées après le largage. Elle permettait à l''avion de survoler l''objectif à très basse altitude, sans remonter face aux canons antiaériens.

En service dans la RAF en 1973, elle a connu le feu aux Malouines, où ses parachutes s''ouvraient souvent trop tard, puis dans le Golfe avec une version larguée de plus haut. Le Royaume-Uni l''a retirée dans le cadre des négociations sur l''interdiction des armes à sous-munitions.', 'The BL755 is a cluster bomb meant to attack Soviet armoured columns. Its body holds 147 small anti-tank charges, scattered after release. It let the aircraft fly over the target at very low level without climbing into the sights of anti-aircraft guns.

In RAF service from 1973, it saw combat in the Falklands, where its parachutes often opened too late, and then in the Gulf with a version released from higher up. Britain withdrew it in connection with the negotiations to ban cluster munitions.', 'https://en.wikipedia.org/wiki/BL755', '/assets/weapons/bl755.jpg?v=b9c1884d', 'Jan Wellen', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:BL755.jpg', 1280, 383),
  ('BLG-252', 'BRA', NULL, 'Bombe à sous-munitions brésilienne contenant 248 sous-munitions', 'Brazilian cluster bomb holding 248 submunitions', 'bombe', NULL, NULL, NULL, NULL, NULL, NULL, 'La BLG-252 est une bombe à sous-munitions de conception brésilienne, qui en contient 248. Leur effet s''apparente en partie à celui d''une munition antichar et en partie à celui d''une mine. Après le largage, l''enveloppe s''ouvre sous la commande de fusées à retardement mécanique. La rotation prise par la bombe pendant sa chute disperse alors les sous-munitions et détermine l''étendue de la zone couverte. Les informations publiques sur cette arme restent très limitées.', 'The BLG-252 is a Brazilian-designed cluster bomb holding 248 submunitions. Their effect is partly that of an anti-tank munition and partly that of a mine. After release, the casing opens under the control of mechanical time fuzes. The spin acquired by the bomb as it falls then scatters the submunitions and determines the size of the area covered. Public information about this weapon remains very limited.', 'https://en.wikipedia.org/wiki/BLG-252', NULL, NULL, NULL, NULL, NULL, NULL),
  ('BLU-109', 'USA', NULL, 'Bombe de pénétration de 900 kg contre les abris bétonnés', '900 kg penetration bomb used against concrete shelters', 'bombe', NULL, 1985, 907, NULL, NULL, NULL, 'La BLU-109 est une bombe conçue pour traverser le béton des abris et d''autres ouvrages durcis avant d''exploser. Elle doit cette capacité à une enveloppe d''acier épaisse et à une fusée à retard placée à l''arrière. Elle est entrée en service en 1985.

Employée lisse ou équipée d''un guidage, elle sert de charge militaire à plusieurs armes, dont les bombes guidées par laser Paveway, les JDAM guidées par satellite et la GBU-15. Elle a été utilisée en Afghanistan et en Irak, et par Israël, notamment à Beyrouth en 2024.', 'The BLU-109 is a bomb designed to pass through the concrete of shelters and other hardened structures before exploding. It owes this to a thick steel casing and a delayed-action fuze in the tail. It entered service in 1985.

Used unguided or fitted with a guidance kit, it serves as the warhead of several weapons, including Paveway laser-guided bombs, satellite-guided JDAMs and the GBU-15. It has been used in Afghanistan and Iraq, and by Israel, notably in Beirut in 2024.', 'https://en.wikipedia.org/wiki/BLU-109_bomb', NULL, NULL, NULL, NULL, NULL, NULL),
  ('BLU-82', 'USA', NULL, 'Très grosse bombe américaine larguée depuis un avion-cargo', 'Very large American bomb dropped from a cargo aircraft', 'bombe', NULL, 1970, 6804, NULL, NULL, NULL, 'Surnommée « Daisy Cutter » au Vietnam, la BLU-82 devait d''abord ouvrir d''un seul coup dans la jungle des zones d''atterrissage pour hélicoptères. D''environ 6,8 tonnes, elle est larguée par un avion de transport C-130 et explose juste au-dessus du sol, ce qui évite de creuser un cratère.

Utilisée à partir de 1970, elle a servi pendant la guerre du Golfe en 1991, puis en Afghanistan en 2001, autant pour son effet psychologique que pour ses dégâts. Sur 225 exemplaires construits, le dernier a été largué en 2008. La GBU-43/B lui a succédé.', 'Nicknamed "Daisy Cutter" in Vietnam, the BLU-82 was first meant to blast helicopter landing zones out of the jungle in one go. Weighing about 6.8 tonnes, it was dropped from a C-130 transport and exploded just above the ground, which avoided digging a crater.

First used in 1970, it saw action in the 1991 Gulf War and in Afghanistan in 2001, as much for its psychological effect as for the damage it caused. Of the 225 built, the last was dropped in 2008. The GBU-43/B succeeded it.', 'https://en.wikipedia.org/wiki/BLU-82', '/assets/weapons/blu-82.jpg?v=e3f75c87', 'Sixflashphoto', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:BLU-82B.jpg', 1280, 645),
  ('BRAB-6000', 'RUS', NULL, 'Bombe perforante soviétique de la série BrAB', 'Soviet armour-piercing bomb of the BrAB series', 'bombe', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('BetAB-500', 'RUS', NULL, 'Bombe perforante russe contre le béton et les pistes, classe 500 kg', 'Russian concrete-piercing bomb for hardened targets and runways, 500 kg class', 'bombe', NULL, NULL, 473, NULL, NULL, NULL, 'La BetAB-500 est une bombe perforante d''origine soviétique, faite pour traverser le béton. Elle vise les ouvrages en béton armé et surtout les pistes d''aérodrome. La version produite par le fabricant bulgare Dunarit pèse 473 kg sans sa fusée.

Une variante, la BetAB-500ShP, de 380 kg, est freinée par un parachute puis accélérée par un moteur-fusée. Elle peut ainsi être larguée à basse altitude contre des pistes, tout en acquérant la vitesse nécessaire à la pénétration.', 'The BetAB-500 is a penetration bomb of Soviet origin, made to go through concrete. It is aimed at reinforced concrete structures and above all at airfield runways. The version produced by the Bulgarian maker Dunarit weighs 473 kg without its fuze.

One variant, the 380 kg BetAB-500ShP, is slowed by a parachute and then accelerated by a rocket motor. It can thus be dropped from low altitude against runways while still gaining the speed it needs to penetrate.', 'https://www.dunarit.com/products/betab-500-concrete-piercing-bomb/?lang=en
https://metis.fenixinsight.com/munition/bomb/betab-500
https://www.weaponsystems.net/system/1343-BetAB-500ShP', '/assets/weapons/betab-500.jpg?v=742a77dc', 'Vitaly V. Kuzmin', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:BETAB-500Sh_aerial_bomb_in_Park_Patriot_01.jpg', 1280, 647),
  ('Bombe FIST 75 mm', NULL, '75 mm FIST bomb', 'Petite bombe de 75 mm emportée par le drone Punisher', 'Small 75 mm bomb carried by the Punisher drone', 'bombe', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Bombe incendiaire m/51', NULL, 'm/51 incendiary bomb', 'Bombe incendiaire de 200 kg emportée par le Saab 29 Tunnan', '200 kg incendiary bomb carried by the Saab 29 Tunnan', 'bombe', NULL, NULL, 200, NULL, NULL, NULL, NULL, NULL, 'https://www.globalmilitary.net/aircrafts/j29-tunnan', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Bombe lisse 250 kg', NULL, '250 kg unguided bomb', 'Bombe non guidée de 250 kg', '250 kg unguided bomb', 'bombe', NULL, NULL, 250, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Bombe lisse 400 kg', NULL, '400 kg unguided bomb', 'Bombe non guidée de 400 kg', '400 kg unguided bomb', 'bombe', NULL, NULL, 400, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Bombe lisse 50 kg', NULL, '50 kg unguided bomb', 'Bombe non guidée de 50 kg', '50 kg unguided bomb', 'bombe', NULL, NULL, 50, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Bombe lisse 500 kg', NULL, '500 kg unguided bomb', 'Bombe non guidée de 500 kg', '500 kg unguided bomb', 'bombe', NULL, NULL, 500, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Bombes au napalm', NULL, 'Napalm bombs', 'Bidons incendiaires au napalm', 'Napalm incendiary canisters', 'bombe', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('CBU-105', 'USA', NULL, 'CBU-97 équipée d''un kit de guidage corrigeant l''effet du vent', 'CBU-97 fitted with a wind-correcting guidance tail kit', 'bombe', 'Textron', NULL, NULL, NULL, NULL, NULL, 'La CBU-105 est la version guidée de la CBU-97 de Textron : le kit de queue WCMD y corrige la dérive due au vent. La bombe libère dix sous-munitions freinées par parachute, qui projettent au total quarante têtes à capteurs. Celles-ci balaient le sol en infrarouge et au laser, et ne frappent que si elles reconnaissent un véhicule. À défaut, elles s''autodétruisent, afin de limiter les engins non explosés. Ces armes ont connu le feu pour la première fois en Irak en 2003. Leur emploi saoudien au Yémen a été critiqué par Human Rights Watch en 2015.', 'The CBU-105 is the guided version of Textron''s CBU-97: the WCMD tail kit corrects for wind drift. The bomb releases ten parachute-retarded submunitions, which between them throw out forty sensor-fused projectiles. These scan the ground with infrared and laser sensors and fire only when they recognise a vehicle. Otherwise they self-destruct, to limit unexploded ordnance. Sensor-fused weapons were first used in combat in Iraq in 2003. Saudi use of the CBU-105 in Yemen was criticised by Human Rights Watch in 2015.', 'https://en.wikipedia.org/wiki/CBU-97_Sensor_Fuzed_Weapon', '/assets/weapons/cbu-105.jpg?v=dc72b533', 'User:Texcoco', 'Public domain', 'https://commons.wikimedia.org/wiki/File:CBU-105_SFW.jpg', 1280, 627),
  ('CBU-107', 'USA', NULL, 'Bombe guidée non explosive qui disperse des barres métalliques pénétrantes', 'Guided non-explosive bomb that scatters metal penetrator rods', 'bombe', NULL, 2003, NULL, NULL, NULL, NULL, 'La CBU-107 Passive Attack Weapon est une bombe guidée américaine sans explosif. Elle disperse au-dessus de l''objectif des milliers de tiges d''acier et de tungstène, qui agissent par la seule énergie de leur chute. Le but est de neutraliser une cible, comme un réservoir de carburant ou des antennes, là où une explosion serait indésirable.

Développée en urgence en 98 jours, elle a été employée pour la première fois le 28 mars 2003 à Bagdad, contre deux réseaux d''antennes du ministère irakien de l''Information, détruits avec peu de dégâts au bâtiment et à son voisinage.', 'The CBU-107 Passive Attack Weapon is an American guided bomb with no explosive. It scatters thousands of steel and tungsten rods over the target, which act through the energy of their fall alone. The aim is to disable targets such as fuel tanks or antennas where an explosion would be undesirable.

Developed urgently in 98 days, it was first used on 28 March 2003 in Baghdad against two antenna arrays on the Iraqi Ministry of Information, which were destroyed with little damage to the building and its surroundings.', 'https://en.wikipedia.org/wiki/CBU-107_Passive_Attack_Weapon', NULL, NULL, NULL, NULL, NULL, NULL),
  ('CBU-12', 'USA', NULL, 'Bombe à sous-munitions fumigènes américaine', 'American smoke cluster bomb', 'bombe', NULL, NULL, NULL, NULL, NULL, NULL, 'La CBU-12 est une bombe à sous-munitions américaine de type fumigène, voisine des CBU-11 et CBU-13. Elle n''emporte pas de charges à fragmentation ou antichars, mais de petites bombes fumigènes BLU-17 au phosphore blanc, pesant environ 500 grammes chacune.

Dans la version CBU-12/A, le conteneur SUU-7 renferme 261 de ces sous-munitions, qui sont dispersées depuis l''avion au-dessus de la zone visée.', 'The CBU-12 is an American cluster bomb of the smoke type, related to the CBU-11 and CBU-13. It does not carry fragmentation or anti-tank charges, but small BLU-17 white phosphorus smoke bomblets, each weighing about 500 grams.

In the CBU-12/A version, the SUU-7 dispenser holds 261 of these bomblets, which are scattered from the aircraft over the target area.', 'https://designation-systems.net/usmilav/asetds/u-c.html
https://www.designation-systems.net/usmilav/asetds/u-b.html', NULL, NULL, NULL, NULL, NULL, NULL),
  ('CBU-22', 'USA', NULL, 'Bombe à sous-munitions fumigènes américaine de 250 livres', 'American 250 lb class smoke cluster bomb', 'bombe', NULL, NULL, 113, NULL, NULL, NULL, 'La CBU-22 est une bombe à sous-munitions fumigène américaine de la classe des 250 livres, soit environ 113 kg. Son conteneur SUU-14 renferme 72 petites bombes fumigènes BLU-17, libérées au-dessus de la zone visée.

Elle appartient à la même famille d''armes que la CBU-12, qui emploie les mêmes sous-munitions dans un conteneur différent et en plus grand nombre.', 'The CBU-22 is an American smoke cluster bomb in the 250 lb class, about 113 kg. Its SUU-14 dispenser holds 72 small BLU-17 smoke bomblets, which are released over the target area.

It belongs to the same family of stores as the CBU-12, which uses the same bomblets in a different dispenser and in greater numbers.', 'https://designation-systems.net/usmilav/asetds/u-c.html', NULL, NULL, NULL, NULL, NULL, NULL),
  ('CBU-24', 'USA', NULL, 'Bombe à sous-munitions américaine contre le personnel', 'American anti-personnel cluster bomb', 'bombe', NULL, NULL, NULL, NULL, NULL, NULL, 'La CBU-24 est une bombe à sous-munitions américaine : un conteneur SUU-30 qui s''ouvre en vol après le largage et disperse 665 petites charges à fragmentation, de la taille d''une balle de tennis, sur une large surface. Elle vise d''abord le personnel, mais peut aussi endommager des véhicules légers et des bâtiments.

Selon le type de sous-munition, l''explosion intervient à l''impact, en l''air ou après un délai. Ce retard sert à interdire la zone pendant un certain temps et à gêner le déblaiement et les secours, ce qui fait durer le danger bien après l''attaque.', 'The CBU-24 is an American cluster bomb: a SUU-30 dispenser that opens in flight after release and scatters 665 fragmentation bomblets, each about the size of a tennis ball, over a wide area. It is meant mainly for use against personnel but can also damage soft vehicles and structures.

Depending on the type of bomblet, detonation occurs on impact, in the air or after a delay. The delay is intended to deny the area to the enemy for a time and to hamper clearance and casualty recovery, so the danger lasts well after the attack.', 'https://en.wikipedia.org/wiki/CBU-24', '/assets/weapons/cbu-24.jpg?v=255b7b1e', 'US Air Force', 'Public domain', 'https://commons.wikimedia.org/wiki/File:CBU-24_fitted_to_a_USAF_F-105_Wild_Weasel..jpg', 1280, 474),
  ('CBU-52', 'USA', NULL, 'Bombe à sous-munitions américaine à fragmentation', 'American fragmentation cluster bomb', 'bombe', NULL, NULL, NULL, NULL, NULL, NULL, 'La CBU-52 est une bombe à sous-munitions américaine. Son conteneur, le SUU-30, emporte 217 petites bombes BLU-61 d''environ 1,2 kg chacune, à effets de fragmentation et incendiaires, destinées à attaquer du matériel. La dispersion de ces projectiles permet de couvrir une surface plutôt qu''un point précis.

Le même conteneur sert aux CBU-58 et CBU-71, qui emportent chacune 650 sous-munitions plus petites, de la famille BLU-63 et BLU-86.', 'The CBU-52 is an American cluster bomb. Its dispenser, the SUU-30, holds 217 small BLU-61 bomblets weighing about 1.2 kg each, with fragmentation and incendiary effects, intended for use against materiel. Spreading these projectiles covers an area instead of a single point.

The same dispenser is used by the CBU-58 and CBU-71, which each carry 650 smaller bomblets of the BLU-63 and BLU-86 family.', 'https://designation-systems.net/usmilav/asetds/u-b.html', NULL, NULL, NULL, NULL, NULL, NULL),
  ('CBU-58', 'USA', NULL, 'Bombe à sous-munitions américaine à fragmentation', 'American fragmentation cluster bomb', 'bombe', NULL, NULL, NULL, NULL, NULL, NULL, 'La CBU-58 est une bombe à sous-munitions américaine en chute libre. Son conteneur SUU-30 s''ouvre en vol et disperse environ 650 petites bombes à fragmentation BLU-63, d''un peu moins de 500 grammes chacune, sur une large surface.

Elle a été exportée : selon des registres américains cités par les observateurs des armes à sous-munitions, environ 1 000 exemplaires ont été transférés à l''Arabie saoudite entre 1970 et 1995.', 'The CBU-58 is an American free-fall cluster bomb. Its SUU-30 dispenser opens in flight and scatters about 650 small BLU-63 fragmentation bomblets, each weighing a little under 500 grams, over a wide area.

It was exported: according to US records cited by cluster munition monitors, about 1,000 were transferred to Saudi Arabia between 1970 and 1995.', 'https://archives2.the-monitor.org/en-gb/reports/2022/saudi-arabia/cluster-munition-ban-policy.aspx
https://www.designation-systems.net/usmilav/asetds/u-b.html
https://www.militaryperiscope.com/weapons/munitions/bombs/cbu-58b-cluster-bomb/overview/', '/assets/weapons/cbu-58.jpg?v=c251395d', 'Billyhill', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Cluster_bomb_CBU-58.jpg', 1280, 816),
  ('CBU-59 APAM', 'USA', NULL, 'Bombe à sous-munitions antipersonnel et antimatériel', 'Anti-personnel and anti-materiel cluster bomb', 'bombe', NULL, NULL, NULL, NULL, NULL, NULL, 'La CBU-59 APAM est une bombe à sous-munitions américaine développée pour succéder à la Rockeye. Elle reprend le conteneur de cette dernière, mais emporte 717 petites bombes BLU-77, bien plus nombreuses.

Son sigle anglais signifie antipersonnel et antimatériel : chaque sous-munition associe des effets perforants, à fragmentation et incendiaires, afin de traiter avec une même arme des cibles de natures différentes.', 'The CBU-59 APAM is an American cluster bomb developed to succeed the Rockeye. It reuses the Rockeye dispenser but carries 717 BLU-77 bomblets, a far larger number of smaller charges.

Its initials stand for anti-personnel and anti-materiel: each bomblet combines armour-piercing, fragmentation and incendiary effects, so that a single weapon can deal with targets of different kinds.', 'https://www.militaryperiscope.com/weapons/munitions/bombs/cbu-59b-apam-cluster-bomb/overview/', NULL, NULL, NULL, NULL, NULL, NULL),
  ('CBU-68/B', 'USA', NULL, 'Conteneur américain de sous-munitions', 'American cluster munition dispenser', 'bombe', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('CBU-71', 'USA', NULL, 'Bombe à sous-munitions à fragmentation à effet retardé', 'Fragmentation cluster bomb with delayed-action bomblets', 'bombe', NULL, NULL, NULL, NULL, NULL, NULL, 'La CBU-71 est une bombe à sous-munitions américaine qui répand environ 650 petites bombes à partir d''un conteneur ouvert en vol. Ses sous-munitions, extérieurement identiques à celles de la CBU-58, s''en distinguent par une mise à feu retardée : elles n''éclatent pas toutes à l''impact.

L''arme a été exportée, notamment vers l''Arabie saoudite, qui en a reçu environ 350 entre 1970 et 1995.', 'The CBU-71 is an American cluster bomb that scatters about 650 bomblets from a dispenser that opens in flight. Its bomblets look identical to those of the CBU-58 but differ in having a delayed action: they do not all detonate on impact.

The weapon was exported, notably to Saudi Arabia, which received about 350 between 1970 and 1995.', 'https://www.designation-systems.net/usmilav/asetds/u-b.html
https://archives2.the-monitor.org/en-gb/reports/2022/saudi-arabia/cluster-munition-ban-policy.aspx', NULL, NULL, NULL, NULL, NULL, NULL),
  ('CBU-72', 'USA', NULL, 'Bombe à sous-munitions américaine à effet de souffle aérien', 'American fuel-air explosive cluster bomb', 'bombe', NULL, NULL, 250, NULL, NULL, NULL, 'La CBU-72 est une bombe américaine dite à effet combustible-air, d''environ 250 kg. Elle libère trois sous-munitions qui répandent chacune un nuage de carburant au-dessus du sol avant de l''enflammer. L''onde de choc, très étendue, visait les champs de mines, les soldats dans leurs trous, les abris et les avions au parking.

Employée au Viêt Nam avec la génération précédente d''armes de ce type, elle est larguée à 254 exemplaires pendant l''opération Tempête du désert, surtout par les A-6E des Marines, avec un effet jugé avant tout psychologique. Elle est retirée en 1996.', 'The CBU-72 is an American fuel-air explosive bomb of about 250 kg. It releases three submunitions, each spreading a cloud of fuel over the ground before igniting it. The wide blast wave was meant for minefields, troops in foxholes, bunkers and parked aircraft.

Weapons of this first generation were used in Vietnam. During Operation Desert Storm, 254 CBU-72s were dropped, mostly by US Marine Corps A-6Es, with an effect judged chiefly psychological. The type was withdrawn by 1996.', 'https://en.wikipedia.org/wiki/CBU-72', NULL, NULL, NULL, NULL, NULL, NULL),
  ('CBU-87', 'USA', NULL, 'Bombe à sous-munitions à effets combinés de l''US Air Force', 'US Air Force combined-effects cluster bomb', 'bombe', 'Honeywell', 1986, 430, NULL, NULL, NULL, 'Introduite en 1986 pour remplacer les bombes à sous-munitions de l''époque du Vietnam, la CBU-87 est un conteneur qui disperse 202 petites bombes BLU-97 destinées à frapper blindés, véhicules et personnel. La zone couverte dépend de l''altitude d''ouverture et de la rotation du conteneur. Un empennage de correction du vent donne la version guidée CBU-103.

Les États-Unis en larguèrent plus de 10 000 pendant la guerre du Golfe. Une partie des sous-munitions n''explose pas à l''impact, ce qui menace durablement les civils ; en 1999, à Niš, une frappe fit de nombreuses victimes civiles.', 'Introduced in 1986 to replace Vietnam-era cluster bombs, the CBU-87 is a canister that scatters 202 small BLU-97 bombs intended to hit armour, vehicles and personnel. The area covered depends on the opening altitude and the spin of the canister. A wind-correcting tail kit turns it into the guided CBU-103.

The United States dropped more than 10,000 during the Gulf War. Some submunitions fail to explode on impact, leaving a lasting danger to civilians; in 1999 a strike on Niš caused many civilian deaths.', 'https://en.wikipedia.org/wiki/CBU-87_Combined_Effects_Munition', '/assets/weapons/cbu-87.jpg?v=a03e2ef2', 'Petar Milošević', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:CBU-87_cluster_bomb_used_in_NATO_aggression_on_Yugoslavia_(bomb_expired_in_1997,_used_in_1999).jpg', 1280, 821),
  ('CBU-89', 'USA', NULL, 'Bombe dispersant des mines antichars et antipersonnel', 'Bomb that scatters anti-tank and anti-personnel mines', 'bombe', NULL, NULL, NULL, NULL, NULL, NULL, 'La CBU-89 Gator est une bombe américaine qui ne frappe pas directement sa cible : elle sème un champ de mines depuis les airs. Son conteneur de la classe des 1 000 livres répand 72 mines antichars BLU-91 et 22 mines antipersonnel BLU-92, pour barrer un passage ou gêner les mouvements adverses.

Pendant la guerre du Golfe de 1991, l''US Air Force en a employé 1 105, notamment pour entraver les déplacements des lanceurs de missiles Scud irakiens.', 'The CBU-89 Gator is an American bomb that does not strike its target directly: it lays a minefield from the air. Its 1,000 lb class dispenser scatters 72 BLU-91 anti-tank mines and 22 BLU-92 anti-personnel mines, to block a passage or hamper enemy movement.

During the 1991 Gulf War the US Air Force used 1,105 of them, notably to hinder the movement of Iraqi Scud missile launchers.', 'https://en.wikipedia.org/wiki/GATOR_mine_system
https://www.pbs.org/wgbh/pages/frontline/gulf/appendix/tmunitions.html', NULL, NULL, NULL, NULL, NULL, NULL),
  ('CBU-97', 'USA', NULL, 'Bombe à sous-munitions à capteurs, conçue contre les blindés', 'Sensor-fused cluster bomb designed to attack armoured vehicles', 'bombe', 'Textron', 1993, 427, NULL, NULL, NULL, 'Conçue par Textron pendant la guerre froide pour permettre à un avion volant bas de détruire des colonnes de chars soviétiques, la CBU-97 est une bombe d''environ 430 kg. Son conteneur disperse dix sous-munitions freinées par parachute, qui libèrent chacune quatre têtes dotées de capteurs. Chacune cherche un véhicule à la chaleur et à la forme, puis le frappe par le dessus, là où le blindage est le plus mince. Déployée sans être tirée au Kosovo, elle a été employée pour la première fois en Irak en 2003. Textron a annoncé l''arrêt de sa production en 2016.', 'Designed by Textron during the Cold War so that a low-flying aircraft could destroy columns of Soviet tanks, the CBU-97 is a bomb of about 430 kg. Its dispenser scatters ten parachute-retarded submunitions, each releasing four sensor-equipped projectiles. Each one looks for a vehicle by heat and shape, then strikes it from above, where armour is thinnest. It was deployed but not used over Kosovo and first fired in combat in Iraq in 2003. Textron announced the end of production in 2016.', 'https://en.wikipedia.org/wiki/CBU-97_Sensor_Fuzed_Weapon', '/assets/weapons/cbu-97.jpg?v=dc72b533', 'User:Texcoco', 'Public domain', 'https://commons.wikimedia.org/wiki/File:CBU-105_SFW.jpg', 1280, 627),
  ('FAB-100', 'RUS', NULL, 'Bombe lisse soviétique d''emploi général, classe 100 kg', 'Soviet unguided general-purpose bomb, 100 kg class', 'bombe', NULL, NULL, 100, NULL, NULL, NULL, 'La FAB-100 appartient à la famille soviétique des bombes d''emploi général. Le sigle russe FAB désigne une bombe aérienne explosive, et le nombre qui suit indique son poids nominal en kilogrammes. Une bombe de ce type cherche un compromis entre souffle, pénétration et éclats, pour agir contre des troupes, des véhicules ou des bâtiments.

Elle compte parmi les modèles les plus courants de la famille, avec les FAB-250, FAB-500 et FAB-1500. Ces bombes ont été largement employées en Russie, dans les pays du pacte de Varsovie et dans de nombreux pays clients.', 'The FAB-100 belongs to the Soviet family of general-purpose bombs. The Russian abbreviation FAB stands for a high-explosive aerial bomb, and the number that follows gives its nominal weight in kilograms. A bomb of this kind is a compromise between blast, penetration and fragmentation, meant to work against troops, vehicles and buildings.

It is one of the most common members of the family, along with the FAB-250, FAB-500 and FAB-1500. These bombs have seen widespread service in Russia, in Warsaw Pact countries and with many export customers.', 'https://en.wikipedia.org/wiki/General-purpose_bomb', NULL, NULL, NULL, NULL, NULL, NULL),
  ('FAB-1000', 'RUS', NULL, 'Bombe lisse soviétique d''emploi général, classe 1 000 kg', 'Soviet unguided general-purpose bomb, 1,000 kg class', 'bombe', NULL, NULL, 1000, NULL, NULL, NULL, 'La FAB-1000 est une bombe explosive soviétique de la famille FAB, dont le nombre indique le poids nominal en kilogrammes. Son nom est plus ancien que la guerre froide : un musée finlandais de la défense antiaérienne en conserve un modèle de la Seconde Guerre mondiale, d''environ 1 042 kg, que pouvaient emporter des bombardiers comme l''Il-4 ou le Pe-8.

Comme les autres bombes lisses, elle ne possède ni guidage ni propulsion : sa trajectoire dépend entièrement des conditions du largage. La documentation consultée détaille peu les versions d''après-guerre de ce calibre.', 'The FAB-1000 is a Soviet high-explosive bomb of the FAB family, in which the number gives the nominal weight in kilograms. The name is older than the Cold War: a Finnish anti-aircraft museum holds a Second World War model weighing about 1,042 kg, which bombers such as the Il-4 or the Pe-8 could carry.

Like other iron bombs, it has neither guidance nor propulsion: its path depends entirely on the conditions of release. The sources consulted say little about the postwar versions in this weight class.', 'https://en.wikipedia.org/wiki/General-purpose_bomb
https://ilmatorjuntamuseo.fi/ilmatorjuntamuseo/kokoelman_helmet/fab1000/', NULL, NULL, NULL, NULL, NULL, NULL),
  ('FAB-120', NULL, NULL, 'Bombe lisse d''usage général de la classe des 120 kg', 'General-purpose unguided bomb in the 120 kg class', 'bombe', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('FAB-1500', 'RUS', NULL, 'Bombe lisse soviétique d''emploi général, classe 1 500 kg', 'Soviet unguided general-purpose bomb, 1,500 kg class', 'bombe', NULL, NULL, 1500, NULL, NULL, NULL, 'La FAB-1500 est une bombe explosive soviétique dont le nombre indique le poids nominal en kilogrammes. La taille de 1 500 kg figure dans la série développée en 1946, puis dans celle de 1954, reconnaissable à l''anneau placé sur son nez pour aider les empennages à la stabiliser.

En Afghanistan, dans les années 1980, des bombardiers soviétiques Tu-16 et Tu-22M en ont largué pendant les offensives du Panchir. Plus récemment, la Russie en a transformé un grand nombre en bombes planantes guidées au moyen de kits UMPK, qui ajoutent des ailes déployables, des gouvernes et un guidage.', 'The FAB-1500 is a Soviet high-explosive bomb whose number gives its nominal weight in kilograms. The 1,500 kg size appears in the series developed in 1946, then in the 1954 series, recognisable by the ring on the nose that helps the tail surfaces stabilise the bomb.

In Afghanistan in the 1980s, Soviet Tu-16 and Tu-22M bombers dropped them during the Panjshir offensives. More recently, Russia has converted many into guided glide bombs with UMPK kits, which add pop-out wings, control surfaces and guidance.', 'https://en.wikipedia.org/wiki/General-purpose_bomb', '/assets/weapons/fab-1500.jpg?v=e886f4dc', 'Ministry of Defence of the Russian Federation', 'CC BY 4.0', 'https://commons.wikimedia.org/wiki/File:Fab-1500-umpk.jpg', 1280, 669),
  ('FAB-250', 'RUS', NULL, 'Bombe lisse soviétique d''emploi général de 250 kg', 'Soviet 250 kg general-purpose unguided bomb', 'bombe', NULL, 1962, 250, NULL, NULL, NULL, 'La FAB-250 est une bombe soviétique d''emploi général à charge explosive. Le premier modèle, M-46, apparaît en 1946, suivi en 1954 du M-54 renforcé, tous deux destinés aux soutes des bombardiers. Le M-62 de 1962, plus aérodynamique, est conçu pour l''emport extérieur sur les chasseurs-bombardiers. Très répandue, elle a été beaucoup employée en Afghanistan dans les années 1980, puis en Syrie. Depuis 2022, la Russie en équipe de modules de guidage et d''ailes qui permettent de la larguer loin de la cible.', 'The FAB-250 is a Soviet general-purpose high-explosive bomb. The first model, the M-46, appeared in 1946, followed in 1954 by the strengthened M-54, both meant for bomb bays. The more streamlined M-62 of 1962 was designed for external carriage on fighter-bombers. Very widespread, it was used heavily in Afghanistan in the 1980s and later in Syria. Since 2022, Russia has fitted it with wing and guidance modules that allow release far from the target.', 'https://en.wikipedia.org/wiki/FAB-250', '/assets/weapons/fab-250.jpg?v=bb4fd3f0', 'Апатинаити', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:FAB-250-M62.JPG', 1280, 410),
  ('FAB-3000', 'RUS', NULL, 'Bombe lisse soviétique d''emploi général, classe 3 000 kg', 'Soviet unguided general-purpose bomb, 3,000 kg class', 'bombe', NULL, NULL, 3000, NULL, NULL, NULL, 'La FAB-3000 est une bombe explosive soviétique d''environ trois tonnes, destinée surtout aux bombardiers lourds. La taille apparaît dans la série de 1946, puis dans celle de 1954. En Afghanistan, dans les années 1980, des Tu-16 et des Tu-22M soviétiques en ont employé pendant les offensives du Panchir.

La Russie a annoncé en mars 2024 la reprise de sa production. Équipée d''un kit ajoutant des ailes et un guidage, elle est alors devenue une bombe planante. En juillet 2024, le ministère russe de la Défense a diffusé la vidéo d''un tir depuis un Su-34.', 'The FAB-3000 is a Soviet high-explosive bomb of about three tonnes, intended mainly for heavy bombers. The size appears in the 1946 series, then in the 1954 series. In Afghanistan in the 1980s, Soviet Tu-16s and Tu-22Ms used it during the Panjshir offensives.

Russia announced in March 2024 that it was restarting production. Fitted with a kit adding wings and guidance, it then became a glide bomb. In July 2024, the Russian Ministry of Defence released footage of one being launched from a Su-34.', 'https://en.wikipedia.org/wiki/General-purpose_bomb', '/assets/weapons/fab-3000.jpg?v=6fd5f7ae', 'Апатинаити', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:%D0%A4%D0%90%D0%91-3000%D0%9C-54.JPG', 1280, 481),
  ('FAB-500', 'RUS', NULL, 'Bombe lisse soviétique à usage général de la classe des 500 kg', 'Soviet general-purpose unguided bomb of the 500 kg class', 'bombe', NULL, NULL, 500, NULL, NULL, NULL, 'FAB-500 désigne une famille de bombes explosives soviétiques puis russes de 500 kg, dont la première version remonte à 1931. Plusieurs modèles se sont succédé, dont le M-54, profilé pour la soute des bombardiers, et le M-62, peu traînant, destiné à l''emport sous les avions de combat.

Utilisée pendant la guerre d''Espagne et la Seconde Guerre mondiale, puis en Afghanistan et en Syrie, elle sert aussi en Ukraine. Depuis 2023, la Russie y ajoute un kit à ailes et guidage qui permet de la larguer loin de la cible.', 'FAB-500 designates a family of Soviet and later Russian high-explosive bombs of the 500 kg class, the first of which dates back to 1931. Several models followed, including the M-54, shaped for bomber bays, and the low-drag M-62, meant to be carried under combat aircraft.

Used in the Spanish Civil War and the Second World War, then in Afghanistan and Syria, it also serves in Ukraine. Since 2023 Russia has been fitting it with a winged guidance kit so it can be released far from the target.', 'https://en.wikipedia.org/wiki/FAB-500', '/assets/weapons/fab-500.jpg?v=a0d18cea', 'George Chernilevsky', 'Public domain', 'https://commons.wikimedia.org/wiki/File:Bomb_FAB-500_M62_2008_G1.jpg', 1280, 409),
  ('FAB-5000', 'RUS', NULL, 'Bombe soviétique à usage général de la classe des 5 tonnes', 'Soviet general-purpose bomb of the five-tonne class', 'bombe', NULL, 1943, NULL, NULL, NULL, NULL, 'La première FAB-5000 est conçue en 1942 par l''ingénieur Nison Gelperine pour frapper des sites industriels et des fortifications. Son enveloppe mince laisse une grande place à la charge explosive. Seul le bombardier Pe-8 pouvait l''emporter, soute entrouverte. Elle est employée pour la première fois en avril 1943 contre Königsberg, puis à Koursk et sur Helsinki.

Après la guerre, un nouveau modèle de même calibre, la FAB-5000M-54, prend la suite pour les bombardiers lourds. Son histoire en service est nettement moins documentée.', 'The first FAB-5000 was designed in 1942 by the engineer Nison Gelperin to hit industrial sites and fortifications. Its thin casing left a large share of the weight for the explosive charge. Only the Pe-8 bomber could carry it, with the bomb bay doors partly open. It was first used in April 1943 against Königsberg, then at Kursk and over Helsinki.

After the war a new model of the same calibre, the FAB-5000M-54, succeeded it for heavy bombers. Its service history is far less documented.', 'https://en.wikipedia.org/wiki/FAB-5000
https://www.globalsecurity.org/military/world/russia/fab-5000m-54.htm', '/assets/weapons/fab-5000.jpg?v=8a530c65', 'Апатинаити', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:%D0%A4%D0%90%D0%91-5000%D0%9C-54.JPG', 1280, 643),
  ('FAB-9000', 'RUS', NULL, 'Bombe soviétique très lourde à effet de souffle, environ neuf tonnes', 'Very heavy Soviet high-explosive bomb of about nine tonnes', 'bombe', NULL, NULL, 9407, NULL, NULL, NULL, 'La FAB-9000 est une bombe d''aviation soviétique à effet de souffle. Son sigle désigne en russe une bombe explosive aérienne, et le nombre sa masse nominale en kilogrammes. Elle compte parmi les plus lourdes bombes des aviations soviétique puis russe, avec plus de neuf tonnes et environ cinq mètres de long. Seuls de grands bombardiers peuvent l''emporter.

Développée au début des années 1950 puis modifiée plus tard dans la même décennie, elle a été produite en Union soviétique, mais aussi en Irak sous le nom de NASR 9000.', 'The FAB-9000 is a Soviet high-explosive aerial bomb. Its Russian initials stand for high-explosive aviation bomb, and the number gives its nominal weight in kilograms. At more than nine tonnes and about five metres long, it is one of the heaviest bombs of the Soviet and later Russian air forces. Only large bombers can carry it.

Developed in the early 1950s and modified later that decade, it was produced in the Soviet Union and also in Iraq, where it was called NASR 9000.', 'https://en.wikipedia.org/wiki/FAB-9000', '/assets/weapons/fab-9000.jpg?v=fd80082a', 'Vitaly V. Kuzmin', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Museum_of_Long-Range_Aviation_(340-28).jpg', 1280, 631),
  ('FAN-500', NULL, NULL, 'Bombe d''aviation de la classe des 500 kg', 'Aircraft bomb in the 500 kg class', 'bombe', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Grand Slam', 'GBR', NULL, 'Bombe britannique de 10 tonnes dite « à effet sismique »', 'British ten-ton earthquake bomb', 'bombe', 'Vickers', 1945, 9979, NULL, NULL, NULL, 'Conçue par l''ingénieur Barnes Wallis, la Grand Slam est une bombe britannique de 22 000 livres, version agrandie de l''idée appliquée à la Tallboy. Elle devait s''enfoncer profondément dans le sol avant d''exploser et de faire s''effondrer les ouvrages situés au-dessus.

Seuls des Lancaster spécialement modifiés pouvaient l''emporter. De mars à avril 1945, la Royal Air Force en a largué une quarantaine sur des viaducs, des ponts et des abris de sous-marins en Allemagne. Contre le béton armé, elle avait tendance à se briser ou à exploser trop tôt. Après la guerre, elle a servi à des essais britanniques et américains contre les fortifications.', 'Designed by the engineer Barnes Wallis, Grand Slam was a British 22,000 lb bomb, a larger expression of the idea behind Tallboy. It was meant to bury itself deep in the ground before exploding and bringing down the structures above.

Only specially modified Lancasters could carry it. In March and April 1945 the Royal Air Force dropped about forty on viaducts, bridges and submarine shelters in Germany. Against reinforced concrete it tended to break up or explode too early. After the war it was used in British and American trials against fortifications.', 'https://en.wikipedia.org/wiki/Grand_Slam_(bomb)', '/assets/weapons/grand-slam.jpg?v=3b063739', 'Wilson44691', 'CC0', 'https://commons.wikimedia.org/wiki/File:Grand_Slam_bomb_RAF_Museum_London.jpg', 1280, 851),
  ('HAFR-1', 'PAK', NULL, 'Bombe pakistanaise de pénétration contre les pistes d''aérodrome', 'Pakistani penetration bomb for attacking airfield runways', 'bombe', 'Air Weapons Complex', NULL, NULL, NULL, NULL, NULL, 'La HAFR-1 est une bombe de pénétration destinée à rendre inutilisables les pistes d''aérodrome, conçue par l''Air Weapons Complex du Pakistan. Sa ressemblance avec la Durandal française laisse penser qu''elle en est une dérivée ou une version fabriquée sous licence, sans que cela soit établi. Elle peut être larguée entre environ 830 et 1 200 km/h. Les informations publiques sur ses caractéristiques et sur son emploi restent très rares.', 'The HAFR-1 is a penetration bomb meant to put airfield runways out of use, designed by Pakistan''s Air Weapons Complex. Its resemblance to the French Durandal suggests it is a derivative or a licence-built version, although this is not established. It can be released at speeds of about 450 to 650 knots. Public information about its characteristics and use remains very scarce.', 'https://www.militaryperiscope.com/weapons/munitions/bombs/hafr-1-penetration-bomb/overview/', NULL, NULL, NULL, NULL, NULL, NULL),
  ('HAFR-2', 'PAK', NULL, 'Bombe anti-piste pakistanaise', 'Pakistani anti-runway bomb', 'bombe', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('JP233', 'GBR', NULL, 'Distributeur britannique de sous-munitions contre les pistes d''aérodrome', 'British submunition dispenser designed to attack airfield runways', 'bombe', 'Hunting Engineering', NULL, NULL, NULL, NULL, NULL, 'Le JP233 est un système britannique destiné à neutraliser les pistes. De grandes nacelles fixées sous l''avion dispersaient deux types de sous-munitions : des charges qui creusaient des cratères dans le béton et des mines qui gênaient les réparations.

Son développement, lancé en 1977 avec l''US Air Force, fut achevé par les Britanniques seuls après le retrait américain. Le largage imposait de survoler la base à basse altitude, en ligne droite. Les Tornado l''ont employé pendant la guerre du Golfe. Ses mines étant interdites par traité, le Royaume-Uni l''a retiré en 1998.', 'The JP233 was a British system designed to put runways out of action. Large pods fixed under the aircraft scattered two kinds of submunitions: charges that cratered the concrete and mines that hampered repairs.

Development began in 1977 with the US Air Force and was completed by the British alone after the Americans withdrew. Delivery required flying straight and level at low altitude over the airfield. Tornados used it during the Gulf War. Because its mines were banned by treaty, the United Kingdom withdrew it in 1998.', 'https://en.wikipedia.org/wiki/JP233', '/assets/weapons/jp233.jpg?v=63abad3c', 'Hugh Llewelyn from Keynsham, UK', 'CC BY-SA 2.0', 'https://commons.wikimedia.org/wiki/File:WE177C_%26_Hunting_JP233_(32425543608).jpg', 1280, 464),
  ('M-121', 'USA', NULL, 'Très grosse bombe américaine employée au Vietnam pour dégager la jungle', 'Very large American bomb used in Vietnam to clear jungle', 'bombe', NULL, NULL, 4500, NULL, NULL, NULL, 'La M121, bombe d''environ 4,5 tonnes, dérive de la Tallboy britannique de la Seconde Guerre mondiale et devait être larguée par le B-36. Sa production s''arrête en 1955, mais les stocks sont conservés.

À partir de la fin des années 1960, au Vietnam, les Américains s''en servent pour ouvrir dans la jungle des zones d''atterrissage pour hélicoptères, d''abord depuis des hélicoptères lourds puis depuis des C-130 guidés par radar. Elle est employée jusqu''à épuisement des stocks, tandis que la BLU-82 est mise au point pour lui succéder.', 'The M121, a bomb of about 4.5 tonnes, was derived from the British Tallboy of the Second World War and was meant to be dropped by the B-36. Production ended in 1955, but the stocks were kept.

From the late 1960s in Vietnam, US forces used it to blast helicopter landing zones out of the jungle, first from heavy-lift helicopters and then from radar-guided C-130s. It was used until stocks ran out, while the BLU-82 was developed to replace it.', 'https://en.wikipedia.org/wiki/M121_(bomb)', NULL, NULL, NULL, NULL, NULL, NULL),
  ('M/71 120 kg', 'SWE', NULL, 'Bombe lisse suédoise de 120 kg à fragmentation', 'Swedish 120 kg unguided fragmentation bomb', 'bombe', 'Bofors', NULL, 120, NULL, NULL, NULL, 'La m/71 est une bombe d''aviation suédoise de 120 kg fabriquée par Bofors. C''est une version actualisée de la bombe m/61, conçue à l''origine pour l''avion d''attaque Saab A 32A Lansen. La m/71 a été adaptée à son successeur, le Saab AJ 37 Viggen, et reçoit pour cela une suspension au standard de l''OTAN.

Ses ailettes de queue sont droites. Le Viggen pouvait emporter des bombes à fragmentation de 120 kg groupées par quatre sur un même pylône.', 'The m/71 is a Swedish 120 kg aerial bomb made by Bofors. It is an updated version of the m/61 bomb, which was originally designed for the Saab A 32A Lansen attack aircraft. The m/71 was adapted to its successor, the Saab AJ 37 Viggen, and was given NATO-standard suspension lugs for that purpose.

It has straight tail fins. The Viggen could carry 120 kg fragmentation bombs grouped in fours on a single pylon.', 'https://en.wikipedia.org/wiki/Swedish_Air_Force_weapons
https://sv.wikipedia.org/wiki/Lista_%C3%B6ver_svenska_flygbomber
https://en.wikipedia.org/wiki/Saab_37_Viggen', NULL, NULL, NULL, NULL, NULL, NULL),
  ('M117', 'USA', NULL, 'Bombe lisse américaine de démolition de 750 livres', 'American 750-pound free-fall demolition bomb', 'bombe', NULL, NULL, 340, NULL, NULL, NULL, 'La M117 est une bombe lisse de démolition américaine qui remonte à la guerre de Corée. Nominalement de 750 livres, soit 340 kg, elle reçoit un empennage à faible traînée pour les largages en altitude ou des volets freineurs qui laissent à l''avion le temps de s''éloigner à basse altitude.

Arme courante jusqu''au début des années 1970 et très employée au Viêt Nam, elle cède ensuite la place à la série Mk 80 sur les avions tactiques. Les B-52G en larguent encore 44 600 pendant la guerre du Golfe. Elle a aussi servi de base à la première bombe guidée par laser.', 'The M117 is an American free-fall demolition bomb dating from the Korean War. Nominally a 750-pound (340 kg) weapon, it takes either a low-drag tail for high-altitude release or retarding fins that give the aircraft time to escape at low level.

A standard weapon until the early 1970s and heavily used in Vietnam, it then gave way to the Mk 80 series on tactical aircraft. B-52Gs still dropped 44,600 during the Gulf War. It also served as the basis of the first laser-guided bomb.', 'https://en.wikipedia.org/wiki/M117_bomb', '/assets/weapons/m117.jpg?v=ab3ab8e5', NULL, 'Public domain', 'https://commons.wikimedia.org/wiki/File:M117_bomb.jpg', 1280, 426),
  ('M118', 'USA', NULL, 'Bombe lisse américaine de 3 000 livres, employée en Corée et au Vietnam', 'American 3,000 lb general-purpose bomb used in Korea and Vietnam', 'bombe', NULL, NULL, 1360, NULL, NULL, NULL, 'La M118 est une bombe américaine d''usage général, ou de démolition, d''un poids nominal de 3 000 livres, soit environ 1 360 kg. Apparue au début des années 1950, à l''époque de la guerre de Corée, elle a fait partie de l''armement courant de plusieurs chasseurs, dont le F-105, de la fin des années 1950 au début des années 1970.

Sa forte proportion d''explosif lui vaut le nom de bombe de démolition, et elle n''est plus que rarement employée. Au Vietnam, elle a aussi reçu des kits de guidage, notamment laser à partir de 1969.', 'The M118 is an American general-purpose, or demolition, bomb with a nominal weight of 3,000 lb, about 1,360 kg. It appeared in the early 1950s, at the time of the Korean War, and was part of the standard armament of several fighters, including the F-105, from the late 1950s to the early 1970s.

Its high explosive content earns it the name of demolition bomb, and it is now rarely used. In Vietnam it was also fitted with guidance kits, including a laser one from 1969.', 'https://en.wikipedia.org/wiki/Mark_118_bomb', '/assets/weapons/m118.jpg?v=2c1d4584', 'Christopher M. Reed', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:M118_3,000lb_Demolition_Bomb_NMUSAF.jpg', 1280, 439),
  ('MW-1', 'DEU', NULL, 'Conteneur-distributeur allemand de sous-munitions', 'German submunition dispenser', 'bombe', NULL, NULL, NULL, NULL, NULL, NULL, 'La MW-1, pour Mehrzweckwaffe 1 ou arme à usages multiples, est un grand conteneur allemand fixé sous l''avion, comparable au JP233 britannique. Ses 112 tubes éjectent des sous-munitions sur une large zone pendant le passage de l''appareil à basse altitude.

Le chargement variait selon l''objectif : petites bombes contre les véhicules et les avions, charges destinées à cratériser les pistes, ou mines contre les blindés et pour gêner les réparations. Conçue pour le Tornado, elle pouvait aussi être portée par le F-104 et le F-4. L''Allemagne a commencé à la retirer après avoir ratifié en 2009 la convention sur les armes à sous-munitions.', 'The MW-1, for Mehrzweckwaffe 1 or multipurpose weapon, is a large German dispenser carried under the aircraft, comparable to the British JP233. Its 112 tubes eject submunitions over a wide area as the aircraft passes at low altitude.

The load varied with the objective: bomblets against vehicles and aircraft, charges to crater runways, or mines against armour and to hamper repairs. Designed for the Tornado, it could also be carried by the F-104 and F-4. Germany began phasing it out after ratifying the Convention on Cluster Munitions in 2009.', 'https://en.wikipedia.org/wiki/MW-1', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Matra Durandal', 'FRA', NULL, 'Bombe française de pénétration contre les pistes d''aérodrome', 'French penetration bomb for cratering airfield runways', 'bombe', 'Matra', 1977, 200, NULL, NULL, NULL, 'La Durandal de Matra répond à un problème simple : un cratère ordinaire dans une piste se rebouche vite. Larguée à basse altitude, elle est freinée par un parachute, puis un moteur-fusée la précipite à travers le béton. Une double explosion soulève et disloque les dalles, ce qui rend la réparation bien plus longue. En service à partir de 1977, elle a été exportée dans de nombreux pays et adoptée par les États-Unis sous le nom de BLU-107. L''US Air Force l''a employée pendant la guerre du Golfe en 1991.', 'Matra''s Durandal answers a simple problem: an ordinary crater in a runway is quickly filled. Released at low altitude, it is slowed by a parachute, then a rocket motor drives it into the concrete. A double explosion heaves and breaks up the slabs, making repairs far longer. In service from 1977, it was exported to many countries and adopted by the United States as the BLU-107. The US Air Force used it in the 1991 Gulf War.', 'https://en.wikipedia.org/wiki/Matra_Durandal', '/assets/weapons/matra-durandal.jpg?v=e0b69c0c', 'Unknown (U.S. Air Force)', 'Public domain', 'https://commons.wikimedia.org/wiki/File:BLU-107_B_Durandal_display_-_National_Museum_of_the_U.S._Air_Force.jpg', 1280, 509),
  ('Mk 20 Rockeye II', 'USA', NULL, 'Bombe à sous-munitions antichar de l''US Navy', 'US Navy anti-armour cluster bomb', 'bombe', NULL, 1968, 222, NULL, NULL, NULL, 'La Mk 20 Rockeye II est une bombe à sous-munitions non guidée, en service depuis 1968 et utilisée par la marine américaine. Larguée en chute libre, elle s''ouvre en vol sous la commande d''une fusée à retard et disperse 247 petites charges creuses destinées à percer le blindage, notamment celui des chars.

Le conteneur est coupé en deux de l''avant vers l''arrière pour libérer son contenu. Des versions apparentées portent les désignations CBU-99 et CBU-100.', 'The Mk 20 Rockeye II is an unguided cluster bomb, in service since 1968 and used by the US Navy. Dropped in free fall, it opens in flight under the control of a time fuze and scatters 247 small shaped charges designed to pierce armour, particularly that of tanks.

The dispenser is cut in half from front to rear to release its contents. Related versions carry the designations CBU-99 and CBU-100.', 'https://en.wikipedia.org/wiki/CBU-100_Cluster_Bomb', '/assets/weapons/mk-20-rockeye-ii.jpg?v=1bb3b753', 'Department of Defense. American Forces Information Service. Defense Visual Information Center. 1994', 'Public domain', 'https://commons.wikimedia.org/wiki/File:Maintenance_crewmen_from_Attack_Squadron_34_(VA-34)_move_a_weapons_skid_loaded_with_Mark_20_Rockeye_II_cluster_bombs_across_the_flight_deck_of_the_nuclear-powered_aircraft_carrier_U_-_DPLA_-_8f541b6dd0c92db17bb3c28e4eff28b6.jpeg', 1280, 570),
  ('Mk 77', 'USA', NULL, 'Bombe incendiaire américaine, successeur du napalm', 'American incendiary bomb, successor to napalm', 'bombe', NULL, NULL, 230, NULL, NULL, NULL, 'La Mk 77 est la principale arme incendiaire des forces armées américaines. Elle contient un gel à base de kérosène qui brûle au sol, avec des effets proches de ceux du napalm auquel elle a succédé. Plusieurs variantes existent, les plus récentes d''environ 230 kg.

Les Marines en ont largué environ 500 pendant la guerre du Golfe, puis l''ont employée en Afghanistan et lors de l''invasion de l''Irak en 2003, où l''usage de ces bombes a d''abord été contesté ou mal reconnu. Les armes incendiaires sont encadrées par une convention de l''ONU de 1980.', 'The Mk 77 is the main incendiary weapon of the US armed forces. It holds a kerosene-based gel that burns on the ground, with effects close to those of the napalm it replaced. There are several variants, the later ones weighing about 230 kg.

US Marines dropped about 500 in the Gulf War, then used it in Afghanistan and in the 2003 invasion of Iraq, where its use was at first disputed or poorly acknowledged. Incendiary weapons are restricted by a United Nations convention of 1980.', 'https://en.wikipedia.org/wiki/Mark_77_bomb', '/assets/weapons/mk-77.jpg?v=33e2fe3a', 'PH2 Bruce Trombecky', 'Public domain', 'https://commons.wikimedia.org/wiki/File:Mark_77_bomb_loaded_on_FA-18.jpg', 1280, 846),
  ('Mk 81', 'USA', NULL, 'Bombe lisse américaine de 250 livres, la plus petite de la série Mk 80', 'American 250 lb unguided bomb, smallest of the Mk 80 series', 'bombe', NULL, NULL, 119, NULL, NULL, NULL, 'La Mk 81 est la plus petite des bombes américaines à faible traînée de la série Mk 80, d''une masse nominale de 250 livres. Conçue dans les années 1950, elle a été employée pour la première fois au Vietnam. La variante Snakeye, munie d''un frein arrière qui ralentit sa chute, permettait des bombardements à très basse altitude en appui des troupes.

Jugée trop peu puissante, elle a vite été abandonnée par les forces américaines, mais des copies produites sous licence restent en service ailleurs, notamment en Turquie. Une version guidée a été envisagée puis annulée.', 'The Mk 81 is the smallest of the American low-drag Mk 80 series bombs, with a nominal weight of 250 pounds. Designed in the 1950s, it was first used in Vietnam. The Snakeye variant, fitted with a tail brake that slowed its fall, allowed very low-level attacks in support of troops.

Judged not powerful enough, it was soon dropped by US forces, but licence-built copies remain in service elsewhere, notably in Turkey. A guided version was considered and then cancelled.', 'https://en.wikipedia.org/wiki/Mark_81_bomb', '/assets/weapons/mk-81.jpg?v=f61c77b0', 'Maj T. Campbell, U.S. Marine Corps', 'Public domain', 'https://commons.wikimedia.org/wiki/File:Mark_81_bombs.jpg', 1280, 657),
  ('Mk 82', 'USA', NULL, 'Bombe lisse américaine d''emploi général de 500 livres', 'American 500 lb general-purpose unguided bomb', 'bombe', NULL, NULL, 241, NULL, NULL, NULL, 'La Mk 82 est une bombe lisse d''emploi général de la série américaine Mk 80, d''une masse nominale de 500 livres. Son corps en acier profilé offre peu de traînée et peut recevoir divers empennages et fusées. La version Snake Eye déploie des ailettes qui la freinent, pour que l''avion s''éloigne avant l''explosion lors d''un largage à basse altitude.

En service depuis les années 1950, c''est l''une des bombes les plus répandues au monde. Elle sert aussi de base à des armes guidées comme la GBU-12 à guidage laser et la GBU-38 à guidage par satellite.', 'The Mk 82 is a general-purpose unguided bomb of the American Mk 80 series, with a nominal weight of 500 lb. Its streamlined steel body creates little drag and can take various tail units and fuzes. The Snake Eye version opens fins that slow it, so that the aircraft can get clear before the blast during low-level attacks.

In service since the 1950s, it is one of the most common bombs in the world. It also forms the basis of guided weapons such as the laser-guided GBU-12 and the satellite-guided GBU-38.', 'https://en.wikipedia.org/wiki/Mark_82_bomb', '/assets/weapons/mk-82.jpg?v=ed7a819f', 'Cliff from I now live in Arlington, VA (Outside Washington DC), USA derivative work: Hic et nunc', 'CC BY 2.0', 'https://commons.wikimedia.org/wiki/File:Mk._81_250-lb_and_Mk._82_Snakeye_I_500-lb.jpg', 1024, 682),
  ('Mk 83', 'USA', NULL, 'Bombe lisse américaine de 1 000 livres à faible traînée', 'American 1,000-pound low-drag general-purpose bomb', 'bombe', NULL, NULL, 447, NULL, NULL, NULL, 'La Mk 83 est la bombe de 1 000 livres, environ 450 kg, de la série Mk 80 de bombes d''usage général à faible traînée, en service américain depuis les années 1950. Son corps d''acier profilé permet l''emport extérieur sur les avions rapides, et sa masse exacte varie selon les fusées et l''empennage.

Elle sert aussi de charge à des armes guidées, comme les GBU-16 Paveway et GBU-32 JDAM, ou à des mines marines. Elle est surtout utilisée par l''US Navy. Des JF-17 pakistanais l''ont employée en 2019, munie d''un kit d''allonge de portée.', 'The Mk 83 is the 1,000-pound (about 450 kg) member of the Mk 80 series of low-drag general-purpose bombs, in US service since the 1950s. Its streamlined steel body suits external carriage on fast aircraft, and its exact weight varies with fuzes and fins.

It also serves as the warhead of guided weapons such as the GBU-16 Paveway and GBU-32 JDAM, and of sea mines. It is used mostly by the US Navy. Pakistani JF-17s used it with a range extension kit in 2019.', 'https://en.wikipedia.org/wiki/Mark_83_bomb', '/assets/weapons/mk-83.jpg?v=e477ec55', 'U.S. Navy photo by Photographer''s Mate Airman Michael Chappell.', 'Public domain', 'https://commons.wikimedia.org/wiki/File:US_Navy_040329-N-7191C-001_Aviation_Ordnanceman_assigned_to_the_Black_Knights_of_Strike_Fighter_Squadron_One_Five_Four_(VFA-154)_transport_a_full_skid_of_MK-83_general_purpose,_1,000_pound_inert_practice_bombs.jpg', 1165, 699),
  ('Mk 84', 'USA', NULL, 'Bombe lisse d''usage général de 2 000 livres, la plus lourde de la série Mk 80', '2,000 lb general-purpose bomb, the largest of the Mk 80 series', 'bombe', NULL, NULL, 925, NULL, NULL, NULL, 'La Mk 84, appelée aussi BLU-117, est la plus grosse bombe d''usage général de la série américaine Mk 80. D''un poids nominal de 2 000 livres, soit environ 900 kg, elle a une enveloppe d''acier profilée pour limiter la traînée. Entrée en service pendant la guerre du Vietnam, elle a ensuite été employée dans le Golfe, en Yougoslavie, en Afghanistan et en Irak.

Elle sert aussi de charge à de nombreuses armes guidées, comme les Paveway GBU-10 et GBU-24, la GBU-15 ou la GBU-31 JDAM. Son usage à Gaza, où les États-Unis en ont fourni des milliers à Israël, a été très contesté en raison des victimes civiles.', 'The Mk 84, also known as BLU-117, is the largest general-purpose bomb of the American Mk 80 series. With a nominal weight of 2,000 lb, about 900 kg, it has a streamlined steel casing that keeps drag low. It entered service during the Vietnam War and was later used in the Gulf, over Yugoslavia, in Afghanistan and in Iraq.

It also forms the warhead of many guided weapons, including the Paveway GBU-10 and GBU-24, the GBU-15 and the GBU-31 JDAM. Its use in Gaza, after the United States supplied thousands to Israel, has been strongly criticised because of civilian deaths.', 'https://en.wikipedia.org/wiki/Mark_84_bomb', '/assets/weapons/mk-84.jpg?v=c0441dc8', NULL, 'Public domain', 'https://commons.wikimedia.org/wiki/File:Mk-84_xxl.jpg', 1148, 294),
  ('NEB', 'TUR', NULL, 'Bombe perforante turque contre les abris et ouvrages enterrés', 'Turkish penetrator bomb against shelters and buried targets', 'bombe', 'TÜBİTAK SAGE', 2020, 870, NULL, NULL, NULL, 'La NEB, pour Nüfuz Edici Bomba ou bombe pénétrante, est développée par l''institut turc TÜBİTAK SAGE pour atteindre des abris et des ouvrages en béton, en surface ou enterrés. La version NEB-84 est présentée par son fabricant comme le premier système perforant conçu en Turquie.

Elle pèse environ 870 kg et reprend les dimensions extérieures et la répartition des masses de la bombe Mk 84, de sorte qu''un avion apte à emporter cette dernière peut la recevoir. Les premières livraisons aux forces turques sont datées de 2020, et son emport par le drone Akıncı était en préparation en 2021.', 'The NEB, for Nüfuz Edici Bomba or penetrating bomb, is developed by the Turkish institute TÜBİTAK SAGE to reach shelters and concrete structures, on the surface or buried. Its maker presents the NEB-84 version as the first penetrator system designed in Türkiye.

It weighs about 870 kg and copies the external shape and mass distribution of the Mk 84 bomb, so that an aircraft able to carry the latter can take it. First deliveries to the Turkish forces are dated to 2020, and in 2021 the Akıncı drone was being prepared to carry it.', 'https://www.sage.tubitak.gov.tr/en/shelter-penetrator-munitions/neb-84/
https://turdef.com/article/baykar-s-akinci-to-penetrate-with-sage-s-neb
https://en.wikipedia.org/wiki/N%C3%BCfuz_Edici_Bomba', '/assets/weapons/neb.jpg?v=7c4c139f', 'Rhk111', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:NEB_Penetrator_Bomb_at_ADAS_2018.jpg', 1280, 512),
  ('ODAB-500', 'RUS', NULL, 'Bombe soviétique thermobarique, dite à explosion combustible-air', 'Soviet thermobaric, or fuel-air, bomb', 'bombe', NULL, NULL, NULL, NULL, NULL, NULL, 'L''ODAB-500 est une bombe soviétique dite thermobarique. Elle disperse un nuage de combustible qui s''enflamme avec l''oxygène de l''air et produit un souffle plus durable que celui d''une bombe classique, particulièrement destructeur dans les espaces clos comme les grottes ou les abris. Elle s''inscrit dans les travaux soviétiques qui ont suivi les armes américaines employées au Vietnam.

En Afghanistan, des MiG-27 ont utilisé des versions ODAB-500, jugées peu fiables et dangereuses pour les équipes au sol. Certains affirment que l''armée syrienne a employé une ODAB-500PM à Azaz en 2012.', 'The ODAB-500 is a Soviet thermobaric bomb. It scatters a cloud of fuel that ignites using the oxygen in the air and produces a longer-lasting blast than a conventional bomb, especially destructive in enclosed spaces such as caves or shelters. It belongs to the Soviet work that followed American weapons of this kind used in Vietnam.

In Afghanistan, MiG-27s used ODAB-500 versions, which were found unreliable and dangerous to ground crews. Some have contended that Syrian forces used an ODAB-500PM at Azaz in 2012.', 'https://en.wikipedia.org/wiki/Thermobaric_weapon', '/assets/weapons/odab-500.jpg?v=4fc5492c', 'Vitaly V. Kuzmin', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:MAKS2015part7-47.jpg', 1280, 468),
  ('OFAB-100-120', 'RUS', NULL, 'Petite bombe à fragmentation et effet de souffle de la classe des 100 kg', 'Small blast-fragmentation bomb in the 100 kg class', 'bombe', NULL, NULL, 123, NULL, NULL, NULL, 'L''OFAB-100-120 est une petite bombe lisse soviétique puis russe de la classe des 100 kg, à effet de souffle et de fragmentation. Elle vise le personnel à découvert, l''infanterie motorisée en colonne ou déployée, le matériel faiblement blindé et les installations militaires ou industrielles.

Sa conception cherche à répartir les éclats de façon plus dense dans la zone mortelle qu''avec une bombe d''emploi général. Elle peut être larguée entre 500 et 15 000 mètres d''altitude et s''accroche aussi à des points d''emport au standard de l''OTAN. Un grand nombre d''avions de combat russes peuvent l''emporter.', 'The OFAB-100-120 is a small Soviet, then Russian, unguided bomb in the 100 kg class with blast and fragmentation effects. It is aimed at troops in the open, motorised infantry on the march or deployed, lightly armoured equipment, and military or industrial facilities.

Its design aims for a denser spread of fragments within the lethal area than a general-purpose bomb would give. It can be released from 500 to 15,000 metres and can also be hung on NATO-standard racks. Many Russian combat aircraft are able to carry it.', 'https://en.wikipedia.org/wiki/OFAB-100-120', '/assets/weapons/ofab-100-120.jpg?v=7c9d36bb', 'Vitaly V. Kuzmin', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:OFAB-100-120_aerial_bomb_in_Park_Patriot_01.jpg', 1280, 695),
  ('OFAB-250', 'RUS', NULL, 'Bombe lisse soviétique à effet de souffle et d''éclats, classe 250 kg', 'Soviet unguided blast and fragmentation bomb, 250 kg class', 'bombe', NULL, NULL, 250, NULL, NULL, NULL, 'L''OFAB-250 est une bombe d''origine soviétique de la classe des 250 kg. Dans la nomenclature russe, la lettre O ajoutée au sigle FAB signale un effet de fragmentation : la bombe associe au souffle une projection d''éclats, utile contre le personnel et le matériel peu protégé.

Elle ne possède ni guidage ni propulsion. La famille à laquelle elle se rattache a connu en 1962 une génération de bombes profilées à faible traînée, en tailles de 250 et 500 kg, conçues pour être accrochées à l''extérieur des chasseurs-bombardiers.', 'The OFAB-250 is a bomb of Soviet origin in the 250 kg class. In Russian nomenclature, the letter O added to the FAB abbreviation indicates a fragmentation effect: the bomb combines blast with a spray of fragments, useful against personnel and lightly protected equipment.

It has neither guidance nor propulsion. The family it belongs to gained a generation of streamlined, low-drag bombs in 1962, in 250 and 500 kg sizes, designed to be hung externally on fighter-bombers.', 'https://en.wikipedia.org/wiki/General-purpose_bomb', '/assets/weapons/ofab-250.jpg?v=f7811da2', 'George Chernilevsky', 'Public domain', 'https://commons.wikimedia.org/wiki/File:Bomb_OFAB-250-270_2009_G1.jpg', 1280, 424),
  ('RBK-250', 'RUS', NULL, 'Bombe à sous-munitions soviétique de la classe 250 kg', 'Soviet cluster bomb of the 250 kg class', 'bombe', NULL, NULL, 250, NULL, NULL, NULL, 'La RBK-250 est une bombe à sous-munitions d''origine soviétique, de la classe des 250 kg. Elle mesure environ 2,3 m de long pour 40 cm de diamètre. Au lieu d''exploser d''un seul bloc, elle renferme un ensemble de petites bombes qu''elle disperse, afin de couvrir une surface plus étendue qu''une bombe classique de même masse.

Chaque sous-munition mesure environ 33 cm de long et pèse près de 3 kg. Les sources ouvertes consultées ne précisent ni sa date d''entrée en service ni son emploi au combat.', 'The RBK-250 is a cluster bomb of Soviet origin in the 250 kg class. It is about 2.3 m long and 40 cm across. Instead of exploding as a single block, it holds a load of small bombs that it scatters, so as to cover a wider area than a conventional bomb of the same weight.

Each bomblet is about 33 cm long and weighs nearly 3 kg. The open sources consulted give neither its date of entry into service nor any record of its use in combat.', 'https://en.wikipedia.org/wiki/RBK-250', '/assets/weapons/rbk-250.jpg?v=bb996c6d', 'George Chernilevsky', 'Public domain', 'https://commons.wikimedia.org/wiki/File:RBK250_cassette_bomb_G1.jpg', 1280, 501),
  ('RBK-500', 'RUS', NULL, 'Bombe soviétique à sous-munitions de 500 kg', 'Soviet 500 kg cluster bomb', 'bombe', 'Bazalt', 1987, 500, NULL, NULL, NULL, 'La RBK-500 est une bombe à sous-munitions de 500 kg, c''est-à-dire un conteneur qui s''ouvre après le largage pour disperser des charges plus petites. La version la mieux décrite emporte quinze sous-munitions antichars SPBE-D, développées par le bureau Bazalt, qui recherchent la chaleur des véhicules à l''aide d''un capteur infrarouge. Elle est entrée en service dans l''aviation soviétique en 1987.

Depuis 2023, les forces russes en équipent certaines d''un kit de vol plané et de guidage, qui permet de les larguer à distance des défenses ukrainiennes.', 'The RBK-500 is a 500 kg cluster bomb, a container that opens after release to scatter smaller charges. The best documented version carries fifteen SPBE-D anti-tank submunitions developed by the Bazalt bureau, which seek the heat of vehicles with an infrared sensor. It entered Soviet Air Force service in 1987.

Since 2023, Russian forces have fitted some with a glide and guidance kit that allows them to be released at a distance from Ukrainian air defences.', 'https://en.wikipedia.org/wiki/RBK-500', '/assets/weapons/rbk-500.jpg?v=72714955', 'Апатинаити', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:%D0%A0%D0%91%D0%9A-500_%D0%A8%D0%9E%D0%90%D0%91-0,5.JPG', 1280, 608),
  ('RPB-1', NULL, NULL, 'Bombe anti-piste emportée par le JF-17', 'Anti-runway bomb carried by the JF-17', 'bombe', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('T-12 Cloudmaker', 'USA', NULL, 'Bombe sismique géante de 43 600 livres destinée au B-36', 'Giant 43,600 lb earthquake bomb intended for the B-36', 'bombe', NULL, 1949, 19777, NULL, NULL, NULL, 'La T-12 Cloudmaker est une bombe dite sismique, héritière des Tallboy et Grand Slam britanniques de Barnes Wallis. Très lourde et profilée, avec un nez épais et durci, elle devait être larguée de très haut, s''enfoncer profondément dans le sol puis détruire bunkers ou viaducs par l''onde de choc transmise à travers la terre.

Développée de 1944 à 1948, elle pesait environ 19,8 tonnes, le double de la plus grosse bombe américaine précédente. Le B-36 fut modifié pour l''emporter et un B-29 adapté servit aux essais. En service de 1949 à 1958, elle n''a jamais été employée au combat.', 'The T-12 Cloudmaker was a so-called earthquake bomb, heir to the British Tallboy and Grand Slam of Barnes Wallis. Very heavy and streamlined, with a thick hardened nose, it was meant to be dropped from great height, bury itself deep in the ground and then destroy bunkers or viaducts with the shock wave carried through the earth.

Developed from 1944 to 1948, it weighed about 19.8 tonnes, twice as much as the previous largest American bomb. The B-36 was modified to carry it and a converted B-29 was used for tests. In service from 1949 to 1958, it was never used in combat.', 'https://en.wikipedia.org/wiki/T-12_Cloudmaker', '/assets/weapons/t-12-cloudmaker.jpg?v=7aed023e', 'Greg Goebel', 'CC BY-SA 2.0', 'https://commons.wikimedia.org/wiki/File:T-12_Cloudmaker_at_USAF_Armament_Museum.jpg', 1280, 641),
  ('Tallboy', 'GBR', NULL, 'Bombe britannique de 5 tonnes dite sismique, de Barnes Wallis', 'British 5-tonne earthquake bomb designed by Barnes Wallis', 'bombe', 'Vickers', 1944, 5443, NULL, NULL, NULL, 'Imaginée par l''ingénieur Barnes Wallis, la Tallboy est une bombe d''environ 5,4 tonnes destinée aux ouvrages fortifiés. Très profilée et mise en rotation par ses ailettes, elle tombait à grande vitesse, s''enfonçait profondément puis explosait après un délai, ébranlant les fondations. Seuls des Lancaster modifiés pouvaient l''emporter. Employée à partir de juin 1944 par les escadrons 9 et 617 de la RAF, elle a frappé le tunnel de Saumur et le site de La Coupole, et servi à couler le cuirassé Tirpitz. Les Américains en ont tiré la T-10.', 'Conceived by the engineer Barnes Wallis, the Tallboy was a bomb of about 5.4 tonnes intended for fortified structures. Very streamlined and spun by its fins, it fell at great speed, buried itself deep and exploded after a delay, shaking foundations. Only modified Lancasters could carry it. Used from June 1944 by Nos. 9 and 617 Squadrons of the RAF, it struck the Saumur tunnel and the La Coupole site, and was used to sink the battleship Tirpitz. The Americans derived the T-10 from it.', 'https://en.wikipedia.org/wiki/Tallboy_(bomb)', '/assets/weapons/tallboy.jpg?v=917ae6ce', 'Murgatroyd49', 'CC BY 4.0', 'https://commons.wikimedia.org/wiki/File:Tallboy_at_Brooklands.jpg', 833, 482),
  ('ZAB-250', 'RUS', NULL, 'Bombe incendiaire soviétique de la classe des 250 kg', 'Soviet incendiary bomb of the 250 kg class', 'bombe', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('ZAB-500', 'RUS', NULL, 'Bombe incendiaire soviétique de la famille ZAB', 'Soviet incendiary bomb of the ZAB family', 'bombe', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('ZB-500', 'RUS', NULL, 'Bombe incendiaire soviétique de la classe des 500 kg', 'Soviet incendiary bomb in the 500 kg class', 'bombe', NULL, NULL, 495, NULL, NULL, NULL, 'La ZB-500 est une bombe incendiaire soviétique de la classe des 500 kg. La version la plus répandue, ZB-500Sh, a un corps cylindrique sans ailettes : après le largage, elle bascule et la traînée l''écarte de l''avion. À l''impact, une charge disperse et enflamme un produit comparable au napalm.

Elle vise les dépôts de carburant, les constructions en bois, l''infanterie et les véhicules non blindés à découvert. Elle peut être larguée à basse altitude, entre 30 et 1 000 mètres. Apparue vers la fin de la guerre froide, elle reste en service sur de nombreux avions d''attaque.', 'The ZB-500 is a Soviet incendiary bomb in the 500 kg class. The most common version, the ZB-500Sh, has a cylindrical body without fins: after release it tumbles and drag carries it away from the aircraft. On impact a charge scatters and ignites a substance comparable to napalm.

It is aimed at fuel depots, wooden structures, infantry and unarmoured vehicles in the open. It can be released at low level, between 30 and 1,000 metres. Introduced late in the Cold War, it remains in service on many attack aircraft.', 'https://weaponsystems.net/system/1463-ZB-500Sh', '/assets/weapons/zb-500.jpg?v=c400aaa5', 'Vitaly V. Kuzmin', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:ZB-500_in_Park_Patriot_01.jpg', 1280, 683),
  ('AASM Hammer', 'FRA', NULL, 'Bombe guidée modulaire française à propulseur d''appoint', 'French modular guided bomb with a rocket booster', 'bombe-guidee', 'Safran', 2007, 340, 70, NULL, NULL, 'L''AASM, ou Hammer, est une arme française de précision à distance de sécurité. Un kit de guidage à l''avant et un ensemble à l''arrière, avec ailettes et moteur-fusée, se montent sur des bombes de 125 à 1 000 kg. Le guidage associe inertie et GPS, complétés selon la version par l''infrarouge ou le laser. La version de 250 kg porte à plus de 70 km.

Entré en service en 2007 sur Rafale, il a connu le feu en Afghanistan en 2008, puis en Libye. Depuis 2024, la France le fournit à l''Ukraine, dont les avions de conception soviétique ont été adaptés.', 'The AASM, or Hammer, is a French precision stand-off weapon. A guidance kit on the nose and a tail unit with fins and a rocket motor fit onto bombs from 125 to 1,000 kg. Guidance combines inertial navigation and GPS, backed in some versions by infrared or laser homing. The 250 kg version reaches more than 70 km.

It entered service on the Rafale in 2007, first saw combat in Afghanistan in 2008 and was then used over Libya. Since 2024 France has supplied it to Ukraine, whose Soviet-designed aircraft were adapted to carry it.', 'https://en.wikipedia.org/wiki/Armement_Air-Sol_Modulaire', '/assets/weapons/aasm-hammer.jpg?v=8f8019e0', 'Artvill', 'CC BY 4.0', 'https://commons.wikimedia.org/wiki/File:Hammer_250_XLR_au_Salon_du_Bourget_2025.jpg', 1280, 478),
  ('AGM-123 Skipper', 'USA', NULL, 'Bombe guidée par laser dotée d''un moteur-fusée, surtout contre les navires', 'Rocket-assisted laser-guided bomb, mainly for attacking ships', 'bombe-guidee', 'Emerson Electric', 1985, 582, 25, 500, NULL, 'Le Skipper II associe une bombe Mk 83 d''environ 450 kg, un kit de guidage laser Paveway et un moteur-fusée. Développé au centre d''essais naval de China Lake, il permettait à l''avion de tirer de plus loin qu''avec une bombe lisse et donc de rester à distance de la défense antiaérienne. La marine américaine le destinait avant tout à la lutte contre les navires.

Le 18 avril 1988, pendant l''opération Praying Mantis, quatre Skipper tirés par des A-6E contribuèrent à couler la frégate iranienne Sahand. Il servit encore contre des bâtiments irakiens pendant la guerre du Golfe.', 'The Skipper II combines a Mk 83 bomb of about 450 kg, a Paveway laser guidance kit and a rocket motor. Developed at the China Lake naval weapons centre, it let the launch aircraft release from farther away than with a free-fall bomb and so keep clear of air defences. The US Navy intended it mainly for use against ships.

On 18 April 1988, during Operation Praying Mantis, four Skippers fired by A-6Es helped sink the Iranian frigate Sahand. It was used again against Iraqi vessels in the Gulf War.', 'https://en.wikipedia.org/wiki/AGM-123_Skipper_II', '/assets/weapons/agm-123-skipper.jpg?v=0d530ff0', 'Navy', 'Public domain', 'https://commons.wikimedia.org/wiki/File:AGM-123_Skipper_II.jpg', 1160, 465),
  ('AGM-154 JSOW', 'USA', NULL, 'Bombe planante guidée tirée hors de portée des défenses adverses', 'Guided glide bomb released from outside enemy air defences', 'bombe-guidee', 'Texas Instruments', 1999, 483, 130, 330, NULL, 'Le JSOW est une bombe planante à voilure escamotable commune à l''US Navy et à l''US Air Force. Sans moteur, il rejoint sa cible par guidage inertiel et GPS, et peut être largué à une centaine de kilomètres depuis la haute altitude, hors de portée des défenses rapprochées. La version A disperse des sous-munitions, la version C porte une charge unique contre les objectifs durcis, avec un autodirecteur infrarouge.

Conçu par Texas Instruments puis repris par Raytheon, il a été employé pour la première fois en décembre 1998 contre l''Irak, lors de l''opération Desert Fox.', 'JSOW is a glide bomb with pop-out wings shared by the US Navy and Air Force. Unpowered, it finds its target by inertial and GPS guidance and can be released from about 100 kilometres out at high altitude, beyond the reach of point defences. The A version scatters submunitions, while the C version carries a single warhead against hardened targets and has an infrared seeker.

Designed by Texas Instruments and later taken over by Raytheon, it was first used in December 1998 against Iraq during Operation Desert Fox.', 'https://en.wikipedia.org/wiki/AGM-154_Joint_Standoff_Weapon', '/assets/weapons/agm-154-jsow.jpg?v=850199c0', 'Sean Potter', 'Public domain', 'https://commons.wikimedia.org/wiki/File:JSOW_-_240308-M-TZ536-1035.jpg', 1280, 353),
  ('AGM-62 Walleye', 'USA', NULL, 'Bombe planante américaine guidée par télévision', 'American television-guided glide bomb', 'bombe-guidee', 'Martin Marietta', 1967, NULL, NULL, NULL, NULL, 'La Walleye est une bombe planante sans moteur, guidée par télévision, malgré sa désignation de missile. Imaginée par des ingénieurs civils du centre naval de China Lake, elle est produite par Martin Marietta. Le pilote désigne la cible sur un écran, largue l''arme et peut aussitôt se dégager.

En service à partir de 1967, elle est employée au Vietnam contre des centrales et des ponts. Une version plus lourde, Walleye II, contribue à la destruction du pont de Thanh Hoa en 1972. La liaison de données ajoutée ensuite permet de corriger la trajectoire après le largage. L''US Navy s''en sert encore pendant la guerre du Golfe en 1991.', 'The Walleye is an unpowered, television-guided glide bomb, despite its missile designation. Conceived by civilian engineers at the China Lake naval test centre, it was produced by Martin Marietta. The pilot designates the target on a screen, releases the weapon and can turn away at once.

It entered service in 1967 and was used in Vietnam against power stations and bridges. A heavier version, Walleye II, helped to bring down the Thanh Hoa bridge in 1972. A data link added later allowed the path to be corrected after release. The US Navy still used it in the 1991 Gulf War.', 'https://en.wikipedia.org/wiki/AGM-62_Walleye', '/assets/weapons/agm-62-walleye.jpg?v=605ce62c', 'U.S. Air Force', 'Public domain', 'https://commons.wikimedia.org/wiki/File:AGM-62_Walleye.jpg', 1280, 785),
  ('Al Tariq', NULL, NULL, 'Kit de guidage modulaire qui transforme une bombe en arme de précision à distance', 'Modular guidance kit turning a bomb into a stand-off precision weapon', 'bombe-guidee', 'Al Tariq (EDGE)', NULL, NULL, 120, NULL, NULL, 'Al Tariq est une famille modulaire de munitions de précision des Émirats arabes unis, fondée sur le kit de guidage Umbani de l''entreprise sud-africaine Denel Dynamics. Elle est issue d''une coentreprise créée en 2012 avec Denel et relève aujourd''hui du groupe EDGE. Le kit s''adapte aux bombes Mk 81, Mk 82 et Mk 83.

Avec des ailes en option, la portée annoncée atteint environ 120 km. L''aviation émiratie l''emploie depuis plusieurs années sur ses Mirage 2000-9 et ses Hawk.', 'Al Tariq is a modular family of precision munitions from the United Arab Emirates, based on the Umbani guidance kit of the South African company Denel Dynamics. It came out of a joint venture set up with Denel in 2012 and now belongs to the EDGE group. The kit fits Mk 81, Mk 82 and Mk 83 bombs.

With optional wings, the stated range reaches about 120 km. The Emirati air force has used it for several years on its Mirage 2000-9s and Hawks.', 'https://www.airforce-technology.com/projects/al-tariq-lr-long-range-precision-guided-munition-pgm-uae/
https://flightglobal.com/edge-a-new-global-force-in-aerospace-and-defence/powered-by-precision/146010.article
https://en.wikipedia.org/wiki/Denel_Dynamics_Umbani', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Bozok', 'TUR', NULL, 'Petite munition turque à guidage laser pour drones', 'Small Turkish laser-guided munition for drones', 'bombe-guidee', 'TÜBİTAK SAGE', NULL, 16, 17, 120, NULL, 'Bozok est une petite munition guidée développée par l''institut turc TÜBİTAK SAGE pour armer des drones. D''environ 16 kg, 80 cm de long et 120 mm de diamètre, elle est conçue pour l''emport multiple et pour limiter les risques pour les forces amies.

Pendant le vol, une centrale inertielle la dirige vers la zone visée. Dans la phase finale, un autodirecteur suit la tache d''un faisceau laser pointé sur la cible. Le fabricant annonce aujourd''hui une portée de plus de 17 km, et la production en série a été annoncée en 2022.', 'Bozok is a small guided munition developed by the Turkish institute TÜBİTAK SAGE to arm drones. Weighing about 16 kg, 80 cm long and 120 mm in diameter, it is designed to be carried in numbers and to limit the risk to friendly forces.

In flight, an inertial unit steers it towards the target area. In the final phase, a seeker follows the spot of a laser beam aimed at the target. The maker now quotes a range of more than 17 km, and series production was announced in 2022.', 'https://www.sage.tubitak.gov.tr/en/uav-munition/bozok/
https://defensenews.com/global/mideast-africa/2022/06/07/turkey-starts-mass-production-of-miniature-drone-missile', NULL, NULL, NULL, NULL, NULL, NULL),
  ('CS/BBC5', 'CHN', NULL, 'Conteneur planant chinois de 500 kg guidé par satellite', 'Chinese 500 kg satellite-guided glide dispenser', 'bombe-guidee', NULL, NULL, 500, NULL, NULL, NULL, 'La CS/BBC5, aussi appelée YJ-6, est une arme planante chinoise d''environ 500 kg guidée par satellite. Elle est larguée à distance de l''objectif, se dirige ensuite seule et peut emporter des sous-munitions ou une charge unique. Les sources la comparent à l''AGM-154 JSOW américain.

Le groupe China South Industries a dévoilé ses séries de bombes guidées YL et YJ au salon de Zhuhai en 2012. Des images diffusées par la télévision chinoise en 2020 ont montré six petites ailettes de queue améliorant le contrôle en vol.', 'The CS/BBC5, also known as YJ-6, is a Chinese satellite-guided glide weapon of about 500 kg. It is released at a distance from the target, then steers itself, and can carry submunitions or a single warhead. Sources compare it to the American AGM-154 JSOW.

The China South Industries group unveiled its YL and YJ series of guided bombs at the Zhuhai air show in 2012. Footage broadcast by Chinese television in 2020 showed six tail strakes that improve control in flight.', 'https://en.wikipedia.org/wiki/YL_PGB', NULL, NULL, NULL, NULL, NULL, NULL),
  ('CS/BBM3 (YL-12)', 'CHN', NULL, 'Petite bombe guidée chinoise par satellite ou laser, pour drones', 'Small Chinese satellite or laser guided bomb for drones', 'bombe-guidee', 'Norinco', NULL, 50, NULL, NULL, NULL, 'La CS/BBM3, aussi appelée YL-12, est une petite bombe guidée chinoise de 50 kg. Elle appartient à la série YL, ou Yunlei, du groupe China South Industries, et elle est commercialisée par Norinco. Son guidage s''appuie sur la navigation par satellite ou sur un laser désignant la cible.

Sa faible masse la destine aux drones armés. Elle figurait parmi les armements proposés pour le drone de haute altitude Cloud Shadow lors de sa présentation au salon de Zhuhai en novembre 2016. Son emploi au combat n''est pas documenté.', 'The CS/BBM3, also known as YL-12, is a small Chinese guided bomb weighing 50 kg. It belongs to the YL, or Yunlei, series of the China South Industries group and is marketed by Norinco. It is guided by satellite navigation or by a laser marking the target.

Its low weight suits it to armed drones. It was among the weapons offered for the Cloud Shadow high-altitude drone when it was unveiled at the Zhuhai air show in November 2016. No combat use is documented.', 'https://en.wikipedia.org/wiki/YL_PGB
https://www.airforce-technology.com/projects/cloud-shadow-unmanned-aerial-vehicle-uav/', NULL, NULL, NULL, NULL, NULL, NULL),
  ('FT-1', 'CHN', NULL, 'Bombe guidée chinoise de 500 kg à guidage inertiel et satellitaire', 'Chinese 500 kg guided bomb with inertial and satellite guidance', 'bombe-guidee', 'CALT', 2006, 510, 19, NULL, NULL, 'La FT-1 appartient à la famille Fei Teng de munitions guidées, développée par l''académie chinoise CALT et présentée au salon de Zhuhai en 2006. Elle consiste en un kit ajouté à une bombe lisse de la classe 500 kg, avec des surfaces de guidage en croix et de petites ailettes latérales. La navigation inertielle, recalée par satellite, la conduit vers des coordonnées connues. Sa portée annoncée atteint environ 19 km, avec une précision donnée à 20 mètres ou moins. Ses performances sont comparées à celles de la JDAM américaine GBU-32.', 'The FT-1 belongs to the Fei Teng family of guided munitions, developed by China''s CALT academy and shown at the Zhuhai air show in 2006. It is a kit fitted to a 500 kg class unguided bomb, with cross-shaped control surfaces and small side strakes. Inertial navigation, updated by satellite, takes it to known coordinates. Its quoted range is about 19 km, with a stated accuracy of 20 metres or better. Its performance is compared to that of the American GBU-32 JDAM.', 'https://en.wikipedia.org/wiki/FT_PGB', NULL, NULL, NULL, NULL, NULL, NULL),
  ('FT-10', 'CHN', NULL, 'Petite bombe guidée par satellite de la classe 25 kg, pour drones', 'Small 25 kg class satellite-guided bomb for drones', 'bombe-guidee', 'CALT', NULL, NULL, NULL, NULL, NULL, 'La FT-10 est la plus petite bombe guidée par satellite de la série chinoise Fei Teng, conçue par l''académie CALT. De la classe des 25 kg, elle porte des gouvernes en croix et suit une navigation par satellite et inertielle, compatible avec les réseaux BeiDou, GPS et GLONASS. Comme la FT-9, plus lourde, sa faible masse la destine notamment aux drones armés tels que le Wing Loong II, qui ne peuvent emporter des bombes de plusieurs centaines de kilos en nombre.', 'The FT-10 is the smallest satellite-guided bomb in China''s Fei Teng series, designed by the CALT academy. In the 25 kg class, it has cross-shaped control surfaces and relies on satellite and inertial navigation compatible with the BeiDou, GPS and GLONASS networks. Like the heavier FT-9, its low weight makes it particularly suited to armed drones such as the Wing Loong II, which cannot carry many bombs weighing several hundred kilograms.', 'https://en.wikipedia.org/wiki/FT_PGB', NULL, NULL, NULL, NULL, NULL, NULL),
  ('FT-7', 'CHN', NULL, 'Bombe planante chinoise guidée, à ailes en losange, classe 130 kg', 'Chinese guided glide bomb with diamond wings, 130 kg class', 'bombe-guidee', 'CALT', NULL, NULL, 88, NULL, NULL, 'La FT-7 est une bombe guidée de la série chinoise Fei Teng, produite par l''académie CALT. De la classe des 130 kg, elle reçoit des ailes en losange qui lui permettent de planer loin de son point de largage, tandis que la navigation inertielle et satellitaire la dirige vers sa cible. La portée annoncée va de 58 à 88 km, selon les conditions de largage, pour une précision donnée à 15 mètres ou moins. Une variante, la FT-7A, remplace ces ailes par des gouvernes en croix et accepte divers autodirecteurs.', 'The FT-7 is a guided bomb in China''s Fei Teng series, produced by the CALT academy. In the 130 kg class, it has diamond-shaped wings that let it glide far from its release point, while inertial and satellite navigation steers it to the target. The quoted range is 58 to 88 km depending on release conditions, with a stated accuracy of 15 metres or better. A variant, the FT-7A, replaces these wings with cross-shaped control surfaces and accepts several types of seeker.', 'https://en.wikipedia.org/wiki/FT_PGB', NULL, NULL, NULL, NULL, NULL, NULL),
  ('FT-9', 'CHN', NULL, 'Bombe guidée légère chinoise de la classe 50 kg, pour drones', 'Light Chinese guided bomb in the 50 kg class, for drones', 'bombe-guidee', 'CALT', NULL, 42, 20, NULL, NULL, 'La FT-9 est une bombe guidée légère de la série chinoise Fei Teng, produite par l''académie CALT. Classée à 50 kg, elle pèse environ 42 kg au lancement et se dirige grâce à des gouvernes en croix. Elle associe navigation inertielle et satellitaire, et peut recevoir pour la phase finale un guidage laser, télévisuel ou infrarouge. Sa portée annoncée va de 5 à 20 km. Elle équipe notamment les drones de combat chinois, comme le Wing Loong II, auxquels elle permet de frapper des cibles peu étendues.', 'The FT-9 is a light guided bomb in China''s Fei Teng series, produced by the CALT academy. Rated in the 50 kg class, it weighs about 42 kg at launch and steers with cross-shaped control surfaces. It combines inertial and satellite navigation and can take a laser, television or infrared seeker for the final phase. Its quoted range is 5 to 20 km. It notably arms Chinese combat drones such as the Wing Loong II, allowing them to strike small targets.', 'https://en.wikipedia.org/wiki/FT_PGB', NULL, NULL, NULL, NULL, NULL, NULL),
  ('GB-2A', 'CHN', NULL, 'Bombe guidée chinoise de la famille GB', 'Chinese guided bomb of the GB family', 'bombe-guidee', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('GB-4', 'CHN', NULL, 'Bombe guidée chinoise de 100 kg pour drones armés', 'Chinese 100 kg guided bomb for armed drones', 'bombe-guidee', 'Harbin Jiancheng', NULL, 100, NULL, NULL, NULL, 'La GB-4 est une bombe guidée chinoise d''environ 100 kg, issue de la série de munitions de précision mise au point par Harbin Jiancheng, filiale du groupe Norinco. La version de base se guide sur la tache d''un laser. Une version actualisée reçoit un autodirecteur plus récent et associe ce laser à la navigation inertielle et par satellite.

En 2014, au salon de Zhuhai, elle figurait parmi les armes présentées avec le drone Wing Loong I.', 'The GB-4 is a Chinese guided bomb of about 100 kg, part of the series of precision munitions developed by Harbin Jiancheng, a subsidiary of the Norinco group. The basic version homes on a laser spot. An updated version has a newer seeker and combines that laser with inertial and satellite navigation.

At the 2014 Zhuhai air show, it was among the weapons displayed with the Wing Loong I drone.', 'https://en.wikipedia.org/wiki/TG_PGB
https://armyrecognition.com/archives/archives-land-defense/land-defense-2014/wing-loong-i-airshow-china-2014-press-release-21-november-2014-uk', NULL, NULL, NULL, NULL, NULL, NULL),
  ('GB-5', 'CHN', NULL, 'Bombe guidée chinoise de la série GB', 'Chinese guided bomb of the GB series', 'bombe-guidee', 'Norinco', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.wikipedia.org/wiki/GB_PGB', NULL, NULL, NULL, NULL, NULL, NULL),
  ('GB-6', 'CHN', NULL, 'Arme planante guidée chinoise de la série GB', 'Chinese guided glide weapon of the GB series', 'bombe-guidee', 'Norinco', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.globalsecurity.org/military/world/china/yj-6.htm', NULL, NULL, NULL, NULL, NULL, NULL),
  ('GB-7', 'CHN', NULL, 'Bombe guidée chinoise de la série GB', 'Chinese guided bomb of the GB series', 'bombe-guidee', 'Norinco', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.wikipedia.org/wiki/GB_PGB', NULL, NULL, NULL, NULL, NULL, NULL),
  ('GBU-10 Paveway II', 'USA', NULL, 'Bombe guidée laser fondée sur la bombe Mk 84', 'Laser-guided bomb based on the Mk 84', 'bombe-guidee', NULL, 1976, 907, NULL, NULL, NULL, 'La GBU-10 Paveway II transforme la bombe Mk 84 de 2 000 livres en arme guidée par laser : un autodirecteur placé à l''avant suit la tache d''un faisceau pointé sur la cible, et des ailettes corrigent la trajectoire. Sans moteur, elle est entrée en service vers 1976 et existe en plusieurs variantes.

Elle a été employée par de nombreuses forces aériennes. Le 14 février 1991, un F-15E américain a détruit en vol un hélicoptère irakien Mi-24 avec une bombe de ce type. Des versions recevant en plus un guidage par satellite ont ensuite été développées.', 'The GBU-10 Paveway II turns the 2,000 lb Mk 84 bomb into a laser-guided weapon: a seeker at the front follows the spot of a beam aimed at the target, and fins correct the path. Unpowered, it entered service around 1976 and exists in several variants.

It has been used by many air forces. On 14 February 1991, an American F-15E destroyed an Iraqi Mi-24 helicopter in flight with one of these bombs. Versions that add satellite guidance were developed later.', 'https://en.wikipedia.org/wiki/GBU-10_Paveway_II', '/assets/weapons/gbu-10-paveway-ii.jpg?v=eff60279', 'SSgt. Glenn B. Lindsey, USAF', 'Public domain', 'https://commons.wikimedia.org/wiki/File:GBU-10_on_51st_TFW_F-4E_1982.JPEG', 1280, 580),
  ('GBU-12 Paveway II', 'USA', NULL, 'Bombe américaine de 230 kg guidée par laser', 'American 230 kg laser-guided bomb', 'bombe-guidee', 'Texas Instruments', 1976, 230, NULL, NULL, NULL, 'La GBU-12 est la version de 230 kg de la famille Paveway II : « Paveway II » désigne le kit de guidage ajouté à une bombe classique. Un autodirecteur suit la tache laser projetée sur la cible, et les gouvernes corrigent la trajectoire par braquages complets successifs, une solution simple et peu coûteuse.

En service depuis 1976, c''est l''une des munitions guidées les plus employées. Pendant la guerre du Golfe, les F-111 ont détruit avec elle 920 chars et blindés irakiens. Elle a aussi servi en Afghanistan et en Irak, et certaines versions ont reçu un guidage par satellite.', 'The GBU-12 is the 230 kg member of the Paveway II family, the name referring to the guidance kit added to a conventional bomb. A seeker follows the laser spot on the target, and the fins correct the path by swinging fully one way or the other, a simple and inexpensive method.

In service since 1976, it is among the most widely used guided weapons. In the Gulf War, F-111s destroyed 920 Iraqi tanks and armoured carriers with it. It also served in Afghanistan and Iraq, and some versions gained satellite guidance.', 'https://en.wikipedia.org/wiki/GBU-12_Paveway_II', '/assets/weapons/gbu-12-paveway-ii.jpg?v=7a379785', 'Tomás Del Coro from Fabulous Las Vegas, Nevada, USA', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:GBU-12_Laser_Guided_Maneuverable_Air_to_Ground_Weapon_(52577287405).jpg', 1280, 571),
  ('GBU-15', 'USA', NULL, 'Bombe planante guidée par télévision ou infrarouge et liaison de données', 'TV or infrared guided glide bomb with a data link', 'bombe-guidee', 'Rockwell', 1975, 1111, 28, NULL, NULL, 'La GBU-15 est une bombe planante sans moteur, constituée d''éléments de guidage et d''ailettes montés sur une Mark 84 ou une BLU-109 pénétrante. Une caméra de télévision, ou une caméra infrarouge pour la nuit, transmet l''image à l''équipage, qui peut verrouiller la cible avant le largage ou piloter la bombe à distance ensuite.

Développée par Rockwell à partir de la GBU-8, elle a été essayée en vol à partir de 1975. Pendant la guerre du Golfe, les 71 exemplaires employés furent largués par des F-111F, notamment pour arrêter le déversement de pétrole dans le golfe Persique.', 'The GBU-15 is an unpowered glide bomb made of guidance and wing sections fitted to a Mark 84 or a penetrating BLU-109. A television camera, or an infrared one for night use, sends the picture to the crew, who can lock on to the target before release or fly the bomb remotely afterwards.

Developed by Rockwell as an improvement on the GBU-8, it began flight testing in 1975. In the Gulf War all 71 used were dropped by F-111Fs, notably to stop oil spilling into the Persian Gulf.', 'https://en.wikipedia.org/wiki/GBU-15', '/assets/weapons/gbu-15.jpg?v=9ab5ba19', 'U.S. Air Force', 'Public domain', 'https://commons.wikimedia.org/wiki/File:AGM-45_AIM-9_and_GBU-15.jpg', 1075, 513),
  ('GBU-16 Paveway II', 'USA', NULL, 'Bombe guidée par laser fondée sur la bombe Mk 83', 'Laser-guided bomb based on the Mk 83', 'bombe-guidee', 'Texas Instruments', 1976, 454, 14.8, 360, NULL, 'La GBU-16 appartient à la famille américaine Paveway : on équipe une bombe d''usage général Mk 83 d''environ 454 kg d''un autodirecteur laser et d''ailettes de guidage. Elle n''a pas de moteur. La cible doit être illuminée par un désignateur laser, tenu par l''avion tireur, un autre appareil ou un observateur au sol, et la bombe suit la tache réfléchie.

La précision progresse très fortement par rapport à une bombe lisse : environ 1 mètre d''écart probable contre près de 95, selon le fabricant Raytheon. Elle est entrée en service vers 1976.', 'The GBU-16 belongs to the American Paveway family: a Mk 83 general-purpose bomb of about 454 kg is fitted with a laser seeker and guidance wings. It has no motor. The target must be marked by a laser designator, held by the launch aircraft, another aircraft or a ground observer, and the bomb follows the reflected spot.

Accuracy improves enormously over an unguided bomb: a circular error probable of about 1 metre against nearly 95, according to the manufacturer Raytheon. It entered service around 1976.', 'https://en.wikipedia.org/wiki/GBU-16_Paveway_II', '/assets/weapons/gbu-16-paveway-ii.jpg?v=1715b9d0', 'U.S. Navy photo by Photographer''s Mate Airman Tommy Gilligan', 'Public domain', 'https://commons.wikimedia.org/wiki/File:US_Navy_041004-N-4565G-003_Aviation_Ordnancemen_move_a_skid_loaded_with_three_GBU-16_1,000_lb._laser_guided_bombs_across_the_flight_deck_aboard_the_conventionally_powered_aircraft_carrier_USS_John_F._Kennedy_(CV_67).jpg', 1280, 613),
  ('GBU-22 Paveway III', 'USA', NULL, 'Bombe guidée laser de la famille Paveway III, sur corps Mk 82 de 227 kg', 'Paveway III laser-guided bomb built on the 227 kg Mk 82 body', 'bombe-guidee', 'Texas Instruments', NULL, NULL, NULL, NULL, NULL, 'La GBU-22 associe un kit de guidage laser Paveway III à une bombe Mk 82 d''environ 227 kg. Le chercheur capte la lumière d''un désignateur laser réfléchie par la cible et des gouvernes avant corrigent la trajectoire. Cette troisième génération, demandée par l''armée de l''air américaine en 1976 et entrée en service en 1986, corrige sa course de façon proportionnelle, ce qui lui donne une plus grande portée de plané et une meilleure précision que la Paveway II.

Développée en même temps que la GBU-24, plus lourde, la GBU-22 n''a pas été adoptée par les États-Unis, qui jugeaient sa charge trop faible. Elle a connu un succès limité à l''exportation.', 'The GBU-22 pairs a Paveway III laser guidance kit with a Mk 82 bomb of about 227 kg. Its seeker picks up light from a laser designator reflected off the target, and forward control surfaces adjust the flight path. This third generation, requested by the US Air Force in 1976 and in service from 1986, steers with proportional guidance, which gives it a longer glide range and better accuracy than Paveway II.

Developed at the same time as the heavier GBU-24, the GBU-22 was not adopted by the United States, which considered its warhead too small. It had limited success on the export market.', 'https://en.wikipedia.org/wiki/Paveway', '/assets/weapons/gbu-22-paveway-iii.jpg?v=ab306282', 'David Monniaux', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:GBU-22_p1220899.jpg', 1280, 614),
  ('GBU-24 Paveway III', 'USA', NULL, 'Bombe guidée laser de 2 000 livres à vol plané allongé', '2,000 lb laser-guided bomb with extended glide', 'bombe-guidee', 'Texas Instruments', 1983, 1050, 30, NULL, NULL, 'La GBU-24 appartient à la troisième génération des bombes guidées Paveway. Un autodirecteur monté à l''avant et un jeu d''ailes à l''arrière transforment une bombe de 2 000 livres, d''emploi général ou perforante, en arme de précision.

Elle se dirige vers la tache d''un faisceau laser projeté depuis l''avion, un autre appareil ou le sol. Sans moteur, elle plane plus loin que la génération précédente. Entrée en service en 1983, coûteuse, elle est réservée aux cibles importantes et défendues ; l''US Navy en a largué 23 en Irak en 2003.', 'The GBU-24 belongs to the third generation of Paveway guided bombs. A seeker on the nose and a wing kit at the rear turn a 2,000 lb general-purpose or penetrating bomb into a precision weapon.

It steers towards the spot of a laser beam aimed from the launch aircraft, another aircraft or the ground. Unpowered, it glides farther than the previous generation. In service since 1983 and expensive, it is kept for important, well-defended targets; the US Navy dropped 23 over Iraq in 2003.', 'https://en.wikipedia.org/wiki/GBU-24_Paveway_III', '/assets/weapons/gbu-24-paveway-iii.jpg?v=a895e2e4', 'David Monniaux', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:GBU-24_p1220862.jpg', 1280, 509),
  ('GBU-250', 'CHN', NULL, 'Bombe guidée chinoise de la classe des 250 kg', 'Chinese guided bomb, 250 kg class', 'bombe-guidee', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('GBU-27 Paveway III', 'USA', NULL, 'Bombe guidée laser perforante adaptée à l''avion furtif F-117', 'Laser-guided penetrating bomb adapted to the F-117 stealth aircraft', 'bombe-guidee', 'Texas Instruments', 1987, 900, 19, NULL, NULL, 'La GBU-27 associe le guidage laser Paveway III au corps de bombe perforant BLU-109. Elle dérive de la GBU-24, remaniée pour pouvoir être emportée par l''avion furtif F-117 Nighthawk. La cible est éclairée par un laser sur lequel la bombe se dirige, ce qui permet de frapper des ouvrages durcis.

Elle a été employée en 1991 pendant la guerre du Golfe, notamment contre l''abri d''Amiriya à Bagdad, où plus de 400 civils irakiens ont été tués. Elle a ensuite servi en Yougoslavie en 1999 et en Irak en 2003.', 'The GBU-27 combines Paveway III laser guidance with the BLU-109 penetrating bomb body. It derives from the GBU-24, reworked so that the F-117 Nighthawk stealth aircraft could carry it. A laser lights the target and the bomb steers onto it, which allows strikes on hardened structures.

It was used in the 1991 Gulf War, notably against the Amiriyah shelter in Baghdad, where more than 400 Iraqi civilians were killed. It later served over Yugoslavia in 1999 and Iraq in 2003.', 'https://en.wikipedia.org/wiki/GBU-27_Paveway_III', NULL, NULL, NULL, NULL, NULL, NULL),
  ('GBU-28', 'USA', NULL, 'Bombe à guidage laser conçue pour détruire les abris enterrés', 'Laser-guided bomb designed to destroy buried bunkers', 'bombe-guidee', 'Watervliet Arsenal', 1991, 2268, 30.5, NULL, NULL, 'La GBU-28 a été créée dans l''urgence pendant la guerre du Golfe, les bombes existantes ne pouvant atteindre les postes de commandement irakiens profondément enterrés. Les premiers corps de bombe furent tirés de tubes d''artillerie réformés. Guidée sur la tache d''un désignateur laser, elle pénètre le sol ou le béton avant que sa fusée à retard ne la fasse exploser. Deux exemplaires seulement ont été largués en février 1991, par des F-111F. Des versions ultérieures ajoutent le GPS. Elle a resservi en 1999, en Afghanistan et en Irak.', 'The GBU-28 was created in a hurry during the Gulf War, as existing bombs could not reach deeply buried Iraqi command posts. The first bomb bodies were made from retired artillery barrels. Homing on the spot of a laser designator, it penetrates earth or concrete before a delay fuze detonates it. Only two were dropped in February 1991, by F-111F aircraft. Later versions added GPS. It was used again in 1999, in Afghanistan and in Iraq.', 'https://en.wikipedia.org/wiki/GBU-28', '/assets/weapons/gbu-28.jpg?v=d8146457', 'TSGT MICHAEL AMMONS, USAF', 'Public domain', 'https://commons.wikimedia.org/wiki/File:USAF_F-15E_releases_GBU-28_(cropped).jpg', 893, 307),
  ('GBU-31 JDAM', 'USA', NULL, 'Bombe de 907 kg dotée d''un kit de guidage inertiel et GPS', '2,000 lb bomb fitted with an inertial and GPS guidance kit', 'bombe-guidee', 'McDonnell Douglas', 1999, 925, 24, NULL, NULL, 'La GBU-31 associe une bombe de 907 kg, Mk 84 ou BLU-109, au kit JDAM : une partie arrière à gouvernes, des surfaces fixées au corps et un guidage inertiel recalé par GPS. Elle vise des coordonnées, de jour comme de nuit et par mauvais temps, sans que l''avion ait à rester sur place.

Le JDAM est né des limites des bombes à guidage laser pendant la guerre du Golfe. La GBU-31 a connu le feu en 1999 au-dessus de la Yougoslavie, larguée par des bombardiers furtifs B-2 partis du Missouri pour des missions d''une trentaine d''heures.', 'The GBU-31 pairs a 2,000 lb bomb, either Mk 84 or BLU-109, with the JDAM kit: a tail section with control surfaces, strakes on the body and inertial guidance corrected by GPS. It flies to set coordinates by day or night and in bad weather, leaving the aircraft free to depart.

JDAM grew out of the limits of laser-guided bombs during the Gulf War. The GBU-31 first saw combat over Yugoslavia in 1999, dropped by B-2 stealth bombers on round trips from Missouri lasting about thirty hours.', 'https://en.wikipedia.org/wiki/Joint_Direct_Attack_Munition', '/assets/weapons/gbu-31-jdam.jpg?v=370d5256', 'U.S. Navy photo by Photographer''s Mate 2nd Class James A. Farrally II.', 'Public domain', 'https://commons.wikimedia.org/wiki/File:US_Navy_020227-N-2722F-030_USS_Stennis_-_JDAM.jpg', 1280, 870),
  ('GBU-32 JDAM', 'USA', NULL, 'Bombe de 454 kg dotée d''un kit de guidage inertiel et GPS', '1,000 lb bomb fitted with an inertial and GPS guidance kit', 'bombe-guidee', 'McDonnell Douglas', 1999, 461, 24, NULL, NULL, 'La GBU-32 est la version intermédiaire de la famille JDAM : une bombe Mk 83 de 454 kg transformée en arme de précision par un kit de guidage. Une centrale inertielle, recalée par GPS, pilote les gouvernes arrière jusqu''aux coordonnées choisies, quelle que soit la météo.

Après le succès du premier modèle, monté sur la bombe de 907 kg, le programme a été étendu fin 1999 aux calibres de 227 et 454 kg. La portée publiée atteint environ 24 km.', 'The GBU-32 is the middle member of the JDAM family: a 1,000 lb Mk 83 bomb turned into a precision weapon by a guidance kit. An inertial unit, corrected by GPS, steers the tail surfaces to the chosen coordinates whatever the weather.

After the success of the first model, built around the 2,000 lb bomb, the programme was extended in late 1999 to the 500 and 1,000 lb sizes. The published range is about 24 km.', 'https://en.wikipedia.org/wiki/Joint_Direct_Attack_Munition', NULL, NULL, NULL, NULL, NULL, NULL),
  ('GBU-38 JDAM', 'USA', NULL, 'Bombe de 227 kg dotée d''un kit de guidage inertiel et GPS', '500 lb bomb fitted with an inertial and GPS guidance kit', 'bombe-guidee', 'McDonnell Douglas', NULL, 254, 24, NULL, NULL, 'La GBU-38 applique le kit JDAM à la bombe Mk 82 de 227 kg, le plus petit des trois calibres courants de la famille. Le guidage inertiel recalé par GPS permet de frapper des coordonnées par tous les temps ; si le signal est brouillé, la centrale inertielle continue seule avec une précision moindre.

Son développement a commencé fin 1999, après les premiers succès de la version de 907 kg. Une variante navale destinée à attaquer les navires, issue de ce modèle, a été essayée en 2025.', 'The GBU-38 applies the JDAM kit to the 500 lb Mk 82 bomb, the smallest of the family''s three common sizes. GPS-corrected inertial guidance lets it hit coordinates in any weather; if the signal is jammed, the inertial unit carries on alone with reduced accuracy.

Development began in late 1999, after the early success of the 2,000 lb version. An anti-ship variant derived from this model was tested in 2025.', 'https://en.wikipedia.org/wiki/Joint_Direct_Attack_Munition', '/assets/weapons/gbu-38-jdam.jpg?v=8743630c', 'U.S. Navy photo by Photographer''s Mate Airman Ryan O''Connor', 'Public domain', 'https://commons.wikimedia.org/wiki/File:US_Navy_041123-N-4308O-075_The_GBU-38_is_a_500-pound_Joint_Direct_Attack_Munition_(JDAM)_that_uses_a_standard_Mk-82_bomb,_and_was_developed_for_precision_bombing_in_urban_warfare.jpg', 1280, 828),
  ('GBU-39 SDB', 'USA', NULL, 'Petite bombe planante guidée de 113 kg à ailes déployables', 'Small 250 lb precision glide bomb with pop-out wings', 'bombe-guidee', 'Boeing', 2006, 129, 110, NULL, NULL, 'La GBU-39 Small Diameter Bomb, produite par Boeing, est une bombe planante de la classe des 113 kg. Sa petite taille permet à un avion d''en emporter beaucoup, quatre tenant à la place d''une bombe de 900 kg, et de limiter les dégâts autour de la cible.

Des ailes se déploient après le largage et portent l''arme à plus de 110 km. La version de base se guide par GPS et navigation inertielle avec une précision d''environ un mètre, et peut percer du béton armé. Employée au combat dès 2006, elle a aussi servi à Gaza et en Ukraine.', 'The GBU-39 Small Diameter Bomb, produced by Boeing, is a glide bomb of the 250 lb class. Its small size lets an aircraft carry many of them, four fitting in place of one 2,000 lb bomb, and limits damage around the target.

Wings unfold after release and carry the weapon more than 110 km. The basic version is guided by GPS and inertial navigation with an accuracy of about one metre, and can penetrate reinforced concrete. First used in combat in 2006, it has also been employed in Gaza and in Ukraine.', 'https://en.wikipedia.org/wiki/GBU-39_Small_Diameter_Bomb', '/assets/weapons/gbu-39-sdb.jpg?v=b7b03115', 'Ministerie van Defensie', 'CC0', 'https://commons.wikimedia.org/wiki/File:GBU39_F-35_02.jpg', 1280, 439),
  ('GBU-43/B MOAB', 'USA', NULL, 'Très grosse bombe américaine guidée par GPS, larguée par avion-cargo', 'Very large American GPS-guided bomb dropped from a cargo aircraft', 'bombe-guidee', 'Air Force Research Laboratory', 2003, 9850, NULL, 1029, NULL, 'La MOAB, pour Massive Ordnance Air Blast, prolonge l''idée de la BLU-82 avec un guidage par GPS. Testée pour la première fois en mars 2003, cette bombe d''environ 9,8 tonnes est sortie de la soute d''un C-130 sur un plateau tiré par des parachutes. Elle explose au-dessus du sol pour agir sur une vaste zone ou dans des espaces encaissés.

Quinze exemplaires ont été fabriqués à McAlester, dans l''Oklahoma. Son seul emploi au combat documenté date d''avril 2017, contre un réseau de tunnels du groupe État islamique en Afghanistan.', 'MOAB, for Massive Ordnance Air Blast, carries the idea of the BLU-82 further by adding GPS guidance. First tested in March 2003, the bomb of about 9.8 tonnes is pulled out of a C-130''s hold on a platform by parachutes. It bursts above the ground to affect a wide area or confined terrain.

Fifteen were built at McAlester, Oklahoma. Its only documented combat use came in April 2017, against an Islamic State tunnel complex in Afghanistan.', 'https://en.wikipedia.org/wiki/GBU-43/B_MOAB', '/assets/weapons/gbu-43-b-moab.jpg?v=9904b774', 'Gatrfan', 'Public domain', 'https://commons.wikimedia.org/wiki/File:MOABdisplay.jpg', 1280, 388),
  ('GBU-44/B Viper Strike', 'USA', NULL, 'Petite bombe planante guidée par GPS et laser, pour drones et avions d''appui', 'Small GPS and laser guided glide bomb for drones and gunships', 'bombe-guidee', 'Northrop Grumman', 2007, 20, 10, NULL, NULL, 'La Viper Strike est une petite bombe planante de 20 kg dérivée de la sous-munition antichar BAT de Northrop Grumman. Le GPS la conduit vers la zone de l''objectif, puis un autodirecteur laser la guide jusqu''à la cible désignée, à plus de 10 km. Sa petite charge limite les dégâts alentour.

Conçue d''abord pour les drones, elle a aussi été intégrée à des avions d''appui dérivés du C-130. Un drone Hunter l''a employée pour la première fois au combat en septembre 2007. MBDA a racheté le programme en 2011, et les forces spéciales américaines l''ont ensuite retirée faute d''efficacité suffisante.', 'The Viper Strike is a small 20 kg glide bomb derived from Northrop Grumman''s BAT anti-tank submunition. GPS takes it to the target area, then a laser seeker guides it to the designated target, more than 10 km away. Its small warhead limits damage nearby.

First designed for drones, it was also fitted to gunships based on the C-130. A Hunter drone first used it in combat in September 2007. MBDA bought the programme in 2011, and US special operations forces later withdrew it because it was not lethal enough.', 'https://en.wikipedia.org/wiki/GBU-44/B_Viper_Strike', NULL, NULL, NULL, NULL, NULL, NULL),
  ('GBU-49', 'USA', NULL, 'Bombe de 227 kg à double guidage, GPS et laser (Enhanced Paveway II)', '227 kg bomb with dual GPS and laser guidance (Enhanced Paveway II)', 'bombe-guidee', 'Raytheon', NULL, NULL, NULL, NULL, NULL, 'La GBU-49, ou Enhanced Paveway II, est la version à double guidage de la GBU-12 produite par Raytheon. Elle ajoute au guidage laser un récepteur GPS qui permet de l''employer par tous les temps, lorsque nuages ou fumées gênent la désignation de la cible. Elle utilise un corps de bombe BLU-133 d''environ 227 kg.

Le laser conserve l''intérêt de pouvoir atteindre des objectifs mobiles. C''est pour cette capacité que le programme F-35 en a accéléré la mise en service en 2017, afin aussi de combler le vide laissé par le retrait anticipé de la bombe à sous-munitions CBU-103.', 'The GBU-49, or Enhanced Paveway II, is Raytheon''s dual-mode version of the GBU-12. It adds a GPS receiver to laser guidance, so it can be used in all weather, when cloud or smoke hinders target designation. It is built on a BLU-133 bomb body of about 227 kg.

The laser mode keeps the ability to hit moving targets. That capability is why the F-35 programme rushed to field the weapon in 2017, also to fill the gap left by the early retirement of the CBU-103 cluster bomb.', 'https://en.wikipedia.org/wiki/Paveway', '/assets/weapons/gbu-49.jpg?v=a888229b', 'rhk111', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:2023-05-12_GBU-49_LGB_002.jpg', 1280, 433),
  ('GBU-53/B StormBreaker', 'USA', NULL, 'Petite bombe planante guidée contre des cibles mobiles par tous temps', 'Small all-weather glide bomb designed to hit moving targets', 'bombe-guidee', 'Raytheon', 2020, 93, 110, NULL, NULL, 'La StormBreaker, d''abord appelée Small Diameter Bomb II, est une petite bombe planante de Raytheon. Développée à partir de 2006, elle doit identifier et frapper à distance des cibles mobiles par tous les temps, y compris dans la poussière.

Elle approche de la zone grâce au GPS et à une centrale inertielle, avec des corrections transmises par liaison de données. Son autodirecteur combine un radar millimétrique, un capteur infrarouge et un récepteur laser. Sa petite taille permet d''en emporter beaucoup : un F-15E peut en porter 28. L''US Air Force a approuvé son emploi opérationnel en 2020.', 'StormBreaker, first known as the Small Diameter Bomb II, is a small glide bomb made by Raytheon. Developed from 2006, it is meant to identify and strike moving targets from a distance in all weather, including in dust.

It flies to the target area using GPS and inertial navigation, with updates sent over a data link. Its seeker combines a millimetre-wave radar, an infrared sensor and a laser receiver. Its small size lets an aircraft carry many: an F-15E can take 28. The US Air Force approved it for operational use in 2020.', 'https://en.wikipedia.org/wiki/GBU-53/B_StormBreaker', '/assets/weapons/gbu-53-b-stormbreaker.jpg?v=4bd95479', 'William Lewis', 'Public domain', 'https://commons.wikimedia.org/wiki/File:GBU-53_StormBreaker_on_F-15E_Strike_Eagle.jpg', 1280, 374),
  ('GBU-54 Laser JDAM', 'USA', NULL, 'Bombe de 227 kg à double guidage, GPS et laser', '500 lb bomb with dual GPS and laser guidance', 'bombe-guidee', 'Boeing', 2008, 261, 24, NULL, NULL, 'La GBU-54 ajoute à la GBU-38 un autodirecteur laser placé dans le nez, mis au point par Boeing avec la firme israélienne Elbit. L''avion ou un tiers illumine la cible, ce qui permet d''atteindre un véhicule en mouvement. Sans désignation laser, la bombe conserve le guidage inertiel et GPS du JDAM.

Cette évolution répond aux besoins apparus en Afghanistan et en Irak. Elle a été employée pour la première fois en août 2008, quand un F-16 a frappé un véhicule en marche dans la province irakienne de Diyala.', 'The GBU-54 adds a nose-mounted laser seeker, developed by Boeing with the Israeli firm Elbit, to the GBU-38. The aircraft or a third party lights up the target, which makes it possible to hit a moving vehicle. Without laser designation, the bomb keeps the JDAM''s inertial and GPS guidance.

The upgrade answered needs that emerged in Afghanistan and Iraq. It was first used in August 2008, when an F-16 struck a moving vehicle in Iraq''s Diyala province.', 'https://en.wikipedia.org/wiki/Joint_Direct_Attack_Munition', '/assets/weapons/gbu-54-laser-jdam.jpg?v=2e870e51', 'Philipp Hayer', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:GAF_GBU-54.jpg', 1152, 440),
  ('GBU-57 MOP', 'USA', NULL, 'Bombe américaine géante guidée contre les abris enterrés', 'Giant American guided bomb against buried bunkers', 'bombe-guidee', 'Boeing', 2011, 13600, NULL, NULL, NULL, 'La GBU-57 MOP est une bombe guidée d''environ 13 600 kg conçue par Boeing pour atteindre des installations profondément enfouies. Le projet, relancé après les frappes de 2003 en Irak où des bombes antiabris avaient échoué, aboutit aux premières livraisons en 2011. Elle perce le sol grâce à son corps en acier très résistant et se guide par satellite et navigation inertielle.

Seul le B-2 est équipé pour l''emporter en opération. Elle est employée pour la première fois le 22 juin 2025, contre les sites nucléaires iraniens de Fordo et Natanz, puis pendant la guerre d''Iran de 2026.', 'The GBU-57 MOP is a guided bomb of about 13,600 kg designed by Boeing to reach deeply buried facilities. The project, revived after bunker-busting bombs failed in Iraq in 2003, led to first deliveries in 2011. Its very strong steel case drives it into the ground, and it is guided by satellite and inertial navigation.

Only the B-2 is equipped to carry it operationally. It was first used on 22 June 2025 against Iran''s nuclear sites at Fordow and Natanz, and again in the 2026 Iran war.', 'https://en.wikipedia.org/wiki/GBU-57A/B_MOP', '/assets/weapons/gbu-57-mop.jpg?v=6366d02b', 'DoD photo', 'Public domain', 'https://commons.wikimedia.org/wiki/File:DTRA_personnel_prepare_to_lift_the_MOP_in_preparation_for_a_test.jpg', 1280, 832),
  ('GBU-58 Paveway II', 'USA', NULL, 'Petite bombe guidée laser Paveway II sur corps Mk 81 de 113 kg', 'Small Paveway II laser-guided bomb on the 113 kg Mk 81 body', 'bombe-guidee', 'Texas Instruments', NULL, NULL, NULL, NULL, NULL, 'La GBU-58 est la plus légère des bombes Paveway II : un kit de guidage laser monté sur une bombe Mk 81 d''environ 113 kg. Un désignateur éclaire la cible, le chercheur capte la lumière réfléchie et de petites gouvernes à l''avant ramènent la bombe vers le point visé.

La famille Paveway est née chez Texas Instruments à partir de 1964 et ses premiers exemplaires ont été essayés au combat au Vietnam en 1968. La Paveway II, apparue au début des années 1970, apporte un chercheur simplifié et plus fiable ainsi que des ailettes arrière déployables qui améliorent son plané.', 'The GBU-58 is the lightest of the Paveway II bombs: a laser guidance kit fitted to a Mk 81 bomb of about 113 kg. A designator illuminates the target, the seeker picks up the reflected light and small forward control surfaces steer the bomb towards the aim point.

The Paveway family was developed by Texas Instruments from 1964, and early examples were combat tested in Vietnam in 1968. Paveway II, introduced in the early 1970s, brought a simpler and more reliable seeker and pop-out rear wings that improve its glide.', 'https://en.wikipedia.org/wiki/Paveway', NULL, NULL, NULL, NULL, NULL, NULL),
  ('GBU-8 HOBOS', 'USA', NULL, 'Bombe de 2 000 livres à autodirecteur optique, employée au Vietnam', '2,000 lb bomb with an electro-optical seeker, used in Vietnam', 'bombe-guidee', 'Rockwell', 1969, 953, 24.5, NULL, NULL, 'La GBU-8 HOBOS est une bombe Mk 84 munie par Rockwell d''un autodirecteur optique et de gouvernes. Le chercheur, placé dans le nez, accroche le contraste de la cible avant le largage, puis la bombe s''y dirige seule. L''armée de l''air américaine la demanda en 1967 pour disposer d''une charge plus forte que celle du missile Walleye.

Déployée en Thaïlande en janvier 1969 et employée dès février, elle servit contre les ponts nord-vietnamiens en 1972, puis pendant la guerre du Kippour et au Liban en 1982. Elle a préparé la GBU-15.', 'The GBU-8 HOBOS is a Mk 84 bomb fitted by Rockwell with an electro-optical seeker and control surfaces. The seeker in the nose locks on to the contrast of the target before release, and the bomb then steers itself there. The US Air Force asked for it in 1967 to obtain a heavier warhead than that of the Walleye missile.

Deployed to Thailand in January 1969 and used from February, it was employed against North Vietnamese bridges in 1972, then in the Yom Kippur War and in Lebanon in 1982. It paved the way for the GBU-15.', 'https://en.wikipedia.org/wiki/GBU-8', '/assets/weapons/gbu-8-hobos.jpg?v=a0ffbd9d', 'Sturmvogel 66', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:GBU8GlideBomb.jpg', 1280, 520),
  ('GCS-1', 'JPN', NULL, 'Kit japonais de guidage infrarouge pour bombes d''usage général', 'Japanese infrared guidance kit for general-purpose bombs', 'bombe-guidee', NULL, NULL, NULL, NULL, NULL, NULL, 'La GCS-1 est le nom que prend au Japon une bombe d''usage général, Mk 82 ou M117, lorsqu''elle reçoit un kit de guidage infrarouge. Ce kit en fait une arme de précision.

Elle se dirige vers la chaleur émise par sa cible, qu''il s''agisse d''un objectif en mer, comme un navire, ou d''une cible terrestre. Elle figure parmi les armements de l''avion d''attaque japonais Mitsubishi F-1.', 'GCS-1 is the name taken in Japan by a general-purpose bomb, either the Mk 82 or the M117, once it is fitted with an infrared guidance kit. The kit turns it into a precision weapon.

It homes on the heat radiated by its target, whether that is an objective at sea, such as a ship, or a target on land. It is listed among the weapons of the Japanese Mitsubishi F-1 attack aircraft.', 'https://en.wikipedia.org/wiki/Mitsubishi_F-1', '/assets/weapons/gcs-1.jpg?v=e621bd52', 'Hunini', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:JASDF_GCS-1_Dummy.JPG', 1280, 620),
  ('Griffin LGB', 'ISR', NULL, 'Kit israélien de guidage laser pour bombes lisses', 'Israeli laser guidance kit for unguided bombs', 'bombe-guidee', 'Israel Aerospace Industries', NULL, NULL, NULL, NULL, NULL, 'Le Griffin est un kit israélien d''Israel Aerospace Industries qui transforme des bombes lisses, comme les Mk 82, Mk 83 et Mk 84, en bombes guidées par laser, avec un guidage GPS en option. Il se compose d''une section avant portant le chercheur et d''un empennage orientable.

Sa mise au point initiale s''est achevée en 1990. La bombe peut suivre différentes trajectoires, depuis une arrivée rasante jusqu''à une attaque à la verticale, et son constructeur annonce une précision de cinq mètres. L''armée israélienne l''a employée au Liban, et il a été vendu à l''Inde et à la Colombie.', 'Griffin is an Israel Aerospace Industries kit that turns unguided bombs such as the Mk 82, Mk 83 and Mk 84 into laser-guided bombs, with optional GPS guidance. It consists of a front section carrying the seeker and a steerable tail.

Initial development was completed in 1990. The bomb can follow a range of trajectories, from a shallow approach to a vertical attack from above, and the maker claims an accuracy of five metres. The Israeli forces have used it in Lebanon, and it has been sold to India and Colombia.', 'https://en.wikipedia.org/wiki/Griffin_LGB', NULL, NULL, NULL, NULL, NULL, NULL),
  ('H-2 SOW', 'PAK', NULL, 'Bombe planante guidée pakistanaise tirée à distance de sécurité', 'Pakistani guided standoff glide bomb', 'bombe-guidee', 'NESCOM', 2003, NULL, 60, NULL, NULL, 'La H-2 est une bombe planante guidée produite au Pakistan par l''organisme NESCOM et mise en service dans l''armée de l''air pakistanaise en 2003. Larguée loin de l''objectif, elle permet à l''avion de rester hors de portée d''une partie des défenses et pourrait échapper aux radars.

Dans la phase finale, un capteur à imagerie infrarouge identifie la cible ; une version à guidage télévisuel existe aussi. En avril 2010, des Mirage III et 5 en ont tiré une sur une cible factice distante de 60 km. Selon une source pakistanaise, elle serait une version allégée de la H-4.', 'The H-2 is a guided glide bomb produced in Pakistan by the NESCOM organisation and in Pakistan Air Force service since 2003. Released far from the objective, it lets the aircraft stay out of reach of some defences and may be able to evade radar.

In the final phase, an imaging infrared sensor identifies the target; a television-guided version also exists. In April 2010, Mirage III and 5 fighters launched one at a mock target 60 km away. According to a Pakistani source, it is a lighter version of the H-4.', 'https://en.wikipedia.org/wiki/H-2_SOW', NULL, NULL, NULL, NULL, NULL, NULL),
  ('H-4 SOW', 'PAK', NULL, 'Bombe planante guidée pakistanaise tirée à distance de sécurité', 'Pakistani precision glide bomb released from stand-off range', 'bombe-guidee', 'NESCOM', 2003, NULL, 120, NULL, NULL, 'La H-4 est une arme planante de précision produite par l''organisme pakistanais NESCOM. Elle est conçue pour frapper jusqu''à 120 km sans que l''avion approche de la cible, avec un propulseur d''appoint à poudre et un autodirecteur infrarouge qui reconnaît l''objectif en fin de vol.

Mise en service après un dernier essai en 2003, d''abord sur Mirage III et V, elle a une version allégée, la H-2, de 60 km de portée. Le 27 février 2019, des Mirage pakistanais l''ont employée contre des objectifs indiens au Cachemire.', 'The H-4 is a precision glide weapon produced by Pakistan''s NESCOM. It is designed to strike out to 120 km without the aircraft closing on the target, with a solid-fuel booster and an infrared seeker that picks out the objective at the end of flight.

Fielded after a final test in 2003, first on Mirage III and V, it has a lighter version, the H-2, with a 60 km range. On 27 February 2019 Pakistani Mirages used it against Indian targets in Kashmir.', 'https://en.wikipedia.org/wiki/H-4_SOW', NULL, NULL, NULL, NULL, NULL, NULL),
  ('HGK', 'TUR', NULL, 'Kit turc de guidage GPS et inertiel pour bombes de la série Mk 80', 'Turkish GPS and inertial guidance kit for Mk 80 series bombs', 'bombe-guidee', 'TÜBİTAK-SAGE', 2004, NULL, 28, NULL, NULL, 'Le HGK, sigle turc signifiant kit de guidage de précision, a été développé par l''institut TÜBİTAK-SAGE. Fixé sur des bombes classiques Mk 82, Mk 83 ou Mk 84, il les guide par GPS et navigation inertielle, par tous les temps. Un autodirecteur laser peut y être ajouté.

En service depuis 2004 dans l''armée de l''air turque, il donne aux bombes une précision de quelques mètres et permet de les larguer à une vingtaine de kilomètres de l''objectif. Il est aussi intégré à des appareils turcs, avions et drones.', 'The HGK, a Turkish abbreviation for precision guidance kit, was developed by the TÜBİTAK-SAGE institute. Fitted to conventional Mk 82, Mk 83 or Mk 84 bombs, it guides them by GPS and inertial navigation in all weather. A laser seeker can be added.

In service with the Turkish Air Force since 2004, it gives bombs an accuracy of a few metres and lets them be released some twenty kilometres from the target. It has also been integrated on Turkish aircraft and drones.', 'https://en.wikipedia.org/wiki/HGK_(bomb)', '/assets/weapons/hgk.jpg?v=05208bea', 'CeeGee', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:T%C3%BCbitakIDEF2015.JPG', 1280, 424),
  ('JDAM', 'USA', NULL, 'Kit de guidage inertiel et GPS transformant une bombe lisse en arme de précision', 'Inertial and GPS guidance kit turning unguided bombs into precision weapons', 'bombe-guidee', 'McDonnell Douglas', 1999, NULL, 24, NULL, NULL, 'Le JDAM n''est pas une bombe mais un kit monté sur des bombes ordinaires de 227 à 907 kg. Des gouvernes arrière et un guidage inertiel recalé par GPS les conduisent vers des coordonnées, par tous les temps et sans assistance après le largage.

Conçu conjointement par l''US Air Force et l''US Navy après la guerre du Golfe, il est entré en service en 1999 et a servi la même année contre la Yougoslavie. Peu coûteux et produit à des centaines de milliers d''exemplaires, il a depuis reçu des variantes à guidage laser ou à voilure qui allonge la portée.', 'JDAM is not a bomb but a kit fitted to ordinary bombs from 500 to 2,000 lb. Tail control surfaces and GPS-corrected inertial guidance take them to set coordinates, in any weather and with no help after release.

Developed jointly by the US Air Force and Navy after the Gulf War, it entered service in 1999 and was used against Yugoslavia that year. Cheap and built by the hundreds of thousands, it has since gained variants with laser guidance or a wing kit that extends its range.', 'https://en.wikipedia.org/wiki/Joint_Direct_Attack_Munition', '/assets/weapons/jdam.jpg?v=370d5256', 'U.S. Navy photo by Photographer''s Mate 2nd Class James A. Farrally II.', 'Public domain', 'https://commons.wikimedia.org/wiki/File:US_Navy_020227-N-2722F-030_USS_Stennis_-_JDAM.jpg', 1280, 870),
  ('KAB-1500Kr', 'RUS', NULL, 'Bombe guidée par télévision de la classe des 1 500 kg', 'Television-guided bomb in the 1,500 kg class', 'bombe-guidee', NULL, NULL, NULL, NULL, NULL, NULL, 'La KAB-1500Kr est une bombe guidée russe de la classe des 1 500 kg, établie sur la bombe lisse FAB-1500. Elle reprend la technique de la KAB-500Kr, mise au point par l''Union soviétique dans les années 1980 : une caméra de télévision placée derrière un dôme vitré observe la cible.

Le guidage compare l''image de la zone visée à une scène de référence, ce qui permet d''atteindre un objectif peu contrasté en s''appuyant sur les repères voisins. Après le largage, la bombe se dirige seule et l''avion peut s''éloigner.', 'The KAB-1500Kr is a Russian guided bomb in the 1,500 kg class, based on the FAB-1500 unguided bomb. It uses the technology of the KAB-500Kr, developed by the Soviet Union in the 1980s: a television camera behind a glass dome watches the target.

The guidance system compares the image of the target area with a reference scene, so that even a low-contrast objective can be hit by relying on nearby features. Once released, the bomb steers itself and the aircraft is free to turn away.', 'https://en.wikipedia.org/wiki/KAB-500KR', NULL, NULL, NULL, NULL, NULL, NULL),
  ('KAB-1500L', 'RUS', NULL, 'Bombe guidée laser de 1 500 kg contre les objectifs fortifiés ou étendus', '1,500 kg laser-guided bomb for hardened or large targets', 'bombe-guidee', 'GNPP Region', NULL, 1500, NULL, NULL, NULL, 'La KAB-1500L est une bombe russe guidée par laser, conçue dans les années 1980 par le bureau GNPP Region. Elle est présentée comme l''équivalent des bombes américaines Paveway. Elle vise les ponts, les dépôts de munitions, les gares, les installations militaires ou industrielles et les navires.

Plusieurs versions existent selon l''effet recherché, dont l''explosion ou la pénétration, et la fusée d''impact offre trois réglages de retard. L''arme a été employée en Tchétchénie et en Syrie, et son usage a été rapporté pendant la guerre russo-ukrainienne.', 'The KAB-1500L is a Russian laser-guided bomb designed in the 1980s by the GNPP Region bureau. It is presented as the counterpart of the American Paveway bombs. Its targets include bridges, ammunition depots, rail terminals, military or industrial facilities and ships.

Several versions exist for different effects, including blast and penetration, and the impact fuze offers three delay settings. The weapon has been used in Chechnya and Syria, and its use has been reported during the Russo-Ukrainian war.', 'https://en.wikipedia.org/wiki/KAB-1500L', '/assets/weapons/kab-1500l.jpg?v=ac59a16d', 'Vitaly V. Kuzmin', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:%D0%9A%D0%BE%D1%80%D1%80%D0%B5%D0%BA%D1%82%D0%B8%D1%80%D1%83%D0%B5%D0%BC%D0%B0%D1%8F_%D0%B0%D0%B2%D0%B8%D0%B0%D1%86%D0%B8%D0%BE%D0%BD%D0%BD%D0%B0%D1%8F_%D0%B1%D0%BE%D0%BC%D0%B1%D0%B0_%D0%9A%D0%90%D0%91%E2%80%931500%D0%9B%D0%93-%D0%A4-%D0%AD_%D1%81_%D1%84%D1%83%D0%B3%D0%B0%D1%81%D0%BD%D0%BE%D0%B9_%D0%B1%D0%BE%D0%B5%D0%B2%D0%BE%D0%B9_%D1%87%D0%B0%D1%81%D1%82%D1%8C%D1%8E_-_%D0%9C%D0%90%D0%9A%D0%A1-2009_01.jpg', 1280, 696),
  ('KAB-250', 'RUS', NULL, 'Bombe guidée russe de la classe 250 kg, guidage laser ou satellite', 'Russian 250 kg class guided bomb, laser or satellite guided', 'bombe-guidee', NULL, 2020, 256, NULL, NULL, NULL, 'La KAB-250 est une famille de bombes russes de précision mise au point dans les années 2000. Le sigle KAB désigne en russe une bombe d''aviation à correction de trajectoire. Elle existe en deux variantes : la KAB-250LG-E, guidée par laser, et la KAB-250S-E, guidée par satellite. Les sources russes lui attribuent une précision de 3 à 5 mètres.

Reconnaissable à sa forme ovoïde, elle entre en service dans l''armée de l''air russe à partir de 2020. Des Su-34 l''ont larguée en Syrie contre des objectifs de l''organisation État islamique.', 'The KAB-250 is a family of Russian precision bombs developed in the 2000s. The initials KAB stand in Russian for corrected aircraft bomb. It comes in two variants: the laser-guided KAB-250LG-E and the satellite-guided KAB-250S-E. Russian sources credit it with an accuracy of 3 to 5 metres.

Recognisable by its egg-like shape, it has been entering service with the Russian Air Force since 2020. Su-34s dropped it in Syria on Islamic State targets.', 'https://en.wikipedia.org/wiki/KAB-250', '/assets/weapons/kab-250.jpg?v=dac546e5', 'Vitaly V. Kuzmin', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:KAB-250LG-E_guided_bomb_at_MAKS-2015_01.jpg', 1280, 589),
  ('KAB-500Kr', 'RUS', NULL, 'Bombe guidée par télévision de 500 kg contre les objectifs protégés', '500 kg television-guided bomb for protected targets', 'bombe-guidee', NULL, NULL, 520, NULL, NULL, NULL, 'La KAB-500Kr est une bombe guidée par télévision mise au point en Union soviétique dans les années 1980. Une caméra placée sous un dôme à l''avant compare la scène observée à celle de la zone désignée. Cette méthode permet de viser un objectif peu contrasté en s''appuyant sur le terrain ou les objets voisins.

Une fois larguée, l''arme n''a plus besoin du pilote. Sa lourde charge perforante peut traverser environ 1,5 mètre de béton armé. D''autres versions existent, à charge à effet de souffle renforcé ou à guidage par satellite, et la bombe reste en service en Russie et à l''étranger.', 'The KAB-500Kr is a television-guided bomb developed in the Soviet Union in the 1980s. A camera under a glass dome in the nose compares the scene it sees with that of the designated area. This method allows a low-contrast target to be attacked by using the surrounding terrain or objects.

Once released, the weapon needs no further help from the pilot. Its heavy armour-piercing warhead can penetrate about 1.5 metres of reinforced concrete. Other versions have an enhanced blast warhead or satellite guidance, and the bomb remains in service in Russia and abroad.', 'https://en.wikipedia.org/wiki/KAB-500KR', '/assets/weapons/kab-500kr.jpg?v=c552b06c', 'Vitaly V. Kuzmin', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:KAB-500Kr_aerial_bomb_in_Park_Patriot_02.jpg', 1280, 409),
  ('KAB-500L', 'RUS', NULL, 'Bombe soviétique de 500 kg guidée par laser', 'Soviet 500 kg laser-guided bomb', 'bombe-guidee', NULL, 1975, 525, NULL, NULL, NULL, 'La KAB-500L est une bombe guidée par laser développée pour l''aviation soviétique et entrée en service en 1975. Elle mesure 3,05 m, pèse 525 kg, et sa tête militaire en représente 450. Elle suit la tache laser projetée sur l''objectif, avec un écart circulaire probable que les sources russes évaluent à 7 m.

Sa technique a été étendue à des bombes plus lourdes, comme la famille KAB-1500L. Elle reste en service en Russie et dans d''anciennes républiques soviétiques, et a aussi été adoptée par l''Inde et la Malaisie.', 'The KAB-500L is a laser-guided bomb developed for the Soviet Air Force, which entered service in 1975. It is 3.05 m long and weighs 525 kg, of which the warhead accounts for 450 kg. It homes on the laser spot placed on the target, with a circular error probable that Russian sources put at 7 m.

Its technology was extended to heavier bombs such as the KAB-1500L family. It remains in service in Russia and other post-Soviet states, and was also adopted by India and Malaysia.', 'https://en.wikipedia.org/wiki/KAB-500L', '/assets/weapons/kab-500l.jpg?v=aabf0cd0', 'Vitaly V. Kuzmin', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:KAB-500L_aerial_bomb_in_Park_Patriot_02.jpg', 1280, 517),
  ('KAB-500S-E', 'RUS', NULL, 'Bombe russe guidée par satellite de la classe des 500 kg', 'Russian satellite-guided bomb of the 500 kg class', 'bombe-guidee', 'KTRV', 2019, 560, 40, NULL, NULL, 'La KAB-500S-E est la première bombe russe guidée par satellite, à l''aide du système GLONASS. Elle est l''équivalent russe des bombes américaines JDAM : une fois les coordonnées fournies, elle n''exige aucun éclairage de la cible. Essayée dès 2000 et exposée en 2003, elle vise des ports, des installations industrielles et des dépôts.

Largable entre 500 et 5 000 m d''altitude, elle porte jusqu''à 40 km avec un écart circulaire probable de 7 à 12 m. Son premier emploi au combat a eu lieu pendant l''intervention russe en Syrie.', 'The KAB-500S-E is Russia''s first satellite-guided bomb, using the GLONASS system. It is the Russian counterpart of the American JDAM: once given coordinates, it needs no illumination of the target. Trialled from 2000 and displayed in 2003, it is aimed at harbours, industrial sites and depots.

Released between 500 and 5,000 m, it reaches up to 40 km with a circular error probable of 7 to 12 m. It was first used in combat during Russia''s intervention in Syria.', 'https://en.wikipedia.org/wiki/KAB-500S-E', '/assets/weapons/kab-500s-e.jpg?v=a76006f1', 'Vitaly V. Kuzmin', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:%D0%9A%D0%BE%D1%80%D1%80%D0%B5%D0%BA%D1%82%D0%B8%D1%80%D1%83%D0%B5%D0%BC%D0%B0%D1%8F_%D0%B0%D0%B2%D0%B8%D0%B0%D1%86%D0%B8%D0%BE%D0%BD%D0%BD%D0%B0%D1%8F_%D0%B1%D0%BE%D0%BC%D0%B1%D0%B0_%D1%81_%D0%B0%D0%BF%D0%BF%D0%B0%D1%80%D0%B0%D1%82%D1%83%D1%80%D0%BE%D0%B9_%D1%81%D0%BF%D1%83%D1%82%D0%BD%D0%B8%D0%BA%D0%BE%D0%B2%D0%BE%D0%B3%D0%BE_%D0%BD%D0%B0%D0%B2%D0%B5%D0%B4%D0%B5%D0%BD%D0%B8%D1%8F_%D0%B8_%D1%84%D1%83%D0%B3%D0%B0%D1%81%D0%BD%D0%BE%D0%B9_%D0%B1%D0%BE%D0%B5%D0%B2%D0%BE%D0%B9_%D1%87%D0%B0%D1%81%D1%82%D1%8C%D1%8E_%D0%9A%D0%90%D0%91-500%D0%A1-%D0%AD_-_%D0%9C%D0%90%D0%9A%D0%A1-2009_01.jpg', 1280, 572),
  ('KAYI-30', 'TUR', NULL, 'Petite munition guidée turque de 24 kg pour drones', 'Small 24 kg Turkish guided munition for drones', 'bombe-guidee', 'TÜBİTAK SAGE', NULL, 24, 25, NULL, NULL, 'La KAYI-30 est une petite munition guidée turque de l''institut TÜBİTAK SAGE, destinée aux drones armés. D''environ 24 kg et un mètre de long, c''est une version agrandie de la BOZOK. Sans moteur, elle est guidée par laser, complété par les satellites et une centrale inertielle, et sa portée dépend de l''altitude de largage : jusqu''à environ 25 km depuis une grande hauteur.

Elle peut recevoir plusieurs types de tête militaire. Des essais de tir réel ont été menés depuis le Bayraktar TB2 puis, en décembre 2025, depuis le Bayraktar Akıncı.', 'KAYI-30 is a small Turkish guided munition from the TÜBİTAK SAGE institute, intended for armed drones. About 24 kg and one metre long, it is an enlarged version of BOZOK. It has no motor and is guided by laser, backed by satellite and inertial navigation, so its range depends on release altitude: up to about 25 km from high altitude.

It can take several types of warhead. Live-fire tests have been carried out from the Bayraktar TB2 and then, in December 2025, from the Bayraktar Akıncı.', 'https://www.sage.tubitak.gov.tr/en/uav-munition/kayi/
https://turdef.com/article/bayraktar-tb2-drops-bozok-and-kayi-30-guided-munitions
https://aerohaber.com/flawless-integration-of-domestic-and-national-munitions-with-akinci-targets-hit-with-full-accuracy/', NULL, NULL, NULL, NULL, NULL, NULL),
  ('KGGB', 'ROK', NULL, 'Kit coréen qui transforme une bombe Mk 82 en bombe planante guidée', 'Korean kit turning a Mk 82 bomb into a guided glide bomb', 'bombe-guidee', 'LIG Nex1', 2013, 316, 111, NULL, NULL, 'La KGGB est un kit de guidage sud-coréen, conçu par l''Agence pour le développement de la défense et LIG Nex1, qui transforme une bombe ordinaire Mk 82 en bombe planante de précision, en service depuis 2013.

Elle combine navigation par satellite et inertielle et déploie une voilure qui l''amène à grande distance de l''avion, lequel peut rester hors de portée des défenses. Le pilote programme les coordonnées depuis un boîtier portatif ; la bombe peut contourner un relief avant de frapper.', 'The KGGB is a South Korean guidance kit, designed by the Agency for Defense Development and LIG Nex1, that turns an ordinary Mk 82 bomb into a precision glide bomb, in service since 2013.

It combines satellite and inertial navigation and deploys wings that carry it far from the aircraft, which can stay outside enemy defences. The pilot enters target coordinates through a portable display unit; the bomb can fly around terrain before striking.', 'https://en.wikipedia.org/wiki/KGGB', '/assets/weapons/kggb.jpg?v=e0952d19', '후니포커스 (사진출사정보)', 'CC BY 3.0', 'https://commons.wikimedia.org/wiki/File:Korean_GPS_Guided_Bomb_(cropped).jpg', 974, 550),
  ('KGK-82', 'TUR', NULL, 'Kit d''ailes et de guidage turc pour bombe Mk 82', 'Turkish wing and guidance kit for the Mk 82 bomb', 'bombe-guidee', 'TÜBİTAK SAGE', NULL, 336, 111, NULL, NULL, 'Le KGK-82 est un kit développé par l''institut turc TÜBİTAK SAGE pour transformer la bombe lisse Mk 82 en bombe planante guidée. Des ailes augmentent la distance parcourue, et une navigation par centrale inertielle et GPS conduit l''arme vers sa cible.

L''ensemble pèse environ 336 kg dans la version destinée aux drones. La portée dépend de la vitesse et de l''altitude du largage : le fabricant annonce jusqu''à 60 milles marins à haute altitude pour le kit, et plus de 30 km depuis un drone. Des essais ont été menés depuis le Bayraktar Akıncı.', 'The KGK-82 is a kit developed by the Turkish institute TÜBİTAK SAGE to turn the Mk 82 iron bomb into a guided glide bomb. Wings increase the distance it travels, and inertial and GPS navigation take the weapon to its target.

The assembly weighs about 336 kg in the version intended for drones. Range depends on the speed and altitude at release: the maker states up to 60 nautical miles from high altitude for the kit, and more than 30 km from a drone. Tests have been carried out from the Bayraktar Akıncı.', 'https://www.sage.tubitak.gov.tr/en/guidance-kits/kgk/
https://www.sage.tubitak.gov.tr/en/uav-munition/kgk-82-siha/', NULL, NULL, NULL, NULL, NULL, NULL),
  ('LGK-82', 'TUR', NULL, 'Kit turc de guidage laser pour bombes Mk 82 et Mk 84', 'Turkish laser guidance kit for Mk 82 and Mk 84 bombs', 'bombe-guidee', 'Aselsan', NULL, NULL, NULL, NULL, NULL, 'Le LGK-82 est un kit de guidage laser mis au point par la société turque Aselsan, qui transforme une bombe lisse Mk 82, d''environ 227 kg, en arme guidée. La bombe se dirige vers la tache laser posée sur l''objectif.

Le 1er juillet 2022, elle a été larguée pour la première fois depuis un drone, le Bayraktar Akıncı, et a atteint une cible éclairée par le laser d''un Bayraktar TB2 volant sous les nuages. D''autres essais sur l''Akıncı ont suivi.', 'The LGK-82 is a laser guidance kit developed by the Turkish company Aselsan that turns an unguided Mk 82 bomb of about 227 kg into a guided weapon. The bomb homes on the laser spot placed on the target.

On 1 July 2022 it was released from a drone for the first time, the Bayraktar Akıncı, and hit a target illuminated by the laser of a Bayraktar TB2 flying below the clouds. Further tests on the Akıncı followed.', 'https://baykartech.com/en/press/turkiyes-ucav-aknc-test-fires-with-aselsans-laser-guidance-kit
https://www.turdef.com/article/akinci-hit-target-with-lgk-82', NULL, NULL, NULL, NULL, NULL, NULL),
  ('LS-500J', 'CHN', NULL, 'Bombe chinoise de 500 kg guidée par laser', 'Chinese 500 kg laser-guided bomb', 'bombe-guidee', NULL, NULL, 570, NULL, NULL, NULL, 'La LS-500J est une bombe chinoise guidée par laser de la classe des 500 kg, connue aussi sous le nom de LT-2, et désignée K/YGB500 dans l''armée de l''air. Elle repose sur un kit de guidage que l''on monte sur une bombe d''usage général de ce calibre.

La cible est illuminée par un désignateur laser et la bombe se dirige vers la lumière réfléchie, ce qui permet de frapper un objectif ponctuel avec bien plus de précision qu''une bombe lisse. Elle est la première de la série chinoise LT.', 'The LS-500J is a Chinese laser-guided bomb in the 500 kg class, also known as the LT-2 and designated K/YGB500 in the air force. It relies on a guidance kit fitted to a general-purpose bomb of that size.

The target is marked with a laser designator and the bomb steers towards the reflected light, allowing it to hit a point target far more precisely than a free-fall bomb. It was the first of the Chinese LT series.', 'https://en.wikipedia.org/wiki/LT_PGB', NULL, NULL, NULL, NULL, NULL, NULL),
  ('LS-6', 'CHN', NULL, 'Kit chinois de guidage et de vol plané pour bombes lisses', 'Chinese guidance and glide kit for unguided bombs', 'bombe-guidee', 'LOETDC', 2006, 500, 60, NULL, NULL, 'La LS-6 est un kit chinois développé par le centre optoélectronique de Luoyang, qui transforme une bombe lisse en munition guidée tirée à distance. Dévoilée au salon de Zhuhai en 2006, elle ajoute à la bombe des ailes repliables, des gouvernes et un guidage inertiel et satellitaire, parfois complété par un autodirecteur.

Elle existe pour des bombes de 50 à 500 kg. La version de 500 kg, larguée à 11 km d''altitude, porte à 60 km ; un petit turboréacteur permettrait d''aller beaucoup plus loin.', 'The LS-6 is a Chinese kit developed by the Luoyang optoelectronics centre that turns an unguided bomb into a stand-off guided weapon. Revealed at the 2006 Zhuhai air show, it adds folding wings, control surfaces and inertial and satellite guidance, sometimes with an additional seeker.

It exists for bombs from 50 to 500 kg. The 500 kg version, released at an altitude of 11 km, reaches 60 km; a small turbojet is said to extend this considerably.', 'https://en.wikipedia.org/wiki/LS_PGB', '/assets/weapons/ls-6.jpg?v=d6eaa64c', 'MilborneOne', 'CC BY 3.0', 'https://commons.wikimedia.org/wiki/File:JF17-10-114-1748_(cropped)_Magnified_on_LS_PGB_(LS-6).png', 1280, 457),
  ('LT-2', 'CHN', NULL, 'Bombe chinoise de 500 kg guidée par laser', 'Chinese 500 kg laser-guided bomb', 'bombe-guidee', NULL, NULL, 570, NULL, NULL, NULL, 'La LT-2 est une bombe chinoise à guidage laser semi-actif de la classe des 500 kg, d''abord désignée LS-500J avant de recevoir son nom d''exportation. Elle prend la forme d''un ensemble de guidage monté sur une bombe d''usage général, qui lui permet de rejoindre le point éclairé par un désignateur laser.

Elle est considérée comme l''une des bombes guidées les plus produites pour l''armée chinoise. La Chine l''a ensuite fait évoluer vers un modèle, la LT-3, associant laser et guidage par satellite.', 'The LT-2 is a Chinese semi-active laser-guided bomb in the 500 kg class, first designated LS-500J before receiving its export name. It takes the form of a guidance kit fitted to a general-purpose bomb, allowing it to home on the spot lit by a laser designator.

It is regarded as one of the most widely produced guided bombs of the Chinese military. China later developed it into the LT-3, which combines laser and satellite guidance.', 'https://en.wikipedia.org/wiki/LT_PGB', NULL, NULL, NULL, NULL, NULL, NULL),
  ('LVB-250F', 'SRB', NULL, 'Bombe serbe à guidage laser de la classe des 250 kg', 'Serbian laser-guided bomb, 250 kg class', 'bombe-guidee', NULL, NULL, 250, NULL, NULL, NULL, 'La LVB-250F est une bombe à guidage laser de fabrication serbe, de la classe des 250 kg. Elle se dirige vers un point désigné par un faisceau laser, ce qui la rend bien plus précise qu''une bombe lisse.

Elle fait partie des armes envisagées pour la modernisation de l''avion d''attaque J-22 Orao, aux côtés d''autres matériels serbes. Le quotidien serbe Novosti la présentait comme un prototype appelé à rejoindre l''armement de l''Orao. Les sources consultées ne confirment pas officiellement sa mise en service.', 'The LVB-250F is a Serbian-made laser-guided bomb in the 250 kg class. It homes on a point marked by a laser beam, which makes it far more accurate than an unguided bomb.

It is one of the weapons considered for the modernisation of the J-22 Orao attack aircraft, alongside other Serbian equipment. The Serbian daily Novosti described it as a prototype expected to join the Orao''s armament. The sources consulted give no official confirmation that it has entered service.', 'https://www.novosti.rs/drustvo/vesti/1306076/srpska-pametna-bomba-ispod-krila-orla-imace-lasersko-vodjenje-unistavace-sve-precniku-120-metara-foto-video
https://www.altair.com.pl/wiadomosci/pdf/31039', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Lizard', 'ISR', NULL, 'Kit israélien de guidage laser pour bombes lisses', 'Israeli laser guidance kit for unguided bombs', 'bombe-guidee', 'Elbit Systems', NULL, NULL, NULL, NULL, NULL, 'Lizard est une famille de kits de guidage laser mise au point par la société israélienne Elbit Systems. Montés sur des bombes lisses, ils les transforment en armes de précision qui se dirigent vers la tache laser posée sur l''objectif.

En 2001, l''armée de l''air italienne a commandé des bombes Lizard pour ses avions AMX. En 2007, Elbit a annoncé avoir été retenu pour équiper l''armée de l''air israélienne. Certaines variantes ajoutent un guidage par satellite, absent de la version alors destinée à Israël.', 'Lizard is a family of laser guidance kits developed by the Israeli company Elbit Systems. Fitted to unguided bombs, they turn them into precision weapons that steer towards the laser spot placed on the target.

In 2001 the Italian Air Force ordered Lizard bombs for its AMX aircraft. In 2007 Elbit announced that it had been selected to equip the Israeli Air Force. Some variants add satellite guidance, which was absent from the version then intended for Israel.', 'https://aviationweek.com/elbit-provide-italian-air-force-lizard-laser-guided-bombs
https://en.globes.co.il/en/article-1000258667
https://www.flightglobal.com/picture-israeli-air-force-receives-first-lizard-guided-bombs/76480.article
https://elbitsystems.com/product/lizard/', '/assets/weapons/lizard.jpg?v=520c2812', 'Press Service of the President of the Republic of Azerbaijan', 'CC BY 4.0', 'https://commons.wikimedia.org/wiki/File:Ilham_Aliyev_viewed_the_4th_%E2%80%9CADEX%E2%80%9D_and_13th_%E2%80%9CSecurex_Caspian%E2%80%9D_exhibitions_38.jpg', 950, 349),
  ('MAM-C', 'TUR', NULL, 'Petite munition guidée laser turque pour drones', 'Small Turkish laser-guided munition for drones', 'bombe-guidee', 'Roketsan', NULL, 6.5, 8, 70, NULL, 'La MAM-C est la plus petite des « munitions intelligentes » MAM de Roketsan, conçues pour des appareils à faible capacité d''emport, au premier rang desquels les drones. Elle pèse 6,5 kg, dérive de la roquette guidée Cirit et n''a pas de propulsion. Un autodirecteur la conduit vers le point désigné au laser, à environ 8 km au plus, sur des cibles fixes ou mobiles.

La famille MAM a été employée au combat en Syrie, en Libye, au Haut-Karabakh et en Ukraine.', 'The MAM-C is the smallest of Roketsan''s MAM smart micro munitions, designed for platforms with a low payload capacity, drones above all. It weighs 6.5 kg, is derived from the Cirit guided rocket and is unpowered. A seeker steers it to the point marked by a laser, at ranges of up to about 8 km, against stationary or moving targets.

The MAM family has seen combat in Syria, Libya, Nagorno-Karabakh and Ukraine.', 'https://en.wikipedia.org/wiki/Mini_Ak%C4%B1ll%C4%B1_M%C3%BChimmat', '/assets/weapons/mam-c.jpg?v=d50e29dc', 'NeeXxXoR', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:MAM-C.jpg', 1280, 619),
  ('MAM-L', 'TUR', NULL, 'Munition guidée laser turque de 22 kg pour drones', 'Turkish 22 kg laser-guided munition for drones', 'bombe-guidee', 'Roketsan', NULL, 22, 15, 160, NULL, 'La MAM-L est une munition guidée de Roketsan conçue pour les drones et les avions d''attaque légers. Longue d''un mètre et lourde de 22 kg, elle reprend la base du missile antichar L-UMTAS. Un autodirecteur laser la guide jusqu''à environ 15 km, et plusieurs têtes militaires permettent de viser blindés, personnels ou abris.

Elle est surtout associée au drone Bayraktar TB2. La famille MAM a combattu en Syrie, en Libye, au Haut-Karabakh, en Éthiopie et en Ukraine.', 'The MAM-L is a Roketsan guided munition designed for drones and light attack aircraft. One metre long and weighing 22 kg, it is based on the L-UMTAS anti-tank missile. A laser seeker guides it out to about 15 km, and several warhead options cover armour, personnel or shelters.

It is closely associated with the Bayraktar TB2 drone. The MAM family has fought in Syria, Libya, Nagorno-Karabakh, Ethiopia and Ukraine.', 'https://en.wikipedia.org/wiki/Mini_Ak%C4%B1ll%C4%B1_M%C3%BChimmat', '/assets/weapons/mam-l.jpg?v=32e53262', 'Kingbjelica', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Roketsan_MAM-L_Mini_Ak%C4%B1ll%C4%B1_M%C3%BChimmat,_Teknofest_2019.jpg', 1280, 627),
  ('MAM-T', 'TUR', NULL, 'Munition guidée turque de 94 kg à longue portée', 'Turkish 94 kg long-range guided munition', 'bombe-guidee', 'Roketsan', NULL, 94, 30, 230, NULL, 'La MAM-T est le plus grand modèle de la famille MAM de Roketsan, présenté en 2021. Elle pèse 94 kg et mesure 1,40 m. Elle associe un guidage laser semi-actif à une navigation par satellite et inertielle.

Sa portée dépend de l''avion lanceur : plus de 30 km depuis un drone de combat, plus de 60 km depuis un avion d''attaque léger et plus de 80 km depuis un chasseur. Elle prolonge ainsi vers des distances bien plus grandes la formule des petites munitions pour drones.', 'The MAM-T is the largest member of Roketsan''s MAM family, unveiled in 2021. It weighs 94 kg and is 1.40 m long, combining semi-active laser guidance with satellite and inertial navigation.

Its reach depends on the launch aircraft: more than 30 km from a combat drone, more than 60 km from a light attack aircraft and more than 80 km from a fighter. It thus carries the small drone munition concept to far greater distances.', 'https://en.wikipedia.org/wiki/Mini_Ak%C4%B1ll%C4%B1_M%C3%BChimmat', '/assets/weapons/mam-t.jpg?v=093cd40b', 'NeeXxXoR', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:MAM-T_Munition.jpg', 951, 583),
  ('Opher', 'ISR', NULL, 'Kit de guidage terminal israélien pour bombes lisses, à autodirecteur infrarouge', 'Israeli terminal guidance kit for unguided bombs, with infrared seeker', 'bombe-guidee', 'Elbit Systems', NULL, NULL, NULL, NULL, NULL, 'L''Opher est un kit d''Elbit Systems qui transforme une bombe lisse en arme guidée. Il réunit un autodirecteur à imagerie infrarouge ou laser, un calculateur d''image capable de reconnaître la cible, des gouvernes avant et un empennage. En version infrarouge, la bombe se dirige seule après le largage, sans désignation depuis l''avion.

L''Italie et la Roumanie l''ont retenu. L''aviation italienne l''a employé sur ses chasseurs-bombardiers AMX pendant la campagne aérienne de l''OTAN au Kosovo en 1999. En changeant d''autodirecteur, l''Opher devient la bombe Lizard.', 'Opher is an Elbit Systems kit that turns an unguided bomb into a guided weapon. It combines an imaging infrared or laser seeker, an image processor able to recognise the target, forward control surfaces and a tail unit. In infrared form the bomb homes on its own after release, without designation from the aircraft.

Italy and Romania selected it. The Italian Air Force used it on its AMX fighter-bombers during the 1999 NATO air campaign over Kosovo. With a different seeker, Opher becomes the Lizard bomb.', 'https://www.flightglobal.com/romanian-opher/26316.article
https://www.flightglobal.com/italy-signs-for-opher/3350.article
https://www.flightglobal.com/opher-bomb-deployed-in-kosovo/27130.article', NULL, NULL, NULL, NULL, NULL, NULL),
  ('PGM 2000', 'GBR', NULL, 'Arme guidée à propulsion-fusée de 909 kg de charge', 'Rocket-assisted guided weapon with a 909 kg warhead', 'bombe-guidee', 'Alenia Marconi Systems', 1992, NULL, 50, NULL, NULL, 'La PGM 2000 est la grande version d''une famille d''armes guidées née en 1984 d''un programme destiné aux Émirats arabes unis, lancé par la société américaine ISC puis poursuivi par les britanniques Ferranti et GEC-Marconi. Sa tête militaire est de 909 kg.

Deux moteurs-fusées lui donnent une portée d''environ 15 km à basse altitude et 50 km en altitude. L''autodirecteur est interchangeable : laser, télévision ou infrarouge, ces deux derniers demandant une liaison de données avec l''avion lanceur.', 'The PGM 2000 is the larger version of a family of guided weapons that began in 1984 as a programme for the United Arab Emirates, launched by the American company ISC and carried on by Britain''s Ferranti and GEC-Marconi. It has a 909 kg warhead.

Two rocket motors give it a range of about 15 km at low level and 50 km from altitude. The seeker is interchangeable: laser, television or infrared, the last two requiring a data link with the launch aircraft.', 'https://en.wikipedia.org/wiki/PGM_500', '/assets/weapons/pgm-2000.jpg?v=eb4d7374', 'David Monniaux', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:MBDA_PGM_2000_P1220863.jpg', 1280, 692),
  ('PGM 500', 'GBR', NULL, 'Arme guidée à propulsion-fusée de 227 kg de charge', 'Rocket-assisted guided weapon with a 227 kg warhead', 'bombe-guidee', 'Alenia Marconi Systems', 1992, NULL, 50, NULL, NULL, 'La PGM 500 est une arme guidée issue d''un programme destiné aux Émirats arabes unis, commencé en 1984 par la société américaine ISC et repris par les britanniques Ferranti puis GEC-Marconi. Elle porte une tête de 227 kg et un moteur-fusée placé sous le corps.

Sa portée va d''environ 15 km à basse altitude à 50 km en altitude, avec un autodirecteur laser, télévision ou infrarouge. Entrée en service en 1992 dans l''aviation émirienne, où elle est appelée Hakim, elle a été employée au Yémen.', 'The PGM 500 is a guided weapon that came out of a programme for the United Arab Emirates, begun in 1984 by the American company ISC and taken over by Britain''s Ferranti and then GEC-Marconi. It has a 227 kg warhead and a rocket motor slung under the body.

Range runs from about 15 km at low level to 50 km from altitude, with a laser, television or infrared seeker. It entered service in 1992 with the Emirati air force, where it is known as Hakim, and has been used in Yemen.', 'https://en.wikipedia.org/wiki/PGM_500', '/assets/weapons/pgm-500.jpg?v=b38baa27', 'David Monniaux', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:MBDA_PGM_500_P1220864.jpg', 1280, 820),
  ('Paveway IV', 'GBR', NULL, 'Bombe britannique de 227 kg à guidage GPS, inertiel et laser', 'British 227 kg bomb with GPS, inertial and laser guidance', 'bombe-guidee', 'Raytheon UK', 2008, 227, NULL, NULL, NULL, 'La Paveway IV est la dernière née de la famille Paveway, produite par Raytheon UK. Elle associe un corps de bombe Mk 82 modifié pour mieux pénétrer à un kit guidé par inertie et GPS, avec un autodirecteur laser pour la phase finale. Elle peut aussi exploser au-dessus du sol.

Entrée en service en 2008, elle a été employée par les Britanniques en Afghanistan, en Libye, contre le groupe État islamique en Irak et en Syrie, puis au Yémen contre les Houthis. L''Arabie saoudite, premier client à l''exportation, l''a également utilisée au combat.', 'Paveway IV is the latest member of the Paveway family, produced by Raytheon UK. It combines a Mk 82 bomb body modified for better penetration with a kit guided by inertial navigation and GPS, plus a laser seeker for the final phase. It can also burst above the ground.

In service since 2008, it has been used by British forces in Afghanistan, Libya, against the Islamic State in Iraq and Syria, and against the Houthis in Yemen. Saudi Arabia, the first export customer, has also used it in combat.', 'https://en.wikipedia.org/wiki/Paveway_IV', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Qaem', 'IRN', NULL, 'Petite bombe planante guidée iranienne pour drones', 'Small Iranian guided glide bomb for drones', 'bombe-guidee', NULL, NULL, NULL, NULL, NULL, NULL, 'Qaem désigne en Iran deux armes sans rapport entre elles : un missile sol-air à courte portée dérivé d''un missile antichar, et une petite bombe planante guidée. C''est cette dernière qui arme des drones, notamment les Mohajer-6 et les Hamaseh.

Elle existe en quatre variantes. La Qaem 1 recevrait un autodirecteur infrarouge et le modèle de base un guidage laser, sans que cela soit établi avec certitude. Les versions plus grosses, Qaem-5 et Qaem-9, utilisent un guidage par télévision. La bombe est apparentée à la Sadid-345, avec des ailes et des dimensions différentes.', 'In Iran, the name Qaem covers two unrelated weapons: a short-range surface-to-air missile derived from an anti-tank missile, and a small guided glide bomb. It is the latter that arms drones, notably the Mohajer-6 and Hamaseh.

It exists in four variants. The Qaem 1 is thought to have an infrared seeker and the basic model laser guidance, though neither is firmly established. The larger Qaem-5 and Qaem-9 use television guidance. The bomb is related to the Sadid-345, with different wings and dimensions.', 'https://en.wikipedia.org/wiki/Qaem', '/assets/weapons/qaem.jpg?v=cd3209a4', 'Mike1979 Russia', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Qaem_(BS20)_Army-2022_2022-08-20_2240.jpg', 1280, 529),
  ('Raptor', 'ZAF', NULL, 'Bombe planante sud-africaine à guidage télévisuel', 'South African television-guided glide bomb', 'bombe-guidee', 'Kentron', NULL, NULL, 60, NULL, NULL, 'Le Raptor I est une bombe planante guidée par télévision, développée en Afrique du Sud par Kentron, devenu Denel Dynamics. Larguée à distance, elle permet à l''avion de rester à l''écart de la défense de l''objectif, avec une portée d''environ 60 km.

Elle serait l''arme désignée H2 par l''aviation sud-africaine, qu''un Buccaneer employa pour détruire un pont à Cuito, dans le sud de l''Angola, en janvier 1988. Une version à propulsion additionnelle, le Raptor II, porte plus loin.', 'Raptor I is a television-guided glide bomb developed in South Africa by Kentron, later Denel Dynamics. Released at a distance, it lets the aircraft stay clear of the target''s defences, with a range of about 60 km.

It is believed to be the weapon the South African Air Force called H2, which a Buccaneer used to destroy a bridge at Cuito, in southern Angola, in January 1988. A rocket-boosted version, Raptor II, reaches farther.', 'https://www.flightglobal.com/kentron-aims-raptor-at-export-market/20170.article
https://mail.saairforce.co.za/the-airforce/weapons/59/raptor-1-glide-bomb-h-2
https://en.wikipedia.org/wiki/Denel_Dynamics', NULL, NULL, NULL, NULL, NULL, NULL),
  ('SAAW', 'IND', NULL, 'Bombe planante guidée indienne contre les aérodromes', 'Indian precision glide bomb designed to attack airfields', 'bombe-guidee', 'DRDO', NULL, 125, 100, NULL, NULL, 'La SAAW (Smart Anti-Airfield Weapon) est une bombe planante guidée de 125 kg développée par l''organisme indien de recherche de défense, le DRDO, pour détruire pistes, hangars et abris. Dépourvue de moteur, elle coûte bien moins cher qu''un missile et peut être tirée à environ 100 km de l''objectif.

En route, elle suit sa navigation inertielle et satellitaire ; des autodirecteurs optique ou infrarouge peuvent la guider en fin de course. Le projet, approuvé en 2013, a connu ses premiers essais en 2016 et son acquisition a été autorisée en 2020.', 'The SAAW (Smart Anti-Airfield Weapon) is a 125 kg precision glide bomb developed by India''s Defence Research and Development Organisation to destroy runways, hangars and shelters. Having no motor, it is much cheaper than a missile and can be released about 100 km from the target.

On the way it follows inertial and satellite navigation; electro-optical or infrared seekers can guide it in the final phase. The project, approved in 2013, was first tested in 2016 and its procurement was cleared in 2020.', 'https://en.wikipedia.org/wiki/Smart_Anti-Airfield_Weapon', NULL, NULL, NULL, NULL, NULL, NULL),
  ('SMKB', 'BRA', NULL, 'Kit brésilien qui transforme une bombe lisse en bombe guidée', 'Brazilian kit that turns an unguided bomb into a guided one', 'bombe-guidee', 'AEQ / Mectron', NULL, NULL, 50, NULL, NULL, 'Le SMKB est un kit de guidage brésilien qui transforme les bombes lisses Mk 82 et Mk 83 en armes de précision. Développé à partir de 2009 par les entreprises AEQ et Mectron, avec l''armée de l''air brésilienne, il a été largué en vol pour la première fois en 2010.

Le guidage associe une centrale inertielle à trois réseaux de satellites, GPS, GLONASS et Galileo, dont les données sont recoupées pour résister au brouillage. La précision annoncée est inférieure à 5 mètres. Avec un propulseur d''appoint, la portée annoncée atteint 50 kilomètres. Fin 2012, la version de 500 livres était autorisée sur plusieurs avions.', 'SMKB is a Brazilian guidance kit that turns unguided Mk 82 and Mk 83 bombs into precision weapons. Developed from 2009 by the companies AEQ and Mectron with the Brazilian Air Force, it was first dropped in flight in 2010.

Guidance combines an inertial system with three satellite networks, GPS, GLONASS and Galileo, whose data are cross-checked to resist jamming. Its stated accuracy is better than 5 metres. With a booster, the advertised range reaches 50 kilometres. By late 2012 the 500 lb version had been cleared for several aircraft.', 'https://en.wikipedia.org/wiki/SMKB', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Spice', 'ISR', NULL, 'Famille israélienne de bombes guidées par comparaison d''images', 'Israeli family of glide bombs guided by scene matching', 'bombe-guidee', 'Rafael', NULL, NULL, 125, NULL, NULL, 'SPICE est une famille d''armes de précision de Rafael. Les versions 1000 et 2000 sont des kits qui transforment des bombes lisses d''environ 450 et 900 kg en armes guidées planantes ; la SPICE 250, de 113 kg, est une bombe complète.

En fin de course, une caméra compare l''image observée avec des images de référence chargées avant la mission, ce qui permet d''atteindre la cible même sans GPS. L''armée de l''air israélienne l''a largement employée au combat, et d''autres pays l''ont adoptée. La portée annoncée varie de 60 à 125 km selon le modèle.', 'SPICE is a family of precision weapons from Rafael. The 1000 and 2000 versions are kits that turn unguided bombs of about 1,000 and 2,000 lb into guided glide weapons, while the SPICE 250, weighing 113 kg, is a complete bomb.

In the final phase a camera compares what it sees with reference images loaded before the mission, allowing the target to be reached even without GPS. The Israeli Air Force has used it extensively in combat, and other countries have adopted it. Advertised range varies from 60 to 125 km depending on the model.', 'https://www.rafael.co.il/wp-content/uploads/2024/09/spice-1000-and-spice-2000.pdf
https://en.wikipedia.org/wiki/Spice_(bomb)', '/assets/weapons/spice.jpg?v=57de8bbe', 'Reise Reise', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Spice_250_and_RecceLite.jpg', 1280, 320),
  ('Sudarshan', 'IND', NULL, 'Kit indien de guidage laser pour bombe de 450 kg', 'Indian laser guidance kit for 450 kg bombs', 'bombe-guidee', 'DRDO (Aeronautical Development Establishment)', 2013, 450, 9, NULL, NULL, 'Sudarshan est le premier kit indien de guidage laser pour bombes. Étudié à partir de 2006 par un laboratoire de l''organisme de recherche de défense DRDO, avec l''institut de technologie de Delhi, il est produit par Bharat Electronics et améliore la précision de bombes lisses de la classe des 450 kg.

Un capteur placé dans le nez détecte la lumière d''un désignateur laser renvoyée par la cible, et des gouvernes corrigent la chute. L''erreur circulaire annoncée est d''environ 10 mètres et la portée d''environ 9 kilomètres. Après des essais menés en 2010, il est entré en service dans l''armée de l''air indienne.', 'Sudarshan is India''s first home-grown laser guidance kit for bombs. Developed from 2006 by a laboratory of the defence research organisation DRDO together with IIT Delhi, it is produced by Bharat Electronics and improves the accuracy of unguided bombs in the 450 kg class.

A seeker in the nose detects the laser light from a designator reflected off the target, and control surfaces correct the fall. The stated circular error is about 10 metres and the range about 9 kilometres. After trials in 2010 it entered service with the Indian Air Force.', 'https://en.wikipedia.org/wiki/Sudarshan_laser-guided_bomb', NULL, NULL, NULL, NULL, NULL, NULL),
  ('TOGAN', 'TUR', NULL, 'Obus de mortier turc de 81 mm guidé, largué par drone', 'Turkish guided 81 mm mortar round dropped from drones', 'bombe-guidee', 'TÜBİTAK SAGE', NULL, NULL, NULL, NULL, NULL, 'TOGAN est une munition développée par l''institut turc TÜBİTAK SAGE à partir d''un obus de mortier de 81 mm, pour être larguée par des drones. Elle offre une solution air-sol peu coûteuse, compatible avec les obus de mortier au standard de l''OTAN, auxquels s''ajoute un guidage par GPS et centrale inertielle.

Elle est montée sur des lance-munitions à une, deux ou quatre places. Elle a été présentée en 2021 sur le petit drone Songar, et vise aussi des drones de taille moyenne, à voilure fixe ou à décollage vertical.', 'TOGAN is a munition developed by the Turkish institute TÜBİTAK SAGE from an 81 mm mortar round, to be dropped by drones. It offers a low-cost air-to-surface solution compatible with NATO-standard mortar rounds, to which GPS and inertial guidance is added.

It is mounted on racks holding one, two or four rounds. It was shown in 2021 on the small Songar drone, and is also aimed at mid-size drones, whether fixed-wing or vertical take-off.', 'https://www.sage.tubitak.gov.tr/en/uav-munition/togan/
https://www.armyrecognition.com/archives/archives-land-defense/land-defense-2021/idef-2021-tubitak-sage-displays-togan-air-launched-mortar-munition-2
https://www.oryxspioenkop.com/2022/10/lethal-innovation-complete-overview-of.html', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Teber', 'TUR', NULL, 'Kit turc transformant une bombe lisse en bombe guidée', 'Turkish kit turning an unguided bomb into a guided one', 'bombe-guidee', 'Roketsan', NULL, NULL, NULL, NULL, NULL, 'Teber est un kit de guidage du fabricant turc Roketsan, qui transforme des bombes d''usage général Mk 81 et Mk 82 en armes de précision. Il associe une centrale inertielle, la navigation par satellite et un autodirecteur laser, ce dernier permettant aussi d''atteindre des cibles mobiles. Le kit peut être monté sur la bombe par l''utilisateur.

De nouvelles livraisons aux forces turques de la version destinée à la Mk 82 sont annoncées en 2020. Le Bangladesh est le premier client à l''exportation.', 'Teber is a guidance kit from the Turkish maker Roketsan that turns general-purpose Mk 81 and Mk 82 bombs into precision weapons. It combines an inertial unit, satellite navigation and a laser seeker, the latter also allowing moving targets to be hit. The kit can be fitted to the bomb by the user.

New deliveries to the Turkish forces of the version for the Mk 82 were announced in 2020. Bangladesh is the first export customer.', 'https://www.c4defence.com/en/roketsan-delivers-teber-82-guidance-kits
https://www.shephardmedia.com/news/defence-notes/idef-2015-first-view-teber-laser-guidance-kit/
https://www.turkiyegazetesi.com.tr/turkiye/roketsandan-bangladese-teber-gudum-kiti-ihracati-817443', NULL, NULL, NULL, NULL, NULL, NULL),
  ('UMPB D-30SN', 'RUS', NULL, 'Bombe planante russe guidée par satellite', 'Russian satellite-guided glide bomb', 'bombe-guidee', NULL, 2024, NULL, 120, NULL, NULL, 'L''UMPB D-30SN est une bombe planante russe apparue en 2024. Des ailes repliées avant le largage se déploient ensuite, ce qui permet à l''avion de la lâcher loin de la cible, hors de portée de la plupart des défenses antiaériennes ukrainiennes. Elle se guide par navigation inertielle et satellite et peut recevoir un moteur pour allonger sa portée.

Son corps plus profilé la distingue des kits ajoutés aux bombes existantes. Employée dès mars 2024 contre Kharkiv, elle y a causé de nombreuses victimes civiles.', 'The UMPB D-30SN is a Russian glide bomb that appeared in 2024. Wings folded before release deploy afterwards, letting the aircraft drop it far from the target, beyond the reach of most Ukrainian air defences. It is guided by inertial and satellite navigation and can be given an engine to extend its range.

Its more streamlined body sets it apart from kits added to existing bombs. Used from March 2024 against Kharkiv, it has caused many civilian casualties there.', 'https://en.wikipedia.org/wiki/UMPB_D-30SN', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Umbani', 'ZAF', NULL, 'Kit de guidage sud-africain pour bombes des séries Mk 81 à Mk 83', 'South African guidance kit for Mk 81 to Mk 83 bombs', 'bombe-guidee', 'Denel Dynamics', NULL, NULL, NULL, NULL, NULL, 'Umbani est un kit de bombe guidée développé en Afrique du Sud par Denel Dynamics. Il se fixe sur les bombes lisses au standard de l''OTAN, Mk 81, Mk 82 ou Mk 83, pour en faire des armes de précision sans concevoir une munition entièrement nouvelle.

Denel s''est ensuite associé à l''entreprise émiratie Tawazun au sein d''une société commune, dont la famille de kits Al Tariq dérive d''Umbani. Les Émirats arabes unis l''ont commandée pour leurs Mirage 2000-9, et des variantes à plus longue portée, dotées d''ailes repliables, ont été développées.', 'Umbani is a guided bomb kit developed in South Africa by Denel Dynamics. It attaches to NATO-standard iron bombs, Mk 81, Mk 82 or Mk 83, turning them into precision weapons without designing an entirely new munition.

Denel later joined the Emirati company Tawazun in a joint venture, whose Al Tariq family of kits derives from Umbani. The United Arab Emirates ordered it for their Mirage 2000-9s, and longer-range variants with folding wings have been developed.', 'https://en.wikipedia.org/wiki/Denel_Dynamics_Umbani', '/assets/weapons/umbani.jpg?v=cb6d756a', 'Brent Best', 'CC0', 'https://commons.wikimedia.org/wiki/File:Umbani_at_TFDC_2012.jpg', 1024, 691),
  ('YJ-1000-1', 'CHN', NULL, 'Bombe chinoise de 1 000 kg guidée par laser', 'Chinese 1,000 kg laser-guided bomb', 'bombe-guidee', NULL, NULL, 1000, NULL, NULL, NULL, NULL, NULL, 'https://armsnet.duckdns.org/equipment/7f0e896f-5434-4b6f-9efe-08decf7cbc1f', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Yasin', 'IRN', NULL, 'Bombe planante guidée iranienne à ailes repliables', 'Iranian guided glide bomb with folding wings', 'bombe-guidee', NULL, NULL, NULL, 50, NULL, NULL, 'La Yasin est une bombe planante guidée iranienne, présentée par le ministère de la Défense en août 2019 avec d''autres munitions de précision. Sans moteur, elle dispose d''ailes repliables et peut, selon le ministre, être lancée à environ 50 km de sa cible, depuis un avion piloté ou un drone. Elle avait été essayée depuis un chasseur F-7 iranien en 2017. En mai 2026, des Su-30 arméniens ont été vus avec ces bombes lors d''un défilé.', 'The Yasin is an Iranian guided glide bomb, presented by the defence ministry in August 2019 along with other precision munitions. It has no engine but has folding wings and, according to the minister, can be released about 50 km from its target, by a crewed aircraft or a drone. It had been test-fired from an Iranian F-7 fighter in 2017. In May 2026, Armenian Su-30s were seen carrying these bombs during a parade.', 'https://en.radiofarda.com/a/iran-unveils-three-smart-bombs-usable-on-drones/30095401.html
https://defencesecurityasia.com/en/armenia-su30sm-fighters-iranian-yasin-glide-bombs-russia-defense-pivot-south-caucasus-airpower/', '/assets/weapons/yasin.jpg?v=6a600f80', 'Mohammad Agah', 'CC BY 4.0', 'https://commons.wikimedia.org/wiki/File:Unveiling_ceremony_of_Defense_Industries_Organization_guided_weapons_(20).jpg', 890, 486),
  ('ADEN 30 mm', 'GBR', NULL, 'Canon britannique de 30 mm à barillet pour avions', 'British 30 mm revolver cannon for aircraft', 'canon', 'Royal Small Arms Factory', 1954, 87, NULL, 30, 1300, 'L''ADEN est un canon à barillet : un seul tube alimenté par un tambour tournant à cinq chambres, actionné par les gaz du tir et mis à feu électriquement. Il dérive d''un prototype allemand de Mauser, le MK 213, repris après 1945 par le Royaume-Uni comme par la France.

Entré en service en 1954 sur le Hawker Hunter, il a équipé tous les avions britanniques armés d''un canon jusqu''à l''arrivée du Tornado dans les années 1980. On l''a aussi monté en nacelle, sur le Harrier notamment. La version Mk 5 tire plus vite que la Mk 4.', 'The ADEN is a revolver cannon: a single barrel fed by a rotating drum with five chambers, operated by the gas of each shot and fired electrically. It derives from a German Mauser prototype, the MK 213, taken up after 1945 by both Britain and France.

It entered service in 1954 on the Hawker Hunter and armed every British gun-equipped aircraft until the Tornado arrived in the 1980s. It was also carried in pods, notably on the Harrier. The Mk 5 version fires faster than the Mk 4.', 'https://en.wikipedia.org/wiki/ADEN_cannon', '/assets/weapons/aden-30-mm.jpg?v=70b26a85', 'Rama', 'CC BY-SA 3.0 fr', 'https://commons.wikimedia.org/wiki/File:30mm_ADEN_Mk_4_cannon-IMG_6280-white_(cropped).jpg', 1280, 467),
  ('AM-23', 'RUS', NULL, 'Canon soviétique de 23 mm pour tourelles de bombardiers', 'Soviet 23 mm cannon for bomber turrets', 'canon', 'Afanassiev-Makarov', 1954, 43, NULL, 23, 1250, 'Le canon AM-23 est créé par Nikolaï Afanassiev et Nikolaï Makarov pour les tourelles défensives du Tu-16, premier bombardier stratégique à réaction soviétique. Il leur fallait une arme plus compacte et plus rapide que le NR-23 : les concepteurs agrandissent leur mitrailleuse A-12.7 de 12,7 mm.

Actionné par les gaz et alimenté par bande, il tire environ 1 250 coups par minute. Le Tu-16 en emporte sept, et on le retrouve sur le Tu-95, le M-4 ou des avions de transport. La Chine l''a produit sous licence sous le nom de Type 23-2.', 'The AM-23 was created by Nikolai Afanasyev and Nikolai Makarov for the defensive turrets of the Tu-16, the first Soviet strategic jet bomber. A more compact and faster-firing gun than the NR-23 was needed, so the designers scaled up their 12.7 mm A-12.7 machine gun.

Gas-operated and belt-fed, it fires about 1,250 rounds per minute. The Tu-16 carried seven, and the gun also equipped the Tu-95, the M-4 and transport aircraft. China produced it under licence as the Type 23-2.', 'https://en.wikipedia.org/wiki/Afanasev_Makarov_AM-23', '/assets/weapons/am-23.jpg?v=8fb288cb', 'Vitaly V. Kuzmin', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Museum_of_Long-Range_Aviation_(341-25).jpg', 1280, 820),
  ('AN/M3 20 mm', 'USA', NULL, 'Version américaine du canon Hispano de 20 mm, tirée du Mk V britannique', 'US version of the 20 mm Hispano cannon, derived from the British Mk V', 'canon', NULL, NULL, NULL, NULL, 20, NULL, 'L''AN/M3 est un canon d''avion américain de 20 mm issu de la famille Hispano. Les États-Unis avaient d''abord produit sous licence des versions peu fiables de l''arme franco-suisse. Lorsque les Britanniques mirent au point le Mk V, plus court, plus léger et à cadence plus élevée, les Américains suivirent la même voie avec l''AN/M3, sans résoudre pour autant ses problèmes de fonctionnement.

L''arme équipa des chasseurs et des avions d''attaque embarqués. Elle servit ensuite de point de départ au canon Colt Mk 12, qui l''associa à une munition plus légère pour obtenir une vitesse initiale supérieure.', 'The AN/M3 is an American 20 mm aircraft cannon from the Hispano family. The United States had first licence-built unreliable versions of the Franco-Swiss weapon. When the British developed the Mk V, shorter, lighter and faster firing, the Americans followed with the AN/M3, although the reliability problems persisted.

The gun armed carrier fighters and attack aircraft. It later served as the starting point for the Colt Mk 12 cannon, which paired the design with a lighter round to obtain a higher muzzle velocity.', 'https://en.wikipedia.org/wiki/Hispano-Suiza_HS.404', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Berezin B-20', 'RUS', NULL, 'Canon d''avion soviétique de 20 mm, léger, de la fin de la guerre', 'Light Soviet 20 mm aircraft cannon of the late war', 'canon', 'Berezin', 1944, 25, NULL, 20, 800, 'Mikhaïl Berezin créa le B-20 en 1944 en adaptant sa mitrailleuse UB de 12,7 mm aux cartouches de 20 mm du canon ShVAK. Il fut produit en versions synchronisée, pour tirer à travers le disque de l''hélice, et non synchronisée.

Son principal atout était sa légèreté : environ 25 kg contre 40 kg pour le ShVAK, sans perte de cadence ni de vitesse initiale. Une version à mise à feu électrique équipa en 1946 les tourelles du bombardier Tu-4, en attendant le canon NR-23. Le B-20 a servi pendant la Seconde Guerre mondiale et la guerre de Corée.', 'Mikhail Berezin created the B-20 in 1944 by adapting his 12.7 mm UB machine gun to fire the 20 mm rounds of the ShVAK cannon. It was built in synchronised versions, able to fire through the propeller disc, and unsynchronised ones.

Its main advantage was low weight: about 25 kg against 40 kg for the ShVAK, with no loss of rate of fire or muzzle velocity. An electrically fired version armed the turrets of the Tu-4 bomber in 1946 until the NR-23 cannon became available. The B-20 saw use in the Second World War and the Korean War.', 'https://en.wikipedia.org/wiki/Berezin_B-20', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Bernardini Mk-164 30 mm', NULL, NULL, 'Canon de 30 mm de l''avion d''attaque brésilien A-1', '30 mm cannon of the Brazilian A-1 attack aircraft', 'canon', 'Bernardini', NULL, NULL, NULL, 30, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Bofors 40 mm L/60', 'SWE', NULL, 'Canon automatique suédois de 40 mm, conçu contre les avions', 'Swedish 40 mm automatic gun designed against aircraft', 'canon', 'Bofors', 1934, NULL, NULL, 40, 120, 'Conçu en 1930 par la firme suédoise Bofors, ce canon automatique devait combler l''écart entre les petites pièces antiaériennes à tir rapide et les gros canons plus lents. Alimenté par des chargeurs de quatre obus placés à la main, il tire environ 120 coups par minute.

Utilisé par la plupart des Alliés pendant la Seconde Guerre mondiale, il est dépassé face aux avions à réaction. Il connaît pourtant une seconde carrière sur la canonnière américaine AC-130, comme arme air-sol à partir du début des années 1970. Les derniers exemplaires américains sont retirés en 2020.', 'Designed in 1930 by the Swedish firm Bofors, this automatic gun was meant to fill the gap between small fast-firing anti-aircraft weapons and slower heavy guns. Fed by hand with four-round clips, it fires about 120 rounds per minute.

Used by most of the Allies in the Second World War, it was outclassed by jet aircraft. It nevertheless had a second career on the American AC-130 gunship, as an air-to-ground weapon from the early 1970s. The last American examples were retired in 2020.', 'https://en.wikipedia.org/wiki/Bofors_40_mm_L/60_gun', '/assets/weapons/bofors-40-mm-l-60.jpg?v=f5e2a306', 'Balcer~commonswiki', 'CC BY 2.5', 'https://commons.wikimedia.org/wiki/File:QF_40mm_Mk1_CFB_Borden_1.jpg', 1062, 1000),
  ('Bofors m/45 20 mm', 'SWE', NULL, 'Canon d''avion suédois de 20 mm conçu par Bofors', 'Swedish 20 mm aircraft cannon designed by Bofors', 'canon', 'Bofors', NULL, NULL, NULL, 20, NULL, 'L''akan m/45 est un canon automatique de 20 mm réalisé par le constructeur suédois Bofors pour l''aviation de son pays. Il a armé la famille du Saab 21, avions de chasse et d''attaque produits en version à hélice puis à réaction.

Sur le Saab 21RA à réaction, un exemplaire placé dans le nez disposait de 140 obus et complétait quatre mitrailleuses de 13,2 mm, deux dans le nez et deux dans les ailes. Le modèle a ensuite servi de base au canon m/49 de l''avion d''attaque Saab A 32A Lansen.', 'The akan m/45 is a 20 mm automatic cannon made by the Swedish company Bofors for the country''s air force. It armed the Saab 21 family of fighter and attack aircraft, built first with a propeller and later with a jet engine.

On the jet-powered Saab 21RA, a single gun in the nose had 140 rounds and supplemented four 13.2 mm machine guns, two in the nose and two in the wings. The design later served as the basis for the m/49 gun of the Saab A 32A Lansen attack aircraft.', 'https://en.wikipedia.org/wiki/Saab_21R
https://en.wikipedia.org/wiki/Swedish_Air_Force_weapons', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Bofors m/49 20 mm', 'SWE', NULL, 'Canon d''avion suédois de 20 mm de Bofors', 'Swedish 20 mm aircraft cannon made by Bofors', 'canon', 'Bofors', NULL, NULL, NULL, 20, NULL, 'Le Bofors m/49 est un canon d''avion suédois de 20 mm. La version d''attaque A 32 du Saab 32 Lansen en portait quatre, logés dans le nez derrière des volets, tandis que la version de chasse J 32 recevait des canons ADEN de 30 mm.

Les sources consultées n''en donnent ni la cadence de tir, ni la masse, ni la vitesse initiale. Son histoire reste donc peu documentée.', 'The Bofors m/49 is a Swedish 20 mm aircraft cannon. The A 32 attack version of the Saab 32 Lansen carried four of them, housed in the nose behind flaps, while the J 32 fighter version used 30 mm ADEN cannons.

The sources consulted give neither its rate of fire, nor its mass, nor its muzzle velocity, so its history remains poorly documented.', 'https://en.wikipedia.org/wiki/Saab_32_Lansen', '/assets/weapons/bofors-m-49-20-mm.jpg?v=8c882fad', 'Flygande piggsvinet', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Automatkanon_Akan_m49.jpg', 1280, 351),
  ('Canon M102 105 mm', 'USA', NULL, 'Obusier léger de 105 mm monté à bord de la canonnière AC-130', 'Light 105 mm howitzer mounted aboard the AC-130 gunship', 'canon', 'Rock Island Arsenal', 1964, NULL, NULL, 105, NULL, 'Le M102 est à l''origine un obusier léger tracté de 105 mm de l''armée américaine, acquis à partir de 1964. Son affût en aluminium permet de le transporter par hélicoptère ou de le parachuter. Il a servi au Vietnam, dans la guerre du Golfe et en Irak.

L''US Air Force l''a adapté à son avion d''appui AC-130 : la pièce, modifiée, tire depuis la porte arrière gauche. Ce montage apparaît à la fin de la guerre du Vietnam. En 2015, il a aussi été décidé d''en équiper la version AC-130J, avec des pièces reprises sur les AC-130U retirés.', 'The M102 began as a light towed 105 mm howitzer of the US Army, acquired from 1964. Its aluminium carriage allows it to be carried by helicopter or dropped by parachute. It served in Vietnam, the Gulf War and Iraq.

The US Air Force adapted it to its AC-130 gunship: the modified piece fires from the left rear door. This installation appeared in the later stages of the Vietnam War. In 2015 it was also decided to fit it to the AC-130J, using guns taken from retired AC-130Us.', 'https://en.wikipedia.org/wiki/M102_howitzer', '/assets/weapons/canon-m102-105-mm.jpg?v=2071c48b', 'Mztourist', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:M102_at_Zone_5_Military_Museum,_Danang.JPG', 1280, 872),
  ('Canon de 20 mm', NULL, '20 mm cannon', 'Canon automatique de 20 mm, modèle non précisé', '20 mm autocannon, model not specified', 'canon', NULL, NULL, NULL, NULL, 20, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Canon de 23 mm', NULL, '23 mm cannon', 'Canon automatique de 23 mm, modèle non précisé', '23 mm autocannon, model not specified', 'canon', NULL, NULL, NULL, NULL, 23, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Canon de 30 mm', NULL, '30 mm cannon', 'Canon automatique de 30 mm, modèle non précisé', '30 mm autocannon, model not specified', 'canon', NULL, NULL, NULL, NULL, 30, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Colt Mk 12', 'USA', NULL, 'Canon de 20 mm des avions de la marine américaine d''après-guerre', '20 mm cannon of post-war US Navy aircraft', 'canon', 'Colt', NULL, 46, NULL, 20, 1000, 'Le Colt Mk 12 est un canon de 20 mm dérivé de l''Hispano HS.404 de la Seconde Guerre mondiale. Il tire un projectile plus léger et plus rapide, à une cadence plus élevée, au prix d''une moindre puissance à l''impact.

Entré en service dans la marine et le corps des Marines au milieu des années 1950 à la place du canon M3, il est resté l''armement standard de leurs chasseurs et avions d''attaque jusqu''au début des années 1970. Peu précis et sujet aux enrayages, surtout sous fort facteur de charge au-dessus du Vietnam du Nord, il a laissé aux pilotes de F-8 Crusader un souvenir mitigé.', 'The Colt Mk 12 is a 20 mm cannon derived from the Hispano HS.404 of the Second World War. It fires a lighter, faster projectile at a higher rate, at the cost of hitting power.

It entered Navy and Marine Corps service in the mid-1950s in place of the M3 cannon and remained the standard armament of their fighters and attack aircraft until the early 1970s. Inaccurate and prone to jamming, especially under high g loads over North Vietnam, it left F-8 Crusader pilots with mixed feelings.', 'https://en.wikipedia.org/wiki/Colt_Mk_12_cannon', '/assets/weapons/colt-mk-12.jpg?v=4e95dfd5', 'Duch', 'CC BY 4.0', 'https://commons.wikimedia.org/wiki/File:Colt_Browning_Mk-12_F-8_Crusader_-_CAEA_06.jpg', 1280, 814),
  ('DEFA 552', 'FRA', NULL, 'Canon-revolver français de 30 mm pour avions de combat', 'French 30 mm revolver cannon for combat aircraft', 'canon', 'DEFA', 1954, 80, NULL, 30, 1300, 'Le DEFA 552 est un canon-revolver : un barillet à cinq chambres alimente un tube unique, ce qui permet une cadence élevée. La famille s''inspire du Mauser MG 213C, un prototype allemand de la Seconde Guerre mondiale qui n''a jamais été produit en série et qui a aussi inspiré le canon britannique ADEN.

Étudié à la fin des années 1940 sous la désignation DEFA 551, le canon entre en production en 1954 dans sa version 552. Il tire des obus de 30 mm au standard de l''OTAN et arme à partir de cette époque les chasseurs français, souvent par paire, avant d''être décliné en versions améliorées.', 'The DEFA 552 is a revolver cannon: a five-chamber cylinder feeds a single barrel, which allows a high rate of fire. The family draws on the Mauser MG 213C, a German prototype of the Second World War that never reached series production and that also inspired the British ADEN cannon.

Developed in the late 1940s under the designation DEFA 551, the gun entered production in 1954 as the 552. It fires NATO-standard 30 mm rounds and from then on armed French fighters, usually in pairs, before being developed into improved versions.', 'https://en.wikipedia.org/wiki/DEFA_cannon', '/assets/weapons/defa-552.jpg?v=7e1a6858', 'Rama', 'CC BY-SA 2.0 fr', 'https://commons.wikimedia.org/wiki/File:Canon_DEFA_MG_1359.jpg', 1280, 471),
  ('DEFA 553', 'FRA', NULL, 'Version modernisée du canon-revolver DEFA de 30 mm', 'Upgraded version of the DEFA 30 mm revolver cannon', 'canon', 'DEFA', 1971, 83, NULL, 30, 1300, 'Le DEFA 553 est l''évolution du DEFA 552. Mis à l''étude en 1968 sous le nom de Canon 550-F3, il entre en production en 1971. Il reprend le principe du barillet à cinq chambres, actionné par les gaz du tir, avec un armement pyrotechnique et une mise à feu électrique.

Les changements portent sur la fiabilité : nouveau système d''alimentation, tube chromé au nickel, boîtier de barillet forgé et circuit électrique amélioré. Le pilote peut tirer en continu ou par rafales d''une demi-seconde ou d''une seconde. La version 554 lui a ensuite succédé.', 'The DEFA 553 is the development of the DEFA 552. Work began in 1968 under the name Canon 550-F3, and it entered production in 1971. It keeps the five-chamber revolver principle, gas operated, with pyrotechnic cocking and electrical ignition.

The changes were aimed at reliability: a new feed system, a nickel-chromium plated barrel, a forged drum casing and better electrical circuits. The pilot can fire continuously or in bursts of half a second or one second. It was later succeeded by the 554.', 'https://en.wikipedia.org/wiki/DEFA_cannon', NULL, NULL, NULL, NULL, NULL, NULL),
  ('DEFA 554', 'FRA', NULL, 'Canon-revolver DEFA de 30 mm à deux cadences de tir', 'DEFA 30 mm revolver cannon with two rates of fire', 'canon', 'DEFA', NULL, 85, NULL, 30, 1800, 'Le DEFA 554 succède au DEFA 553 avec plusieurs améliorations. Trois chambres du barillet, au lieu de deux, servent au rechargement, ce qui augmente la cadence. La durée de vie du tube et la fiabilité mécanique progressent.

Un boîtier électrique permet au pilote de choisir entre deux cadences : 1 800 coups par minute en combat aérien, ou une cadence plus lente pour l''attaque au sol. Trois cartouches pyrotechniques d''armement, au lieu d''une, permettent d''armer le canon après le décollage et de le réarmer en vol si nécessaire.', 'The DEFA 554 succeeded the DEFA 553 with several refinements. Three chambers of the cylinder, instead of two, are used for reloading, which raises the rate of fire. Barrel life and mechanical reliability were also improved.

An electrical control unit lets the pilot choose between two rates of fire: 1,800 rounds per minute for air combat, or a slower rate for ground attack. Three pyrotechnic cocking charges instead of one allow the gun to be cocked after take-off and cocked again in flight if needed.', 'https://en.wikipedia.org/wiki/DEFA_cannon', '/assets/weapons/defa-554.jpg?v=be5d5ede', 'David Monniaux', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:DEFA_554_p1220875.jpg', 1280, 624),
  ('GAU-12 Equalizer', 'USA', NULL, 'Canon rotatif américain de 25 mm à cinq tubes', 'American five-barrel 25 mm rotary cannon', 'canon', 'General Dynamics', NULL, 122, NULL, 25, 3600, 'Développé à la fin des années 1970 par General Electric, le GAU-12/U reprend le mécanisme du GAU-8 de 30 mm, adapté à une munition OTAN de 25 mm. Ses cinq tubes tournants, entraînés par un moteur électrique ou par de l''air comprimé, tirent ordinairement 3 600 coups par minute.

Sur le Harrier II, il est logé dans deux nacelles sous le fuselage, le canon d''un côté et les munitions de l''autre. Sur la canonnière AC-130U, la cadence est limitée à 1 800 coups par minute pour ménager les munitions et les tubes. Il arme aussi un véhicule antiaérien des Marines.', 'Developed by General Electric in the late 1970s, the GAU-12/U uses the mechanism of the 30 mm GAU-8, adapted to a NATO 25 mm round. Its five rotating barrels, driven by an electric motor or by compressed air, normally fire 3,600 rounds per minute.

On the Harrier II it sits in two pods under the fuselage, with the gun in one and the ammunition in the other. On the AC-130U gunship the rate is limited to 1,800 rounds per minute to save ammunition and barrel wear. It also arms a US Marine Corps air defence vehicle.', 'https://en.wikipedia.org/wiki/GAU-12_Equalizer', '/assets/weapons/gau-12-equalizer.jpg?v=531ca64f', 'Airman 1st Class Jacob T. Stephens', 'Public domain', 'https://commons.wikimedia.org/wiki/File:AC-130U_rolls_into_retirement.jpg', 1280, 830),
  ('GAU-22/A 25 mm', 'USA', NULL, 'Canon rotatif de 25 mm à quatre tubes du F-35', 'Four-barrel 25 mm rotary cannon of the F-35', 'canon', 'General Dynamics', NULL, 104, NULL, 25, 3300, 'Le GAU-22/A est la version à quatre tubes du GAU-12/U, conçue pour le F-35. La suppression d''un tube l''allège et ramène sa cadence à 3 300 coups par minute, tout en conservant la précision du modèle d''origine. Il est produit par General Dynamics.

Sur le F-35A, il est monté à l''intérieur du fuselage, côté gauche. Sur les F-35B et C, il prend place dans une nacelle externe dessinée pour rester discrète au radar. Un obus perforant et explosif, le PGU-47/U, a été mis au point pour lui contre des cibles blindées ou non.', 'The GAU-22/A is the four-barrel version of the GAU-12/U, designed for the F-35. Dropping one barrel makes it lighter and lowers its rate of fire to 3,300 rounds per minute, while keeping the accuracy of the original. It is produced by General Dynamics.

On the F-35A it is mounted inside the fuselage, on the left side. On the F-35B and C it sits in an external pod shaped to remain hard to detect on radar. An armour-piercing explosive round, the PGU-47/U, was developed for it to engage both hardened and soft targets.', 'https://en.wikipedia.org/wiki/GAU-12_Equalizer', NULL, NULL, NULL, NULL, NULL, NULL),
  ('GAU-23/A 30 mm', 'USA', NULL, 'Canon de 30 mm à chaîne, version aéroportée du Mk44 Bushmaster II', '30 mm chain gun, airborne version of the Mk44 Bushmaster II', 'canon', 'Northrop Grumman', NULL, 156, NULL, 30, 200, 'Le GAU-23/A est la version pour avion du Mk44 Bushmaster II, un canon à chaîne de 30 mm dérivé du M242 de 25 mm, dont il reprend 70 % des pièces. Un moteur entraîne le mécanisme, ce qui donne une cadence modérée, de 100 à 200 coups par minute. L''US Air Force avait d''abord essayé le Mk44 sur l''AC-130U, mais y a renoncé en 2008, faute de précision à l''altitude d''emploi. Une version revue, désignée GAU-23/A en 2012, a ensuite été retenue pour les avions d''appui AC-130W et AC-130J.', 'The GAU-23/A is the aircraft version of the Mk44 Bushmaster II, a 30 mm chain gun derived from the 25 mm M242, with which it shares 70 percent of its parts. A motor drives the mechanism, giving a moderate rate of fire of 100 to 200 rounds per minute. The US Air Force first tried the Mk44 on the AC-130U but dropped it in 2008 because of poor accuracy at operating altitude. A new version, designated GAU-23/A in 2012, was later chosen for the AC-130W and AC-130J gunships.', 'https://en.wikipedia.org/wiki/Mk44_Bushmaster_II', NULL, NULL, NULL, NULL, NULL, NULL),
  ('GAU-8 Avenger', 'USA', NULL, 'Canon rotatif américain à sept tubes de 30 mm, arme principale de l''A-10', 'American seven-barrel 30 mm rotary cannon, main weapon of the A-10', 'canon', 'General Electric', 1977, 281, NULL, 30, 3900, 'Le GAU-8/A Avenger est un canon rotatif à sept tubes entraîné par des moteurs hydrauliques, conçu par General Electric pour l''A-10 afin de détruire les blindés et d''autres cibles au sol. Il tire environ 3 900 coups par minute, en pratique par rafales d''une à deux secondes pour ménager les tubes et les munitions.

En service avec l''A-10 depuis 1977, il est si imposant que l''ensemble chargé avoisine 1,8 tonne et participe à l''équilibre de l''avion. Il arme aussi le système naval de défense rapprochée Goalkeeper.', 'The GAU-8/A Avenger is a seven-barrel rotary cannon driven by hydraulic motors, designed by General Electric for the A-10 to destroy armour and other ground targets. It fires about 3,900 rounds per minute, in practice in bursts of one or two seconds to spare the barrels and ammunition.

In service with the A-10 since 1977, it is so large that the loaded system weighs about 1.8 tonnes and contributes to the aircraft''s balance. It also arms the Goalkeeper naval close-in defence system.', 'https://en.wikipedia.org/wiki/GAU-8_Avenger', '/assets/weapons/gau-8-avenger.jpg?v=91feaf74', NULL, 'Public domain', 'https://commons.wikimedia.org/wiki/File:GAU-8_Avenger1.jpg', 1280, 516),
  ('GI-2 20 mm', 'ZAF', NULL, 'Canon automatique sud-africain de 20 mm', 'South African 20 mm autocannon', 'canon', 'Denel', NULL, NULL, NULL, 20, 750, 'Le GI-2 est un canon automatique de 20 mm produit en Afrique du Sud par Denel Land Systems, qui fabrique sous licence une arme dérivée du modèle F2 français de GIAT. Il possède un seul tube, alimenté par deux caisses de 150 cartouches, et tire environ 750 coups par minute.

Polyvalent, il équipe des véhicules blindés, des hélicoptères et des navires, en Afrique du Sud comme dans plusieurs pays clients.', 'The GI-2 is a 20 mm autocannon produced in South Africa by Denel Land Systems, which builds under licence a weapon based on the French GIAT F2 design. It has a single barrel, fed from two boxes of 150 rounds, and fires about 750 rounds per minute.

A versatile weapon, it arms armoured vehicles, helicopters and ships, in South Africa and in several customer countries.', 'https://en.wikipedia.org/wiki/Denel_Land_Systems_GI-2', NULL, NULL, NULL, NULL, NULL, NULL),
  ('GIAT 30M791', 'FRA', NULL, 'Canon-revolver français de 30 mm du Rafale', 'French 30 mm revolver cannon of the Rafale', 'canon', 'GIAT', NULL, 120, NULL, 30, 2500, 'Le GIAT 30M791 est le canon de 30 mm du Rafale, issu d''une famille développée pour remplacer les canons DEFA des avions militaires français. C''est un canon-revolver à sept chambres : un seul tube, alimenté par un barillet. L''entraînement électrique de ce barillet, au lieu d''une action par les gaz, améliore la fiabilité et la cadence.

Il tire une munition de 30 × 150 mm à la vitesse initiale d''environ 1 025 m/s. Le pilote dispose de plusieurs cadences, de 300 à 2 500 coups par minute, et de rafales limitées à une demi-seconde ou une seconde. L''arme pèse environ 120 kg.', 'The GIAT 30M791 is the 30 mm cannon of the Rafale, part of a family developed to replace the DEFA guns of French military aircraft. It is a seven-chamber revolver cannon: a single barrel fed by a rotating cylinder. Driving that cylinder electrically, instead of by gas, improves reliability and rate of fire.

It fires a 30 × 150 mm round at a muzzle velocity of about 1,025 m/s. The pilot can choose several rates of fire, from 300 to 2,500 rounds per minute, and bursts limited to half a second or one second. The gun weighs about 120 kg.', 'https://en.wikipedia.org/wiki/GIAT_30', '/assets/weapons/giat-30m791.jpg?v=424adc98', 'David Monniaux', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:DEFA_791_cannon_for_the_Dassault_Rafale_fighter.jpg', 1280, 850),
  ('GSh-23', 'RUS', NULL, 'Canon bitube de 23 mm à principe Gast', 'Twin-barrelled 23 mm autocannon using the Gast principle', 'canon', 'KBP', 1965, 49, NULL, 23, 3400, 'Le GSh-23 est un canon soviétique à deux tubes destiné surtout aux avions. Il applique le principe Gast, imaginé en Allemagne en 1916 : le tir d''un tube actionne le mécanisme de l''autre. Il offre ainsi une cadence élevée avec peu d''usure et sans alimentation électrique extérieure, sans atteindre la cadence soutenue d''un canon rotatif.

Entré en service en 1965 en remplacement des NR-23 et R-23, il existe surtout en version GSh-23L, dotée d''un frein de bouche. Il arme des chasseurs, des tourelles de queue de bombardiers et des nacelles.', 'The GSh-23 is a twin-barrelled Soviet cannon meant mainly for aircraft. It uses the Gast principle, devised in Germany in 1916: firing one barrel works the mechanism of the other. This gives a high rate of fire with little wear and no external power, though not the sustained rate of a rotary cannon.

Introduced in 1965 to replace the NR-23 and R-23, it is found mostly as the GSh-23L, which adds a muzzle brake. It arms fighters, bomber tail turrets and gun pods.', 'https://en.wikipedia.org/wiki/Gryazev-Shipunov_GSh-23', '/assets/weapons/gsh-23.jpg?v=afba38a2', 'Mike1979 Russia', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:GSh-23L_cannon.jpg', 1280, 247),
  ('GSh-30-1', 'RUS', NULL, 'Canon d''avion soviétique monotube de 30 mm', 'Soviet single-barrel 30 mm aircraft autocannon', 'canon', 'Izhmash', 1980, 46, NULL, 30, 1800, 'Conçu par Gryazev et Shipunov en 1977, le GSh-30-1 arme les chasseurs soviétiques puis russes depuis le début des années 1980. Ce canon monotube à court recul renonce au barillet et aux tubes rotatifs : il y perd en cadence mais reste très léger, 46 kg. Il tire jusqu''à 1 800 coups par minute, souvent limités à 1 500 pour ménager le tube, dont la durée de vie est courte. Un réservoir d''eau le refroidit, et une petite cartouche permet d''évacuer un raté. Couplé à une télémétrie laser, il est réputé très précis.', 'Designed by Gryazev and Shipunov in 1977, the GSh-30-1 has armed Soviet and later Russian fighters since the early 1980s. This single-barrel short-recoil cannon does without a revolver drum or rotating barrels: it gives up some rate of fire but weighs only 46 kg. It fires up to 1,800 rounds per minute, often limited to 1,500 to spare the barrel, which has a short life. A water tank cools it, and a small cartridge clears misfires. Combined with a laser rangefinder, it is reputed to be very accurate.', 'https://en.wikipedia.org/wiki/Gryazev-Shipunov_GSh-30-1', NULL, NULL, NULL, NULL, NULL, NULL),
  ('GSh-30-2', 'RUS', NULL, 'Canon bitube soviétique de 30 mm conçu pour l''appui au sol', 'Soviet twin-barrel 30 mm cannon designed for ground attack', 'canon', 'KBP', 1981, 105, NULL, 30, 3000, 'Le GSh-30-2 a été dessiné par le bureau KBP pour l''avion d''attaque au sol Su-25 et entre en service en 1981. Ses deux tubes fonctionnent selon le principe Gast : le recul de l''un actionne le chargement de l''autre, ce qui donne une cadence élevée, jusqu''à 3 000 coups par minute, sans moteur extérieur.

Il peut aussi être monté en nacelle. Une variante à tubes allongés et refroidis par eau, le GSh-30-2K, est installée en position fixe sur des versions tardives de l''hélicoptère Mi-24.', 'The GSh-30-2 was designed by the KBP bureau for the Su-25 ground attack aircraft and entered service in 1981. Its two barrels use the Gast principle: the recoil of one works the loading of the other, giving a high rate of fire, up to 3,000 rounds per minute, without an external motor.

It can also be carried in a gun pod. A variant with longer, water-cooled barrels, the GSh-30-2K, is mounted in a fixed position on late versions of the Mi-24 helicopter.', 'https://en.wikipedia.org/wiki/Gryazev-Shipunov_GSh-30-2', NULL, NULL, NULL, NULL, NULL, NULL),
  ('GSh-6-23', 'RUS', NULL, 'Canon rotatif soviétique de 23 mm à six tubes', 'Soviet six-barrel 23 mm rotary cannon', 'canon', 'KBP de Toula', 1975, 75, NULL, 23, 10000, 'Dessiné par Vassili Griazev et Arkadi Chipounov, le GSh-6-23 est un canon de 23 mm à six tubes rotatifs, en service à partir de 1975. À la différence de la plupart des canons américains de ce type, il n''est pas entraîné par un moteur extérieur mais par les gaz de ses propres tirs.

Sa cadence très élevée vide les caisses en quelques secondes. En 1983, deux Su-24 furent perdus après l''explosion prématurée d''obus, et l''armée de l''air soviétique suspendit un temps son emploi. Il existe aussi en nacelle orientable, la SPPU-6.', 'Designed by Vasily Gryazev and Arkady Shipunov, the GSh-6-23 is a 23 mm cannon with six rotating barrels, in service from 1975. Unlike most American guns of this type, it is not driven by an external motor but by the gas from its own firing.

Its very high rate of fire empties the ammunition supply within seconds. In 1983 two Su-24s were lost after shells detonated prematurely, and the Soviet Air Force halted its use for a time. It is also used in a traversable gun pod, the SPPU-6.', 'https://en.wikipedia.org/wiki/Gryazev-Shipunov_GSh-6-23', '/assets/weapons/gsh-6-23.jpg?v=0f872a18', 'Vitaly V. Kuzmin', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:GSh-6-23M_six-barreled_23mm_rotary_cannon_in_Tula_State_Arms_Museum_-_2016_01.jpg', 1280, 615),
  ('GSh-6-30', 'RUS', NULL, 'Canon rotatif soviétique de 30 mm à six tubes', 'Soviet six-barrel 30 mm rotary cannon', 'canon', 'KBP', 1975, 149, NULL, 30, 6000, 'Le GSh-6-30 est un canon rotatif soviétique de 30 mm à six tubes, conçu au début des années 1970 à partir d''une arme navale antiaérienne. Contrairement à la plupart des canons rotatifs, ce sont les gaz du tir et non un moteur qui le font tourner, ce qui lui permet d''atteindre très vite sa cadence maximale.

Entré en service en 1975, il équipe surtout le MiG-27, qui le porte sous le fuselage pour l''attaque au sol. Ses vibrations et son bruit étaient si violents qu''ils provoquaient des fissures, des pannes d''avionique et parfois des dégâts au train d''atterrissage.', 'The GSh-6-30 is a Soviet six-barrel 30 mm rotary cannon, designed in the early 1970s from a naval anti-aircraft gun. Unlike most rotary cannon, it is turned by its own firing gases rather than a motor, so it reaches full rate of fire very quickly.

In service since 1975, it mainly arms the MiG-27, which carries it under the fuselage for ground attack. Its vibration and noise were so violent that they caused cracks, avionics failures and sometimes damage to the landing gear.', 'https://en.wikipedia.org/wiki/Gryazev-Shipunov_GSh-6-30', '/assets/weapons/gsh-6-30.jpg?v=f6eec9ba', 'User:VargaA', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:GSh-6-30_Hu_Szolnok_1.jpg', 1224, 1000),
  ('Hispano Mk V 20 mm', 'GBR', NULL, 'Canon britannique de 20 mm, version allégée et raccourcie du HS.404', 'British 20 mm cannon, a shorter and lighter version of the HS.404', 'canon', NULL, NULL, 38, NULL, 20, 750, 'Le Mk V est l''aboutissement des canons Hispano britanniques de la Seconde Guerre mondiale, fabriqués sous licence à partir du modèle HS.404. Son canon plus court et la suppression du système d''armement en vol le rendaient plus léger et plus rapide que ses prédécesseurs, au prix d''une vitesse initiale un peu moindre. Il fallait donc l''armer au sol avant le décollage.

Plus court, il pouvait se loger entièrement dans l''aile, ce qui réduisait la traînée et le protégeait du gel. Après la guerre, il équipa de nombreux avions britanniques, ainsi que des appareils suédois et argentins, avant de céder la place aux canons à barillet.', 'The Mk V was the final British wartime form of the Hispano cannon, licence-built from the HS.404. A shorter barrel and the removal of in-flight cocking made it lighter and faster firing than earlier marks, at the cost of some muzzle velocity. It therefore had to be cocked on the ground before take-off.

Being shorter, it could sit entirely inside a wing, which cut drag and protected it from freezing. After the war it armed many British aircraft, as well as Swedish and Argentine types, before revolver cannon took over.', 'https://en.wikipedia.org/wiki/Hispano-Suiza_HS.404', '/assets/weapons/hispano-mk-v-20-mm.jpg?v=aae3a51c', 'Rama', 'CC BY-SA 3.0 fr', 'https://commons.wikimedia.org/wiki/File:20mm_Hispano-Suiza_Mk_V_cannon-IMG_6279-white_(cropped).jpg', 1280, 344),
  ('Hispano-Suiza HS.404', 'CHE', NULL, 'Canon automatique de 20 mm conçu par Marc Birkigt dans les années 1930', '20 mm autocannon designed by Marc Birkigt in the 1930s', 'canon', 'Hispano-Suiza', NULL, 49, NULL, 20, 700, 'Conçu au milieu des années 1930 par Marc Birkigt pour la branche suisse d''Hispano-Suiza, le HS.404 dérive du canon Oerlikon. Une partie des gaz de la charge déverrouille la culasse, qui peut ainsi être allégée, d''où une cadence plus élevée. L''arme pouvait tirer à travers l''arbre d''hélice d''un moteur en ligne.

Alimenté d''abord par tambour puis par bande, il fut fabriqué en France, au Royaume-Uni, aux États-Unis et ailleurs. Il devint l''un des canons d''avion les plus répandus de la Seconde Guerre mondiale, avant que les canons à barillet ne le remplacent sur les chasseurs.', 'Designed in the mid-1930s by Marc Birkigt for the Swiss arm of Hispano-Suiza, the HS.404 was derived from the Oerlikon cannon. Propellant gas unlocks the bolt, which could therefore be made lighter, giving a higher rate of fire. The weapon could fire through the propeller shaft of an inline engine.

Fed first by drum and later by belt, it was built in France, Britain, the United States and elsewhere. It became one of the most widespread aircraft cannon of the Second World War, before revolver cannon replaced it on fighters.', 'https://en.wikipedia.org/wiki/Hispano-Suiza_HS.404', '/assets/weapons/hispano-suiza-hs-404.jpg?v=b2704869', 'dr. avishai teicher User:Avi1111', 'Public domain', 'https://commons.wikimedia.org/wiki/File:Hispano-Suiza_Anti_Aircraft_Gun,_20_mm..jpg', 1280, 691),
  ('Hispano-Suiza HS.804', 'CHE', NULL, 'Canon automatique Hispano-Suiza de 20 mm d''après-guerre', 'Post-war Hispano-Suiza 20 mm autocannon', 'canon', 'Hispano-Suiza', NULL, NULL, NULL, 20, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Hispano-Suiza HS.825 30 mm', NULL, NULL, 'Canon d''avion de 30 mm monté sur le prototype suisse P-16', '30 mm aircraft cannon fitted to the Swiss P-16 prototype', 'canon', 'Hispano-Suiza', NULL, NULL, NULL, 30, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('JM61A1', 'USA', NULL, 'Version japonaise sous licence du canon rotatif M61 Vulcan de 20 mm', 'Japanese licence-built version of the 20 mm M61 Vulcan rotary cannon', 'canon', 'General Electric', NULL, 112, NULL, 20, 6000, 'Le JM61A1 est la version japonaise du M61 Vulcan, canon rotatif américain de 20 mm conçu par General Electric à partir de 1946. Sumitomo Heavy Industries le produit sous licence pour les forces japonaises d''autodéfense.

Son principe reprend celui de la mitrailleuse Gatling : six canons tournent et tirent chacun à leur tour, ce qui permet une cadence très élevée tout en limitant l''échauffement et l''usure. L''alimentation sans maillons de la version A1 a remplacé les bandes d''origine, sources d''incidents. Le chasseur-bombardier Mitsubishi F-1 en emportait un en interne avec 750 obus.', 'The JM61A1 is the Japanese version of the M61 Vulcan, an American 20 mm rotary cannon designed by General Electric from 1946. Sumitomo Heavy Industries builds it under licence for the Japan Self-Defense Forces.

It works on the principle of the Gatling gun: six barrels rotate and fire in turn, giving a very high rate of fire while limiting heat and wear. The linkless feed of the A1 version replaced the original linked belts, which caused jams. The Mitsubishi F-1 attack fighter carried one internally with 750 rounds.', 'https://en.wikipedia.org/wiki/M61_Vulcan', '/assets/weapons/jm61a1.jpg?v=ece741aa', 'Hunini', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:JASDF_JM61A1_Vulcan_at_Gifu_Air_Base_November_18,_2018_08.jpg', 1280, 754),
  ('M197 20 mm', 'USA', NULL, 'Canon rotatif électrique américain de 20 mm à trois tubes', 'American three-barrel 20 mm electric rotary cannon', 'canon', 'General Dynamics', 1967, 60, NULL, 20, 1500, 'Le M197 est un canon de 20 mm à trois tubes rotatifs entraînés par un moteur électrique. Sa mise au point commence en 1967, la guerre du Vietnam ayant montré que la mitrailleuse rotative de 7,62 mm ne suffisait pas aux hélicoptères armés.

C''est une version allégée du M61 Vulcan, dont il partage les munitions, avec une cadence réduite pour limiter le recul sur des aéronefs légers. Il arme surtout les hélicoptères AH-1 Cobra et peut être monté en nacelle.', 'The M197 is a 20 mm cannon with three rotating barrels driven by an electric motor. Development began in 1967, after the Vietnam War showed that the 7.62 mm rotary machine gun was not enough for armed helicopters.

It is a lightened version of the M61 Vulcan, whose ammunition it shares, with a lower rate of fire to limit recoil on light aircraft. It mainly arms AH-1 Cobra helicopters and can be mounted in a gun pod.', 'https://en.wikipedia.org/wiki/M197_electric_cannon', '/assets/weapons/m197-20-mm.jpg?v=c311cb68', 'Hunini', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:JGSDF_AH-1S(73482)_M197_electric_cannon_at_Camp_Akeno_November_4,_2018_02.jpg', 1280, 677),
  ('M24A1 20 mm', 'USA', NULL, 'Canon américain de 20 mm à réarmement électrique, dérivé du M3', 'American 20 mm cannon with electric cocking, derived from the M3', 'canon', NULL, NULL, NULL, NULL, 20, NULL, 'Le M24 est la version adoptée par l''US Air Force du canon M3, lui-même issu de la famille Hispano. Il en reprenait l''essentiel, avec une différence utile : un réarmement électrique. Les canons américains de cette famille souffraient en effet de ratés, la percussion étant parfois trop faible ; le dispositif permettait de réarmer l''arme en vol pour éliminer la cartouche défaillante.

Il arma notamment des bombardiers et des intercepteurs du début de la guerre froide. L''US Air Force le remplaça ensuite par le canon à barillet M39.', 'The M24 was the US Air Force version of the M3 cannon, itself part of the Hispano family. It was broadly similar, with one useful change: electric cocking. American guns of this family suffered from misfires when the round was struck too lightly, and the device allowed the weapon to be recocked in flight to clear the faulty cartridge.

It armed bombers and interceptors of the early Cold War, among other types. The US Air Force later replaced it with the M39 revolver cannon.', 'https://en.wikipedia.org/wiki/Hispano-Suiza_HS.404', NULL, NULL, NULL, NULL, NULL, NULL),
  ('M39', 'USA', NULL, 'Canon revolver monotube de 20 mm de l''US Air Force', 'US Air Force single-barrel 20 mm revolver cannon', 'canon', 'Springfield Armory', 1952, 81, NULL, 20, 1500, 'Le M39 est un canon revolver : un seul tube alimenté par un barillet de cinq chambres. Mis au point à la fin des années 1940, il s''inspire du MG 213 allemand. Les Américains ont préféré le calibre de 20 mm pour gagner en cadence et en vitesse initiale, au détriment de la puissance de chaque obus.

Essayé au combat sur des F-86 en Corée au début de 1953, il a mis fin au règne de la mitrailleuse de 12,7 mm sur les chasseurs. Produit à environ 35 000 exemplaires, il a ensuite cédé la place au M61 Vulcan.', 'The M39 is a revolver cannon: a single barrel fed by a five-chamber drum. Developed in the late 1940s, it drew on the German MG 213. The Americans chose a 20 mm round to gain rate of fire and muzzle velocity, at the expense of the punch of each shell.

Combat tested on F-86 Sabres over Korea in early 1953, it ended the reign of the .50 calibre machine gun on fighters. About 35,000 were made before the M61 Vulcan took its place.', 'https://en.wikipedia.org/wiki/M39_cannon', '/assets/weapons/m39.jpg?v=42dede02', 'Valder137', 'CC BY 2.0', 'https://commons.wikimedia.org/wiki/File:Pontiac_M39_20mm_cannon_EASM_4Feb2010_(14611191813).jpg', 1068, 578),
  ('M61 Vulcan', 'USA', NULL, 'Canon rotatif de 20 mm à six tubes, arme de bord standard des chasseurs américains', 'Six-barrel 20 mm rotary cannon, the standard gun of American fighters', 'canon', 'General Electric', 1959, 112, NULL, 20, 6000, 'Le M61 Vulcan est un canon rotatif de 20 mm à six tubes, développé par General Electric à partir de 1946 pour toucher des avions à réaction trop rapides pour les armes de l''époque. Il reprend l''idée de la Gatling, avec un entraînement par une source d''énergie extérieure : les tubes tirent à tour de rôle, jusqu''à environ 6 000 coups par minute.

En service depuis 1959, d''abord sur le F-104, il est devenu l''arme standard des avions de combat américains. Au Vietnam, des F-105 l''ont employé contre des MiG-17, avec une première victoire confirmée en juin 1966.', 'The M61 Vulcan is a six-barrel 20 mm rotary cannon developed by General Electric from 1946 to hit jet aircraft too fast for the guns of the time. It revives the Gatling idea, driven by an external power source: the barrels fire in turn, at up to about 6,000 rounds per minute.

In service since 1959, first on the F-104, it became the standard gun of American combat aircraft. Over Vietnam, F-105s used it against MiG-17s, with a first confirmed kill in June 1966.', 'https://en.wikipedia.org/wiki/M61_Vulcan', '/assets/weapons/m61-vulcan.jpg?v=a1b03d27', 'Michael Barera', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Air_Zoo_December_2019_010_(General_Electric_M61A1_20mm_automatic_cannon).jpg', 1280, 557),
  ('M621 20 mm', 'FRA', NULL, 'Canon automatique français de 20 mm, léger', 'Light French 20 mm automatic cannon', 'canon', 'KNDS France', NULL, 45.5, NULL, 20, 800, 'Le M621 est un canon automatique de 20 mm conçu en France et produit par KNDS France. Léger, avec une masse d''environ 45 kg, il tire la même munition que le canon américain M61 Vulcan, mais avec un seul tube et à une cadence bien plus modeste.

Son faible encombrement permet de le monter sur des supports très variés : nacelles pour hélicoptères et avions légers, affûts de porte, véhicules blindés, tourelles télécommandées et petits navires côtiers de la marine française.', 'The M621 is a 20 mm automatic cannon designed in France and produced by KNDS France. Light, at about 45 kg, it fires the same ammunition as the American M61 Vulcan, but with a single barrel and a far more modest rate of fire.

Its compact size allows it to be fitted to a wide range of mounts: pods for helicopters and light aircraft, door mountings, armoured vehicles, remotely controlled turrets and small coastal vessels of the French Navy.', 'https://en.wikipedia.org/wiki/M621_cannon', '/assets/weapons/m621-20-mm.jpg?v=4d7847e2', 'Tiraden', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Nexter_NC621.JPG', 942, 591),
  ('MG 151/20', 'DEU', NULL, 'Canon d''avion allemand de 20 mm de la Seconde Guerre mondiale', 'German 20 mm aircraft cannon of the Second World War', 'canon', 'Mauser', 1941, 42.7, NULL, 20, 750, 'Mauser développa le MG 151 entre 1934 et 1940, d''abord en calibre 15 mm. L''expérience du combat montrant qu''un obus plus explosif valait mieux qu''un projectile plus rapide, l''arme passa au 20 mm en 1941 par un simple changement de canon et quelques retouches. Alimentée par bande, elle fut largement montée sur les avions de la Luftwaffe et exportée au Japon.

Après 1945, les exemplaires récupérés servirent dans plusieurs pays. La France en fut le principal utilisateur, notamment comme arme de sabord sur hélicoptère en Algérie.', 'Mauser developed the MG 151 between 1934 and 1940, at first in 15 mm calibre. Combat experience showed that a more explosive shell mattered more than a faster projectile, and in 1941 the gun moved to 20 mm with a new barrel and minor changes. Belt fed, it was widely fitted to Luftwaffe aircraft and exported to Japan.

After 1945, salvaged guns served in several countries. France was the main user, notably as a helicopter door gun in Algeria.', 'https://en.wikipedia.org/wiki/MG_151_cannon', '/assets/weapons/mg-151-20.jpg?v=5385afdf', 'Rottweiler', 'Public domain', 'https://commons.wikimedia.org/wiki/File:Mauser_MG_151.JPG', 1280, 509),
  ('Mauser BK-27', 'DEU', NULL, 'Canon revolver allemand de 27 mm', 'German 27 mm revolver cannon', 'canon', 'Mauser', NULL, 100, NULL, 27, 1700, 'Le BK-27 est un canon revolver de 27 mm conçu par Mauser à la fin des années 1960 pour le programme d''avion multirôle qui a donné le Panavia Tornado. Un barillet à cinq chambres alimente un tube unique, et les gaz du tir assurent le fonctionnement. Le pilote peut choisir la cadence, jusqu''à environ 1 700 coups par minute.

Produit depuis 1977, il arme aussi l''Alpha Jet, le Gripen et l''Eurofighter Typhoon, qui utilise une version à alimentation sans maillons. Rheinmetall, héritier de Mauser, en a tiré des tourelles navales.', 'The BK-27 is a 27 mm revolver cannon designed by Mauser in the late 1960s for the multi-role aircraft programme that produced the Panavia Tornado. A five-chamber cylinder feeds a single barrel, and the firing gases drive the mechanism. The pilot can select the rate of fire, up to about 1,700 rounds per minute.

In production since 1977, it also arms the Alpha Jet, the Gripen and the Eurofighter Typhoon, which uses a linkless-feed version. Rheinmetall, Mauser''s successor, has derived naval mounts from it.', 'https://en.wikipedia.org/wiki/Mauser_BK-27', '/assets/weapons/mauser-bk-27.jpg?v=96ed93e2', 'Petr Kadlec', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Mauser_BK-27_LKCV.jpg', 1280, 853),
  ('N-37 37 mm', 'RUS', NULL, 'Canon automatique soviétique de 37 mm pour chasseurs à réaction', 'Soviet 37 mm aircraft autocannon for jet fighters', 'canon', 'OKB-16', 1946, 103, NULL, 37, 400, 'Le N-37 est un canon d''avion soviétique de 37 mm, dessiné pendant la Seconde Guerre mondiale par V. Ya. Nemenov au bureau OKB-16 d''A. E. Nudelman pour remplacer le NS-37. Entré en service en 1946, il est environ 30 % plus léger que son prédécesseur, au prix d''une vitesse initiale plus faible.

Sa cadence est modeste et son recul comme ses gaz posaient des difficultés sur les premiers avions à réaction. En revanche, un seul obus suffisait souvent à détruire un bombardier. La production s''est poursuivie jusqu''à la fin des années 1950 et l''arme est restée longtemps en service, notamment pendant les guerres de Corée et du Vietnam.', 'The N-37 is a Soviet 37 mm aircraft cannon, designed during the Second World War by V. Ya. Nemenov at A. E. Nudelman''s OKB-16 to replace the NS-37. It entered service in 1946 and was about 30% lighter than its predecessor, at the cost of a lower muzzle velocity.

Its rate of fire was modest, and its recoil and gases caused trouble on early jet aircraft. On the other hand, a single shell was often enough to destroy a bomber. Production continued until the late 1950s and the gun remained in use for many years, including in the Korean and Vietnam wars.', 'https://en.wikipedia.org/wiki/Nudelman_N-37', '/assets/weapons/n-37-37-mm.jpg?v=f559aba6', 'Dimitris Kamaras', 'CC BY 2.0', 'https://commons.wikimedia.org/wiki/File:Nudelman-Rikhter_NR-23_%26_Nudelman_N-37_cannons_from_a_MiG-15_(26757921360).jpg', 1280, 334),
  ('N-57 57 mm', 'RUS', NULL, 'Canon automatique soviétique de 57 mm resté expérimental', 'Experimental Soviet 57 mm autocannon', 'canon', 'Nudelman', NULL, 135, NULL, 57, 230, 'Le N-57 est un canon automatique de 57 mm conçu par Alexandre Noudelman peu après la Seconde Guerre mondiale. Il fut essayé sur le prototype du chasseur à réaction MiG-9, monté dans la cloison centrale de l''entrée d''air, avec 28 obus.

Les MiG-9 de série reçurent à la place un canon de 37 mm, le N-37. Les essais de l''avion avaient montré que les gaz de tir aspirés par les réacteurs pouvaient les éteindre en haute altitude. Les données sur le N-57 restent rares et contradictoires.', 'The N-57 is a 57 mm autocannon designed by Alexander Nudelman shortly after the Second World War. It was tried on the prototype of the MiG-9 jet fighter, mounted in the central divider of the air intake, with 28 rounds.

Production MiG-9s received a 37 mm gun, the N-37, instead. Trials of the aircraft had shown that firing gases drawn into the engines could cause them to flame out at high altitude. Data on the N-57 remain scarce and contradictory.', 'https://en.wikipedia.org/wiki/N-57/OKB-16-57
https://en.wikipedia.org/wiki/Mikoyan-Gurevich_MiG-9', NULL, NULL, NULL, NULL, NULL, NULL),
  ('NL-37', 'RUS', NULL, 'Variante du canon soviétique N-37 de 37 mm', 'Variant of the Soviet N-37 37 mm cannon', 'canon', 'OKB-16', NULL, NULL, NULL, 37, 400, 'Le NL-37 appartient à la famille du N-37, canon d''avion soviétique de 37 mm conçu par le bureau OKB-16 et entré en service en 1946. Ce canon à tube unique, fonctionnant par court recul du tube, tire des obus lourds à une cadence d''environ 400 coups par minute.

Destiné à abattre des bombardiers, il a équipé les premiers chasseurs à réaction soviétiques ainsi que le Yak-25, intercepteur qui figure parmi ses emplois connus. La famille comprend plusieurs variantes, qui diffèrent notamment par la longueur du tube et la présence d''un frein de bouche.', 'The NL-37 belongs to the family of the N-37, a Soviet 37 mm aircraft cannon designed by OKB-16 that entered service in 1946. This single-barrel, short-recoil weapon fires heavy shells at about 400 rounds per minute.

Intended to bring down bombers, it armed the first Soviet jet fighters as well as the Yak-25, an interceptor listed among its users. The family includes several variants, differing notably in barrel length and in the presence of a muzzle brake.', 'https://en.wikipedia.org/wiki/Nudelman_N-37', NULL, NULL, NULL, NULL, NULL, NULL),
  ('NR-23', 'RUS', NULL, 'Canon monotube soviétique de 23 mm à court recul', 'Soviet single-barrel 23 mm short-recoil cannon', 'canon', 'OKB-16', 1949, 39, NULL, 23, 850, 'Le NR-23, dû aux ingénieurs Nudelman et Richter, est un canon de 23 mm à un seul tube fonctionnant par court recul. Proche du NS-23 de la guerre, il en augmente la cadence de plus de moitié grâce à des améliorations mécaniques. Sa cadence théorique est de 850 coups par minute, mais des essais américains sur des armes capturées n''ont relevé que 650.

Entré en service en 1949, il a armé des chasseurs comme le MiG-15 et des bombardiers, puis a été remplacé au milieu des années 1960 par le GSh-23L.', 'The NR-23, designed by Nudelman and Richter, is a single-barrel 23 mm cannon working by short recoil. Close to the wartime NS-23, it raised the rate of fire by more than half through mechanical improvements. Its theoretical rate is 850 rounds per minute, though American tests of captured guns recorded only 650.

Entering service in 1949, it armed fighters such as the MiG-15 as well as bombers, and was replaced in the mid-1960s by the GSh-23L.', 'https://en.wikipedia.org/wiki/Nudelman-Rikhter_NR-23', '/assets/weapons/nr-23.jpg?v=ae9f49b9', 'Mike1979 Russia', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:NR-23_cannon.jpg', 1280, 239),
  ('NR-30', 'RUS', NULL, 'Canon d''avion soviétique monotube de 30 mm des années 1950', 'Soviet single-barrel 30 mm aircraft cannon of the 1950s', 'canon', 'Nudelman et Richter', 1954, 66, NULL, 30, 900, 'Conçu par Nudelman et Richter et mis en service en 1954, le NR-30 devait remplacer le mélange de canons de 23 et de 37 mm des premiers jets soviétiques, dont les trajectoires différentes gênaient la visée. Version agrandie du NR-23, à court recul, il tire un obus d''environ 400 g à près de 900 coups par minute. Léger pour sa puissance, il exigeait un frein de bouche et des protections sur la voilure. Il a armé notamment le MiG-19, les premiers MiG-21 et les Su-7 et Su-17, et la Chine l''a copié.', 'Designed by Nudelman and Rikhter and in service from 1954, the NR-30 was meant to replace the mix of 23 mm and 37 mm guns on early Soviet jets, whose different trajectories made aiming difficult. An enlarged, short-recoil development of the NR-23, it fires a shell of about 400 g at close to 900 rounds per minute. Light for its power, it needed a muzzle brake and protection on the wing skin. It notably armed the MiG-19, early MiG-21s, the Su-7 and Su-17, and China copied it.', 'https://en.wikipedia.org/wiki/Nudelman-Rikhter_NR-30', '/assets/weapons/nr-30.jpg?v=30cd3d8a', 'George Shuklin', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:30-%D0%BC%D0%BC_%D0%B0%D0%B2%D0%B8%D0%B0%D1%86%D0%B8%D0%BE%D0%BD%D0%BD%D0%B0%D1%8F_%D0%BF%D1%83%D1%88%D0%BA%D0%B0_%D0%9D%D0%A0-30.jpg', 1280, 499),
  ('NS-23', 'RUS', NULL, 'Canon d''avion soviétique de 23 mm', 'Soviet 23 mm aircraft cannon', 'canon', 'Noudelman-Souranov', 1944, 37, NULL, 23, 550, 'Le NS-23 a été conçu pendant la Seconde Guerre mondiale par l''équipe de Noudelman et Souranov pour remplacer le canon VYa-23. Il entre en service en 1944. Sa cartouche dérive d''une munition antichar de 14,5 mm dont le collet a été élargi à 23 mm.

Léger, il existait aussi en version synchronisée capable de tirer à travers le disque de l''hélice. Il a équipé des avions à hélice comme les premiers avions à réaction soviétiques, avant d''être remplacé vers 1949 par le NR-23. Environ 28 500 exemplaires ont été produits.', 'The NS-23 was designed during the Second World War by Nudelman and Suranov''s team to replace the VYa-23 cannon, and entered service in 1944. Its cartridge was derived from a 14.5 mm anti-tank round with the neck widened to 23 mm.

Light in weight, it also existed in a synchronised version able to fire through the propeller arc. It armed piston aircraft as well as early Soviet jets before the NR-23 replaced it around 1949. About 28,500 were produced.', 'https://en.wikipedia.org/wiki/Nudelman-Suranov_NS-23', '/assets/weapons/ns-23.jpg?v=9691e6ee', 'Pibwl', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Mi-2URP-G_5.jpg', 1280, 617),
  ('Oerlikon KCA 30 mm', 'CHE', '30 mm Oerlikon KCA', 'Canon revolver suisse de 30 mm à grande vitesse initiale', 'Swiss 30 mm high-velocity revolver cannon', 'canon', 'Oerlikon', NULL, 136, NULL, 30, 1350, 'Le KCA est un canon revolver suisse de 30 mm à un seul tube, étudié par Oerlikon dans les années 1950 et 1960 et produit à partir des années 1970. Son barillet à quatre chambres permet environ 1 350 coups par minute.

Ses obus, moitié plus lourds que ceux des canons ADEN et DEFA, partent à 1 030 m/s, ce qui donne une portée utile d''environ 2 500 m. La Suède le choisit pour le chasseur JA 37 Viggen, qui le porte sous le fuselage dans une nacelle carénée avec 126 obus. Il y reçoit la désignation akan m/75.', 'The KCA is a Swiss single-barrel 30 mm revolver cannon, designed by Oerlikon in the 1950s and 1960s and produced from the 1970s. Its four-chamber cylinder gives about 1,350 rounds per minute.

Its projectiles, fired on rounds half as heavy again as those of the ADEN and DEFA guns, leave at 1,030 m/s, for an effective range of about 2,500 m. Sweden chose it for the JA 37 Viggen fighter, which carried it in a fairing under the fuselage with 126 rounds, under the designation akan m/75.', 'https://en.wikipedia.org/wiki/Oerlikon_KCA', '/assets/weapons/oerlikon-kca-30-mm.jpg?v=ee387ac4', 'Flygvapenmuseum', 'CC BY 4.0', 'https://commons.wikimedia.org/wiki/File:Akan_M75.jpg', 983, 449),
  ('R-23 23 mm', 'RUS', NULL, 'Canon revolver court de 23 mm pour la tourelle de queue du Tu-22', 'Short 23 mm revolver cannon for the tail turret of the Tu-22', 'canon', 'OKB-16', 1964, 59, NULL, 23, 2500, 'Le R-23 de Rikhter est un canon revolver à quatre chambres, actionné par les gaz. Il devait être le plus court possible pour limiter les effets du vent sur le tube à grande vitesse. Ses munitions, chargées par l''avant du barillet, contiennent entièrement le projectile. Il atteint 2 500 coups par minute, un record pour un canon à un seul tube.

Adopté en 1964, il n''a armé que la tourelle de queue du Tu-22. Une version modifiée, essayée sur la station spatiale Saliout 3, est le seul canon à avoir tiré dans l''espace.', 'Rikhter''s R-23 is a gas-operated revolver cannon with four chambers. It had to be as short as possible to limit the effect of the airflow on the barrel at high speed. Its rounds, loaded from the front of the drum, fully enclose the projectile. It reaches 2,500 rounds per minute, a record for a single-barrel gun.

Adopted in 1964, it armed only the tail turret of the Tu-22. A modified version tried on the Salyut 3 space station is the only cannon to have been fired in space.', 'https://en.wikipedia.org/wiki/Rikhter_R-23', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Sh-23 23 mm', 'RUS', NULL, 'Canon d''avion soviétique de 23 mm', 'Soviet 23 mm aircraft cannon', 'canon', NULL, NULL, NULL, NULL, 23, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('T-31 20 mm', 'USA', NULL, 'Variante américaine du canon Hispano de 20 mm', 'American variant of the 20 mm Hispano cannon', 'canon', NULL, NULL, NULL, NULL, 20, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('ZVI PL-20 Plamen 20 mm', 'CSK', '20 mm ZVI PL-20 Plamen', 'Nacelle canon tchèque de 20 mm à deux tubes', 'Czech twin-barrel 20 mm gun pod', 'canon', 'ZVI', NULL, NULL, NULL, 20, NULL, NULL, NULL, 'https://www.armedconflicts.com/-t38807', NULL, NULL, NULL, NULL, NULL, NULL),
  ('AGM-158 JASSM', 'USA', NULL, 'Missile de croisière furtif américain tiré à distance de sécurité', 'American stealthy stand-off air-launched cruise missile', 'croisiere', 'Lockheed Martin', 2009, 1021, 370, NULL, NULL, 'Le JASSM est né en 1995 après l''abandon d''un programme furtif trop coûteux, le TSSAM. Ce missile de Lockheed Martin, à turboréacteur et ailes repliables, permet de frapper des objectifs défendus sans approcher leurs défenses. Il navigue par inertie et GPS, puis reconnaît sa cible grâce à une caméra infrarouge. Après une mise au point difficile, il est admis en service en 2009. La version de base porte à environ 370 km, la version ER à plus de 900 km. Son premier emploi date d''avril 2018, contre des sites syriens liés aux armes chimiques.', 'JASSM began in 1995 after a costly stealth programme, TSSAM, was cancelled. This Lockheed Martin missile, with a turbojet and folding wings, lets aircraft strike defended targets without approaching their defences. It navigates by inertia and GPS, then recognises its target with an infrared imager. After a troubled development, it was cleared for service in 2009. The basic version reaches about 370 km and the ER version more than 900 km. It was first used in April 2018, against Syrian sites linked to chemical weapons.', 'https://en.wikipedia.org/wiki/AGM-158_JASSM', '/assets/weapons/agm-158-jassm.jpg?v=3163f7d5', 'Duch.seb', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:AGM-158_Joint_air-to-surface_standoff_missile.jpg', 1280, 795),
  ('AGM-28 Hound Dog', 'USA', NULL, 'Missile de croisière nucléaire supersonique du B-52', 'Supersonic nuclear cruise missile of the B-52', 'croisiere', 'North American Aviation', 1960, 4603, 1263, 711, NULL, 'Le Hound Dog devait ouvrir la route aux B-52 : tiré à distance, il visait d''abord les sites de missiles antiaériens soviétiques. Dérivé des travaux de North American sur le missile Navaho, il vole à plus de Mach 2 grâce à un turboréacteur et porte une charge thermonucléaire. Chaque bombardier en emportait deux, un sous chaque aile.

Entré en service en septembre 1960, il ne devait assurer que l''intérim avant le missile balistique Skybolt. Celui-ci fut annulé, et le Hound Dog resta déployé quinze ans, jusqu''à l''arrivée de l''AGM-69 SRAM. North American en a construit 722.', 'The Hound Dog was meant to clear the way for the B-52: launched from a distance, it was aimed first at Soviet anti-aircraft missile sites. Derived from North American''s work on the Navaho missile, it flew at more than Mach 2 on a turbojet and carried a thermonuclear warhead. Each bomber carried two, one under each wing.

It entered service in September 1960 as a stopgap until the Skybolt ballistic missile was ready. Skybolt was cancelled, and the Hound Dog remained deployed for fifteen years, until the AGM-69 SRAM arrived. North American built 722 of them.', 'https://en.wikipedia.org/wiki/AGM-28_Hound_Dog', '/assets/weapons/agm-28-hound-dog.jpg?v=fa78945a', 'André Gerwing', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:North_American_Aviation_AGM-28A_1994-12-31_Andre_Gerwing_Collection_ID_032003.jpg', 1280, 524),
  ('AGM-86 ALCM', 'USA', NULL, 'Missile de croisière subsonique américain lancé par le B-52', 'American subsonic cruise missile launched from the B-52', 'croisiere', 'Boeing', 1982, 1458, 2400, 622, NULL, 'L''ALCM est issu d''un projet de leurre destiné à tromper les défenses soviétiques, qui a évolué vers un missile armé capable de les saturer. Entré en service en 1982, ce missile subsonique de Boeing permet au B-52 de tirer en restant hors de l''espace aérien adverse. La version AGM-86B, à charge nucléaire, suit le relief pour se recaler et porte à plus de 2 400 km. Des versions à charge classique, les AGM-86C et D, guidées par GPS, ont ensuite été produites, puis retirées en 2019.', 'The ALCM grew out of a decoy project meant to mislead Soviet defences, which evolved into an armed missile able to saturate them. In service from 1982, this subsonic Boeing missile lets the B-52 fire while staying outside enemy airspace. The nuclear-armed AGM-86B follows the terrain to correct its course and has a range of more than 2,400 km. Conventional versions, the GPS-guided AGM-86C and D, were later produced and then retired in 2019.', 'https://en.wikipedia.org/wiki/AGM-86_ALCM', '/assets/weapons/agm-86-alcm.jpg?v=1547737c', 'Balon Greyjoy', 'CC0', 'https://commons.wikimedia.org/wiki/File:20180328_AGM-86B_Udvar-Hazy.jpg', 1280, 586),
  ('AKF-98', 'CHN', NULL, 'Missile de croisière chinois à longue portée contre des objectifs terrestres', 'Chinese long-range stand-off land-attack cruise missile', 'croisiere', NULL, NULL, 1000, 1000, NULL, NULL, 'L''AKF-98 est un missile de croisière chinois conçu pour frapper des objectifs au sol en restant hors de portée de leurs défenses. Présenté au salon de Zhuhai en 2022, il est propulsé par un réacteur et sa forme est étudiée pour réduire sa visibilité au radar. Son guidage associerait navigation inertielle et par satellite, suivi du terrain et autodirecteur infrarouge à imagerie.

Il est comparé au JASSM américain et au Storm Shadow européen. Ses caractéristiques restent estimées par des analystes : environ une tonne et de 500 à 1 000 km de portée. Une version d''exportation porte le nom de CM-98.', 'The AKF-98 is a Chinese cruise missile designed to strike ground targets while staying out of reach of their defences. Shown at the 2022 Zhuhai air show, it is jet-powered and shaped to reduce its radar signature. Its guidance is thought to combine inertial and satellite navigation, terrain following and an imaging infrared seeker.

It has been compared with the American JASSM and the European Storm Shadow. Its figures remain analysts'' estimates: about one tonne and a range of 500 to 1,000 km. An export version is called CM-98.', 'https://en.wikipedia.org/wiki/AKF-98', NULL, NULL, NULL, NULL, NULL, NULL),
  ('AR-3', 'CHN', NULL, 'Munition rôdeuse antiradar chinoise à microréacteur, emportée par drone', 'Chinese micro-turbojet anti-radiation loitering munition carried by drones', 'croisiere', NULL, NULL, NULL, 100, NULL, NULL, 'L''AR-3 est une munition chinoise propulsée par un microréacteur et présentée comme une arme rôdeuse antiradar : elle peut patrouiller au-dessus d''une zone avant de fondre sur un radar. Elle appartient à la famille AR de missiles air-sol destinés aux drones, liée à la société Aerospace CH UAV.

La publication spécialisée Janes lui attribue une portée maximale de 100 km et une autonomie d''environ 30 minutes. Elle figure parmi les armes annoncées pour le drone TB-001. Aucun emploi au combat n''est documenté.', 'The AR-3 is a Chinese munition powered by a micro-turbojet and presented as an anti-radiation loitering weapon: it can orbit an area before diving on a radar. It belongs to the AR family of air-to-surface missiles for drones, linked to the company Aerospace CH UAV.

The specialist publication Janes credits it with a maximum range of 100 km and an endurance of about 30 minutes. It is listed among the weapons of the TB-001 drone. No combat use is documented.', 'https://www.janes.com/defence-news/defence/latest/china-developing-long-range-loitering-munition
https://en.wikipedia.org/wiki/Tengden_TB-001', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Apache', 'FRA', NULL, 'Missile de croisière français anti-piste à sous-munitions', 'French anti-runway cruise missile carrying submunitions', 'croisiere', 'MBDA', 2003, NULL, 140, NULL, NULL, 'L''Apache est un missile de croisière français tiré d''avion pour mettre les pistes d''aérodrome hors d''usage à distance, sans que le lanceur ait à les survoler. Construit par MBDA, il disperse au-dessus de l''objectif dix sous-munitions anti-piste KRISS. Sa portée est d''environ 140 km.

Prévu pour le Mirage 2000 et le Rafale, il entre en service au début des années 2000. Sa cellule a servi de base au missile de croisière SCALP EG, ou Storm Shadow.', 'The Apache is a French air-launched cruise missile designed to put airfield runways out of action from a distance, without the launch aircraft having to overfly them. Built by MBDA, it scatters ten KRISS anti-runway submunitions over the target. Its range is about 140 km.

Intended for the Mirage 2000 and the Rafale, it entered service in the early 2000s. Its airframe formed the basis of the SCALP EG, or Storm Shadow, cruise missile.', 'https://en.wikipedia.org/wiki/Apache_(missile)
https://missilethreat.csis.org/missile/apache-ap/', '/assets/weapons/apache.jpg?v=91af631f', 'Alf van Beem', 'Public domain', 'https://commons.wikimedia.org/wiki/File:Matra_BAe_Dynamics_MAW_Apache.JPG', 1280, 439),
  ('BrahMos-A', NULL, NULL, 'Version aéroportée du missile de croisière supersonique indo-russe BrahMos', 'Air-launched version of the Indo-Russian BrahMos supersonic cruise missile', 'croisiere', 'BrahMos Aerospace', 2020, 2500, 450, 600, NULL, 'Le BrahMos-A est la version aérienne du BrahMos, développé en commun par l''organisme de recherche de défense indien DRDO et le russe NPO Mashinostroïenia à partir du missile P-800 Oniks. Propulsé par un statoréacteur, il atteint environ Mach 3 et attaque des navires comme des objectifs terrestres.

Allégé, doté d''un accélérateur plus petit et d''ailettes supplémentaires, il a demandé une adaptation du Su-30MKI. Le premier escadron a été formé en janvier 2020. L''Inde l''aurait employé contre des bases aériennes pakistanaises en mai 2025.', 'BrahMos-A is the air-launched version of BrahMos, developed jointly by India''s Defence Research and Development Organisation and Russia''s NPO Mashinostroyeniya from the P-800 Oniks. Ramjet powered, it reaches about Mach 3 and attacks ships as well as land targets.

Lighter, with a smaller booster and extra fins, it required changes to the Su-30MKI. The first squadron was formed in January 2020. India reportedly used it against Pakistani air bases in May 2025.', 'https://en.wikipedia.org/wiki/BrahMos', NULL, NULL, NULL, NULL, NULL, NULL),
  ('CJ-10', 'CHN', NULL, 'Missile de croisière chinois d''attaque au sol dérivé du Kh-55 soviétique', 'Chinese land-attack cruise missile derived from the Soviet Kh-55', 'croisiere', 'CASIC', NULL, NULL, 1500, NULL, NULL, 'Le CJ-10, d''abord désigné DH-10 par les analystes occidentaux, est un missile de croisière subsonique destiné à frapper des objectifs terrestres à grande distance. Il dérive du Kh-55 soviétique, et son développement aurait aussi profité de l''étude de missiles Tomahawk américains. Il aurait été essayé en 2004.

Pour se guider, il combine navigation inertielle, satellites et reconnaissance du relief. Il peut recevoir une charge conventionnelle ou nucléaire et se lancer depuis un camion, un navire, un sous-marin ou un avion.', 'The CJ-10, first called DH-10 by Western analysts, is a subsonic cruise missile designed to strike land targets at long range. It derives from the Soviet Kh-55, and its development may also have benefited from the study of American Tomahawk missiles. It was reportedly tested in 2004.

Its guidance combines inertial navigation, satellites and terrain matching. It can carry a conventional or nuclear warhead and be launched from a truck, a ship, a submarine or an aircraft.', 'https://en.wikipedia.org/wiki/CJ-10_(missile)', NULL, NULL, NULL, NULL, NULL, NULL),
  ('CJ-20', 'CHN', NULL, 'Version aéroportée à longue portée du missile de croisière CJ-10', 'Long-range air-launched version of the CJ-10 cruise missile', 'croisiere', 'CASIC', NULL, NULL, 2000, NULL, NULL, 'Le CJ-20 est la version lancée par avion du CJ-10, missile de croisière chinois d''attaque au sol dérivé du Kh-55 soviétique. Sa portée est estimée à plus de 2 000 km, ce qui permet au bombardier de tirer loin des défenses adverses.

Ses essais ont été signalés sur le bombardier H-6, capable d''en emporter quatre sous ses ailes. Une version modernisée, le CJ-20A, existe également. Les informations publiques sur cette arme restent limitées et reposent en grande partie sur des estimations.', 'The CJ-20 is the air-launched version of the CJ-10, a Chinese land-attack cruise missile derived from the Soviet Kh-55. Its range is estimated at more than 2,000 km, allowing the bomber to fire well away from enemy defences.

It has reportedly been tested on the H-6 bomber, which can carry four of them externally. An updated version, the CJ-20A, also exists. Public information about this weapon remains limited and relies largely on estimates.', 'https://en.wikipedia.org/wiki/CJ-10_(missile)', '/assets/weapons/cj-20.jpg?v=b42946d2', '乘号同学', 'CC0', 'https://commons.wikimedia.org/wiki/File:CJ-20_cruise_missiles.jpg', 1280, 559),
  ('Delilah', 'ISR', NULL, 'Missile de croisière léger israélien contre cibles terrestres et navales', 'Light Israeli cruise missile for land and naval targets', 'croisiere', 'Israel Military Industries', 1994, 185, 250, NULL, NULL, 'Le Delilah vient d''un programme israélien de la fin des années 1970 portant sur un leurre aéroporté, destiné à tromper les défenses adverses et à recueillir du renseignement. Israel Military Industries, racheté par Elbit Systems en 2018, en a tiré un missile de croisière de petite taille, lancé à distance de sécurité contre des objectifs terrestres.

En service dans l''armée de l''air israélienne depuis 1994, il a connu son premier emploi au combat au Liban en 2006, tiré par des F-16D. Des versions pour hélicoptère, navire et lanceur terrestre ont été proposées.', 'The Delilah grew out of a late 1970s Israeli programme for an air-launched decoy meant to deceive enemy defences and gather intelligence. Israel Military Industries, bought by Elbit Systems in 2018, turned it into a small cruise missile launched from a safe distance against land targets.

In Israeli Air Force service since 1994, it was first used in combat over Lebanon in 2006, fired by F-16D fighters. Helicopter, ship and ground-launched versions have been offered.', 'https://missilethreat.csis.org/missile/delilah/
https://en.wikipedia.org/wiki/Delilah_(missile)
https://en.wikipedia.org/wiki/IMI_Systems', '/assets/weapons/delilah.jpg?v=9266637a', 'KGyST', 'CC BY 3.0', 'https://commons.wikimedia.org/wiki/File:Delilah_missile_side.jpg', 1280, 406),
  ('Kemankeş 1', 'TUR', NULL, 'Mini missile de croisière turc pour drones', 'Turkish miniature cruise missile for drones', 'croisiere', 'Baykar', NULL, NULL, NULL, NULL, NULL, 'Kemankeş 1 est un mini missile de croisière développé par le constructeur turc de drones Baykar. Propulsé par un petit réacteur, il est destiné à être emporté par des drones armés comme le Bayraktar TB2 et l''Akıncı.

Présenté au public en 2023 au salon Teknofest, il a achevé en mars 2025 un essai de vol à longue distance suivi d''un piqué : deux exemplaires ont parcouru plus de 100 km avant d''être récupérés par parachute. Le constructeur annonce une autonomie d''environ une heure et un rayon de mission de plus de 200 km, des valeurs supérieures à celles données par la presse spécialisée.', 'Kemankeş 1 is a miniature cruise missile developed by the Turkish drone maker Baykar. Driven by a small jet engine, it is meant to be carried by armed drones such as the Bayraktar TB2 and the Akıncı.

Shown to the public at the Teknofest show in 2023, it completed a maximum flight and dive test in March 2025, when two missiles flew more than 100 km before being recovered by parachute. The maker quotes an endurance of about one hour and a mission range of more than 200 km, figures higher than those given by the specialist press.', 'https://baykartech.com/en/press/kemankes-1-successfully-completes-maximum-flight-and-dive-test
https://www.airforce-technology.com/projects/bayraktar-kemankes-1-mini-cruise-missile-turkiye/', '/assets/weapons/kemankes-1.jpg?v=3204dff1', 'Tpe.g5.stan', 'CC0', 'https://commons.wikimedia.org/wiki/File:Mini_missile_kemankes_au_Bourget_2025.jpg', 1280, 620),
  ('Kh-101', 'RUS', NULL, 'Missile de croisière russe furtif à longue portée, à charge conventionnelle', 'Russian long-range stealthy cruise missile with a conventional warhead', 'croisiere', 'Raduga', 2012, 2400, 3500, NULL, NULL, 'Le Kh-101, AS-23 « Kodiak » pour l''OTAN, a été conçu par le bureau Raduga pour succéder au Kh-55 avec une meilleure discrétion et une précision suffisante pour frapper des infrastructures sans charge nucléaire. Son nez et l''avant du fuselage sont profilés pour créer de la portance.

Propulsé par un turboréacteur à double flux, il vole à basse altitude, à vitesse subsonique, et recale sa navigation grâce au relief et aux satellites. Accepté en service en 2012, il a connu son premier emploi au combat en Syrie en novembre 2015, tiré par des Tu-160, puis a été utilisé contre l''Ukraine.', 'The Kh-101, AS-23 "Kodiak" to NATO, was designed by the Raduga bureau to succeed the Kh-55 with greater stealth and enough accuracy to strike infrastructure without a nuclear warhead. Its nose and forward fuselage are shaped to produce lift.

Powered by a turbofan, it flies low at subsonic speed and corrects its navigation using terrain maps and satellites. Accepted for service in 2012, it saw its first combat use in Syria in November 2015, launched by Tu-160 bombers, and has since been used against Ukraine.', 'https://en.wikipedia.org/wiki/Kh-101', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Kh-102', 'RUS', NULL, 'Version nucléaire du missile de croisière furtif Kh-101', 'Nuclear version of the Kh-101 stealthy cruise missile', 'croisiere', 'Raduga', NULL, NULL, 3500, NULL, NULL, 'Le Kh-102 est la version stratégique du Kh-101, dotée d''une tête nucléaire. Les deux missiles sont issus d''un même programme, lancé à la fin des années 1980 au bureau Raduga sous la direction d''Igor Seleznyev, pour remplacer le Kh-55 par une arme plus difficile à détecter.

Tiré d''un bombardier, il vole à basse altitude et à vitesse subsonique, avec une navigation inertielle recalée en cours de route. Il donne aux bombardiers Tu-95MS et Tu-160 la possibilité d''atteindre des objectifs très éloignés sans entrer dans les défenses adverses.', 'The Kh-102 is the strategic version of the Kh-101, fitted with a nuclear warhead. Both missiles come from a single programme, begun in the late 1980s at the Raduga bureau under Igor Seleznyev, to replace the Kh-55 with a weapon that is harder to detect.

Launched from a bomber, it flies low at subsonic speed, with inertial navigation corrected along the way. It gives Tu-95MS and Tu-160 bombers the ability to reach very distant targets without entering enemy defences.', 'https://en.wikipedia.org/wiki/Kh-101', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Kh-20', 'RUS', NULL, 'Grand missile de croisière nucléaire soviétique du Tu-95', 'Large Soviet nuclear cruise missile carried by the Tu-95', 'croisiere', 'Raduga', 1960, 12000, 600, NULL, NULL, 'Le Kh-20, AS-3 Kangaroo pour l''OTAN, est un missile de croisière à charge thermonucléaire conçu à partir de 1954 par Mikhaïl Gourevitch pour le bombardier Tu-95. Long de près de 15 m, il ressemble à un avion de chasse sans pilote, propulsé par un turboréacteur à Mach 2 sur 380 à 600 km.

Pensé pour frapper les États-Unis, il demandait d''abord 22 heures de préparation et fut relégué aux frappes de seconde vague et aux groupes de porte-avions. Son guidage, sensible au brouillage, restait son point faible. Le Kh-22 l''a remplacé.', 'The Kh-20, AS-3 Kangaroo to NATO, is a cruise missile with a thermonuclear warhead designed from 1954 by Mikhail Gurevich for the Tu-95 bomber. Nearly 15 m long, it resembles a pilotless fighter, with a turbojet taking it at Mach 2 over 380 to 600 km.

Meant to strike the United States, it first needed 22 hours of preparation and was relegated to follow-up strikes and attacks on carrier groups. Its jam-prone guidance remained the weak point. The Kh-22 replaced it.', 'https://en.wikipedia.org/wiki/Kh-20', '/assets/weapons/kh-20.jpg?v=8d64606e', 'Pavel Adzhigildaev', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:%D0%9A%D1%80%D1%8B%D0%BB%D0%B0%D1%82%D1%8B%D0%B5_%D1%80%D0%B0%D0%BA%D0%B5%D1%82%D1%8B_%D0%B8_%D0%91%D0%9F%D0%9B%D0%90-%D0%A5-20,_%D0%AD%D0%BD%D0%B3%D0%B5%D0%BB%D1%8C%D1%81_RP26642.jpg', 1092, 480),
  ('Kh-32', 'RUS', NULL, 'Missile de croisière supersonique russe à longue portée', 'Russian long-range supersonic cruise missile', 'croisiere', 'Raduga', 2016, NULL, 1000, NULL, NULL, 'Le Kh-32 est un missile de croisière supersonique développé par le bureau Raduga à partir du Kh-22, dont le radar à fréquences fixes était vulnérable au brouillage. Il en conserve la cellule, avec un moteur plus puissant et une charge réduite à 500 kg pour gagner en portée.

Lancés à la fin des années 1980, les travaux ont été plusieurs fois interrompus faute de financement avant de reprendre en 2008. Le missile est entré en service en 2016 sur le bombardier Tu-22M3M. Sa portée est donnée entre 600 et 1 000 km, avec un guidage inertiel puis radar actif.', 'The Kh-32 is a supersonic cruise missile developed by the Raduga bureau from the Kh-22, whose fixed-frequency radar was vulnerable to jamming. It keeps that airframe, with a more powerful engine and a warhead reduced to 500 kg to gain range.

Work began in the late 1980s, was halted several times for lack of funds and resumed in 2008. The missile entered service in 2016 on the Tu-22M3M bomber. Its range is given as 600 to 1,000 km, with inertial guidance followed by active radar homing.', 'https://en.wikipedia.org/wiki/Kh-32', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Kh-55', 'RUS', NULL, 'Missile de croisière subsonique à longue portée lancé par bombardier', 'Long-range subsonic cruise missile launched from bombers', 'croisiere', 'MKB Raduga', 1983, NULL, 2500, 514, NULL, 'Le Kh-55 est un missile de croisière lancé par bombardier, conçu à partir de 1971 par le bureau Raduga et capable d''emporter une charge nucléaire. Les Soviétiques misaient sur de nombreux petits missiles subsoniques, moins coûteux que les grands engins supersoniques. Après le largage, les ailes, les gouvernes et le turboréacteur se déploient. Le missile vole très bas et se recale en comparant le relief survolé à des cartes en mémoire.

Entré en service fin 1983, il a été tiré en Syrie en 2015. La Russie en a aussi lancé contre l''Ukraine, parfois avec un lest inerte à la place de la charge nucléaire pour saturer la défense aérienne.', 'The Kh-55 is a bomber-launched cruise missile designed from 1971 by the Raduga bureau and able to carry a nuclear warhead. Soviet planners preferred many small subsonic missiles to costlier large supersonic weapons. After release, the wings, tail surfaces and turbofan unfold. The missile flies very low and corrects its course by comparing the terrain below with maps held in its memory.

It entered service at the end of 1983 and was fired into Syria in 2015. Russia has also launched it against Ukraine, sometimes with inert ballast in place of the nuclear warhead to overwhelm air defences.', 'https://en.wikipedia.org/wiki/Kh-55', '/assets/weapons/kh-55.jpg?v=c586e966', 'George Chernilevsky', 'Public domain', 'https://commons.wikimedia.org/wiki/File:Kh-55_AS-15_Kent_2016_G1.jpg', 1280, 682),
  ('Kh-555', 'RUS', NULL, 'Version à charge classique du missile de croisière Kh-55', 'Conventionally armed version of the Kh-55 cruise missile', 'croisiere', 'MKB Raduga', 2004, NULL, NULL, 514, NULL, 'Le Kh-555 est la version à charge classique du Kh-55. Après la guerre froide, et avec les traités limitant les missiles nucléaires à longue portée, la Russie a cherché à tirer de ce missile des armes tactiques. Plusieurs projets ont été annoncés, mais seul le Kh-555 paraît avoir été mis en service.

Il reçoit un guidage amélioré et une nouvelle charge militaire. Sa mise en service est située vers 2004. L''agence russe TASS a rapporté en 2016 des frappes menées en Syrie par des bombardiers Tu-95MS modernisés, armés de Kh-555 et de Kh-101.', 'The Kh-555 is the conventionally armed version of the Kh-55. After the Cold War, and with treaties restricting long-range nuclear missiles, Russia sought to derive tactical weapons from the older missile. Several projects were announced, but only the Kh-555 appears to have entered service.

It has an improved guidance system and a new warhead, and is thought to have entered service around 2004. In 2016 the Russian agency TASS reported strikes in Syria by modernised Tu-95MS bombers carrying Kh-555 and Kh-101 missiles.', 'https://en.wikipedia.org/wiki/Kh-55', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Kh-69', 'RUS', NULL, 'Missile de croisière russe furtif à longue distance de tir', 'Russian stealthy stand-off cruise missile', 'croisiere', 'MKB Raduga', 2023, 800, 400, NULL, NULL, 'Le Kh-69 est un missile de croisière subsonique russe du bureau Raduga, dérivé du Kh-59 et dévoilé en 2022. Sa forme réduit sa signature radar, et il peut voler très bas, jusqu''à une vingtaine de mètres du sol, ce qui le rend plus difficile à détecter. Il se guide par satellite et centrale inertielle, et un capteur optique a été annoncé.

Sa compacité lui permet de tenir dans les soutes du Su-57. Son emploi contre l''Ukraine a été signalé en 2024, notamment lors de l''attaque de la centrale électrique de Trypilska, mise hors service d''après des sources ukrainiennes.', 'The Kh-69 is a Russian subsonic cruise missile from the Raduga bureau, derived from the Kh-59 and unveiled in 2022. Its shape reduces its radar signature, and it can fly as low as about twenty metres above the ground, which makes it harder to detect. It uses satellite and inertial guidance, and an optical seeker has been reported.

It is compact enough to fit in the internal bays of the Su-57. Its use against Ukraine was reported in 2024, notably in the attack that, according to Ukrainian sources, disabled the Trypilska power plant.', 'https://en.wikipedia.org/wiki/Kh-69', '/assets/weapons/kh-69.jpg?v=22039b4b', 'Mike1979 Russia', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Kh-69_Army-2022_2022-08-20_2322.jpg', 1280, 557),
  ('Ra''ad-II', 'PAK', NULL, 'Missile de croisière pakistanais tiré d''avion, à capacité nucléaire', 'Pakistani air-launched cruise missile with nuclear capability', 'croisiere', 'Air Weapons Complex', 2020, 1100, 600, 500, NULL, 'Le Ra''ad-II est un missile de croisière pakistanais tiré d''avion, dérivé du Ra''ad. Présenté au défilé du 23 mars 2017 et essayé en tir depuis un Mirage III en février 2020, il se distingue par son empennage en X, une portée accrue et un guidage amélioré. Il vole en suivant le relief, à vitesse subsonique.

Son empennage et ses gouvernes ont été revus pour qu''il puisse être intégré au JF-17. Il peut recevoir une charge classique ou nucléaire et constitue un élément de la dissuasion aéroportée du Pakistan face à l''Inde.', 'The Ra''ad-II is a Pakistani air-launched cruise missile derived from the Ra''ad. Shown at the 23 March 2017 parade and test-fired from a Mirage III in February 2020, it is distinguished by its X-shaped tail, longer range and improved guidance. It flies at subsonic speed, following the terrain.

Its tail and control surfaces were redesigned so it could be integrated on the JF-17. It can carry a conventional or a nuclear warhead and forms part of Pakistan''s air-delivered deterrent against India.', 'https://en.wikipedia.org/wiki/Ra''ad-II', NULL, NULL, NULL, NULL, NULL, NULL),
  ('S-71K', 'RUS', NULL, 'Missile de croisière russe discret conçu pour le Su-57', 'Russian low-observable cruise missile designed for the Su-57', 'croisiere', 'OAK', NULL, NULL, 300, NULL, NULL, 'Le S-71K Kovyor est un missile de croisière russe à faible signature radar, développé par le groupe aéronautique unifié OAK pour le chasseur Su-57, qui l''a emporté lors d''essais à Joukovski en avril 2024.

Propulsé par un turboréacteur et guidé par une centrale inertielle, il associe une cellule discrète à une charge formée d''une bombe d''environ 250 kg. Le renseignement militaire ukrainien estime sa portée à 300 km au maximum et affirme qu''il a été employé au combat à partir de la fin de 2025.', 'The S-71K Kovyor is a low-observable Russian cruise missile developed by the United Aircraft Corporation for the Su-57 fighter, which carried it in trials at Zhukovsky in April 2024.

Powered by a turbojet and guided by an inertial system, it combines a stealthy airframe with a warhead built around a bomb of about 250 kg. Ukrainian military intelligence puts its range at up to 300 km and says it was first used in combat in late 2025.', 'https://www.kyivpost.com/post/74831
https://www.twz.com/air/russias-stealthy-s-71k-air-launched-missile-seen-in-unprecedented-detail', NULL, NULL, NULL, NULL, NULL, NULL),
  ('S8000 Banderol', 'RUS', NULL, 'Petit missile de croisière russe à turboréacteur, lancé par drone', 'Small Russian jet-powered cruise missile launched from drones', 'croisiere', 'Kronshtadt', 2025, NULL, 500, NULL, NULL, 'Le S8000 Banderol est un missile de croisière russe à turboréacteur développé par le groupe Kronshtadt, lancé notamment par le drone Orion. Conçu pour coûter peu et se fabriquer facilement, il emploie de nombreux composants importés selon le renseignement ukrainien, qui a révélé son emploi en mai 2025. Il vole à environ 700 km/h, porte une charge pouvant atteindre 150 kg et a une portée annoncée de 500 km. Sa manœuvrabilité l''aiderait à déjouer la défense aérienne. L''Ukraine lui oppose chasseurs, canons et drones intercepteurs.', 'The S8000 Banderol is a Russian jet-powered cruise missile developed by the Kronshtadt group, launched notably from the Orion drone. Designed to be cheap and easy to build, it uses many imported components according to Ukrainian intelligence, which revealed its use in May 2025. It flies at about 700 km/h, carries a warhead of up to 150 kg and has a quoted range of 500 km. Its agility is said to help it evade air defences. Ukraine counters it with fighters, guns and interceptor drones.', 'https://en.wikipedia.org/wiki/S8000_Banderol', NULL, NULL, NULL, NULL, NULL, NULL),
  ('SCALP EG', NULL, NULL, 'Missile de croisière furtif franco-britannique, nom français du Storm Shadow', 'Franco-British low-observable cruise missile, French name of the Storm Shadow', 'croisiere', 'MBDA', 2003, 1300, 550, NULL, NULL, 'SCALP EG est le nom français du Storm Shadow, missile de croisière développé à partir de 1994 par la France et le Royaume-Uni, d''après le missile anti-piste Apache. Peu visible au radar, il suit un itinéraire programmé à basse altitude, recalé par GPS et par le relief, puis reconnaît sa cible à l''imagerie infrarouge. Une fois tiré, il ne peut plus être dérouté.

La France l''a employé en Libye en 2011 et contre l''organisation État islamique en Syrie à partir de 2015. Elle en a aussi fourni à l''Ukraine à partir de 2023.', 'SCALP EG is the French name of the Storm Shadow, a cruise missile developed from 1994 by France and the United Kingdom, based on the Apache anti-runway missile. Hard to detect on radar, it follows a programmed low-level route, corrected by GPS and terrain mapping, then recognises its target with infrared imaging. Once fired, it cannot be redirected.

France used it over Libya in 2011 and against the Islamic State group in Syria from 2015. It has also supplied it to Ukraine since 2023.', 'https://en.wikipedia.org/wiki/Storm_Shadow', '/assets/weapons/scalp-eg.jpg?v=322420a6', 'Copyright © 2007 David Monniaux', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Storm_Shadow_p1220865.jpg', 1280, 509),
  ('Storm Shadow', NULL, NULL, 'Missile de croisière furtif franco-britannique à longue portée', 'Long-range Franco-British low-observable cruise missile', 'croisiere', 'MBDA', 2003, 1300, 550, NULL, NULL, 'Développé à partir de 1994 par Matra et British Aerospace, aujourd''hui produit par MBDA, le Storm Shadow est un missile de croisière peu visible au radar, destiné aux postes de commandement, aéroports, ports, ponts et dépôts. Il vole bas, puis reconnaît sa cible à l''imagerie infrarouge. Sa charge perforante traverse un abri avant d''exploser.

La RAF l''a tiré dès 2003 en Irak, puis en Libye, en Irak et en Syrie. Depuis 2023, l''Ukraine l''emploie contre la Russie, notamment à Sébastopol contre des navires et le quartier général de la flotte.', 'Developed from 1994 by Matra and British Aerospace and now produced by MBDA, the Storm Shadow is a low-observable cruise missile aimed at command posts, airfields, ports, bridges and depots. It flies low, then recognises its target with infrared imaging. Its penetrating warhead breaks into a shelter before exploding.

The RAF first fired it in Iraq in 2003, then over Libya, Iraq and Syria. Since 2023 Ukraine has used it against Russia, notably at Sevastopol against ships and the fleet headquarters.', 'https://en.wikipedia.org/wiki/Storm_Shadow', '/assets/weapons/storm-shadow.jpg?v=96a0d508', 'Rept0n1x', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:RAF_Museum,_Colindale,_London_-_DSC06025.JPG', 1280, 478),
  ('Taimoor', 'PAK', NULL, 'Missile de croisière pakistanais discret lancé par avion', 'Pakistani low-observable air-launched cruise missile', 'croisiere', 'Air Weapons Complex', NULL, NULL, 600, NULL, NULL, 'Le Taimoor est un missile de croisière conventionnel à turboréacteur, dérivé du Ra''ad-II et développé par l''Air Weapons Complex pakistanais. Sa forme vise à réduire sa signature radar, et il peut suivre le relief ou voler au ras de la mer. L''armée de l''air annonce 600 km de portée, contre 290 km pour la version d''exportation.

Dévoilé en novembre 2022, il a réussi un premier tir d''essai contre une cible terrestre en janvier 2026, puis un tir antinavire en avril.', 'The Taimoor is a turbojet conventional cruise missile derived from the Ra''ad-II and developed by Pakistan''s Air Weapons Complex. It is shaped to reduce its radar signature and can follow terrain or skim the sea. The air force quotes a range of 600 km, against 290 km for the export version.

Unveiled in November 2022, it passed a first test against a land target in January 2026, followed by an anti-ship firing in April.', 'https://en.wikipedia.org/wiki/Taimoor', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Taurus KEPD 350', NULL, NULL, 'Missile de croisière furtif germano-suédois à longue portée', 'German-Swedish long-range stealthy cruise missile', 'croisiere', 'Taurus Systems', 2006, 1400, 500, NULL, NULL, 'Le Taurus KEPD 350 est un missile de croisière germano-suédois, conçu par une société associant la branche allemande de MBDA et Saab Bofors Dynamics. Il vise les abris enterrés, les postes de commandement, les ports, les navires et les ponts, avec une charge à deux étages qui perce avant d''exploser.

Propulsé par un réacteur à environ Mach 0,95, il suit le relief à basse altitude et peut naviguer longtemps sans GPS. Sa portée officielle dépasse 500 km. En service depuis 2006, il a été acheté par l''Allemagne, l''Espagne et la Corée du Sud.', 'The Taurus KEPD 350 is a German-Swedish cruise missile designed by a partnership between MBDA''s German arm and Saab Bofors Dynamics. It targets buried shelters, command posts, ports, ships and bridges, with a two-stage warhead that penetrates before exploding.

Powered by a turbofan at about Mach 0.95, it hugs the terrain at low altitude and can navigate long distances without GPS. Its official range exceeds 500 km. In service since 2006, it has been bought by Germany, Spain and South Korea.', 'https://en.wikipedia.org/wiki/Taurus_KEPD_350', '/assets/weapons/taurus-kepd-350.jpg?v=6eed0e42', 'Alf van Beem', 'CC0', 'https://commons.wikimedia.org/wiki/File:Taurus_KEPD_350_Modulare_Abstandswaffe_pic2.JPG', 1280, 836),
  ('Wan Chien', 'TWN', NULL, 'Missile de croisière taïwanais à sous-munitions', 'Taiwanese air-launched cruise missile carrying submunitions', 'croisiere', 'NCSIST', 2011, 650, 240, 610, NULL, 'Le Wan Chien, dont le nom signifie « dix mille épées », est un missile de croisière air-sol taïwanais mis au point par l''institut national Chung-Shan. Il permet de frapper à distance, sans approcher l''objectif, des cibles terrestres et navales.

Subsonique et propulsé par un turboréacteur, il se guide par GPS et centrale inertielle et emporte des sous-munitions. Il ressemble en partie aux armes américaine AGM-154 et franco-britannique Storm Shadow. Sa pleine capacité opérationnelle a été déclarée en 2018. L''institut a ensuite travaillé sur une version portant à 400 kilomètres.', 'The Wan Chien, whose name means ten thousand swords, is a Taiwanese air-to-ground cruise missile developed by the National Chung-Shan Institute of Science and Technology. It allows targets on land and at sea to be struck from a distance.

Subsonic and turbine powered, it is guided by GPS and inertial navigation and carries submunitions. It partly resembles the American AGM-154 and the Franco-British Storm Shadow. Full operational capability was declared in 2018. The institute then worked on a version with a range of 400 kilometres.', 'https://en.wikipedia.org/wiki/Wan_Chien', NULL, NULL, NULL, NULL, NULL, NULL),
  ('CBU-78 Gator', 'USA', NULL, 'Conteneur américain dispersant par avion des mines antichars et antipersonnel', 'American air-dropped dispenser scattering anti-tank and anti-personnel mines', 'mine-grenade', NULL, NULL, 230, NULL, NULL, NULL, 'La CBU-78 est la version de l''US Navy et du corps des Marines du système Gator, qui permet de poser un champ de mines depuis un avion. D''un poids d''environ 230 kg, elle renferme 45 mines antichars et 15 mines antipersonnel, dispersées à partir d''un conteneur Mk 7, celui de la bombe Rockeye.

Le système Gator a été mis au point dans les années 1980 pour s''adapter aux distributeurs de sous-munitions existants. L''armée de l''air américaine en emploie une version plus lourde, la CBU-89, qui a servi pendant l''opération Tempête du désert.', 'The CBU-78 is the US Navy and Marine Corps version of the Gator system, which lays a minefield from an aircraft. Weighing about 230 kg, it holds 45 anti-tank and 15 anti-personnel mines, scattered from a Mk 7 dispenser, the one used by the Rockeye bomb.

The Gator system was developed in the 1980s to be compatible with existing cluster dispensers. The US Air Force uses a heavier version, the CBU-89, which was employed during Operation Desert Storm.', 'https://en.wikipedia.org/wiki/GATOR_mine_system
https://www.militaryperiscope.com/weapons/munitions/bombs/cbu-78b-gator-mine-cluster-bomb/overview/', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Grenade Mk 54', 'USA', 'Mk 54 depth bomb', 'Grenade anti-sous-marine américaine larguée par avion', 'American air-dropped depth bomb', 'mine-grenade', NULL, NULL, NULL, NULL, NULL, NULL, 'La Mk 54 est une grenade anti-sous-marine américaine larguée par avion, à ne pas confondre avec la torpille légère qui porte le même numéro. Destinée avant tout à attaquer des objectifs immergés, elle explose à une profondeur réglée d''avance grâce à une fusée de queue sensible à la pression de l''eau.

Elle pouvait aussi recevoir une fusée de nez, ce qui permettait de l''employer contre des navires en surface ou des cibles à terre, à la manière d''une bombe ordinaire.', 'The Mk 54 is an American air-dropped depth bomb, not to be confused with the lightweight torpedo that shares its number. Intended mainly to attack submerged targets, it detonates at a preset depth thanks to a tail fuze sensitive to water pressure.

It could also take a nose fuze, allowing it to be used against ships on the surface or targets on land, in the manner of an ordinary bomb.', 'https://www.bulletpicker.com/bomb_-300-lb-depth_-an-mk-54.html', '/assets/weapons/grenade-mk-54.jpg?v=29dad662', 'Greg Goebel', 'CC BY-SA 2.0', 'https://commons.wikimedia.org/wiki/File:Mk_54_Mod_1_350lb_depth_bomb_at_the_National_Museum_of_Naval_Aviation.jpg', 1210, 795),
  ('Grenades sous-marines', NULL, 'Depth charges', 'Charges explosives contre les sous-marins', 'Explosive charges used against submarines', 'mine-grenade', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Mines navales', NULL, 'Naval mines', 'Mines marines larguées en vol', 'Air-dropped naval mines', 'mine-grenade', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Mk 36 DST', 'USA', NULL, 'Mine marine larguée par avion, issue d''une bombe Mk 82', 'Air-dropped naval mine converted from a Mk 82 bomb', 'mine-grenade', NULL, NULL, NULL, NULL, NULL, NULL, 'La Mk 36 DST, pour « Destructor », est une mine obtenue en équipant une bombe d''usage général Mk 82 d''un kit de conversion. Au lieu d''exploser à l''impact, elle reste en attente et réagit au passage d''une cible grâce à un dispositif à influence magnétique.

Elle appartient à la famille Destructor, mise au point pendant la guerre du Vietnam : le développement de la Mk 36 a commencé en 1966 et son premier déploiement date de 1967. Certaines versions pouvaient aussi être larguées sur des objectifs terrestres. La famille Quickstrike lui a ensuite succédé.', 'The Mk 36 DST, short for Destructor, is a mine made by fitting a conversion kit to a Mk 82 general-purpose bomb. Instead of exploding on impact, it lies in wait and reacts to a passing target through a magnetic influence device.

It belongs to the Destructor family developed during the Vietnam War: work on the Mk 36 began in 1966 and it was first deployed in 1967. Some versions could also be dropped against targets on land. The Quickstrike family later succeeded it.', 'https://www.navweaps.com/Weapons/WAMUS_Mines.php
https://www.militaryperiscope.com/weapons/naval-warfare/mines/mk-36-destructor-series-bottom-mines/overview/', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Mk 60 CAPTOR', 'USA', NULL, 'Mine anti-sous-marine de grand fond renfermant une torpille', 'Deep-water anti-submarine mine that releases a torpedo', 'mine-grenade', 'Goodyear Aerospace', 1979, 1077, NULL, 530, NULL, 'La Mk 60 CAPTOR est une mine anti-sous-marine ancrée au fond, constituée d''un conteneur renfermant une torpille Mk 46. Elle peut être mouillée par avion, navire ou sous-marin et attendre des semaines ou des mois. Ses capteurs acoustiques distinguent les sous-marins hostiles des bâtiments de surface et des sous-marins amis, puis elle libère la torpille vers sa cible.

Confiée à Goodyear Aerospace en 1972 et en service de 1979 à 2001, elle devait notamment barrer le passage entre le Groenland, l''Islande et le Royaume-Uni.', 'The Mk 60 CAPTOR is an anti-submarine mine moored to the seabed, made of a casing that holds a Mk 46 torpedo. It can be laid by aircraft, ship or submarine and wait for weeks or months. Its acoustic sensors tell hostile submarines from surface ships and friendly boats, and it then releases the torpedo at its target.

Awarded to Goodyear Aerospace in 1972 and in service from 1979 to 2001, it was meant among other things to bar the gap between Greenland, Iceland and the United Kingdom.', 'https://en.wikipedia.org/wiki/Mark_60_CAPTOR', '/assets/weapons/mk-60-captor.jpg?v=568c75d7', 'STAFF SGT. RUSS POLLANEN derivative work: Matrek', 'Public domain', 'https://commons.wikimedia.org/wiki/File:Mk.60_Captor.jpg', 1280, 496),
  ('Mk 62 Quickstrike', 'USA', NULL, 'Mine marine larguée par avion, dérivée d''une bombe de 227 kg', 'Air-dropped naval mine derived from a 500 lb bomb', 'mine-grenade', NULL, NULL, NULL, NULL, NULL, NULL, 'La Mk 62 Quickstrike est une mine marine mouillée par avion, obtenue en transformant une bombe d''usage général Mk 82 de 227 kg. Un détecteur de cible remplace la fusée et la fait exploser lorsqu''un navire passe à portée. Posée sur le fond en eaux peu profondes, elle perçoit les navires par leur champ magnétique, leurs vibrations ou la pression qu''ils exercent.

Elle appartient à la famille Quickstrike, qui a succédé aux mines Destructor. Des kits de guidage à ailes permettent désormais de la mouiller avec précision, à grande distance de la zone visée.', 'The Mk 62 Quickstrike is an air-laid naval mine made by converting a 500 lb Mk 82 general-purpose bomb. A target detection device replaces the fuze and detonates it when a ship passes within range. Lying on the bottom in shallow water, it senses ships through their magnetic field, their vibrations or the pressure they create.

It belongs to the Quickstrike family, which succeeded the Destructor mines. Winged guidance kits now allow it to be laid accurately from well away from the target area.', 'https://en.wikipedia.org/wiki/Joint_Direct_Attack_Munition
https://en.wikipedia.org/wiki/Mark_82_bomb
https://www.strategypage.com/htmw/htairw/articles/20070123.aspx
https://www.navweaps.com/Weapons/WAMUS_Mines.php
https://seapowermagazine.org/latent-lethality-offensive-mine-warfare-sees-renewed-focus-in-era-of-great-power-competition/', '/assets/weapons/mk-62-quickstrike.jpg?v=7a766988', 'U.S. Air Force photo by Senior Airman Emily Copeland', 'Public domain', 'https://commons.wikimedia.org/wiki/File:B-1B_Lancers_support_Exercise_Baltic_Operations_(4453532).jpg', 1280, 426),
  ('Mk 65', 'USA', NULL, 'Mine navale américaine de 900 kg larguée par avion', 'American 2,000 lb air-dropped naval mine', 'mine-grenade', NULL, 1983, 1086, NULL, NULL, NULL, 'La Mk 65 est la plus grosse des mines Quickstrike de l''US Navy, larguées par avion pour interdire des eaux peu profondes. Contrairement à d''autres modèles obtenus en adaptant des bombes, elle possède une enveloppe conçue dès l''origine comme une mine, à paroi mince, de la classe des 900 kg.

Une fois au fond, un dispositif de détection réagit aux signatures d''un navire : champ magnétique, bruit et vibrations, variation de pression. La famille a été déployée à partir de 1983, et son détecteur a depuis été modernisé.', 'The Mk 65 is the largest of the US Navy''s Quickstrike mines, dropped by aircraft to deny shallow waters. Unlike other models obtained by converting bombs, it has a thin-walled casing designed from the start as a mine, in the 2,000 lb class.

Once on the seabed, a target detection device responds to a ship''s signatures: magnetic field, noise and vibration, and pressure changes. The family was first deployed in 1983, and its detector has since been modernised.', 'https://seapowermagazine.org/latent-lethality-offensive-mine-warfare-sees-renewed-focus-in-era-of-great-power-competition/
https://www.navweaps.com/Weapons/WAMUS_Mines.php', '/assets/weapons/mk-65.jpg?v=ef1f8d88', 'U.S. Navy photo by Photographer’s Mate 3rd Class Shannon R. Smith', 'Public domain', 'https://commons.wikimedia.org/wiki/File:US_Navy_050217-N-3122S-004_Aviation_Ordnanceman_Airman_Llyod_Lewis_finishes_loading_a_MK-65_Quickstrike_mine_on_a_P-3C_Orion.jpg', 1280, 728),
  ('Akan m/39 13,2 mm', 'BEL', 'Akan m/39 13.2 mm', 'Mitrailleuse d''avion de 13,2 mm d''origine belge, version suédoise de la FN Browning', 'Belgian-designed 13.2 mm aircraft machine gun, Swedish version of the FN Browning', 'mitrailleuse', 'FN Herstal', NULL, NULL, NULL, 13.2, NULL, 'L''akan m/39 est la désignation suédoise de la mitrailleuse d''avion lourde de 13,2 mm issue de la FN Browning modèle 1939, conçue en Belgique. La Suède a reçu des armes produites en Belgique et acquis une licence, exploitée par LM Ericsson. La documentation insuffisante a obligé à modifier l''arme, d''où la variante m/39A.

Elle est devenue la principale arme de bord de l''aviation suédoise pendant la Seconde Guerre mondiale. À partir de 1947, la Suède a converti ces armes au calibre 12,7 mm par un simple changement de canon. Le bombardier Saab T 18B fut le dernier à les employer ainsi, jusqu''à son retrait en 1959.', 'The akan m/39 is the Swedish designation for the 13.2 mm heavy aircraft machine gun derived from the Belgian-designed FN Browning Model 1939. Sweden received weapons built in Belgium and bought a licence, used by LM Ericsson. Insufficient documentation forced changes to the design, which produced the m/39A variant.

It became the main gun of the Swedish Air Force during the Second World War. From 1947 Sweden converted these weapons to 12.7 mm, which only required a new barrel. The Saab T 18B bomber was the last to use them in that form, until it was withdrawn in 1959.', 'https://en.wikipedia.org/wiki/Mitrailleuse_d%27Avion_Browning_-_F.N._Calibre_13,2_mm', '/assets/weapons/akan-m-39-13-2-mm.jpg?v=c72c111a', 'Blockhaj', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Automatkanon_m-39.jpg', 1280, 512),
  ('Berezin UB 12,7 mm', 'RUS', 'Berezin UB 12.7 mm', 'Mitrailleuse d''avion soviétique de 12,7 mm', 'Soviet 12.7 mm aircraft machine gun', 'mitrailleuse', 'Berezin', 1941, 21.4, NULL, 12.7, 1050, 'Mikhaïl Berezine entreprit en 1937 de concevoir une mitrailleuse d''avion de gros calibre utilisant la cartouche de 12,7 mm de l''infanterie. Un premier modèle, difficile à armer, fut suivi de l''UB, adopté en avril 1941, deux mois avant l''invasion allemande. Fonctionnant par emprunt de gaz et alimentée par bande, l''arme existait en trois versions : pour les ailes, pour le tir à travers l''hélice et pour les tourelles.

Elle équipa la grande majorité des avions militaires soviétiques de la Seconde Guerre mondiale et servit de base à des canons de 20 et 23 mm.', 'In 1937 Mikhail Berezin set out to design a heavy aircraft machine gun using the 12.7 mm infantry round. An early model that was hard to charge was followed by the UB, accepted in April 1941, two months before the German invasion. Gas operated and belt fed, it came in three versions: wing mounted, synchronised to fire through the propeller, and turret mounted.

It armed the great majority of Soviet military aircraft of the Second World War and served as the basis for 20 and 23 mm cannon.', 'https://en.wikipedia.org/wiki/Berezin_UB', '/assets/weapons/berezin-ub-12-7-mm.jpg?v=339ec9ff', 'Егор Журавлёв from Smarde, Latvia', 'CC BY-SA 2.0', 'https://commons.wikimedia.org/wiki/File:UBT._Tula_weapons_museum_(37866455492).jpg', 1280, 810),
  ('Breda-SAFAT 12,7 mm', 'ITA', NULL, 'Mitrailleuse d''avion italienne de 12,7 mm des années 1930 et 1940', 'Italian 12.7 mm aircraft machine gun of the 1930s and 1940s', 'mitrailleuse', 'Breda', NULL, 28.9, NULL, 12.7, 700, 'Au début des années 1930, l''aviation italienne réclame une mitrailleuse lourde : Breda répond en agrandissant son arme de 7,7 mm issue d''un brevet de la SAFAT, filiale de Fiat. Cette arme à court recul tire environ 700 coups par minute, moins lorsqu''elle est synchronisée avec l''hélice. Lourde et de vitesse initiale modeste, elle était dépassée en 1940, mais les équipages appréciaient sa fiabilité. Elle a armé presque tous les chasseurs et bombardiers italiens, et servi en Espagne puis pendant la Seconde Guerre mondiale.', 'In the early 1930s the Italian air force asked for a heavy machine gun, and Breda answered by enlarging its 7.7 mm weapon, based on a patent from SAFAT, a Fiat subsidiary. This short-recoil gun fires about 700 rounds per minute, fewer when synchronised with the propeller. Heavy and with a modest muzzle velocity, it was outclassed by 1940, but crews valued its reliability. It armed nearly all Italian fighters and bombers and saw action in Spain and in the Second World War.', 'https://en.wikipedia.org/wiki/Breda-SAFAT_machine_gun', '/assets/weapons/breda-safat-12-7-mm.jpg?v=bf545281', 'Sturmvogel 66', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:12.7mmBreda-SAFAT.jpg', 1211, 158),
  ('Browning .303 7,7 mm', 'USA', 'Browning .303 7.7 mm', 'Mitrailleuse d''aviation Browning au calibre britannique .303', 'Browning aircraft machine gun in the British .303 calibre', 'mitrailleuse', NULL, NULL, NULL, NULL, 7.7, 1150, 'La Browning .303 Mk II est la version britannique d''une mitrailleuse conçue par l''Américain John Browning. La Royal Air Force l''adopta pour remplacer la mitrailleuse Vickers, et Vickers Armstrong et BSA la fabriquèrent sous licence. Elle tirait à culasse ouverte, une modification destinée à éviter que la poudre des cartouches britanniques ne s''enflamme dans une arme chaude.

Montée dans les ailes, dans le nez ou en tourelle, elle arma les chasseurs Hurricane et Spitfire ainsi que de nombreux bombardiers pendant la Seconde Guerre mondiale. Même après l''arrivée des canons de 20 mm, elle resta en place comme arme d''appoint.', 'The Browning .303 Mk II was the British version of a machine gun designed by the American John Browning. The Royal Air Force adopted it to replace the Vickers gun, and Vickers Armstrong and BSA built it under licence. It fired from an open bolt, a change meant to stop the propellant in British rounds from igniting in a hot gun.

Mounted in wings, noses or turrets, it armed Hurricane and Spitfire fighters as well as many bombers during the Second World War. Even after 20 mm cannon arrived, it stayed on as a supplementary weapon.', 'https://en.wikipedia.org/wiki/M1919_Browning_machine_gun', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Ksp m/22 8 mm', 'USA', 'Ksp m/22 8 mm', 'Version suédoise de la mitrailleuse d''aviation Browning AN/M2', 'Swedish version of the Browning AN/M2 aircraft machine gun', 'mitrailleuse', 'Colt', NULL, NULL, NULL, 8, NULL, 'La ksp m/22, abréviation suédoise signifiant mitrailleuse d''avion modèle 22, est une variante de la mitrailleuse d''aviation américaine Browning AN/M2. Les premiers exemplaires furent construits par Colt, puis la Suède obtint une licence pour la produire elle-même. Employée d''abord par l''aviation de l''armée de terre, elle passa à l''armée de l''air à la création de celle-ci en 1926.

Prévue à l''origine pour la cartouche de 6,5 mm, presque toutes les armes furent converties au calibre 8 mm à partir de 1932. Elle resta en service jusqu''en 1957, à la fin seulement dans une nacelle pour le mitraillage au sol.', 'The ksp m/22, Swedish shorthand for aircraft machine gun model 22, is a variant of the American Browning AN/M2 aircraft gun. The first examples were built by Colt, and Sweden later obtained a licence to produce it at home. It was first used by the army''s aviation branch, then moved to the air force when that service was formed in 1926.

Originally chambered for a 6.5 mm cartridge, almost all guns were converted to 8 mm from 1932. It stayed in service until 1957, by the end only in a gun pod for strafing ground targets.', 'https://en.wikipedia.org/wiki/M1919_Browning_machine_gun', '/assets/weapons/ksp-m-22-8-mm.jpg?v=8946e8fe', 'Armémuseum (The Swedish Army Museum)', 'CC BY 4.0', 'https://commons.wikimedia.org/wiki/File:Kulspruta_22_001_(cropped).jpg', 1200, 318),
  ('M134 Minigun', 'USA', NULL, 'Mitrailleuse rotative à six canons de 7,62 mm entraînée électriquement', 'Electrically driven six-barrel 7.62 mm rotary machine gun', 'mitrailleuse', 'General Electric', 1963, 39, NULL, 7.62, 6000, 'Au début des années 1960, les hélicoptères engagés au Vietnam avaient besoin d''un feu plus dense que celui des mitrailleuses à canon unique, qui chauffaient et s''enrayaient. General Electric réduisit son canon rotatif M61 Vulcan à la cartouche de 7,62 mm. Un moteur électrique fait tourner six canons, pour une cadence réglable de 2 000 à 6 000 coups par minute.

La Minigun arma des hélicoptères, des avions d''attaque et les avions canonnières AC-47, AC-119 et AC-130. L''US Air Force la désigne GAU-2/A. Modernisée par Dillon Aero, elle reste en service.', 'In the early 1960s, helicopters in Vietnam needed denser fire than single-barrel machine guns, which overheated and jammed, could provide. General Electric scaled down its M61 Vulcan rotary cannon to the 7.62 mm round. An electric motor turns six barrels, for a selectable rate of 2,000 to 6,000 rounds per minute.

The Minigun armed helicopters, attack aircraft and the AC-47, AC-119 and AC-130 gunships. The US Air Force calls it GAU-2/A. Improved by Dillon Aero, it remains in service.', 'https://en.wikipedia.org/wiki/M134_Minigun', '/assets/weapons/m134-minigun.jpg?v=33f3d798', 'Chase me ladies, I''m the Cavalry', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Royal_Navy_Minigun.jpg', 1280, 360),
  ('M2 Browning 12,7 mm', 'USA', NULL, 'Mitrailleuse lourde de 12,7 mm, ici dans sa version d''avion AN/M2', '12.7 mm heavy machine gun, here in its AN/M2 aircraft version', 'mitrailleuse', 'Colt', 1933, 28, NULL, 12.7, 800, 'Dessinée par John Browning à la fin de la Première Guerre mondiale, cette mitrailleuse à court recul tire la munition de calibre .50. Une version allégée pour l''aviation, l''AN/M2, refroidie par le vent relatif, pèse environ 28 kg et tire de 750 à 850 coups par minute. Montée dans les ailes, le nez ou les tourelles, elle a armé presque tous les chasseurs et bombardiers américains de la Seconde Guerre mondiale, souvent par batteries de quatre à huit. La version terrestre à canon lourd reste en service.', 'Designed by John Browning at the end of the First World War, this short-recoil machine gun fires the .50 calibre round. A lightened aircraft version, the AN/M2, cooled by the slipstream, weighs about 28 kg and fires 750 to 850 rounds per minute. Mounted in wings, noses or turrets, it armed almost every American fighter and bomber of the Second World War, often in batteries of four to eight. The heavy-barrelled ground version is still in service.', 'https://en.wikipedia.org/wiki/M2_Browning', '/assets/weapons/m2-browning-12-7-mm.jpg?v=e09a7ca9', 'Rama', 'CC BY-SA 3.0 fr', 'https://commons.wikimedia.org/wiki/File:M2_machine_gun_at_Musee_de_l_Armee-IMG_7566-white.jpg', 1280, 510),
  ('M240 7,62 mm', 'BEL', NULL, 'Version américaine de la mitrailleuse belge FN MAG', 'American version of the Belgian FN MAG machine gun', 'mitrailleuse', 'FN Herstal', 1977, 12.5, NULL, 7.62, 750, 'La M240 est le nom américain de la FN MAG, une mitrailleuse moyenne belge de 7,62 mm conçue dans les années 1950 par Ernest Vervier. Alimentée par bande, elle fonctionne grâce à l''emprunt d''une partie des gaz du tir.

Adoptée par les forces américaines à la fin des années 1970, elle équipe l''infanterie, des véhicules, des embarcations et des aéronefs. Plus lourde que certaines concurrentes, elle est appréciée pour sa fiabilité, et sa munition est commune aux pays de l''OTAN. La cadence se règle par l''admission des gaz, d''environ 650 à 950 coups par minute selon les versions.', 'M240 is the American designation of the FN MAG, a Belgian 7.62 mm medium machine gun designed in the 1950s by Ernest Vervier. Belt-fed, it works by tapping part of the propellant gas.

Adopted by American forces in the late 1970s, it equips infantry, vehicles, boats and aircraft. Heavier than some rivals, it is valued for its reliability, and its ammunition is shared among NATO countries. The rate of fire is adjusted through the gas regulator, from about 650 to 950 rounds per minute depending on the version.', 'https://en.wikipedia.org/wiki/M240_machine_gun', '/assets/weapons/m240-7-62-mm.jpg?v=217f32c3', 'Photo Courtesy of PEO Soldier', 'Public domain', 'https://commons.wikimedia.org/wiki/File:PEO_M240B_Profile.jpg', 1280, 614),
  ('M3 Browning 12,7 mm', 'USA', NULL, 'Version d''avion à cadence accélérée de la mitrailleuse Browning de 12,7 mm', 'Faster-firing aircraft version of the 12.7 mm Browning machine gun', 'mitrailleuse', NULL, NULL, NULL, NULL, 12.7, 1200, 'L''AN/M3 est une évolution de la mitrailleuse Browning d''aviation mise au point pendant la Seconde Guerre mondiale. Elle tire la même munition de 12,7 mm, pour une masse et un encombrement presque inchangés, mais sa cadence passe à environ 1 200 coups par minute. Environ 2 400 exemplaires avaient été produits en septembre 1945. Elle a ensuite armé les premiers chasseurs à réaction américains engagés en Corée, comme le F-80, le F-84 et le F-86, et a servi de défense de queue au B-52 jusqu''en 1980 au moins.', 'The AN/M3 is a development of the Browning aircraft machine gun produced during the Second World War. It fires the same 12.7 mm round with almost the same weight and size, but its rate of fire rises to about 1,200 rounds per minute. About 2,400 had been made by September 1945. It went on to arm early American jet fighters in Korea, such as the F-80, F-84 and F-86, and served as tail defence on the B-52 until at least 1980.', 'https://en.wikipedia.org/wiki/M2_Browning', NULL, NULL, NULL, NULL, NULL, NULL),
  ('M60C 7,62 mm', 'USA', NULL, 'Version pour aéronefs de la mitrailleuse américaine M60', 'Aircraft version of the American M60 machine gun', 'mitrailleuse', 'Saco Defense', NULL, NULL, NULL, 7.62, 600, 'La M60C est la variante pour aéronefs de la M60, mitrailleuse polyvalente américaine de 7,62 mm adoptée en 1960. Destinée à un montage fixe, elle perd le bipied, la poignée pistolet et les organes de visée : une commande électrique actionne la détente et un système hydraulique arme le mécanisme, si bien que le pilote ou le copilote la tire depuis le poste de pilotage. Elle a été employée surtout dans les années 1960 et 1970, en particulier dans les systèmes d''armement des hélicoptères américains.', 'The M60C is the aircraft variant of the M60, the American 7.62 mm general-purpose machine gun adopted in 1960. Meant for fixed mounting, it has no bipod, pistol grip or sights: an electric control works the trigger and a hydraulic system charges the action, so the pilot or co-pilot fires it from the cockpit. It was used mainly in the 1960s and 1970s, notably in American helicopter armament systems.', 'https://en.wikipedia.org/wiki/M60_machine_gun', '/assets/weapons/m60c-7-62-mm.jpg?v=917e21ec', 'RoyKabanlit', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:OV-10_-_Machine_Guns_(RTAF_Museum).JPG', 1280, 782),
  ('MAC 34 7,5 mm', 'FRA', 'MAC 34 7.5 mm', 'Mitrailleuse d''aviation française de 7,5 mm', 'French 7.5 mm aircraft machine gun', 'mitrailleuse', 'Manufacture d''armes de Châtellerault', 1935, 10.7, NULL, 7.5, 1200, 'La MAC 1934 a été mise au point par la Manufacture d''armes de Châtellerault pour remplacer la mitrailleuse Darne sur les avions français. Version à tir plus rapide de la mitrailleuse de 1931, elle fonctionne par emprunt des gaz. Elle existait en modèle de tourelle et en modèle d''aile, alimentée par chargeur puis par bande à partir de 1939.

Compacte et fiable, elle gelait toutefois à haute altitude et s''est révélée trop légère pour les combats de la Seconde Guerre mondiale. Elle a encore servi en Algérie vers 1957 sur des avions légers.', 'The MAC 1934 was developed by the Châtellerault arms factory to replace the Darne machine gun on French aircraft. A faster-firing version of the 1931 machine gun, it is gas-operated. It came in turret and wing models, fed by magazine and, from 1939, also by belt.

Compact and reliable, it nevertheless tended to freeze at high altitude and proved too light for Second World War combat. It was still used in Algeria around 1957 on light aircraft.', 'https://en.wikipedia.org/wiki/MAC_1934', NULL, NULL, NULL, NULL, NULL, NULL),
  ('MG 131 13 mm', 'DEU', '13 mm MG 131', 'Mitrailleuse d''avion allemande de 13 mm', 'German 13 mm aircraft machine gun', 'mitrailleuse', 'Rheinmetall-Borsig', 1940, 16.6, NULL, 13, 900, 'La MG 131 est une mitrailleuse lourde d''aviation développée par Rheinmetall-Borsig en 1938 et produite de 1940 à 1945. Très légère pour son calibre, 16,6 kg, elle tient dans le nez de chasseurs prévus pour des armes de 7,92 mm, devenues insuffisantes face aux avions mieux blindés et aux bombardiers lourds.

Son amorçage électrique permet de garder une cadence élevée lors du tir à travers l''hélice. Montée sur Bf 109, Fw 190 et plusieurs bombardiers, en poste fixe ou en tourelle, elle a aussi été fabriquée sous licence au Japon.', 'The MG 131 is a heavy aircraft machine gun developed by Rheinmetall-Borsig in 1938 and produced from 1940 to 1945. Very light for its calibre at 16.6 kg, it fitted into fighter noses designed for 7.92 mm guns, which had become inadequate against better-armoured aircraft and heavy bombers.

Electric priming kept its rate of fire high when shooting through the propeller. Fitted to the Bf 109, Fw 190 and several bombers, in fixed or turret mounts, it was also built under licence in Japan.', 'https://en.wikipedia.org/wiki/MG_131_machine_gun', '/assets/weapons/mg-131-13-mm.jpg?v=044b0edf', 'Falcon® Photography', 'CC BY-SA 2.0', 'https://commons.wikimedia.org/wiki/File:Rheinmetall-Borsig_MG_131.jpg', 1280, 351),
  ('MG 15 7,92 mm', 'DEU', NULL, 'Mitrailleuse allemande de défense montée sur affût mobile d''avion', 'German flexible-mount defensive aircraft machine gun', 'mitrailleuse', 'Rheinmetall', 1933, 8.1, NULL, 7.92, 1000, 'La MG 15 est une mitrailleuse allemande de 7,92 mm conçue au début des années 1930 pour être maniée à la main par un membre d''équipage en défense d''un avion. Dérivée de la MG 30 de Rheinmetall, elle est alimentée par des chargeurs à double tambour de 75 cartouches.

Elle a équipé presque tous les postes défensifs mobiles de la Luftwaffe avant d''être remplacée à partir de la fin de 1940 par des armes comme la MG 81 ; beaucoup furent alors converties pour l''infanterie. Produite sous licence au Japon sous le nom de Type 98, elle a encore servi pendant la guerre de Corée.', 'The MG 15 is a German 7.92 mm machine gun designed in the early 1930s to be handled by a crew member for an aircraft''s defence. Derived from Rheinmetall''s MG 30, it is fed by 75-round double-drum magazines.

It armed almost all the Luftwaffe''s flexible defensive positions before being replaced from late 1940 by weapons such as the MG 81, after which many were converted for infantry use. Licence-built in Japan as the Type 98, it was still in use during the Korean War.', 'https://en.wikipedia.org/wiki/MG_15', '/assets/weapons/mg-15-7-92-mm.jpg?v=ee63ba7b', 'Rama', 'CC BY-SA 3.0 fr', 'https://commons.wikimedia.org/wiki/File:MG_15-P5120321-white.jpg', 1280, 327),
  ('Mitrailleuse 12,7 mm', NULL, '12.7 mm machine gun', 'Mitrailleuse de 12,7 mm, modèle non précisé', '12.7 mm machine gun, model not specified', 'mitrailleuse', NULL, NULL, NULL, NULL, 12.7, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Mitrailleuse 7,5 mm', NULL, '7.5 mm machine gun', 'Mitrailleuse de 7,5 mm, modèle non précisé', '7.5 mm machine gun, model not specified', 'mitrailleuse', NULL, NULL, NULL, NULL, 7.5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Mitrailleuse 7,62 mm', NULL, '7.62 mm machine gun', 'Mitrailleuse de 7,62 mm, modèle non précisé', '7.62 mm machine gun, model not specified', 'mitrailleuse', NULL, NULL, NULL, NULL, 7.62, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Mitrailleuse 7,7 mm', NULL, '7.7 mm machine gun', 'Mitrailleuse de 7,7 mm, modèle non précisé', '7.7 mm machine gun, model not specified', 'mitrailleuse', NULL, NULL, NULL, NULL, 7.7, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Mitrailleuse 7,92 mm', NULL, '7.92 mm machine gun', 'Mitrailleuse de 7,92 mm, modèle non précisé', '7.92 mm machine gun, model not specified', 'mitrailleuse', NULL, NULL, NULL, NULL, 7.92, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('ShKAS 7,62 mm', 'RUS', NULL, 'Mitrailleuse d''avion soviétique à cadence très élevée', 'Soviet aircraft machine gun with a very high rate of fire', 'mitrailleuse', NULL, 1934, 9.8, NULL, 7.62, 1800, 'Conçue en 1932 par Boris Chpitalny et Irinarkh Komaritsky, la ShKAS entre en production en 1934 et arme la plupart des chasseurs et bombardiers soviétiques des années 1930 et de la Seconde Guerre mondiale. Elle existe en versions d''aile, de tourelle et synchronisée avec l''hélice.

Sa particularité est un tambour rotatif qui extrait progressivement les cartouches de la bande, ce qui autorise environ 1 800 coups par minute, un record pour une arme de ce calibre en service courant pendant la guerre. Elle était aussi légère mais sujette à de nombreux enrayages. Environ 150 000 exemplaires ont été produits, et elle a servi de base au canon ShVAK.', 'Designed in 1932 by Boris Shpitalny and Irinarkh Komaritsky, the ShKAS went into production in 1934 and armed most Soviet fighters and bombers of the 1930s and the Second World War. It existed in wing, turret and propeller-synchronised versions.

Its distinctive feature is a rotating drum that gradually draws cartridges from the belt, allowing about 1,800 rounds per minute, unmatched for a rifle-calibre aircraft gun in general service during the war. It was also light but prone to many kinds of jam. About 150,000 were built, and it served as the basis for the ShVAK cannon.', 'https://en.wikipedia.org/wiki/ShKAS_machine_gun', '/assets/weapons/shkas-7-62-mm.jpg?v=e14a9ce8', 'Vitaly V. Kuzmin', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Museum_of_Long-Range_Aviation_(341-6).jpg', 1280, 478),
  ('vz. 30 7,92 mm', 'CSK', 'vz. 30 7.92 mm', 'Mitrailleuse d''avion tchécoslovaque de 7,92 mm', 'Czechoslovak 7.92 mm aircraft machine gun', 'mitrailleuse', 'Česká zbrojovka', NULL, NULL, NULL, 7.92, NULL, 'La mitrailleuse d''avion vz. 30 a été mise au point à l''usine de Strakonice de la Česká zbrojovka et tire la cartouche Mauser de 7,92 mm. Il ne faut pas la confondre avec le fusil-mitrailleur d''infanterie ZB vz. 30, qui est une autre arme.

Elle existait en version fixe, destinée au pilote et alimentée par bande, et en version pour observateur à tambour. Environ 6 500 exemplaires furent fabriqués entre 1931 et 1941, dont plusieurs centaines exportés, notamment vers la Grèce, l''Estonie et l''Iran.', 'The vz. 30 aircraft machine gun was developed at the Strakonice works of Česká zbrojovka and fires the 7.92 mm Mauser round. It should not be confused with the ZB vz. 30 infantry light machine gun, a different weapon.

It existed as a belt-fed version for the pilot and a drum-fed version for the observer. About 6,500 were made between 1931 and 1941, several hundred of them exported, notably to Greece, Estonia and Iran.', 'https://www.vhu.cz/en/exhibit/01-cs-letecky-kulomet-vzor-30-raze-792-mm-mauser
https://www.czfirearms.com/news/czechoslovak-lk-vz-30-machine-gun-and-the-beginnings-of-czub', NULL, NULL, NULL, NULL, NULL, NULL),
  ('8U69', 'RUS', NULL, 'Bombe nucléaire tactique soviétique à chute libre', 'Soviet free-fall tactical nuclear bomb', 'nucleaire', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('AGM-129 ACM', 'USA', NULL, 'Missile de croisière nucléaire furtif lancé par avion', 'Stealthy air-launched nuclear cruise missile', 'nucleaire', 'General Dynamics', 1990, 1680, 3700, 705, NULL, 'L''AGM-129 est un missile de croisière subsonique à charge nucléaire conçu par General Dynamics dans les années 1980, quand l''US Air Force jugea que l''AGM-86B pénétrerait mal les défenses soviétiques modernisées.

Ses formes, son entrée d''air encastrée et ses gaz d''échappement refroidis réduisent sa signature radar et infrarouge. Il se guide par navigation inertielle recalée sur le relief. La fin de la guerre froide ramena la production de plus de 1 400 missiles envisagés à environ 460. Coûteux à entretenir, il fut retiré et détruit jusqu''en 2012.', 'The AGM-129 is a subsonic nuclear cruise missile designed by General Dynamics in the 1980s, after the US Air Force concluded that the AGM-86B would struggle against modernised Soviet defences.

Its shaping, flush air intake and cooled exhaust reduce its radar and infrared signature. It navigates by inertial guidance corrected against the terrain. The end of the Cold War cut planned production from more than 1,400 missiles to about 460. Costly to maintain, it was withdrawn and destroyed by 2012.', 'https://en.wikipedia.org/wiki/AGM-129_ACM', '/assets/weapons/agm-129-acm.jpg?v=7eae50c9', 'uploaded by Brucelipe', 'Public domain', 'https://commons.wikimedia.org/wiki/File:AGM-129A_-_050323-F-1234P-015.jpg', 1280, 561),
  ('AGM-69 SRAM', 'USA', NULL, 'Missile nucléaire air-sol à courte portée pour bombardiers stratégiques', 'Short-range nuclear air-to-surface missile for strategic bombers', 'nucleaire', 'Boeing', 1972, 1012, 200, 445, NULL, 'L''AGM-69 SRAM était un missile nucléaire destiné à ouvrir la route des bombardiers américains en neutralisant les défenses antiaériennes soviétiques, devenues menaçantes avec le missile SA-2. Beaucoup plus petit que l''AGM-28 Hound Dog qu''il remplaçait, il pouvait être emporté en nombre avec d''autres armes. Il volait à environ Mach 3, sur une trajectoire semi-balistique ou en suivi de terrain.

Boeing en a construit environ 1 500. Entré en service en 1972, il fut écarté temporairement en 1990 pour des raisons de sûreté, des fissures ayant été trouvées dans des moteurs, puis retiré en 1993.', 'The AGM-69 SRAM was a nuclear missile meant to clear the way for American bombers by neutralising Soviet air defences, which had become a serious threat with the SA-2 missile. Far smaller than the AGM-28 Hound Dog it replaced, it could be carried in numbers alongside other weapons. It flew at about Mach 3, on a semi-ballistic or terrain-following path.

Boeing built about 1,500. It entered service in 1972, was temporarily withdrawn in 1990 over safety concerns, with cracks found in rocket motors, and was retired in 1993.', 'https://en.wikipedia.org/wiki/AGM-69_SRAM', '/assets/weapons/agm-69-sram.jpg?v=07f37b2f', 'Department of Energy', 'Public domain', 'https://commons.wikimedia.org/wiki/File:SRAM_missile_carring_a_W69_warhead.jpg', 734, 255),
  ('AN-11', 'FRA', NULL, 'Première bombe nucléaire française, à chute libre', 'France''s first nuclear bomb, a free-fall weapon', 'nucleaire', NULL, 1964, 1500, NULL, NULL, NULL, 'L''AN-11 est la première arme nucléaire de la France. Bombe à fission au plutonium, larguée en chute libre, elle arma la force de dissuasion à ses débuts. Le Mirage IV en emportait une seule, logée dans un évidement sous les réacteurs, et devait à l''origine attaquer à haute altitude et à vitesse supersonique.

Elle entra en service en 1964, année où le premier escadron de Mirage IV fut déclaré opérationnel. À partir de 1967, elle fut remplacée par l''AN-22, plus évoluée.', 'The AN-11 was France''s first nuclear weapon. A plutonium fission bomb dropped in free fall, it armed the country''s deterrent force in its early days. The Mirage IV carried a single one in a recess under the engines, and was originally meant to attack at high altitude and supersonic speed.

It entered service in 1964, the year the first Mirage IV squadron was declared operational. From 1967 it was replaced by the more advanced AN-22.', 'https://en.wikipedia.org/wiki/AN-11_bomb
https://en.wikipedia.org/wiki/Dassault_Mirage_IV
https://fr.wikipedia.org/wiki/AN-11', NULL, NULL, NULL, NULL, NULL, NULL),
  ('AN-22', 'FRA', NULL, 'Bombe nucléaire française à chute libre pour le Mirage IV', 'French free-fall nuclear bomb for the Mirage IV', 'nucleaire', NULL, 1967, NULL, NULL, NULL, NULL, 'L''AN-22 est une bombe nucléaire française à chute libre de la force de dissuasion. À partir de 1967, elle remplaça l''AN-11, première arme des bombardiers Mirage IV, par un modèle plus évolué.

Le Mirage IV en emportait une seule, logée en partie dans un évidement sous le fuselage, entre les réacteurs. Sa puissance est généralement donnée entre 60 et 70 kilotonnes selon les sources. Elle est restée en service jusqu''en 1988.', 'The AN-22 is a French free-fall nuclear bomb of the national deterrent force. From 1967 it replaced the AN-11, the first weapon of the Mirage IV bombers, with a more advanced design.

The Mirage IV carried a single one, partly recessed beneath the fuselage, under the engines. Its yield is usually given as between 60 and 70 kilotons, depending on the source. It remained in service until 1988.', 'https://en.wikipedia.org/wiki/AN-22_bomb
https://en.wikipedia.org/wiki/Dassault_Mirage_IV', NULL, NULL, NULL, NULL, NULL, NULL),
  ('AN-52', 'FRA', NULL, 'Bombe nucléaire tactique française à chute libre', 'French tactical free-fall nuclear bomb', 'nucleaire', NULL, 1972, 455, NULL, NULL, NULL, 'L''AN-52 est une bombe nucléaire tactique française, emportée sous l''avion par des Mirage IIIE et des Jaguar de l''armée de l''air et par des Super Étendard de l''aéronautique navale. Elle pesait environ 455 kg pour 4,2 mètres de long.

Deux puissances existaient, l''une de 6 à 8 kilotonnes, l''autre de 25 kilotonnes. Le premier essai par largage aérien a eu lieu en août 1972, et l''arme a été stockée à partir d''octobre de la même année. On estime sa production entre 80 et 100 exemplaires. Elle a été retirée au début des années 1990, remplacée par le missile ASMP.', 'The AN-52 was a French tactical nuclear bomb, carried externally by Mirage IIIE and Jaguar aircraft of the Air Force and by Super Étendards of naval aviation. It weighed about 455 kg and was 4.2 metres long.

It existed in two yields, one of 6 to 8 kilotons and the other of 25 kilotons. The first air-drop test took place in August 1972, and the weapon entered the stockpile from October that year. Between 80 and 100 are estimated to have been built. It was withdrawn in the early 1990s, replaced by the ASMP missile.', 'https://en.wikipedia.org/wiki/AN-52_bomb
https://mail.nuclearweaponarchive.org/France/FranceArsenalDev.html', '/assets/weapons/an-52.jpg?v=34a46213', 'Jean-Pierre Bazard Jpbazard', 'CC BY 4.0', 'https://commons.wikimedia.org/wiki/File:Mus%C3%A9e_de_L%E2%80%99A%C3%A9ronautique_Navale_(23).JPG', 1280, 705),
  ('ASMP', 'FRA', NULL, 'Missile de croisière nucléaire français lancé d''avion', 'French air-launched nuclear cruise missile', 'nucleaire', 'Aérospatiale', 1986, 860, 300, 380, NULL, 'Le missile air-sol moyenne portée, conçu par Aérospatiale, entre en service en mai 1986. Il remplace les bombes nucléaires à chute libre AN-22 et AN-52 et permet à l''avion de tirer à distance de l''objectif. Un statoréacteur le propulse jusqu''à environ Mach 3.

Dans la doctrine française, il relève de la dissuasion dite préstratégique : un ultime avertissement avant l''emploi des armes stratégiques embarquées sur sous-marins. Sa portée exacte est classifiée ; le chiffre d''environ 300 km est une estimation. L''ASMP-A lui a succédé à partir de 2009.', 'The Air-Sol Moyenne Portée (medium-range air-to-surface) missile, designed by Aérospatiale, entered service in May 1986. It replaced the AN-22 and AN-52 free-fall nuclear bombs and let the aircraft launch well away from its target. A ramjet drives it to around Mach 3.

In French doctrine it belongs to the so-called pre-strategic deterrent: a final warning before the use of the strategic weapons carried by submarines. Its exact range is classified, and the figure of about 300 km is an estimate. The ASMP-A succeeded it from 2009.', 'https://en.wikipedia.org/wiki/Air-sol_moyenne_port%C3%A9e', NULL, NULL, NULL, NULL, NULL, NULL),
  ('ASMP-A', 'FRA', NULL, 'Version améliorée de l''ASMP, missile de croisière nucléaire', 'Improved ASMP nuclear cruise missile', 'nucleaire', 'MBDA France', 2009, 860, 500, 380, NULL, 'Lancé en 1997, le programme ASMP amélioré donne au missile français une portée d''environ 500 km, une vitesse pouvant atteindre Mach 3 et une nouvelle tête thermonucléaire. Il entre en service en octobre 2009 sur Mirage 2000N, puis en juillet 2010 sur Rafale. L''armée de l''air et de l''espace en a reçu 54.

Une version rénovée, l''ASMPA-R, a été lancée en 2016 et tirée pour la première fois en essai en décembre 2021. Son successeur prévu est l''ASN4G, un missile hypersonique.', 'Launched in 1997, the improved ASMP programme gave the French missile a range extended to about 500 km, a speed of up to Mach 3 and a new thermonuclear warhead. It entered service in October 2009 on the Mirage 2000N and in July 2010 on the Rafale. The French Air and Space Force received 54.

A renovated version, the ASMPA-R, was launched in 2016 and first test-fired in December 2021. Its planned successor is the ASN4G, a hypersonic missile.', 'https://en.wikipedia.org/wiki/Air-sol_moyenne_port%C3%A9e', '/assets/weapons/asmp-a.jpg?v=b75931dd', 'User:Thomas Boucajay', 'CC BY 3.0', 'https://commons.wikimedia.org/wiki/File:SG1059332.JPG', 1280, 479),
  ('B27', 'USA', NULL, 'Bombe thermonucléaire de l''US Navy, aussi appelée Mk 27', 'US Navy thermonuclear bomb, also known as the Mk 27', 'nucleaire', NULL, 1958, 1430, NULL, NULL, NULL, 'La B27, ou Mark 27, est une bombe thermonucléaire américaine mise en service par l''US Navy en 1958 pour ses bombardiers embarqués. Une ogive étroitement apparentée, la W27, équipa le missile de croisière Regulus II.

Environ 700 exemplaires furent produits. Le Vigilante pouvait l''emporter. Sa soute tunnel, où la charge nucléaire, le plus souvent une B28, était liée à des réservoirs éjectés avec elle par l''arrière, se révéla peu fiable. Les sources situent son retrait en 1964 ou 1965.', 'The B27, or Mark 27, is an American thermonuclear bomb fielded by the US Navy in 1958 for its carrier-based bombers. A closely related warhead, the W27, armed the Regulus II cruise missile.

About 700 were built. The Vigilante could carry it. Its tunnel bay, in which the nuclear weapon, commonly a B28, was joined to fuel tanks and ejected rearwards with them, proved unreliable. Sources place its retirement in 1964 or 1965.', 'https://en.wikipedia.org/wiki/Mark_27_nuclear_bomb
https://en.wikipedia.org/wiki/North_American_A-5_Vigilante', NULL, NULL, NULL, NULL, NULL, NULL),
  ('B28', 'USA', NULL, 'Bombe thermonucléaire américaine polyvalente à chute libre', 'American multipurpose thermonuclear gravity bomb', 'nucleaire', 'Los Alamos National Laboratory', 1958, 925, NULL, NULL, NULL, 'La B28, d''abord appelée Mk 28, est une bombe thermonucléaire conçue par le laboratoire de Los Alamos pour les chasseurs-bombardiers, les avions d''attaque et les bombardiers. Produite à partir de 1958, elle repose sur un principe modulaire : un même cœur reçoit différents nez et queues selon l''avion et la mission, en emport interne ou externe, avec ou sans parachute.

Sa puissance allait de 70 kilotonnes à 1,45 mégatonne selon les versions. Elle a aussi équipé des pays de l''OTAN, et les Britanniques en ont dérivé une ogive. Environ 4 500 exemplaires ont été construits ; les derniers ont été retirés en 1991.', 'The B28, first called Mk 28, was a thermonuclear bomb designed by Los Alamos laboratory for fighter-bombers, attack aircraft and bombers. Produced from 1958, it followed a building-block principle: the same core took different noses and tails depending on the aircraft and mission, for internal or external carriage, with or without a parachute.

Its yield ranged from 70 kilotons to 1.45 megatons depending on the version. It also equipped NATO allies, and the British derived a warhead from it. About 4,500 were built; the last were retired in 1991.', 'https://en.wikipedia.org/wiki/B28_nuclear_bomb', '/assets/weapons/b28.jpg?v=3231b79e', 'Hans-Peter Scholz', 'CC BY-SA 2.5', 'https://commons.wikimedia.org/wiki/File:Mk_28_F1_Thermonuclear_Bomb.jpg', 1280, 600),
  ('B41', 'USA', NULL, 'Bombe thermonucléaire américaine, la plus puissante des États-Unis', 'American thermonuclear bomb, the most powerful the US built', 'nucleaire', NULL, 1960, 4840, NULL, NULL, NULL, 'La B41, ou Mk 41, est une bombe thermonucléaire du Strategic Air Command. Étudiée par le laboratoire de radiation de l''université de Californie à partir du milieu des années 1950, elle atteignait 25 mégatonnes, la puissance la plus élevée jamais obtenue par une arme américaine.

Environ 500 exemplaires ont été produits entre 1960 et 1962. Larguée en chute libre ou freinée par parachute, elle a été remplacée par la B53, plus polyvalente, et retirée en 1976.', 'The B41, or Mk 41, was a thermonuclear bomb of Strategic Air Command. Studied by the University of California Radiation Laboratory from the mid-1950s, it reached 25 megatons, the highest yield of any American weapon.

About 500 were built between 1960 and 1962. Dropped in free fall or slowed by parachute, it gave way to the more versatile B53 and was gone by 1976.', 'https://en.wikipedia.org/wiki/B41_nuclear_bomb', '/assets/weapons/b41.jpg?v=0ae539e6', 'Wilson44691', 'CC0', 'https://commons.wikimedia.org/wiki/File:Mark_41_thermonuclear_bomb_casing.jpg', 1280, 828),
  ('B43', 'USA', NULL, 'Bombe thermonucléaire américaine à puissance variable', 'American variable-yield thermonuclear gravity bomb', 'nucleaire', 'Los Alamos National Laboratory', 1961, 935, NULL, NULL, NULL, 'La B43 est une bombe thermonucléaire conçue à partir de 1956 par le laboratoire de Los Alamos et mise en service en avril 1961. Sa puissance, réglable selon la version, allait de 70 kilotonnes à 1 mégatonne. Assez compacte pour les chasseurs-bombardiers comme pour les bombardiers, elle pouvait être larguée très bas, certaines versions étant freinées par parachute. Environ 2 000 ont été produites jusqu''en 1965. Jamais employée au combat, elle a été impliquée dans plusieurs accidents, dont la perte en mer d''un A-4 et de sa bombe en 1965. Retirée en 1991.', 'The B43 is a thermonuclear bomb designed from 1956 by Los Alamos laboratory and fielded in April 1961. Its yield, selectable depending on the version, ran from 70 kilotons to 1 megaton. Compact enough for fighter-bombers as well as bombers, it could be released very low, some versions being slowed by parachute. About 2,000 were produced until 1965. Never used in combat, it was involved in several accidents, including the loss at sea of an A-4 and its bomb in 1965. It was retired in 1991.', 'https://en.wikipedia.org/wiki/B43_nuclear_bomb', '/assets/weapons/b43.jpg?v=bddd5088', 'Mosbatho', 'CC BY 4.0', 'https://commons.wikimedia.org/wiki/File:Hull_of_a_B43_nuclear_bomb,_on_display_in_Dresden.jpg', 1280, 826),
  ('B53', 'USA', NULL, 'Bombe thermonucléaire américaine de forte puissance, contre les abris enterrés', 'High-yield American thermonuclear bomb intended against buried shelters', 'nucleaire', 'Los Alamos', 1962, 4014, NULL, NULL, NULL, 'La B53 est une bombe thermonucléaire conçue par le laboratoire de Los Alamos à partir de 1955 et produite de 1962 à 1965, à environ 340 exemplaires. D''une puissance de 9 mégatonnes et pesant environ 4 tonnes, elle visait notamment les abris souterrains profonds des dirigeants soviétiques, par une explosion au sol après une descente sous parachutes.

Elle a armé des bombardiers du Strategic Air Command et servi de base à l''ogive du missile Titan II. Retirée puis en partie remise en service, elle a quitté l''arsenal en 1997 ; le dernier exemplaire a été démantelé en 2011.', 'The B53 was a thermonuclear bomb developed by the Los Alamos laboratory from 1955 and produced from 1962 to 1965, with about 340 built. With a yield of 9 megatons and a weight of about 4 tonnes, it was notably intended to defeat deep underground Soviet leadership shelters, exploding on the ground after descending by parachute.

It armed Strategic Air Command bombers and formed the basis of the Titan II missile''s warhead. Retired and then partly returned to service, it left the arsenal in 1997, and the last one was dismantled in 2011.', 'https://en.wikipedia.org/wiki/B53_nuclear_bomb', '/assets/weapons/b53.jpg?v=58792d4b', 'Benjamin 2006', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:B-53-Wasserstoffbombe_MHM-Dresden.jpg', 1280, 806),
  ('B57', 'USA', NULL, 'Bombe nucléaire tactique américaine, aussi grenade anti-sous-marine', 'American tactical nuclear bomb, also used as a depth charge', 'nucleaire', 'Los Alamos', 1963, 227, NULL, 375, NULL, 'La B57 est une arme nucléaire tactique étudiée à partir de 1960 au laboratoire de Los Alamos pour deux usages : bombe contre des objectifs terrestres et grenade anti-sous-marine. Sa forme profilée supporte l''emport à vitesse supersonique, et certaines versions reçoivent un parachute qui laisse à l''avion le temps de s''éloigner.

Produite de 1963 à 1967, à 3 100 exemplaires, elle pouvait être emportée par la plupart des avions de combat et de patrouille américains. Des forces canadiennes et britanniques en ont aussi disposé. La dernière a été retirée en juin 1993.', 'The B57 is a tactical nuclear weapon developed at Los Alamos from 1960 for two roles: a bomb against ground targets and an anti-submarine depth charge. Its streamlined casing withstood carriage at supersonic speed, and some versions had a parachute that gave the aircraft time to get clear.

Produced from 1963 to 1967, with 3,100 built, it could be carried by most American combat and patrol aircraft. Canadian and British forces also had access to it. The last one was retired in June 1993.', 'https://en.wikipedia.org/wiki/B57_nuclear_bomb', '/assets/weapons/b57.jpg?v=545e824c', 'National Nuclear Security Administration.', 'Public domain', 'https://commons.wikimedia.org/wiki/File:Device_assembly_facility_inside_crop.jpg', 1181, 485),
  ('B61', 'USA', NULL, 'Bombe nucléaire à chute libre américaine à puissance réglable', 'American variable-yield nuclear gravity bomb', 'nucleaire', 'Los Alamos National Laboratory', 1968, 325, NULL, NULL, NULL, 'La B61 est la principale bombe nucléaire à gravité de l''arsenal américain depuis la fin de la guerre froide. Étudiée à partir de 1962 par le laboratoire de Los Alamos pour remplacer des bombes plus lourdes, elle est produite en série à partir de 1968. Sa puissance est réglable selon la version, de 0,3 à 340 kilotonnes, et sa forme profilée permet de l''emporter à des vitesses supersoniques.

Quatorze variantes ont été définies, dont la B61-12, dotée d''un empennage guidé. Des exemplaires sont stationnés en Europe dans le cadre du partage nucléaire de l''OTAN. Elle n''a jamais été employée au combat.', 'The B61 has been the main nuclear gravity bomb of the United States arsenal since the end of the Cold War. Designed from 1962 by Los Alamos laboratory to replace heavier weapons, it entered full production in 1968. Its yield can be set, depending on the version, from 0.3 to 340 kilotons, and its streamlined shape allows carriage at supersonic speed.

Fourteen variants have been defined, including the B61-12 with a guided tail kit. Some are stationed in Europe under NATO nuclear sharing. It has never been used in combat.', 'https://en.wikipedia.org/wiki/B61_nuclear_bomb', '/assets/weapons/b61.jpg?v=99973be7', 'Wilson44691', 'CC0', 'https://commons.wikimedia.org/wiki/File:B61_nuclear_bomb.jpg', 1280, 630),
  ('B83', 'USA', NULL, 'Bombe thermonucléaire américaine à puissance réglable', 'American variable-yield thermonuclear gravity bomb', 'nucleaire', 'Lawrence Livermore National Laboratory', 1983, 1118, NULL, NULL, NULL, 'La B83 est une bombe thermonucléaire non guidée américaine, conçue à la fin des années 1970 par le laboratoire Lawrence Livermore et entrée en service en 1983. Sa puissance est réglable, de quelques kilotonnes jusqu''à 1,2 mégatonne. Un parachute peut la freiner pour permettre un largage à basse altitude, et des dispositifs de sécurité empêchent son emploi sans autorisation.

Elle a remplacé plusieurs armes plus anciennes, dont les B28 et B43. Depuis le retrait de la B53 en 2011, c''est la bombe la plus puissante de l''arsenal américain. Environ 650 exemplaires ont été produits, et son remplacement par la B61-13 est prévu.', 'The B83 is an American unguided thermonuclear bomb, designed in the late 1970s by Lawrence Livermore National Laboratory and in service since 1983. Its yield can be adjusted from a few kilotons up to 1.2 megatons. A parachute can slow it for low-altitude delivery, and security devices prevent its use without authorisation.

It replaced several older weapons, including the B28 and B43. Since the B53 was retired in 2011, it has been the most powerful bomb in the American arsenal. About 650 were built, and it is due to be replaced by the B61-13.', 'https://en.wikipedia.org/wiki/B83_nuclear_bomb', '/assets/weapons/b83.jpg?v=c4677fe8', 'U.S. Air Force/Master Sgt. Ken Hammond', 'Public domain', 'https://commons.wikimedia.org/wiki/File:B83_nuclear_bomb_trainer.jpg', 1280, 510),
  ('Blue Danube', 'GBR', NULL, 'Première bombe atomique opérationnelle britannique', 'First operational British atomic bomb', 'nucleaire', NULL, 1953, NULL, NULL, NULL, NULL, 'Blue Danube est la première arme nucléaire britannique mise en service. Ses dimensions, fixées dès 1947, ont déterminé celles des soutes des bombardiers V. Sa puissance était de 10 à 12 kilotonnes, et son enveloppe profilée portait quatre ailettes qui se déployaient pour stabiliser la chute.

Livrée aux stocks à partir de novembre 1953, elle n''a pu être emportée que l''année suivante. Le 11 octobre 1956, un Valiant a effectué en Australie le premier largage réel d''une bombe atomique par un avion britannique. Produite à 58 exemplaires, elle a été retirée en 1962 au profit de Red Beard.', 'Blue Danube was the first British nuclear weapon to enter service. Its dimensions, set as early as 1947, dictated the size of the V bombers'' bomb bays. It yielded 10 to 12 kilotons, and its streamlined casing had four fins that flipped out to steady its fall.

Delivered to the stockpile from November 1953, it had no aircraft able to carry it until the following year. On 11 October 1956 a Valiant made the first live atomic drop by a British aircraft, in Australia. Fifty-eight were built, and it was retired in 1962 in favour of Red Beard.', 'https://en.wikipedia.org/wiki/Blue_Danube_(nuclear_weapon)', '/assets/weapons/blue-danube.jpg?v=454bb7ba', 'Wiltshireboy', 'CC0', 'https://commons.wikimedia.org/wiki/File:Blue_danube_nuclear_weapons.jpg', 1280, 501),
  ('Blue Steel', 'GBR', NULL, 'Missile nucléaire britannique tiré à distance par les bombardiers V', 'British stand-off nuclear missile carried by the V bombers', 'nucleaire', 'Avro', 1963, 7711, 926, NULL, NULL, 'Commandé à Avro en 1955, le Blue Steel devait permettre aux bombardiers V britanniques de lancer leur charge thermonucléaire sans entrer dans la portée des missiles sol-air soviétiques. Propulsé par un moteur-fusée Stentor et guidé par inertie, il atteignait environ Mach 3 et portait à près de 900 km. Sa puissance était de 1,1 mégatonne. À son entrée en service, en 1963, les progrès des défenses avaient déjà réduit son avantage. Il est resté la principale arme de dissuasion britannique jusqu''à l''arrivée des sous-marins Polaris, et a été retiré en 1970.', 'Ordered from Avro in 1955, Blue Steel was meant to let Britain''s V bombers launch a thermonuclear warhead without coming within range of Soviet surface-to-air missiles. Powered by a Stentor rocket engine and inertially guided, it reached about Mach 3 and had a range of some 900 km. Its yield was 1.1 megatons. By the time it entered service in 1963, better defences had already eroded its advantage. It remained Britain''s main deterrent weapon until the Polaris submarines arrived, and was retired in 1970.', 'https://en.wikipedia.org/wiki/Blue_Steel_(missile)', '/assets/weapons/blue-steel.jpg?v=e77956ae', 'kitmasterbloke', 'CC BY 2.0', 'https://commons.wikimedia.org/wiki/File:Blue_Steel_missile_Scampton_110816.jpg', 1280, 436),
  ('Bombe nucléaire Mk 12', 'USA', 'Mk 12 nuclear bomb', 'Bombe nucléaire américaine légère, de 12 à 14 kilotonnes', 'American lightweight nuclear bomb, 12 to 14 kilotons', 'nucleaire', NULL, 1954, NULL, NULL, 559, NULL, 'La Mk 12 est une bombe nucléaire américaine allégée, construite à partir de 1954. Elle se distingue par sa taille : 56 cm de diamètre contre 76 pour la Mk 7 qui la précède, pour environ 500 à 540 kg et une puissance de 12 à 14 kilotonnes. Un avion embarqué léger comme le FJ-4 Fury pouvait ainsi l''emporter.

Par sécurité, sa matière nucléaire restait hors de la sphère d''implosion ; un mécanisme motorisé, commandé par l''équipage, l''y insérait en vol. Elle a été retirée en 1962.', 'The Mk 12 is a lightweight American nuclear bomb, built from 1954. It stands out for its size: 56 cm in diameter, against 76 for the earlier Mk 7, weighing roughly 500 to 540 kg with a yield of 12 to 14 kilotons. A light carrier aircraft such as the FJ-4 Fury could therefore carry it.

For safety, its nuclear material was kept outside the implosion sphere; a motor-driven mechanism, triggered by the crew, inserted it in flight. It was withdrawn in 1962.', 'https://en.wikipedia.org/wiki/Mark_12_nuclear_bomb', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Bombe nucléaire Mk 14', 'USA', 'Mk 14 nuclear bomb', 'Première bombe à hydrogène américaine à combustible solide', 'First deployed American hydrogen bomb using solid fuel', 'nucleaire', 'Los Alamos National Laboratory', 1954, 13132, NULL, NULL, NULL, 'La Mk 14 fut la première bombe à hydrogène à combustible solide mise en service. Arme stratégique expérimentale, elle répondait à l''urgence de disposer d''une bombe thermonucléaire larguable par avion au début de 1954. Cinq exemplaires seulement furent produits, car le matériau nécessaire était alors rare.

Un engin fut essayé en avril 1954 pendant la série Castle, avec une puissance de 6,9 mégatonnes. L''arme, très lourde, descendait sous parachute. Ses composants furent récupérés pour fabriquer des bombes Mk 17 avant la fin de 1956.', 'The Mk 14 was the first deployed hydrogen bomb to use solid fuel. An experimental strategic weapon, it met the urgent need for an air-droppable thermonuclear bomb in early 1954. Only five were produced, because the material required was scarce at the time.

A device was tested in April 1954 during the Castle series, yielding 6.9 megatons. The very heavy weapon descended by parachute. Its components were recycled into Mk 17 bombs before the end of 1956.', 'https://en.wikipedia.org/wiki/Mark_14_nuclear_bomb', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Bombe nucléaire Mk 15', 'USA', 'Mk 15 nuclear bomb', 'Première bombe thermonucléaire américaine relativement légère', 'First relatively lightweight American thermonuclear bomb', 'nucleaire', NULL, 1955, 3447, NULL, NULL, NULL, 'La Mark 15 est une bombe thermonucléaire américaine des années 1950, la première de ce type à être relativement légère pour les États-Unis, avec environ 3,4 tonnes. Environ 1 200 exemplaires furent produits de 1955 à 1957, en trois versions, et l''arme resta en service jusqu''en 1965.

Sa conception fut reprise pour l''ogive W39 et la bombe B39. En février 1958, une Mk 15 transportée par un B-47 fut perdue au large de l''île Tybee, en Géorgie, lors d''un vol d''entraînement.', 'The Mark 15 is an American thermonuclear bomb of the 1950s, the first of its kind built by the United States to be relatively light, at about 3.4 tonnes. About 1,200 were produced from 1955 to 1957, in three versions, and the weapon stayed in service until 1965.

Its design was carried over to the W39 warhead and B39 bomb. In February 1958 a Mk 15 carried by a B-47 was lost off Tybee Island, Georgia, during a training flight.', 'https://en.wikipedia.org/wiki/Mark_15_nuclear_bomb', '/assets/weapons/bombe-nucleaire-mk-15.jpg?v=51dbf2af', 'US Atomic Energy Commission', 'Public domain', 'https://commons.wikimedia.org/wiki/File:Mk15.jpg', 1115, 749),
  ('Bombe nucléaire Mk 17', 'USA', 'Mk 17 nuclear bomb', 'Première bombe à hydrogène américaine produite en série', 'First American mass-produced hydrogen bomb', 'nucleaire', 'Los Alamos National Laboratory', 1954, 19050, NULL, NULL, NULL, 'La Mk 17 est, avec la Mk 24, la première bombe à hydrogène produite en série par les États-Unis. Proposée par le laboratoire de Los Alamos, elle découle d''un engin essayé en 1954 lors de l''opération Castle et entre en service la même année.

Avec environ 19 tonnes et 15 mégatonnes, elle figure parmi les plus grosses armes nucléaires mises en service par les États-Unis, et seul le B-36 pouvait l''emporter. Un parachute laissait à l''avion le temps de s''éloigner. Environ 200 exemplaires ont été produits. En 1957, l''une d''elles tomba accidentellement près d''Albuquerque, sans réaction nucléaire. Le retrait s''acheva en août 1957.', 'The Mk 17 was, with the Mk 24, the first hydrogen bomb mass-produced by the United States. Proposed by Los Alamos laboratory, it derived from a device tested in 1954 during Operation Castle and entered service that year.

At about 19 tonnes and 15 megatons, it was among the largest nuclear weapons the United States ever put into service, and only the B-36 could carry it. A parachute gave the aircraft time to get away. About 200 were built. In 1957 one fell accidentally near Albuquerque, with no nuclear reaction. Withdrawal was completed in August 1957.', 'https://en.wikipedia.org/wiki/Mark_17_nuclear_bomb', '/assets/weapons/bombe-nucleaire-mk-17.jpg?v=e0a0be29', 'byteboy', 'CC BY 3.0', 'https://commons.wikimedia.org/wiki/File:Mk-17_Theronuclear_Bomb,_National_Museum_of_Nuclear_Science_%26_History.JPG', 1280, 655),
  ('Bombe nucléaire Mk 18', 'USA', 'Mk 18 nuclear bomb', 'Bombe atomique américaine à fission de forte puissance', 'High-yield American fission bomb', 'nucleaire', NULL, 1953, NULL, NULL, NULL, NULL, 'La Mk 18, surnommée SOB pour Super Oralloy Bomb, est la bombe à fission la plus puissante produite par les États-Unis, avec 500 kilotonnes prévues. Le physicien Ted Taylor en dirigea la conception. Elle fut essayée avec succès à pleine puissance le 16 novembre 1952, à Eniwetok, dans le Pacifique.

Déployée à partir de mars 1953 et construite à 90 exemplaires, elle posait de sérieux problèmes de sûreté et dut recevoir un dispositif contre le déclenchement accidentel. Les armes thermonucléaires la rendirent vite inutile : en 1956, toutes furent converties en versions moins puissantes de la Mk 6.', 'The Mk 18, nicknamed SOB for Super Oralloy Bomb, was the most powerful fission bomb produced by the United States, with a design yield of 500 kilotons. The physicist Ted Taylor led its design. It was tested successfully at full yield on 16 November 1952 at Enewetak in the Pacific.

Deployed from March 1953, with 90 built, it raised serious safety problems and had to be given a device against accidental detonation. Thermonuclear weapons soon made it obsolete: in 1956 all were converted into lower-yield versions of the Mk 6.', 'https://en.wikipedia.org/wiki/Mark_18_nuclear_bomb', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Bombe nucléaire Mk 21', 'USA', 'Mk 21 nuclear bomb', 'Bombe thermonucléaire américaine des années 1950, larguée par bombardier lourd', 'American thermonuclear bomb of the 1950s, carried by heavy bombers', 'nucleaire', NULL, 1955, 7983, NULL, NULL, NULL, 'La Mk 21 est une bombe thermonucléaire à gravité issue du prototype essayé lors du tir Castle Bravo, en 1954. L''objectif était de réduire fortement la taille et le coût de la première génération d''armes de ce type : elle pesait moins de la moitié des Mk 17 et Mk 24 qu''elle remplaçait.

Un grand parachute freinait sa chute, pour une puissance annoncée de 18 à 19 mégatonnes jamais vérifiée par un essai. Produits de décembre 1955 à juillet 1956 à 275 exemplaires, les engins furent convertis à partir de 1957 en bombes Mk 36.', 'The Mk 21 was a thermonuclear gravity bomb derived from the prototype fired in the Castle Bravo test of 1954. The aim was to cut sharply the size and cost of the first generation of such weapons: it weighed less than half as much as the Mk 17 and Mk 24 it replaced.

A large parachute slowed its fall, and its claimed yield of 18 to 19 megatons was never verified by a test. Some 275 were built from December 1955 to July 1956, and from 1957 they were converted into Mk 36 bombs.', 'https://en.wikipedia.org/wiki/Mark_21_nuclear_bomb', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Bombe nucléaire Mk 24', 'USA', 'Mk 24 nuclear bomb', 'Bombe à hydrogène américaine, jumelle de la Mk 17', 'American hydrogen bomb, sister weapon of the Mk 17', 'nucleaire', 'Los Alamos National Laboratory', 1954, 19050, NULL, NULL, NULL, 'La Mk 24 est la jumelle de la Mk 17, avec laquelle elle forme la première série de bombes à hydrogène des États-Unis. Les deux modèles ne différaient que par la conception d''une partie de la charge. Essayée en 1954 lors de l''opération Castle, elle entre en service la même année.

Longue de plus de sept mètres et pesant environ 19 tonnes, elle ne pouvait être emportée que par le B-36. On en produisit 105 exemplaires. L''arrivée d''armes plus petites et plus légères, ainsi que le retrait prévu du B-36, conduisirent à la retirer dès octobre 1956.', 'The Mk 24 was the sister weapon of the Mk 17, and together they formed the first series of American hydrogen bombs. The two models differed only in the design of part of the charge. Tested in 1954 during Operation Castle, it entered service that year.

More than seven metres long and weighing about 19 tonnes, it could be carried only by the B-36. A total of 105 were built. The arrival of smaller, lighter weapons, together with the planned retirement of the B-36, led to its withdrawal as early as October 1956.', 'https://en.wikipedia.org/wiki/Mark_17_nuclear_bomb', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Bombe nucléaire Mk 36', 'USA', 'Mk 36 nuclear bomb', 'Lourde bombe thermonucléaire américaine des années 1950', 'Heavy American thermonuclear bomb of the 1950s', 'nucleaire', NULL, 1956, 7938, NULL, NULL, NULL, 'La Mk 36 est une bombe thermonucléaire lourde développée par les États-Unis dans les années 1950, perfectionnement de la Mk 21 issue de l''essai Castle Bravo de 1954. Produite à partir d''avril 1956, elle pesait près de 8 tonnes et sa puissance pouvait atteindre une dizaine de mégatonnes ou davantage selon la version. En comptant les Mk 21 converties, 920 exemplaires ont été fabriqués. Toutes les Mk 36 ont été retirées entre août 1961 et janvier 1962, remplacées par la B41, plus puissante.', 'The Mk 36 was a heavy thermonuclear bomb developed by the United States in the 1950s, a refinement of the Mk 21 that derived from the 1954 Castle Bravo test. In production from April 1956, it weighed nearly 8 tonnes, and its yield could reach around ten megatons or more depending on the version. Counting converted Mk 21s, 920 were built. All Mk 36 bombs were retired between August 1961 and January 1962, replaced by the more powerful B41.', 'https://en.wikipedia.org/wiki/Mark_36_nuclear_bomb', '/assets/weapons/bombe-nucleaire-mk-36.jpg?v=4d846b8c', 'Clemens Vasters from Viersen, Germany, Germany', 'CC BY 2.0', 'https://commons.wikimedia.org/wiki/File:B36_Thermonuclear_Bomb_(Casing)_(34750831650).jpg', 1280, 643),
  ('Bombe nucléaire Mk 39', 'USA', 'Mk 39 nuclear bomb', 'Bombe thermonucléaire américaine en service de 1957 à 1966', 'American thermonuclear bomb in service from 1957 to 1966', 'nucleaire', NULL, 1957, 3000, NULL, NULL, NULL, 'La Mk 39 est une bombe thermonucléaire américaine d''environ 3 tonnes et 3,8 mégatonnes, version améliorée de la Mk 15, première bombe thermonucléaire légère des États-Unis. Environ 700 exemplaires ont été produits entre 1957 et 1959, et une ogive dérivée a équipé des missiles.

Elle est surtout connue pour plusieurs accidents, dont celui de Goldsboro en 1961, lorsqu''un B-52 s''est disloqué en vol avec deux de ces bombes. Ces incidents ont conduit à renforcer les dispositifs de sécurité. Son retrait s''est achevé en 1966.', 'The Mk 39 was an American thermonuclear bomb of about 3 tonnes and 3.8 megatons, an improved version of the Mk 15, the first lightweight American thermonuclear bomb. About 700 were produced between 1957 and 1959, and a derived warhead equipped missiles.

It is best known for several accidents, including the 1961 Goldsboro crash, when a B-52 broke up in flight with two of these bombs aboard. Such incidents led to stronger safety devices. Its retirement was completed in 1966.', 'https://en.wikipedia.org/wiki/Mark_39_nuclear_bomb', '/assets/weapons/bombe-nucleaire-mk-39.jpg?v=614f0b31', 'Clemens Vasters from Viersen, Germany', 'CC BY 2.0', 'https://commons.wikimedia.org/wiki/File:Mk_39_Nuclear_Bomb_(6693465613)_(2).jpg', 1280, 869),
  ('Bombe nucléaire Mk 4', 'USA', NULL, 'Première arme nucléaire américaine produite en série', 'First American nuclear weapon to be mass-produced', 'nucleaire', 'Los Alamos', 1949, 4900, NULL, NULL, NULL, 'La Mark 4 dérive de la Mark 3, la bombe « Fat Man » larguée sur Nagasaki. Celle-ci demandait un montage à la main par des techniciens très qualifiés ; la division Z de Los Alamos chercha à en faire une munition utilisable en pratique, plus facile à assembler et à surveiller en soute.

Elle entre en stock en mars 1949 et reste en service jusqu''en 1953. Environ 550 exemplaires sont produits, ce qui en fait la première arme nucléaire fabriquée en série. Son cœur fissile pouvait être conservé à part jusqu''au moment du largage, par mesure de sécurité. La Mark 6 lui succède.', 'The Mark 4 was derived from the Mark 3, the "Fat Man" bomb dropped on Nagasaki. That weapon had to be assembled by hand by highly trained technicians; Los Alamos''s Z Division set out to turn it into a practical piece of ordnance, easier to assemble and to monitor in the bomb bay.

It entered the stockpile in March 1949 and remained until 1953. About 550 were produced, making it the first mass-produced nuclear weapon. As a safety measure, its fissile core could be kept separate until shortly before release. The Mark 6 succeeded it.', 'https://en.wikipedia.org/wiki/Mark_4_nuclear_bomb', '/assets/weapons/bombe-nucleaire-mk-4.jpg?v=384cad77', 'Dennis G. Jarvis', 'CC BY-SA 2.0', 'https://commons.wikimedia.org/wiki/File:DSC01337_-_MK-4_Atomic_Bomb_(44662781022).jpg', 1280, 853),
  ('Bombe nucléaire Mk 5', 'USA', 'Mk 5 nuclear bomb', 'Bombe nucléaire à fission américaine du début des années 1950', 'American fission bomb of the early 1950s', 'nucleaire', NULL, 1952, 1372, NULL, NULL, NULL, 'La Mk 5 est une bombe nucléaire à fission conçue aux États-Unis au début des années 1950, avec une tête apparentée, la W5. Elle fut la première arme nucléaire américaine de série nettement plus compacte que la bombe Fat Man de 1945, ce qui la rendait emportable par davantage d''avions. Plusieurs puissances ont existé, de 6 à 120 kilotonnes.

Restée en service de 1952 à 1963, elle fut produite à 140 exemplaires, dont environ 72 mis à la disposition des bombardiers de la Royal Air Force sous contrôle américain. Elle a aussi servi d''amorce à Ivy Mike, premier essai thermonucléaire de l''histoire.', 'The Mk 5 is a fission bomb designed in the United States in the early 1950s, with a related warhead, the W5. It was the first American production nuclear weapon significantly smaller than the 1945 Fat Man bomb, which let more aircraft carry it. Several yields existed, from 6 to 120 kilotons.

It served from 1952 to 1963, and 140 were built, about 72 of them made available to Royal Air Force bombers under American control. It was also used as the trigger of Ivy Mike, the first thermonuclear test in history.', 'https://en.wikipedia.org/wiki/Mark_5_nuclear_bomb', '/assets/weapons/bombe-nucleaire-mk-5.jpg?v=e2f36022', 'USDE', 'Public domain', 'https://commons.wikimedia.org/wiki/File:Mark5NuclearBomb.jpg', 1280, 480),
  ('Bombe nucléaire Mk 6', 'USA', NULL, 'Bombe atomique américaine dérivée de la bombe de Nagasaki', 'American atomic bomb derived from the Nagasaki bomb design', 'nucleaire', NULL, 1951, 3450, NULL, NULL, NULL, 'La Mk 6 est une bombe atomique américaine à fission, évolution de la Mk 4, elle-même issue de la Mk 3 « Fat Man » larguée sur Nagasaki. Elle garde les dimensions de la Mk 4 mais pèse environ 25 % de moins. Plusieurs versions ont offert des puissances allant de 18 à 160 kilotonnes.

Produite de 1951 à 1955 à environ 1 100 exemplaires, toutes versions confondues, elle appartient à la première génération d''armes nucléaires fabriquées en série au début de la guerre froide. Elle est restée en service jusqu''en 1962.', 'The Mark 6 was an American fission bomb developed from the Mark 4, itself derived from the Mark 3 Fat Man dropped on Nagasaki. It kept the dimensions of the Mark 4 but was about 25% lighter. Its versions offered yields from 18 to 160 kilotons.

About 1,100 of all models were produced between 1951 and 1955, making it part of the first generation of nuclear weapons built in quantity at the start of the Cold War. It remained in service until 1962.', 'https://en.wikipedia.org/wiki/Mark_6_nuclear_bomb', '/assets/weapons/bombe-nucleaire-mk-6.jpg?v=cdd71929', 'Wilson44691', 'CC0', 'https://commons.wikimedia.org/wiki/File:Mark_VI_USAFM.jpg', 1280, 883),
  ('Bombe nucléaire Mk 7', 'USA', 'Mk 7 nuclear bomb', 'Première bombe nucléaire tactique américaine', 'First American tactical nuclear bomb', 'nucleaire', NULL, 1952, 726, NULL, NULL, NULL, 'La Mk 7, surnommée Thor, est la première bombe nucléaire tactique adoptée par les forces américaines, en service de 1952 à la fin des années 1960. Assez fine et légère pour passer sous un chasseur-bombardier, avec une dérive escamotable pour la garde au sol, elle étend l''arme atomique bien au-delà des grands bombardiers. Sa puissance pouvait être choisie entre 8 et 61 kilotonnes.

Elle est aussi la première larguée en bombardement à la ressource, manœuvre qui laisse à l''avion le temps de s''éloigner. La Royal Air Force l''a emportée sur ses Canberra en Allemagne, sous accord avec les États-Unis.', 'The Mk 7, nicknamed Thor, was the first tactical nuclear bomb adopted by the US armed forces, serving from 1952 to the late 1960s. Slim and light enough to fit under a fighter-bomber, with a retractable fin for ground clearance, it spread the atomic weapon well beyond large bombers. Its yield could be chosen between 8 and 61 kilotons.

It was also the first weapon delivered by toss bombing, a manoeuvre that gives the aircraft time to get away. The Royal Air Force carried it on its Canberras in Germany under an agreement with the United States.', 'https://en.wikipedia.org/wiki/Mark_7_nuclear_bomb', '/assets/weapons/bombe-nucleaire-mk-7.jpg?v=8111709f', 'Original uploader was Chairboy at en.wikipedia', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Mark_7_nuclear_bomb_at_USAF_Museum.jpg', 1280, 869),
  ('Bombe nucléaire Mk 8', 'USA', 'Mk 8 nuclear bomb', 'Bombe atomique américaine pénétrante du début de la guerre froide', 'American earth-penetrating atomic bomb of the early Cold War', 'nucleaire', 'Los Alamos', 1952, 1465, NULL, NULL, NULL, 'La Mark 8 est une bombe nucléaire américaine conçue à la fin des années 1940 et au début des années 1950. C''était l''une des premières bombes capables de s''enfoncer dans le sol avant d''exploser, pour atteindre des objectifs enterrés ou protégés par du béton.

En service de 1952 à 1957, elle ne fut produite qu''à 40 exemplaires, en deux versions : l''une à nez arrondi pour l''emport en soute, l''autre à nez profilé pour l''emport externe. La puissance annoncée était de 25 à 30 kilotonnes. Elle fut remplacée par la Mark 11, version améliorée.', 'The Mark 8 was an American nuclear bomb designed in the late 1940s and early 1950s. It was one of the first bombs able to bury itself in the ground before exploding, to reach targets that were underground or protected by concrete.

In service from 1952 to 1957, only 40 were produced, in two versions: a blunt-nosed one for internal carriage and one with a streamlined nose for external carriage. Its stated yield was 25 to 30 kilotons. It was succeeded by the improved Mark 11.', 'https://en.wikipedia.org/wiki/Mark_8_nuclear_bomb', '/assets/weapons/bombe-nucleaire-mk-8.jpg?v=abee02e8', NULL, 'Public domain', 'https://commons.wikimedia.org/wiki/File:Mk8-pic2.jpg', 744, 595),
  ('Bombe nucléaire Mk 90', 'USA', 'Mk 90 nuclear bomb', 'Grenade sous-marine nucléaire américaine larguée par avion', 'American air-dropped nuclear depth charge', 'nucleaire', NULL, NULL, 564, NULL, NULL, NULL, 'La Mk 90, surnommée Betty, était une grenade sous-marine nucléaire mise au point par les États-Unis en 1952 pour la lutte contre les sous-marins. Elle emportait une ogive d''environ 32 kilotonnes. Un essai sous-marin eut lieu en 1955, lors de l''opération Wigwam. Environ 225 exemplaires furent produits, tous retirés en 1960.

En septembre 1959, un hydravion P5M-2 Marlin contraint d''amerrir dans le Pacifique perdit une enveloppe de Mk 90, jamais retrouvée. Elle ne contenait pas d''ogive active et les dix membres d''équipage furent secourus.', 'The Mk 90, nicknamed Betty, was a nuclear depth charge developed by the United States in 1952 for anti-submarine warfare. It carried a warhead of about 32 kilotons. An underwater test took place in 1955 during Operation Wigwam. About 225 were produced, all withdrawn by 1960.

In September 1959 a P5M-2 Marlin flying boat forced to ditch in the Pacific lost a Mk 90 casing, which was never recovered. It held no active warhead, and the ten crew members were rescued.', 'https://en.wikipedia.org/wiki/Mark_90_nuclear_bomb', '/assets/weapons/bombe-nucleaire-mk-90.jpg?v=11e6e794', 'Gcal1971', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:2020_Betty_Bomb.jpg', 1280, 576),
  ('Bombe nucléaire Mk 91', 'USA', 'Mk 91 nuclear bomb', 'Bombe nucléaire perforante de l''US Navy', 'US Navy earth-penetrating nuclear bomb', 'nucleaire', NULL, 1956, 1590, NULL, NULL, NULL, 'La Mk 91 est le nom donné par l''US Navy à la bombe nucléaire Mark 11. Elle était conçue pour s''enfoncer dans le sol avant d''exploser, afin d''atteindre des objectifs enterrés ou protégés. Elle reposait sur le principe dit du canon.

Version améliorée de la Mark 8, qu''elle remplaça un pour un, elle fut produite à une quarantaine d''exemplaires et conservée en stock de 1956 à 1960.', 'Mk 91 was the US Navy name for the Mark 11 nuclear bomb. It was designed to bury itself in the ground before exploding, in order to reach buried or hardened targets. It relied on the gun-type principle.

An improved version of the Mark 8, which it replaced one for one, it was built in about forty examples and stockpiled from 1956 to 1960.', 'https://en.wikipedia.org/wiki/Mark_11_nuclear_bomb
https://designation-systems.net/usmilav/nuke.html', '/assets/weapons/bombe-nucleaire-mk-91.jpg?v=8206898a', NULL, 'Public domain', 'https://commons.wikimedia.org/wiki/File:Mk11_mark-91-pic1.jpg', 760, 451),
  ('JL-1', 'CHN', NULL, 'Missile balistique chinois à capacité nucléaire lancé par bombardier', 'Chinese nuclear-capable air-launched ballistic missile', 'nucleaire', NULL, NULL, NULL, 8000, NULL, NULL, 'Le JL-1, pour Jinglei-1, est un missile balistique à capacité nucléaire lancé par avion, que la Chine a montré au défilé du 3 septembre 2025 à Pékin. Il est associé au bombardier H-6N, ravitaillable en vol, et constitue la composante aérienne de la nouvelle triade nucléaire chinoise. Les médias d''État lui attribueraient une portée d''environ 8 000 km, un chiffre non vérifié. Il ne faut pas le confondre avec l''ancien missile JL-1 lancé par sous-marin.', 'The JL-1, short for Jinglei-1, is a nuclear-capable air-launched ballistic missile that China showed at its 3 September 2025 parade in Beijing. It is associated with the H-6N bomber, which can be refuelled in flight, and forms the air leg of China''s new nuclear triad. State media reportedly credit it with a range of about 8,000 km, an unverified figure. It should not be confused with the retired JL-1 submarine-launched missile.', 'https://www.twz.com/air/chinas-jl-1-air-launched-ballistic-missiles-official-debut-is-a-big-deal', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Kuangbiao-1', 'CHN', NULL, 'Première bombe nucléaire tactique chinoise pour avion de combat', 'China''s first tactical nuclear bomb for a combat jet', 'nucleaire', 'Neuvième Institut', NULL, 1000, NULL, NULL, NULL, 'La Kuangbiao-1, « ouragan », est une bombe nucléaire tactique chinoise. Elle naît des tensions de la crise frontalière de 1969 avec l''Union soviétique, qui avait massé des milliers de chars face à la Chine, et vise à détruire des colonnes blindées.

Plus compacte que les armes chinoises précédentes, elle pèse environ 1 000 kg et peut être emportée par le Q-5, avion supersonique, à demi encastrée sous le fuselage. Elle est essayée le 7 janvier 1972 à Lop Nor, après une première tentative manquée qui obligea le pilote à revenir avec la bombe et provoqua la mise à l''abri de la base.', 'The Kuangbiao-1, meaning "hurricane", is a Chinese tactical nuclear bomb. It arose from the 1969 border crisis with the Soviet Union, which had massed thousands of tanks facing China, and was intended to destroy armoured columns.

More compact than earlier Chinese weapons, it weighs about 1,000 kg and could be carried by the supersonic Q-5, half recessed under the fuselage. It was tested on 7 January 1972 at Lop Nur, after a first attempt failed, forcing the pilot to land with the bomb while the base took shelter.', 'https://en.wikipedia.org/wiki/Kuangbiao-1', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Little Boy', 'USA', NULL, 'Bombe atomique américaine larguée sur Hiroshima en 1945', 'American atomic bomb dropped on Hiroshima in 1945', 'nucleaire', 'Laboratoire de Los Alamos', 1945, 4400, NULL, NULL, NULL, 'Little Boy est la bombe à uranium mise au point à Los Alamos dans le cadre du projet Manhattan. Le 6 août 1945, le B-29 Enola Gay la largue sur Hiroshima : c''est la première arme nucléaire employée à la guerre. Sa puissance, d''environ 15 kilotonnes, provoque une destruction et des pertes humaines massives dans la ville. Jugé presque certain de fonctionner, son principe n''avait pas été essayé auparavant, contrairement à celui de la bombe de Nagasaki. Après la guerre, au moins cinq autres exemplaires furent assemblés, avant le retrait du type en novembre 1950.', 'Little Boy was the uranium bomb developed at Los Alamos under the Manhattan Project. On 6 August 1945 the B-29 Enola Gay dropped it on Hiroshima, making it the first nuclear weapon used in war. With a yield of about 15 kilotons, it caused massive destruction and loss of life in the city. Judged almost certain to work, its design had not been tested beforehand, unlike that of the Nagasaki bomb. After the war at least five more were assembled before the type was retired in November 1950.', 'https://en.wikipedia.org/wiki/Little_Boy', '/assets/weapons/little-boy.jpg?v=8e838276', 'US Atomic Energy Commission (now US Department of Energy)', 'Public domain', 'https://commons.wikimedia.org/wiki/File:Little_Boy_bomb.jpg', 1280, 711),
  ('Mk 101 Lulu', 'USA', NULL, 'Charge de profondeur nucléaire américaine larguée d''avion', 'American air-dropped nuclear depth charge', 'nucleaire', 'Los Alamos', 1958, 544, NULL, NULL, NULL, 'La Mk 101 Lulu est une charge de profondeur nucléaire larguée d''avion, mise au point dans les années 1950 par la marine américaine et la commission de l''énergie atomique pour la lutte contre les sous-marins. Sa puissance était d''environ 11 kilotonnes. Environ 2 000 exemplaires ont été produits de 1958 à 1962.

En service de 1958 à 1971, elle fut aussi stockée chez des alliés de l''OTAN, sous garde américaine, à l''usage de leurs avions de patrouille maritime, britanniques et néerlandais notamment. La bombe polyvalente B57 la remplaça à partir du milieu des années 1960. Aucune arme de ce type n''a servi au combat.', 'The Mk 101 Lulu was an air-dropped nuclear depth charge developed in the 1950s by the US Navy and the Atomic Energy Commission for anti-submarine warfare. Its yield was about 11 kilotons. Around 2,000 were produced from 1958 to 1962.

In service from 1958 to 1971, it was also stockpiled with NATO allies, under American guard, for use by their maritime patrol aircraft, notably British and Dutch ones. The multipurpose B57 bomb began replacing it in the mid-1960s. No weapon of this kind was ever used in combat.', 'https://en.wikipedia.org/wiki/Mk_101_Lulu', '/assets/weapons/mk-101-lulu.jpg?v=429a0d3f', NULL, 'Public domain', 'https://commons.wikimedia.org/wiki/File:Mk_101_Lulu_nuclear_depth_charge_on_a_AD_Skyraider_(USN_1052478).jpg', 1280, 604),
  ('RDS-1', 'RUS', NULL, 'Première bombe nucléaire soviétique, testée en 1949', 'First Soviet nuclear bomb, tested in 1949', 'nucleaire', NULL, NULL, NULL, NULL, NULL, NULL, 'La RDS-1 est la première arme nucléaire soviétique. Son essai à Semipalatinsk, le 29 août 1949, avec une puissance de 22 kilotonnes, mit fin au monopole américain et précipita la course à la bombe à hydrogène.

Conçue à partir de 1946, elle s''inspirait largement de la bombe américaine Fat Man, connue grâce à l''espionnage. Les Occidentaux l''appelèrent Joe-1. Le même nom désigne la bombe aérienne de série qui en fut tirée, dont 29 exemplaires étaient en stock en 1951.', 'The RDS-1 was the first Soviet nuclear weapon. Its test at Semipalatinsk on 29 August 1949, with a yield of 22 kilotons, ended the American monopoly and spurred the race to the hydrogen bomb.

Designed from 1946, it drew heavily on the American Fat Man bomb, known through espionage. The West called it Joe-1. The same name covers the production air-dropped bomb derived from it, of which 29 were stockpiled by 1951.', 'https://en.wikipedia.org/wiki/RDS-1', '/assets/weapons/rds-1.jpg?v=59c9078b', 'MBH', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Rosatom_exhibition_on_VDNKh_15.jpg', 1280, 777),
  ('RDS-3', 'RUS', NULL, 'Bombe atomique soviétique, première arme nucléaire du pays produite en série', 'Soviet atomic bomb, basis of the country''s first mass-produced nuclear weapon', 'nucleaire', NULL, 1953, NULL, NULL, NULL, NULL, 'La RDS-3, appelée Marya par les militaires, est la troisième bombe atomique mise au point par l''Union soviétique, après les RDS-1 et RDS-2. Le 18 octobre 1951, elle est larguée par un bombardier Tu-4 : c''est le premier essai soviétique d''un engin nucléaire lâché depuis un avion, que l''Occident désigne sous le nom de Joe-3.

L''explosion, à environ 400 mètres d''altitude, atteint 41,2 kilotonnes. La version modernisée RDS-3T devient la première arme nucléaire soviétique produite en série et est affectée en 1953 à l''aviation à long rayon d''action.', 'The RDS-3, called Marya by the military, was the third atomic bomb developed by the Soviet Union, after the RDS-1 and RDS-2. On 18 October 1951 it was dropped by a Tu-4 bomber: this was the first Soviet test of a nuclear device released from an aircraft, known in the West as Joe-3.

The explosion, at about 400 metres, reached 41.2 kilotons. The modernised RDS-3T became the first Soviet nuclear weapon produced in series and was assigned to Long Range Aviation in 1953.', 'https://en.wikipedia.org/wiki/RDS-3', NULL, NULL, NULL, NULL, NULL, NULL),
  ('RDS-5', 'RUS', NULL, 'Bombe atomique soviétique essayée en 1953', 'Soviet atomic bomb tested in 1953', 'nucleaire', NULL, NULL, NULL, NULL, NULL, NULL, 'La RDS-5 est une bombe atomique soviétique, déclinée en deux versions. Elles ont été essayées lors d''une série de trois tirs, les 3, 8 et 10 septembre 1953, sur le polygone de Semipalatinsk.

Les puissances obtenues sont restées modestes : le premier tir aurait dégagé 5,8 kilotonnes, au lieu des 9,2 attendues, et le deuxième 1,6 kilotonne. La source disponible ne dit rien de sa carrière opérationnelle.', 'The RDS-5 was a Soviet atomic bomb made in two versions. They were tested in a series of three shots on 3, 8 and 10 September 1953 at the Semipalatinsk test site.

The yields were modest: the first shot is thought to have released 5.8 kilotons rather than the expected 9.2, and the second 1.6 kilotons. The available source says nothing about its operational career.', 'https://en.wikipedia.org/wiki/RDS-5', NULL, NULL, NULL, NULL, NULL, NULL),
  ('RN-24', 'RUS', NULL, 'Bombe nucléaire tactique soviétique', 'Soviet tactical nuclear bomb', 'nucleaire', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('RN-28', 'RUS', NULL, 'Bombe nucléaire tactique soviétique à chute libre', 'Soviet free-fall tactical nuclear bomb', 'nucleaire', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('RN-40', 'RUS', NULL, 'Bombe nucléaire tactique soviétique à chute libre', 'Soviet tactical nuclear gravity bomb', 'nucleaire', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Red Beard', 'GBR', NULL, 'Première bombe nucléaire tactique britannique', 'First British tactical nuclear bomb', 'nucleaire', NULL, 1961, 794, NULL, NULL, NULL, 'Red Beard fut la première arme nucléaire tactique britannique. Essayée en 1956 lors de l''opération Buffalo, elle a armé les Canberra et les bombardiers V de la RAF ainsi que les Buccaneer, Sea Vixen et Scimitar de la Royal Navy.

Déclinée en deux versions d''environ 15 et 25 kilotonnes, elle pesait près de 800 kg et fut stockée notamment à Chypre et à Singapour. En service à partir du début des années 1960, elle a été remplacée au début de la décennie suivante par la WE.177, nettement plus légère.', 'Red Beard was the first British tactical nuclear weapon. Tested in 1956 during Operation Buffalo, it armed the RAF''s Canberras and V bombers as well as the Royal Navy''s Buccaneers, Sea Vixens and Scimitars.

Produced in two versions of about 15 and 25 kilotons, it weighed close to 800 kg and was stored notably in Cyprus and Singapore. In service from the early 1960s, it was replaced at the start of the following decade by the WE.177, a much lighter weapon.', 'https://en.wikipedia.org/wiki/Red_Beard_(nuclear_weapon)
https://en.wikipedia.org/wiki/WE.177', '/assets/weapons/red-beard.jpg?v=dd8a25f0', 'Hugh Llewelyn from Keynsham, UK', 'CC BY-SA 2.0', 'https://commons.wikimedia.org/wiki/File:Blue_Danube_Atomic_Bomb_(50111819166).jpg', 1280, 386),
  ('SK-1', 'RUS', NULL, 'Grenade nucléaire anti-sous-marine soviétique pour hydravion', 'Soviet nuclear depth bomb for flying boats', 'nucleaire', NULL, 1964, 1600, NULL, NULL, NULL, 'La SK-1, aussi désignée 5F48 et surnommée Skalp, est une bombe nucléaire anti-sous-marine soviétique, sans guidage et freinée par parachute. Larguée d''un avion, elle devait exploser sous l''eau, entre 200 et 400 mètres de profondeur.

Le besoin est formulé en 1960 et des exemplaires passent les essais en usine en 1961. Adoptée en 1964, cette bombe d''environ 1 600 kg avait pour porteur une version particulière de l''hydravion Beriev Be-12, le Be-12SK, qui n''en emportait qu''une.', 'The SK-1, also designated 5F48 and nicknamed Skalp, is a Soviet nuclear anti-submarine bomb, unguided and slowed by parachute. Dropped from an aircraft, it was meant to explode under water, at a depth of 200 to 400 metres.

The requirement was set in 1960 and sample bombs underwent factory tests in 1961. Adopted in 1964, the bomb of about 1,600 kg was carried by a special version of the Beriev Be-12 flying boat, the Be-12SK, which could take only one.', 'https://en.topwar.ru/164908-jadernye-glubinnyj-bomby-holodnoj-vojny.html
https://ru.wikipedia.org/wiki/%D0%91%D0%B5-12
https://www.redstar.gr/en/russian-aerial-means/aircraft/beriev/be-12sk-chaika-anti-submarine-aircraft.html', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Violet Club', 'GBR', NULL, 'Première bombe britannique de forte puissance, solution d''attente', 'First British high-yield bomb, an interim solution', 'nucleaire', 'Atomic Weapons Research Establishment', NULL, 4082, NULL, NULL, NULL, 'Violet Club est la première arme britannique de forte puissance mise en service, conçue en urgence en attendant une véritable bombe thermonucléaire. C''est une bombe à fission, logée dans une enveloppe dérivée de la Blue Danube. Elle n''a jamais été essayée sous sa forme complète, et sa puissance réelle a été revue à la baisse.

Jugée très peu satisfaisante pour la sécurité et lourde à entretenir, elle n''est produite qu''à cinq exemplaires, réservés aux Vulcan. Tous sont retirés en 1960 et leurs têtes transférées dans la Yellow Sun Mk.1.', 'Violet Club was the first British high-yield weapon to enter service, rushed through while a true thermonuclear bomb was still awaited. It was a fission bomb in a casing derived from that of Blue Danube. It was never tested in its complete form, and estimates of its yield were later revised downwards.

Considered very unsatisfactory on safety grounds and burdensome to maintain, only five were produced, for the Vulcan. All were withdrawn by 1960 and their warheads transferred to the Yellow Sun Mk.1.', 'https://en.wikipedia.org/wiki/Violet_Club', NULL, NULL, NULL, NULL, NULL, NULL),
  ('WE.177', 'GBR', NULL, 'Bombe nucléaire britannique à chute libre, en trois versions', 'British nuclear gravity bomb built in three versions', 'nucleaire', 'Atomic Weapons Research Establishment', 1966, 272, NULL, NULL, NULL, 'La WE.177 a été la principale bombe nucléaire aéroportée du Royaume-Uni de la fin des années 1960 aux années 1990. Conçue par le centre d''Aldermaston, elle a existé en trois versions : la A, petite, d''environ 0,5 ou 10 kilotonnes, utilisable aussi contre les sous-marins, et les B et C, plus lourdes, de 450 et environ 200 kilotonnes. Des parachutes permettaient un largage à très basse altitude.

La version B entra la première en service en 1966. La marine retira les siennes en 1992 et la Royal Air Force en 1998. Aucune n''a été employée au combat.', 'The WE.177 was Britain''s main air-dropped nuclear weapon from the late 1960s into the 1990s. Designed at Aldermaston, it existed in three versions: the small A model, of about 0.5 or 10 kilotons, which could also be used against submarines, and the heavier B and C models, of 450 and about 200 kilotons. Parachutes allowed release at very low level.

The B version entered service first, in 1966. The Royal Navy retired its weapons in 1992 and the Royal Air Force in 1998. None was used in combat.', 'https://en.wikipedia.org/wiki/WE.177', '/assets/weapons/we-177.jpg?v=ec371448', 'user:geni', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:We177_science_museum.jpg', 1280, 378),
  ('Yellow Sun', 'GBR', NULL, 'Première arme stratégique britannique de forte puissance en service', 'First British high-yield strategic weapon to enter operational service', 'nucleaire', NULL, 1959, 3289, NULL, NULL, NULL, 'Yellow Sun désigne l''enveloppe de la première arme nucléaire stratégique britannique de forte puissance, destinée aux bombardiers V. La version Mk 1, en service à partir de 1959, remplaça la massive Blue Danube ; la Mk 2, à partir de 1961, reçut une ogive thermonucléaire d''origine américaine.

Son nez plat la distinguait : il freinait la chute sans parachute, laissant au bombardier le temps de s''éloigner, et facilitait la mesure barométrique de l''altitude. Elle a été progressivement remplacée par la WE.177 à partir de 1966.', 'Yellow Sun was the casing of Britain''s first high-yield strategic nuclear weapon, intended for the V bombers. The Mk 1 version, in service from 1959, replaced the massive Blue Danube; the Mk 2, from 1961, received a thermonuclear warhead of American origin.

Its flat nose set it apart: it slowed the fall without a parachute, giving the bomber time to get away, and made barometric height sensing easier. It was gradually replaced by the WE.177 from 1966.', 'https://en.wikipedia.org/wiki/Yellow_Sun_(nuclear_weapon)', '/assets/weapons/yellow-sun.jpg?v=73fe7319', 'Michael Garlick', 'CC BY-SA 2.0', 'https://commons.wikimedia.org/wiki/File:Cosford,_Royal_Air_Force_Museum,_Yellow_Sun_thermonuclear_weapon_1_-_geograph.org.uk_-_5765851.jpg', 1280, 444),
  ('APKWS II', 'USA', NULL, 'Kit de guidage laser pour roquettes Hydra 70', 'Laser guidance kit for Hydra 70 rockets', 'roquette', 'BAE Systems', 2012, 15, NULL, 70, NULL, 'L''APKWS II transforme la roquette non guidée Hydra 70 en arme de précision : une section de guidage s''insère entre le moteur et la charge, avec des capteurs laser placés sur le bord d''attaque des gouvernes. La cible doit être illuminée par un désignateur. L''ensemble comble l''écart entre la roquette ordinaire et le missile Hellfire, pour un coût et un poids bien moindres.

Opérationnel en 2012 avec les Marines en Afghanistan, il sert aussi désormais contre les drones : des F-16 ont abattu des engins houthis au-dessus de la mer Rouge.', 'APKWS II turns the unguided Hydra 70 rocket into a precision weapon: a guidance section fits between the motor and the warhead, with laser sensors set in the leading edges of its control fins. The target has to be lit by a designator. It fills the gap between a plain rocket and the Hellfire missile, at far lower cost and weight.

Fielded in 2012 with the Marines in Afghanistan, it is now also used against drones: F-16s have shot down Houthi craft over the Red Sea.', 'https://en.wikipedia.org/wiki/Advanced_Precision_Kill_Weapon_System', '/assets/weapons/apkws-ii.jpg?v=384bc747', 'Rhk111', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:2024-06-13_APKWS_II_FSMU.jpg', 1280, 578),
  ('ARM-657 Mamboretá', 'ARG', NULL, 'Lance-roquettes argentin de six roquettes de 57 mm', 'Argentine pod holding six 57 mm rockets', 'roquette', 'Fabricaciones Militares', NULL, NULL, NULL, 57, NULL, 'L''ARM-657 Mamboretá est un panier lance-roquettes de conception argentine, dû à Fabricaciones Militares et à l''institut de recherche CITEDEF. Chaque conteneur loge six roquettes Áspid de 57 mm, dont la tête peut être changée selon la cible, pour l''appui des troupes et la lutte contre la guérilla. Il pèse 52 kg.

Il en existe deux variantes, avec ou sans intervallomètre, le dispositif qui espace les tirs d''une salve. Il équipe des avions et des hélicoptères argentins, dont le Pucará et le Pampa.', 'The ARM-657 Mamboretá is an Argentine rocket pod designed by Fabricaciones Militares and the CITEDEF research institute. Each pod holds six 57 mm Áspid rockets, whose warhead can be swapped to suit the target, for close air support and counter-insurgency work. It weighs 52 kg.

There are two variants, with or without an intervalometer, the device that spaces out the shots of a salvo. It equips Argentine aircraft and helicopters, including the Pucará and the Pampa.', 'https://en.wikipedia.org/wiki/ARM-657_Mamboret%C3%A1', '/assets/weapons/arm-657-mamboreta.jpg?v=e6943b61', 'DontBlameMe13', 'CC0', 'https://commons.wikimedia.org/wiki/File:ARM-657_Mamboret%C3%A1.jpg', 728, 486),
  ('BRM-1', 'CHN', NULL, 'Roquette guidée chinoise de 90 mm, emportée notamment par des drones', 'Chinese 90 mm guided rocket, carried notably by drones', 'roquette', NULL, NULL, NULL, NULL, 90, NULL, 'La BRM-1, aussi désignée FS90A ou Fire Snake 90A, est une roquette guidée chinoise de 90 mm. Elle associe une navigation inertielle à un guidage laser semi-actif en fin de course : la roquette se dirige vers la lumière d''un faisceau pointé sur la cible.

Elle succède à la roquette Tianjian 90, montrée au salon de Zhuhai en 2012, et donne aux drones armés une arme de précision légère. Au salon de 2014, elle figurait parmi les armements présentés avec le drone Wing Loong I.', 'The BRM-1, also designated FS90A or Fire Snake 90A, is a Chinese 90 mm guided rocket. It combines inertial navigation with semi-active laser guidance in the final phase: the rocket steers toward the light of a beam aimed at the target.

It follows the Tianjian 90 rocket, shown at the Zhuhai air show in 2012, and gives armed drones a light precision weapon. At the 2014 show it was among the weapons displayed with the Wing Loong I drone.', 'https://en.wikipedia.org/wiki/Fire_snake_(rocket)
https://www.popsci.com/missiles-zhuhai-china-displays-new-strike-arsenal/
https://www.armyrecognition.com/archives/archives-land-defense/land-defense-2014/wing-loong-i-airshow-china-2014-press-release-21-november-2014-uk', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Bofors 135 mm', 'SWE', NULL, 'Roquette air-sol suédoise de 135 mm conçue pour le Viggen', 'Swedish 135 mm air-to-ground rocket designed for the Viggen', 'roquette', 'Bofors', NULL, NULL, NULL, 135, NULL, 'La roquette Bofors de 135 mm, désignée m/70 en Suède, est une arme non guidée destinée à l''attaque au sol. Le fabricant suédois Bofors l''a mise au point pour le Saab AJ 37 Viggen.

Son calibre est nettement supérieur à celui des roquettes occidentales courantes de 68 ou 70 mm. Le système a aussi été installé avec succès sur d''autres avions, notamment le F-4, l''A-4, l''A-7 et le Hawker Hunter.', 'The Bofors 135 mm rocket, designated m/70 in Sweden, is an unguided weapon for ground attack. The Swedish manufacturer Bofors developed it for the Saab AJ 37 Viggen.

Its calibre is considerably larger than that of the common Western 68 or 70 mm rockets. The system has also been fitted successfully to other aircraft, including the F-4, the A-4, the A-7 and the Hawker Hunter.', 'https://www.forecastinternational.com/archive/disp_old_pdf.cfm?ARC_ID=373', NULL, NULL, NULL, NULL, NULL, NULL),
  ('CRV7', 'CAN', NULL, 'Roquette air-sol canadienne de 70 mm à empennage repliable', 'Canadian 70 mm folding-fin air-to-ground rocket', 'roquette', 'Bristol Aerospace', NULL, NULL, NULL, 70, NULL, 'La CRV7 est une roquette de 70 mm fabriquée par Bristol Aerospace à Winnipeg, apparue au début des années 1970 pour remplacer la roquette américaine de même calibre. Elle est issue de recherches canadiennes sur les propergols solides performants, et fut d''abord destinée au CF-104 Starfighter.

Plus énergique, elle a une trajectoire plus tendue, frappe deux fois plus fort à l''arrivée et peut être tirée de plus loin. De petits déflecteurs dans le jet la font tourner dès le tube de lancement, ce qui améliore nettement la précision.', 'The CRV7 is a 70 mm rocket made by Bristol Aerospace in Winnipeg, introduced in the early 1970s to replace the American rocket of the same calibre. It grew out of Canadian research into high-performance solid propellants and was first intended for the CF-104 Starfighter.

With more energy, it flies a flatter path, hits with twice the force and can be fired from farther away. Small vanes in the exhaust start it spinning while still in the launch tube, which greatly improves accuracy.', 'https://en.wikipedia.org/wiki/CRV7', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Cirit', 'TUR', NULL, 'Roquette turque de 70 mm guidée par laser', 'Turkish 70 mm laser-guided rocket', 'roquette', 'Roketsan', 2012, 15, 8, 70, NULL, 'Cirit est une roquette guidée de 70 mm développée par Roketsan à partir de 2004 pour offrir aux hélicoptères et aux drones une frappe précise à moindre coût qu''un missile. Plutôt que d''ajouter un kit à des roquettes existantes, le constructeur a conçu une munition complète, compatible avec les paniers de 70 mm courants.

Une centrale inertielle la guide en croisière, puis un autodirecteur laser en phase finale, de 1,5 à 8 km. Livrée à partir de 2012, elle a été engagée en Syrie et au Haut-Karabakh. Son nom vient d''un jeu équestre turc au javelot.', 'Cirit is a 70 mm guided rocket that Roketsan developed from 2004 to give helicopters and drones precise strikes more cheaply than with a missile. Instead of adding a kit to existing rockets, the company designed a complete round that fits common 70 mm launchers.

Inertial navigation guides it in mid-course and a laser seeker in the final phase, from 1.5 to 8 km. Delivered from 2012, it has been used in Syria and Nagorno-Karabakh. It is named after a Turkish equestrian javelin game.', 'https://en.wikipedia.org/wiki/Roketsan_Cirit', '/assets/weapons/cirit.jpg?v=19f48718', 'CeeGee', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:RoketsanIDEF2015_(8).JPG', 1280, 566),
  ('FFAR Mighty Mouse', 'USA', NULL, 'Roquette non guidée américaine de 70 mm à ailettes repliables', 'American 70 mm folding-fin unguided rocket', 'roquette', 'Naval Ordnance Test Center', NULL, 8.4, NULL, 70, NULL, 'La FFAR Mk 4, surnommée Mighty Mouse d''après un héros de dessin animé, est mise au point à la fin des années 1940 pour permettre aux intercepteurs d''abattre des bombardiers d''un seul coup au but. Ses quatre ailettes se déploient au tir.

Sa dispersion, très forte, obligeait à tirer de grandes salves : en 1956, deux F-89 en lancèrent 208 sans abattre un drone devenu incontrôlable. Remplacée par les missiles guidés pour le combat aérien, elle trouve une seconde carrière contre les objectifs au sol, notamment sur hélicoptères, et donne naissance à la famille Hydra 70.', 'The Mk 4 FFAR, nicknamed Mighty Mouse after a cartoon character, was developed in the late 1940s to let interceptors bring down a bomber with a single hit. Its four fins unfold at launch.

Its wide dispersion meant firing large salvoes: in 1956 two F-89s fired 208 of them without downing a runaway drone. Replaced by guided missiles for air combat, it found a second career against ground targets, notably on helicopters, and led to the Hydra 70 family.', 'https://en.wikipedia.org/wiki/Folding-Fin_Aerial_Rocket', '/assets/weapons/ffar-mighty-mouse.jpg?v=cc3a0a35', 'Sanjay Acharya', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Mighty_Mouse_Missile.jpg', 1280, 495),
  ('FZ275 LGR', 'BEL', NULL, 'Roquette de 70 mm guidée par laser', 'Laser-guided 70 mm rocket', 'roquette', 'Thales Belgium', NULL, 12.7, NULL, 70, NULL, 'La FZ275 LGR a été conçue à partir de 2006 par les Forges de Zeebrugge, devenues Thales Belgium. L''idée est d''offrir une arme guidée peu coûteuse compatible avec les lance-roquettes de 70 mm déjà en service. Un autodirecteur laser semi-actif et quatre petites gouvernes repliables la dirigent vers le point illuminé, avec une précision annoncée de l''ordre du mètre.

Le premier tir réussi date de 2010 et la production a commencé en 2017. Elle a été essayée sur l''hélicoptère sud-africain Rooivalk, et proposée plus récemment pour la lutte contre les drones.', 'The FZ275 LGR was designed from 2006 by Forges de Zeebrugge, now Thales Belgium. The aim is a low-cost guided weapon that fits existing 70 mm rocket launchers. A semi-active laser seeker and four small folding control surfaces steer it onto the illuminated spot, with a stated accuracy of about a metre.

The first successful firing took place in 2010 and production began in 2017. It has been tested on the South African Rooivalk helicopter and more recently offered for use against drones.', 'https://en.wikipedia.org/wiki/FZ275_LGR', NULL, NULL, NULL, NULL, NULL, NULL),
  ('HF-16', 'CHN', NULL, 'Roquette d''avion chinoise non guidée', 'Chinese unguided aircraft rocket', 'roquette', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('HVAR 127 mm', 'USA', NULL, 'Roquette américaine de 5 pouces contre les objectifs au sol', 'American 5-inch air-to-ground rocket', 'roquette', 'Caltech', 1944, 61, NULL, 127, NULL, 'La HVAR, surnommée « Holy Moses », est une roquette non guidée de 127 mm conçue par des ingénieurs de Caltech pendant la Seconde Guerre mondiale. Son moteur, du même diamètre que la tête, lui donne plus de vitesse que les roquettes précédentes et donc une trajectoire plus tendue.

Dès l''été 1944, les avions américains l''emploient en Normandie, puis dans le Pacifique, contre des navires, des casemates, des chars et des locomotives. Elle sert abondamment en Corée. Plus d''un million d''exemplaires sont produits pendant la guerre, et la fabrication se poursuit jusqu''en 1955. Elle demande un pilote entraîné à bien juger la distance.', 'The HVAR, nicknamed Holy Moses, is an unguided 127 mm rocket designed by Caltech engineers during the Second World War. Its motor, the same diameter as the warhead, gave it more speed than earlier rockets and so a flatter trajectory.

From the summer of 1944 American aircraft used it in Normandy and later in the Pacific against ships, pillboxes, tanks and locomotives. It saw extensive use in Korea. More than a million were made during the war, and production continued until 1955. It required a pilot able to judge range carefully.', 'https://en.wikipedia.org/wiki/High_Velocity_Aircraft_Rocket', '/assets/weapons/hvar-127-mm.jpg?v=5931546e', 'Greg Goebel from Loveland CO, USA', 'CC BY-SA 2.0', 'https://commons.wikimedia.org/wiki/File:Ywhvr_3b_(23877256864).jpg', 1280, 642),
  ('Hydra 70', 'USA', NULL, 'Roquette non guidée américaine de 70 mm', 'American unguided 70 mm rocket', 'roquette', NULL, NULL, 11, NULL, 70, NULL, 'La Hydra 70 est une famille de roquettes non guidées de 70 mm, tirées en nombre depuis des paniers par des hélicoptères et des avions contre des objectifs au sol. Elle descend de la roquette à ailettes repliables mise au point par l''US Navy à la fin des années 1940, employée en Corée et au Vietnam.

Son moteur Mk 66, plus puissant, et ses ailettes enroulées autour du corps la distinguent de ses devancières. Elle reçoit des charges explosives, fumigènes, éclairantes ou d''exercice, et peut désormais être guidée.', 'The Hydra 70 is a family of unguided 70 mm rockets, fired in numbers from pods by helicopters and aircraft against ground targets. It descends from the folding-fin rocket developed by the US Navy in the late 1940s and used in Korea and Vietnam.

Its more powerful Mk 66 motor and fins wrapped around the body set it apart from its predecessors. It takes explosive, smoke, illumination or training warheads, and can now be fitted with guidance.', 'https://en.wikipedia.org/wiki/Hydra_70', '/assets/weapons/hydra-70.jpg?v=9a9891f0', 'User:Dammit', 'CC BY-SA 2.5 nl', 'https://commons.wikimedia.org/wiki/File:AGM-114_and_Hydra_70.jpeg', 1280, 739),
  ('PRND-122', NULL, NULL, 'Roquette non guidée de 122 mm emportée par l''IAR-93', '122 mm unguided rocket carried by the IAR-93', 'roquette', NULL, NULL, NULL, NULL, 122, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('RP-3', 'GBR', NULL, 'Roquette britannique de 3 pouces pour l''attaque au sol et antinavire', 'British 3-inch rocket for ground attack and anti-shipping strikes', 'roquette', NULL, 1943, NULL, NULL, 76, NULL, 'La RP-3 est une roquette non guidée britannique dont le moteur mesure environ 3 pouces de diamètre. Avec sa tête la plus connue, de 60 livres, elle a été surnommée « roquette de 60 livres ». Issue de travaux antiaériens des années 1930, elle est devenue en 1941 une réponse au besoin de détruire des chars.

Les chasseurs-bombardiers l''ont employée contre les blindés, les trains et les bâtiments, l''aviation côtière et navale contre les navires et les sous-marins. Les stocks ont servi loin dans l''ère du jet, notamment en Corée et à Aden, jusqu''à son retrait fin 1967 au profit de la SNEB.', 'The RP-3 is a British unguided rocket whose motor is about 3 inches in diameter. With its best-known 60 lb warhead, it became known as the 60-pounder. It grew out of anti-aircraft work of the 1930s and in 1941 was turned to the need to destroy tanks.

Fighter-bombers used it against armour, trains and buildings, while Coastal Command and naval aircraft used it against ships and submarines. Remaining stocks served well into the jet age, notably in Korea and Aden, until it was withdrawn at the end of 1967 in favour of the SNEB.', 'https://en.wikipedia.org/wiki/RP-3', '/assets/weapons/rp-3.jpg?v=78a8110d', NULL, 'Public domain', 'https://commons.wikimedia.org/wiki/File:RP-3_AP_No_2_rockets.png', 871, 643),
  ('Roquettes 105 mm', NULL, '105 mm rockets', 'Roquettes non guidées de 105 mm, modèle non précisé', '105 mm unguided rockets, model not specified', 'roquette', NULL, NULL, NULL, NULL, 105, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Roquettes 127 mm', NULL, '127 mm rockets', 'Roquettes non guidées de 127 mm, modèle non précisé', '127 mm unguided rockets, model not specified', 'roquette', NULL, NULL, NULL, NULL, 127, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Roquettes 128 mm', NULL, '128 mm rockets', 'Roquettes non guidées de 128 mm, modèle non précisé', '128 mm unguided rockets, model not specified', 'roquette', NULL, NULL, NULL, NULL, 128, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Roquettes 130 mm', NULL, '130 mm rockets', 'Roquettes non guidées de 130 mm, modèle non précisé', '130 mm unguided rockets, model not specified', 'roquette', NULL, NULL, NULL, NULL, 130, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Roquettes 145 mm', NULL, '145 mm rockets', 'Roquettes non guidées de 145 mm, modèle non précisé', '145 mm unguided rockets, model not specified', 'roquette', NULL, NULL, NULL, NULL, 145, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Roquettes 150 mm', NULL, '150 mm rockets', 'Roquettes non guidées de 150 mm, modèle non précisé', '150 mm unguided rockets, model not specified', 'roquette', NULL, NULL, NULL, NULL, 150, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Roquettes 180 mm', NULL, '180 mm rockets', 'Roquettes non guidées de 180 mm, modèle non précisé', '180 mm unguided rockets, model not specified', 'roquette', NULL, NULL, NULL, NULL, 180, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Roquettes 37 mm', NULL, '37 mm rockets', 'Roquettes non guidées de 37 mm, modèle non précisé', '37 mm unguided rockets, model not specified', 'roquette', NULL, NULL, NULL, NULL, 37, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Roquettes 51 mm', NULL, '51 mm rockets', 'Roquettes non guidées de 51 mm, modèle non précisé', '51 mm unguided rockets, model not specified', 'roquette', NULL, NULL, NULL, NULL, 51, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Roquettes 55 mm', NULL, '55 mm rockets', 'Roquettes non guidées de 55 mm, modèle non précisé', '55 mm unguided rockets, model not specified', 'roquette', NULL, NULL, NULL, NULL, 55, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Roquettes 57 mm', NULL, '57 mm rockets', 'Roquettes non guidées de 57 mm, modèle non précisé', '57 mm unguided rockets, model not specified', 'roquette', NULL, NULL, NULL, NULL, 57, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Roquettes 68 mm', NULL, '68 mm rockets', 'Roquettes non guidées de 68 mm, modèle non précisé', '68 mm unguided rockets, model not specified', 'roquette', NULL, NULL, NULL, NULL, 68, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Roquettes 70 mm', NULL, '70 mm rockets', 'Roquettes non guidées de 70 mm, modèle non précisé', '70 mm unguided rockets, model not specified', 'roquette', NULL, NULL, NULL, NULL, 70, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Roquettes 75 mm', NULL, '75 mm rockets', 'Roquettes non guidées de 75 mm, modèle non précisé', '75 mm unguided rockets, model not specified', 'roquette', NULL, NULL, NULL, NULL, 75, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Roquettes 80 mm', NULL, '80 mm rockets', 'Roquettes non guidées de 80 mm, modèle non précisé', '80 mm unguided rockets, model not specified', 'roquette', NULL, NULL, NULL, NULL, 80, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Roquettes 82 mm', NULL, '82 mm rockets', 'Roquettes non guidées de 82 mm, modèle non précisé', '82 mm unguided rockets, model not specified', 'roquette', NULL, NULL, NULL, NULL, 82, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Roquettes 90 mm', NULL, '90 mm rockets', 'Roquettes non guidées de 90 mm, modèle non précisé', '90 mm unguided rockets, model not specified', 'roquette', NULL, NULL, NULL, NULL, 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Roquettes Sakr 78 mm', 'EGY', 'Sakr 78 mm rockets', 'Roquette air-sol non guidée égyptienne de 78 mm', 'Egyptian unguided 78 mm air-to-ground rocket', 'roquette', 'Sakr', NULL, NULL, NULL, 78, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('S-13', 'RUS', NULL, 'Roquette soviétique de 122 mm contre les abris et les fortifications', 'Soviet 122 mm rocket against shelters and fortifications', 'roquette', NULL, 1983, 57, NULL, 122, NULL, 'La S-13 est une roquette non guidée soviétique de 122 mm, tirée depuis des paniers B-13L à cinq tubes. Elle a été conçue pour percer les abris d''avions renforcés, les bunkers et les casemates, et pour combler l''écart entre les roquettes de 80 mm et celles de 240 mm.

Les premiers essais datent de 1973 et la mise en service de 1983. De nombreuses variantes existent, avec des têtes pénétrantes, antichar, à fragmentation ou thermobariques. L''arme reste employée par les forces aériennes russes, et une photographie la montre sous un Su-25 lors de l''intervention en Syrie.', 'The S-13 is a Soviet 122 mm unguided rocket fired from five-tube B-13L pods. It was designed to break into hardened aircraft shelters, bunkers and pillboxes, and to fill the gap between 80 mm and 240 mm rockets.

First trials took place in 1973 and it entered service in 1983. Many variants exist, with penetrating, anti-tank, fragmentation or thermobaric warheads. The weapon remains in use with the Russian air forces, and a photograph shows it under a Su-25 during the intervention in Syria.', 'https://en.wikipedia.org/wiki/S-13_rocket', NULL, NULL, NULL, NULL, NULL, NULL),
  ('S-24', 'RUS', NULL, 'Grosse roquette soviétique non guidée de 240 mm', 'Large Soviet 240 mm unguided rocket', 'roquette', NULL, NULL, 235, NULL, 240, NULL, 'La S-24 est une roquette d''avion soviétique non guidée destinée aux objectifs au sol. Son nom vient de son diamètre de 240 mm. Longue de 2,33 m et lourde de 235 kg, dont 123 pour la tête militaire, elle se monte à l''unité sous l''aile, à la différence des petites roquettes tirées en paniers.

Apparue dans les années 1960, elle a connu une variante, la S-24B, au moteur produisant moins de fumée. Elle reste utilisée par la Russie, l''Ukraine et de nombreux clients à l''exportation.', 'The S-24 is a Soviet unguided aircraft rocket intended for ground targets. Its name comes from its 240 mm diameter. At 2.33 m long and 235 kg, of which 123 kg is warhead, it is hung singly under the wing, unlike small rockets fired from pods.

It appeared in the 1960s and gained a variant, the S-24B, with a motor producing less smoke. It remains in use with Russia, Ukraine and many export customers.', 'https://en.wikipedia.org/wiki/S-24_rocket
https://www.armedconflicts.com/-t10819', '/assets/weapons/s-24.jpg?v=eb0066f4', 'Vitaly V. Kuzmin', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:S-24B_unguided_missile_in_Park_Patriot_01.jpg', 1280, 692),
  ('S-25', 'RUS', NULL, 'Grosse roquette air-sol soviétique tirée d''un tube individuel', 'Heavy Soviet air-to-ground rocket fired from a single-round tube', 'roquette', NULL, 1975, 370, NULL, 340, NULL, 'La S-25 est une roquette air-sol soviétique de 340 mm, bien plus lourde que les roquettes tirées en paniers : chaque exemplaire occupe à lui seul un tube de lancement O-25. Elle est entrée en service dans l''aviation soviétique en 1975.

Plusieurs versions se distinguent par leur tête militaire : explosive à fragmentation, à fragmentation avec fusée de proximité, ou destinée aux objectifs durcis. La variante S-25L reçoit en plus un guidage laser. La famille a été employée dans la guerre entre la Russie et l''Ukraine.', 'The S-25 is a Soviet 340 mm air-to-ground rocket, far heavier than rockets fired from multi-round pods: each one occupies an O-25 launch tube by itself. It entered service with the Soviet Air Force in 1975.

Several versions differ in their warhead: high-explosive fragmentation, fragmentation with a proximity fuze, or a type for hardened targets. The S-25L variant adds laser guidance. The family has been used in the war between Russia and Ukraine.', 'https://en.wikipedia.org/wiki/S-25_(rocket)', '/assets/weapons/s-25.jpg?v=f22fad4e', 'Mike1979 Russia', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:S-25_in_Museum_of_technique_2016-08-16.JPG', 1280, 688),
  ('S-5', 'RUS', NULL, 'Roquette aérienne non guidée soviétique, tirée de paniers de 57 mm', 'Soviet unguided aircraft rocket fired from 57 mm pods', 'roquette', NULL, 1955, NULL, NULL, 57, NULL, 'La S-5 est issue de recherches soviétiques engagées en 1946 et financées à partir de 1951, sous le nom ARS-57, sur la base de la roquette allemande R4M. Admise au service en 1955, cette petite roquette à ailettes dépliables est tirée en salve depuis des paniers contenant de quatre à trente-deux tubes, contre des véhicules, des troupes ou des installations.

Elle connut de nombreuses variantes, à charge explosive à fragmentation ou à charge antiblindage, et fut largement exportée. En Afghanistan, son efficacité fut jugée médiocre, et la roquette S-8, plus puissante, prit peu à peu sa place.', 'The S-5 came out of Soviet research begun in 1946 and funded from 1951 as ARS-57, based on the German R4M rocket. Accepted in 1955, this small folding-fin rocket is fired in salvoes from pods holding four to thirty-two tubes, against vehicles, troops or installations.

It appeared in many variants, with fragmentation or anti-armour warheads, and was widely exported. In Afghanistan its effectiveness was judged poor, and the more powerful S-8 rocket gradually took its place.', 'https://en.wikipedia.org/wiki/S-5_rocket', '/assets/weapons/s-5.jpg?v=1efbd9ce', 'MKFI', 'Public domain', 'https://commons.wikimedia.org/wiki/File:RSI-60_rocket_and_UB-32A_pod_Keski-Suomen_ilmailumuseo_1.JPG', 1280, 585),
  ('S-8', 'RUS', NULL, 'Roquette soviétique de 80 mm tirée en paniers', 'Soviet 80 mm rocket fired from pods', 'roquette', NULL, 1984, 11.3, NULL, 80, NULL, 'La S-8 est une roquette non guidée de 80 mm mise au point dans les années 1970 pour l''aviation soviétique et entrée en service en 1984. Elle est tirée par salves depuis des paniers de la série B, qui en contiennent sept ou vingt, par des avions d''attaque et des hélicoptères.

Sa famille compte de nombreuses variantes : antiblindage, explosive à éclats, contre les pistes, fumigène, éclairante ou de marquage. Chaque roquette pèse de 11 à 15 kg environ, pour une portée de l''ordre de 2 à 4 km. Elle reste en service en Russie et dans de nombreux pays clients.', 'The S-8 is an 80 mm unguided rocket developed in the 1970s for Soviet aviation and in service since 1984. Attack aircraft and helicopters fire it in salvoes from B-series pods holding seven or twenty rounds.

The family has many variants: anti-armour, blast and fragmentation, anti-runway, smoke, illuminating or target marking. Each rocket weighs about 11 to 15 kg and has a range of roughly 2 to 4 km. It remains in service in Russia and with many export customers.', 'https://en.wikipedia.org/wiki/S-8_(rocket)', '/assets/weapons/s-8.jpg?v=a83bd9f6', 'Vitaly V. Kuzmin', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:S-8_unguided_missile_in_Park_Patriot_01.jpg', 1280, 918),
  ('SCAR 57 mm', NULL, NULL, 'Roquette d''avion de 57 mm', '57 mm aircraft rocket', 'roquette', NULL, NULL, NULL, NULL, 57, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('SNEB 68 mm', 'FRA', '68 mm SNEB', 'Roquette française non guidée de 68 mm tirée en paniers', 'French 68 mm unguided rocket fired from pods', 'roquette', 'Thomson-Brandt', NULL, NULL, NULL, 68, NULL, 'La SNEB est une roquette air-sol française de 68 mm, étudiée dès le début des années 1950 par les établissements Brandt. Non guidée, elle se tire depuis des paniers, souvent fabriqués par Matra, qui en contiennent par exemple 18 ou 19, lâchées une à une ou en salve.

Plusieurs têtes existent : explosive, antichar, à fléchettes, fumigène, éclairante ou d''exercice. Fabriquée sous licence dans divers pays et montée sur une très grande variété d''avions et d''hélicoptères, elle a même donné lieu à un panier combiné avec un réservoir largable.', 'The SNEB is a French 68 mm air-to-ground rocket developed from the early 1950s by the Brandt company. Unguided, it is fired from pods, often made by Matra, holding for instance 18 or 19 rounds, released singly or in a ripple.

Warheads include high explosive, anti-tank, flechette, smoke, illuminating and training types. Licence-built in several countries and carried by a very wide range of aeroplanes and helicopters, it even inspired a pod combined with a drop tank.', 'https://en.wikipedia.org/wiki/SNEB', '/assets/weapons/sneb-68-mm.jpg?v=8889584f', 'Dave1185', 'CC BY 3.0', 'https://commons.wikimedia.org/wiki/File:MATRA_TYPE155RL_W_68MM_RP.JPG', 1280, 511),
  ('SURA 80 mm', 'CHE', NULL, 'Roquette air-sol non guidée de 80 mm d''origine suisse', 'Swiss unguided 80 mm air-to-ground rocket', 'roquette', 'Hispano-Suiza', NULL, 11, NULL, 80, NULL, 'La SURA est une roquette non guidée de 80 mm, à ailettes coulissantes, mise au point par Hispano-Suiza dans les années 1960. Son nom renvoie à la manière de l''accrocher sous l''avion : les roquettes sont suspendues les unes sous les autres en grappe verticale, sans panier de lancement. Prête au tir, chacune pèse environ 11 kg.

En 1971, Oerlikon reprit l''activité militaire d''Hispano-Suiza et poursuivit le développement de l''arme sous le nom de SURA-FL, puis SURA-D. L''aviation suisse l''a notamment employée sur ses Hawker Hunter.', 'SURA is an unguided 80 mm rocket with sliding fins, developed by Hispano-Suiza in the 1960s. Its name refers to the way it is hung under the aircraft: the rockets are suspended one below another in a vertical stack, without a launch pod. Ready to fire, each weighs about 11 kg.

In 1971 Oerlikon took over the military business of Hispano-Suiza and continued developing the weapon as the SURA-FL, then SURA-D. The Swiss Air Force used it notably on its Hawker Hunters.', 'https://en.wikipedia.org/wiki/SNORA_and_SURA-D_rockets
https://www.bulletpicker.com/pdf/SURA-Oerlikon-80mm-Rockets.pdf', '/assets/weapons/sura-80-mm.jpg?v=db9b4e60', 'Hornet Driver', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:SURA_MISSILE.JPG', 1280, 633),
  ('T-10 105 mm', 'FRA', NULL, 'Roquette d''avion française non guidée de 105 mm', 'French 105 mm unguided aircraft rocket', 'roquette', NULL, NULL, NULL, NULL, 105, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Tiny Tim', 'USA', NULL, 'Grosse roquette air-surface américaine contre les navires et les ouvrages', 'Large American air-to-surface rocket against ships and fortifications', 'roquette', 'Caltech / NOTS', 1944, 569, NULL, 298, NULL, 'Tiny Tim est une grosse roquette non guidée conçue en 1944 par le Caltech et le centre d''essais de la marine américaine pour frapper des navires hors de portée de leur défense antiaérienne. Son corps de 298 mm réutilisait des tubes fabriqués pour les puits de pétrole. L''allumage ne se faisait qu''après le largage, à bonne distance de l''avion.

La Navy et les Marines l''ont employée à la fin de la Seconde Guerre mondiale, notamment à Okinawa, puis en Corée, où elle a détruit un pont important. Elle a ensuite servi d''accélérateur à la fusée-sonde WAC Corporal.', 'Tiny Tim was a large unguided rocket designed in 1944 by Caltech and the US Navy''s test station to hit ships from beyond the reach of their anti-aircraft guns. Its 298 mm body reused pipe made for oil wells. It ignited only after being released, at a safe distance from the aircraft.

The Navy and Marines used it at the end of the Second World War, notably at Okinawa, and then in Korea, where it destroyed an important bridge. It later served as the booster of the WAC Corporal sounding rocket.', 'https://en.wikipedia.org/wiki/Tiny_Tim_(rocket)', '/assets/weapons/tiny-tim.jpg?v=2d1bcff2', 'Sanjay Acharya', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Tiny_Tim_Missile.jpg', 1280, 417),
  ('Type 90-1', 'CHN', NULL, 'Roquette non guidée chinoise de 90 mm', 'Chinese 90 mm unguided rocket', 'roquette', NULL, NULL, NULL, NULL, 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Zuni 127 mm', 'USA', NULL, 'Roquette aérienne non guidée américaine de 127 mm à ailettes repliables', 'American 127 mm unguided aircraft rocket with folding fins', 'roquette', 'Hunter Douglas', NULL, NULL, NULL, 127, NULL, 'La Zuni est une roquette non guidée de 127 mm à ailettes repliables, née au début des années 1950 à China Lake pour remplacer la roquette HVAR. Pensée d''abord aussi pour le combat aérien, elle est modulaire et reçoit différentes têtes et fusées, y compris des paillettes de leurre. Elle se tire le plus souvent d''un panier LAU-10 à quatre tubes.

Approuvée pour la production en 1957, elle fut très employée en attaque au sol au Vietnam, où un A-4 abattit même un MiG-17 avec elle. Une Zuni fut à l''origine du grave incendie du porte-avions Forrestal en 1967.', 'The Zuni is a 127 mm folding-fin unguided rocket, begun in the early 1950s at China Lake to replace the HVAR rocket. Originally intended for air combat too, it is modular and takes various warheads and fuzes, including decoy chaff. It is usually fired from a four-tube LAU-10 pod.

Approved for production in 1957, it was widely used for ground attack in Vietnam, where an A-4 even shot down a MiG-17 with it. A Zuni started the serious fire aboard the carrier Forrestal in 1967.', 'https://en.wikipedia.org/wiki/Zuni_(rocket)', '/assets/weapons/zuni-127-mm.jpg?v=d2f86965', 'Cliff', 'CC BY 2.0', 'https://commons.wikimedia.org/wiki/File:Zuni_unguided_rocket.jpg', 1280, 717),
  ('APR-3', 'RUS', NULL, 'Torpille légère russe aéroportée anti-sous-marine à guidage acoustique', 'Russian air-dropped lightweight anti-submarine homing torpedo', 'torpille', 'Tactical Missiles Corporation', NULL, 525, 3, 350, NULL, 'L''APR-3E est une torpille légère russe larguée par avion ou hélicoptère pour chasser les sous-marins, qui succède à l''APR-2. Une fois dans l''eau, elle descend d''abord en spirale, moteur arrêté, pendant que son sonar cherche une cible. Lorsqu''elle l''a trouvée, un moteur-fusée à propergol solide entraîne un hydrojet et la propulse à plus de 56 nœuds, laissant au sous-marin très peu de temps pour réagir. Son rayon d''attaque dépasse 3 km. La Russie en a acquis un petit nombre ; la Chine est citée comme premier client à l''exportation.', 'The APR-3E is a Russian lightweight torpedo dropped by aircraft or helicopters to hunt submarines, succeeding the APR-2. Once in the water, it first spirals downwards with its motor off while its sonar searches for a target. When it finds one, a solid-fuel rocket motor drives a water jet that propels it at more than 56 knots, leaving the submarine very little time to react. Its attack range exceeds 3 km. Russia bought a small number, and China is reported as the first export customer.', 'https://en.wikipedia.org/wiki/APR-3_torpedo', NULL, NULL, NULL, NULL, NULL, NULL),
  ('AT-1', 'RUS', NULL, 'Torpille anti-sous-marine soviétique larguée par avion', 'Soviet air-dropped anti-submarine torpedo', 'torpille', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('MU90', NULL, NULL, 'Torpille légère franco-italienne de lutte anti-sous-marine', 'Franco-Italian lightweight anti-submarine torpedo', 'torpille', 'EuroTorp', NULL, 304, 23, 324, NULL, 'La MU90 est une torpille légère anti-sous-marine franco-italienne, née de la fusion en 1993 de deux projets nationaux, la Murène française et l''A290 italienne, au sein du consortium EuroTorp.

Lancée d''un navire ou d''un aéronef, elle se propulse à l''électricité par une pompe-hélice et cherche sa cible au sonar, actif ou passif. Elle peut avancer lentement et discrètement ou filer à plus de 50 nœuds, et plonger au-delà de 1 000 mètres. Elle est conçue pour distinguer un sous-marin des leurres.', 'The MU90 is a Franco-Italian lightweight anti-submarine torpedo, born of the 1993 merger of two national projects, the French Murène and the Italian A290, within the EuroTorp consortium.

Launched from a ship or an aircraft, it has an electric pump-jet and hunts its target with active or passive sonar. It can creep along quietly or dash at more than 50 knots, and dive beyond 1,000 metres. It is designed to tell a submarine apart from decoys.', 'https://en.wikipedia.org/wiki/MU90_Impact', '/assets/weapons/mu90.jpg?v=36cc0a3a', 'Causa83 . Original uploader was Causa83 at it.wikipedia', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:MU90_torpedo_02.jpg', 1280, 992),
  ('Mk 46', 'USA', NULL, 'Torpille légère anti-sous-marine américaine à autoguidage acoustique', 'American lightweight anti-submarine torpedo with acoustic homing', 'torpille', 'Aerojet', 1963, 230, 11, 324, NULL, 'La Mk 46 est une torpille légère conçue pour détruire des sous-marins performants. Issue des recommandations d''une étude de 1956 sur la guerre sous-marine, elle entre en production en 1963. Elle peut être larguée par des avions et des hélicoptères, tirée par des navires ou portée par le missile ASROC.

Elle cherche sa cible au sonar, en émettant ou en écoutant. La version Mod 5 ajoute un moteur à deux vitesses, lent pour la recherche et rapide pour l''attaque, et des évolutions ultérieures améliorent son emploi par faibles fonds. Devenue un standard de l''OTAN, elle a été adoptée par de nombreuses marines.', 'The Mk 46 is a lightweight torpedo designed to destroy high-performance submarines. It arose from the recommendations of a 1956 study on submarine warfare and went into production in 1963. It can be dropped by aircraft and helicopters, fired by ships or carried by the ASROC missile.

It searches for its target by sonar, either transmitting or listening. The Mod 5 version added a two-speed engine, slow for searching and fast for attacking, and later changes improved its use in shallow water. A NATO standard, it has been adopted by many navies.', 'https://en.wikipedia.org/wiki/Mark_46_torpedo', '/assets/weapons/mk-46.jpg?v=814062c8', 'Hunini', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:JMSDF_Mark_46_torpedo(Dummy)_Left_Side_View_at_Maizuru_Air_Station_20150726.JPG', 1280, 442),
  ('Sting Ray', 'GBR', NULL, 'Torpille légère anti-sous-marine britannique à autoguidage acoustique', 'British lightweight acoustic-homing anti-submarine torpedo', 'torpille', 'GEC-Marconi', 1983, NULL, NULL, NULL, NULL, 'La Sting Ray est une torpille légère britannique destinée à la lutte contre les sous-marins. Autoguidée, elle se dirige vers sa cible grâce à l''acoustique. Ses études remontent à 1964, le Royaume-Uni voulant cesser de dépendre des torpilles américaines, et le projet a été largement revu en 1976.

Construite par GEC-Marconi, elle est entrée en service en 1983. BAE Systems a repris l''activité et livré la version Mod 1, plus efficace par petits fonds, à partir de 2001. La Norvège l''emploie aussi, et une version Mod 2 est à l''étude.', 'The Sting Ray is a British lightweight torpedo designed to hunt submarines. It homes on its target by itself using acoustics. Its studies date back to 1964, when Britain wanted to stop depending on American torpedoes, and the design was substantially revised in 1976.

Built by GEC-Marconi, it entered service in 1983. BAE Systems took over the work and delivered the Mod 1 version, with better shallow-water performance, from 2001. Norway also uses it, and a Mod 2 upgrade is being studied.', 'https://en.wikipedia.org/wiki/Sting_Ray_(torpedo)
https://www.naval-technology.com/projects/sting-ray-mod-1-lightweight-torpedo-uk/', '/assets/weapons/sting-ray.jpg?v=91c1e570', 'The wub', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Sting_Ray_torpedo_at_Explosion_Museum.jpg', 1280, 435),
  ('Torpille Mk 13', 'USA', 'Mk 13 torpedo', 'Torpille aérienne américaine de la Seconde Guerre mondiale', 'American air-dropped torpedo of the Second World War', 'torpille', 'Bureau of Ordnance', 1936, 1005, 5.8, 572, NULL, 'La Mk 13 est la torpille aérienne la plus répandue de l''US Navy pendant la Seconde Guerre mondiale, la première américaine conçue uniquement pour être lancée d''un avion. Courte et trapue, guidée par gyroscope, elle filait 33,5 nœuds.

Ses débuts furent mauvais : elle nageait en surface ou ne démarrait pas. Des essais menés avec Caltech ont conduit à ajouter des anneaux et un empennage en bois qui stabilisent sa chute et amortissent l''entrée dans l''eau. Fin 1944, elle pouvait être larguée de bien plus haut et plus vite. Environ 17 000 exemplaires ont été produits, et elle a encore servi en Corée.', 'The Mk 13 was the US Navy''s most common air-dropped torpedo of the Second World War, the first American design intended for aircraft only. Short and stubby, steered by gyroscope, it ran at 33.5 knots.

Its early record was poor: it often ran on the surface or failed to run at all. Trials with Caltech led to the addition of rings and a wooden tail that steadied its fall and cushioned its entry into the water. By late 1944 it could be dropped from much higher and faster. About 17,000 were produced, and it was still used in Korea.', 'https://en.wikipedia.org/wiki/Mark_13_torpedo', '/assets/weapons/torpille-mk-13.jpg?v=b90d0975', 'USN', 'Public domain', 'https://commons.wikimedia.org/wiki/File:US_Navy_Mark_13_Model_6_aircraft_torpedo_in_the_1940s.jpg', 900, 400),
  ('Torpille Mk 15', 'USA', 'Mk 15 torpedo', 'Torpille américaine de 533 mm pour destroyers', 'American 533 mm destroyer torpedo', 'torpille', 'Naval Torpedo Station', 1938, 1559, 13.7, 533, NULL, 'La Mk 15 est la torpille standard des destroyers américains pendant la Seconde Guerre mondiale. Développée à Newport en même temps que la Mk 14 des sous-marins, elle s''en distingue par une longueur, une masse, une portée et une charge supérieures. Un gyroscope maintient son cap et une turbine à vapeur la propulse.

Elle partage les défauts de la Mk 14 : détonateur souvent défaillant et immersion plus profonde que prévu, qui ne sont pleinement corrigés qu''en novembre 1943. Environ 9 700 exemplaires sont produits, et l''arme reste en service jusqu''en 1956.', 'The Mk 15 was the standard American destroyer torpedo of the Second World War. Developed at Newport alongside the submarine Mk 14, it was longer and heavier, with greater range and a larger warhead. A gyroscope held its course and a steam turbine drove it.

It shared the faults of the Mk 14, an unreliable exploder and a tendency to run too deep, which were not fully cured until November 1943. About 9,700 were made, and it stayed in service until 1956.', 'https://en.wikipedia.org/wiki/Mark_15_torpedo', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Torpille Mk 17', 'GBR', 'Mk 17 torpedo', 'Torpille aérienne britannique de 18 pouces', 'British 18-inch aerial torpedo', 'torpille', NULL, 1944, NULL, NULL, 450, NULL, NULL, NULL, 'https://en.wikipedia.org/wiki/British_18-inch_torpedo', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Torpille Mk 30', NULL, 'Mk 30 torpedo', 'Torpille anti-sous-marine à tête chercheuse larguée par avion', 'Air-dropped anti-submarine homing torpedo', 'torpille', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('Torpille Mk 34', 'USA', 'Mk 34 torpedo', 'Torpille acoustique anti-sous-marine larguée par avion', 'Air-dropped acoustic anti-submarine torpedo', 'torpille', 'American Machine and Foundry', 1948, 522, 11, 483, NULL, 'La Mk 34 est une torpille acoustique américaine lancée par avion contre les sous-marins, entrée en service en 1948. Elle améliorait la Mk 24 FIDO de la Seconde Guerre mondiale, qui se guidait sur le bruit de sa cible.

Ses deux batteries travaillaient en parallèle pendant la recherche, pour durer plus longtemps, puis en série pendant l''attaque, pour aller plus vite. Environ 4 050 exemplaires furent produits jusqu''en 1954. La Mk 43 la remplaça vers 1958.', 'The Mk 34 is an American air-launched acoustic torpedo for use against submarines, which entered service in 1948. It improved on the wartime Mk 24 FIDO, which homed on the noise of its target.

Its two batteries worked in parallel while searching, to last longer, then in series during the attack, to go faster. About 4,050 were built up to 1954. The Mk 43 replaced it around 1958.', 'https://en.wikipedia.org/wiki/Mark_34_torpedo', '/assets/weapons/torpille-mk-34.jpg?v=ac3ee64d', 'User:Megapixie', 'Public domain', 'https://commons.wikimedia.org/wiki/File:Mark_34_torpedo.jpg', 1280, 584),
  ('Torpille Mk 41', 'USA', 'Mk 41 torpedo', 'Torpille anti-sous-marine américaine larguée par avion', 'American air-launched anti-submarine torpedo', 'torpille', 'General Electric', NULL, 602, 7.3, 533, NULL, 'La Mk 41 est une version simplifiée et allégée de la torpille Mk 35 de General Electric, destinée au lancement aérien. Tout l''équipement inutile pour cet emploi fut supprimé, la charge réduite, et le nez prit une forme nettement aplatie. Elle pesait environ 600 kg.

Propulsée par un moteur électrique, elle avançait à environ 25 nœuds et pouvait parcourir un peu plus de 7 km, en décrivant une hélice pour rechercher le sous-marin. Elle remplaça la Mk 35, jugée trop lourde, comme charge du missile anti-sous-marin Grebe et servit aussi sur le missile Petrel.', 'The Mk 41 was a simplified, lighter version of General Electric''s Mk 35 torpedo, intended for air launch. All equipment unnecessary for that use was removed, the warhead was reduced and the nose became distinctly flat. It weighed about 600 kg.

Driven by an electric motor, it ran at about 25 knots and could cover a little over 7 km, following a helical path to search for the submarine. It replaced the Mk 35, judged too heavy, as the payload of the Grebe anti-submarine missile and also served on the Petrel missile.', 'https://en.wikipedia.org/wiki/Mark_35_torpedo', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Torpille Mk 43', 'USA', 'Mk 43 torpedo', 'Première torpille anti-sous-marine légère de l''US Navy, à propulsion électrique', 'First US Navy lightweight anti-submarine torpedo, electrically driven', 'torpille', 'Brush Electronics', 1951, 120, 4.1, 254, NULL, 'La Mk 43 est la première et la plus petite des torpilles anti-sous-marines légères de l''US Navy. Propulsée à l''électricité et capable de plonger profondément, elle cherchait sa cible en décrivant une hélice. Elle pouvait être lancée par des hélicoptères, des avions ou des navires, mais sa portée restait courte, environ 4 km.

En service à partir de 1951, produite à quelque 5 000 exemplaires et achetée en petit nombre par la Royal Navy, elle a été déclarée périmée dans les années 1960.', 'The Mk 43 was the first and smallest of the US Navy''s lightweight anti-submarine torpedoes. Electrically driven and able to dive deep, it searched for its target in a helical pattern. Helicopters, aeroplanes or ships could launch it, but its range was short, about 4 km.

In service from 1951, built to the number of some 5,000 and bought in small quantity by the Royal Navy, it was classed as obsolete in the 1960s.', 'https://en.wikipedia.org/wiki/Mark_43_torpedo', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Torpille Mk 44', 'USA', 'Mk 44 torpedo', 'Torpille légère anti-sous-marine américaine des années 1950', 'American lightweight anti-submarine torpedo of the 1950s', 'torpille', 'General Electric', 1956, 196, 5.5, 324, NULL, 'La Mk 44 est une torpille légère américaine anti-sous-marine, larguée par avion ou lancée de navire. Son moteur électrique, alimenté par une pile activée à l''eau de mer, et son sonar actif lui permettent de chercher seule un sous-marin en suivant une trajectoire en hélice. En service dès 1956, produite à 10 500 exemplaires pour les États-Unis et construite sous licence dans plusieurs pays, elle a vite été dépassée par des sous-marins plus rapides et plongeant plus profond. La Mk 46 l''a remplacée à partir des années 1960.', 'The Mk 44 is an American lightweight anti-submarine torpedo, dropped by aircraft or launched from ships. Its electric motor, fed by a seawater-activated battery, and its active sonar let it search for a submarine on its own along a helical path. In service from 1956, with 10,500 produced for the United States and licence production in several countries, it was soon outpaced by faster and deeper-diving submarines. The Mk 46 replaced it from the 1960s.', 'https://en.wikipedia.org/wiki/Mark_44_torpedo', '/assets/weapons/torpille-mk-44.jpg?v=2fc38b48', 'Hunini', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:JMSDF_Mark_44_torpedo_left_side_view_at_Kanoya_Naval_Air_Base_Museum_April_29,_2017.jpg', 1280, 475),
  ('Torpille Mk 50', 'USA', 'Mk 50 torpedo', 'Torpille légère américaine contre les sous-marins rapides et profonds', 'American lightweight torpedo for use against fast, deep-diving submarines', 'torpille', 'Alliant Techsystems', NULL, 363, 15, 324, NULL, 'La Mk 50 est une torpille légère de l''US Navy conçue pour atteindre des sous-marins rapides capables de plonger très profond. Elle peut être larguée par les avions de lutte anti-sous-marine ou tirée depuis les tubes des navires de surface, et se dirige au son, en écoute passive ou en mode actif.

Son système de propulsion chimique produit des résidus qui n''ont pas à être rejetés à la mer, ce qui préserve ses performances en grande profondeur. Produite à partir de 1991, elle devait remplacer la Mk 46, rôle finalement confié à la Mk 54.', 'The Mk 50 is a US Navy lightweight torpedo designed to reach fast submarines able to dive very deep. It can be dropped by anti-submarine aircraft or fired from the tubes of surface ships, and homes on sound, either passively or actively.

Its chemical propulsion system produces residues that do not need to be expelled into the sea, which preserves its performance at great depth. Produced from 1991, it was meant to replace the Mk 46, a role eventually given to the Mk 54.', 'https://en.wikipedia.org/wiki/Mark_50_torpedo', '/assets/weapons/torpille-mk-50.jpg?v=920786b4', 'U.S. Navy photo by Photographer''s Mate 1st Class Brien Aho', 'Public domain', 'https://commons.wikimedia.org/wiki/File:Mark_50_Torpedo_(cropped).jpg', 1280, 500),
  ('Torpille Mk 54', 'USA', NULL, 'Torpille légère américaine de lutte anti-sous-marine', 'American lightweight anti-submarine torpedo', 'torpille', 'Raytheon', 2004, 276, 9.1, 324, NULL, 'La Mk 54 est une torpille légère conçue par Raytheon avec la marine américaine. Elle combine l''autodirecteur de la Mk 50, jugée trop coûteuse contre des sous-marins classiques, avec la propulsion et la charge de la Mk 46, peu à l''aise près des côtes. Des composants du commerce réduisent son coût.

Produite en série à partir de 2004, elle se guide au sonar actif ou passif. Elle est lancée par des navires, des missiles ou des avions ; le P-8 Poseidon peut la larguer de haute altitude grâce à un kit planant. Des évaluations officielles ont critiqué ses performances.', 'The Mk 54 is a lightweight torpedo designed by Raytheon with the US Navy. It combines the homing section of the Mk 50, considered too expensive to use against conventional submarines, with the propulsion and warhead of the Mk 46, which struggled in coastal waters. Commercial components lower its cost.

In full production from 2004, it homes by active or passive sonar. It is launched by ships, missiles or aircraft; the P-8 Poseidon can release it from high altitude using a glide kit. Official evaluations have criticised its performance.', 'https://en.wikipedia.org/wiki/Mark_54_lightweight_torpedo', '/assets/weapons/torpille-mk-54.jpg?v=9184f7c6', 'U.S. Navy photo by Mass Communication Specialist 2nd Class Levingston Lewis', 'Public domain', 'https://commons.wikimedia.org/wiki/File:Mark_54_torpedo_on_the_flightline_at_Naval_Air_Station_Jacksonville,_Florida_(USA),_on_12_July_2019_(190712-N-BD308-0264).JPG', 1280, 530),
  ('Type 12', 'JPN', NULL, 'Torpille légère japonaise anti-sous-marine à autoguidage', 'Japanese lightweight homing anti-submarine torpedo', 'torpille', 'Mitsubishi Heavy Industries', 2012, NULL, NULL, 324, NULL, 'La Type 12 est une torpille légère anti-sous-marine à autoguidage, de 324 mm de diamètre. Sa désignation de développement était G-RX5. Elle a été étudiée entre 2005 et 2012 par l''Institut de recherche et de développement technique, un service du ministère japonais de la Défense, puis construite par Mitsubishi Heavy Industries.

Elle est en service depuis 2012 dans la Force maritime d''autodéfense japonaise. Sa portée et sa vitesse ne sont pas documentées ici.', 'The Type 12 is a lightweight homing anti-submarine torpedo, 324 mm in diameter. Its development designation was G-RX5. It was designed between 2005 and 2012 by the Technical Research and Development Institute, a department of the Japanese Ministry of Defense, and then built by Mitsubishi Heavy Industries.

It has been in service with the Japan Maritime Self-Defense Force since 2012. Its range and speed are not documented here.', 'https://en.wikipedia.org/wiki/Type_12_torpedo', NULL, NULL, NULL, NULL, NULL, NULL),
  ('Type 97', 'JPN', NULL, 'Torpille anti-sous-marine légère japonaise', 'Japanese lightweight anti-submarine torpedo', 'torpille', 'Mitsubishi Heavy Industries', 1997, 320, NULL, 324, NULL, 'La Type 97 est une torpille légère japonaise de 324 mm destinée à la lutte contre les sous-marins. Développée à partir de 1989 sous la désignation G-RX4 par Mitsubishi pour succéder à la Mk 46 américaine, elle entre en service en 1997. Elle pèse 320 kg.

Elle se guide par le son et utilise une turbine à circuit fermé. Elle est optimisée contre les sous-marins plongeant profondément en haute mer, la Type 12 la complétant pour les eaux peu profondes. Elle n''est pas exportée.', 'The Type 97 is a Japanese 324 mm lightweight torpedo for anti-submarine warfare. Developed from 1989 as the G-RX4 by Mitsubishi to succeed the American Mk 46, it entered service in 1997. It weighs 320 kg.

It homes acoustically and is powered by a closed-cycle turbine. It is optimised against deep-diving submarines in open water, with the Type 12 complementing it in shallow water. It is not exported.', 'https://en.wikipedia.org/wiki/Type_97_light_weight_torpedo_(G-RX4)
https://weaponsystems.net/system/1423-Type%2097', '/assets/weapons/type-97.jpg?v=2c8b675c', 'Hunini', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:JMSDF_Type_97_dummy_torpedo_left_front_view_at_Tateyama_Air_Base_July_21,_2024.jpg', 1280, 648);

CREATE TEMP TABLE v_liens (avion text, arme text) ON COMMIT DROP;
INSERT INTO v_liens (avion, arme) VALUES
  ('A-1 Skyraider', '1000 lb GP'),
  ('A-1 Skyraider', 'HVAR 127 mm'),
  ('A-1 Skyraider', 'Mk 82'),
  ('A-1 Skyraider', 'Zuni 127 mm'),
  ('A-10 Thunderbolt II', 'AGM-154 JSOW'),
  ('A-10 Thunderbolt II', 'AGM-65 Maverick'),
  ('A-10 Thunderbolt II', 'AIM-9 Sidewinder'),
  ('A-10 Thunderbolt II', 'APKWS II'),
  ('A-10 Thunderbolt II', 'BL755'),
  ('A-10 Thunderbolt II', 'Bombes au napalm'),
  ('A-10 Thunderbolt II', 'CBU-52'),
  ('A-10 Thunderbolt II', 'CBU-58'),
  ('A-10 Thunderbolt II', 'CBU-71'),
  ('A-10 Thunderbolt II', 'CBU-87'),
  ('A-10 Thunderbolt II', 'CBU-89'),
  ('A-10 Thunderbolt II', 'CBU-97'),
  ('A-10 Thunderbolt II', 'GAU-8 Avenger'),
  ('A-10 Thunderbolt II', 'GBU-10 Paveway II'),
  ('A-10 Thunderbolt II', 'GBU-12 Paveway II'),
  ('A-10 Thunderbolt II', 'GBU-31 JDAM'),
  ('A-10 Thunderbolt II', 'GBU-38 JDAM'),
  ('A-10 Thunderbolt II', 'GBU-39 SDB'),
  ('A-10 Thunderbolt II', 'GBU-54 Laser JDAM'),
  ('A-10 Thunderbolt II', 'Hydra 70'),
  ('A-10 Thunderbolt II', 'Mk 20 Rockeye II'),
  ('A-10 Thunderbolt II', 'Mk 77'),
  ('A-10 Thunderbolt II', 'Mk 82'),
  ('A-10 Thunderbolt II', 'Mk 84'),
  ('A-26 Invader', '1000 lb GP'),
  ('A-26 Invader', 'HVAR 127 mm'),
  ('A-26 Invader', 'M2 Browning 12,7 mm'),
  ('A-3 Skywarrior', '2000 lb GP'),
  ('A-3 Skywarrior', 'AN/M3 20 mm'),
  ('A-3 Skywarrior', 'B28'),
  ('A-3 Skywarrior', 'B43'),
  ('A-3 Skywarrior', 'Mines navales'),
  ('A-3 Skywarrior', 'Mk 82'),
  ('A-3 Skywarrior', 'Mk 83'),
  ('A-3 Skywarrior', 'Mk 84'),
  ('A-37 Dragonfly', 'AIM-9 Sidewinder'),
  ('A-37 Dragonfly', 'Bombes au napalm'),
  ('A-37 Dragonfly', 'CBU-12'),
  ('A-37 Dragonfly', 'CBU-22'),
  ('A-37 Dragonfly', 'CBU-24'),
  ('A-37 Dragonfly', 'FFAR Mighty Mouse'),
  ('A-37 Dragonfly', 'GBU-12 Paveway II'),
  ('A-37 Dragonfly', 'M117'),
  ('A-37 Dragonfly', 'M134 Minigun'),
  ('A-37 Dragonfly', 'Mk 81'),
  ('A-37 Dragonfly', 'Mk 82'),
  ('A-4 Skyhawk', '1000 lb GP'),
  ('A-4 Skyhawk', 'AGM-12 Bullpup'),
  ('A-4 Skyhawk', 'AGM-45 Shrike'),
  ('A-4 Skyhawk', 'AGM-62 Walleye'),
  ('A-4 Skyhawk', 'AGM-65 Maverick'),
  ('A-4 Skyhawk', 'AIM-9 Sidewinder'),
  ('A-4 Skyhawk', 'B43'),
  ('A-4 Skyhawk', 'B57'),
  ('A-4 Skyhawk', 'B61'),
  ('A-4 Skyhawk', 'CBU-59 APAM'),
  ('A-4 Skyhawk', 'Colt Mk 12'),
  ('A-4 Skyhawk', 'Mk 20 Rockeye II'),
  ('A-4 Skyhawk', 'Mk 82'),
  ('A-4 Skyhawk', 'Zuni 127 mm'),
  ('A-5 Vigilante', 'B27'),
  ('A-5 Vigilante', 'B28'),
  ('A-5 Vigilante', 'B43'),
  ('A-5 Vigilante', 'Mk 83'),
  ('A-5 Vigilante', 'Mk 84'),
  ('A-6 Intruder', 'AGM-123 Skipper'),
  ('A-6 Intruder', 'AGM-45 Shrike'),
  ('A-6 Intruder', 'AGM-62 Walleye'),
  ('A-6 Intruder', 'AGM-65 Maverick'),
  ('A-6 Intruder', 'AGM-78 Standard ARM'),
  ('A-6 Intruder', 'AGM-84 Harpoon'),
  ('A-6 Intruder', 'AGM-84E SLAM'),
  ('A-6 Intruder', 'AGM-88 HARM'),
  ('A-6 Intruder', 'AIM-9 Sidewinder'),
  ('A-6 Intruder', 'B43'),
  ('A-6 Intruder', 'B57'),
  ('A-6 Intruder', 'B61'),
  ('A-6 Intruder', 'CBU-72'),
  ('A-6 Intruder', 'FFAR Mighty Mouse'),
  ('A-6 Intruder', 'GBU-10 Paveway II'),
  ('A-6 Intruder', 'GBU-12 Paveway II'),
  ('A-6 Intruder', 'GBU-16 Paveway II'),
  ('A-6 Intruder', 'Mk 20 Rockeye II'),
  ('A-6 Intruder', 'Mk 60 CAPTOR'),
  ('A-6 Intruder', 'Mk 82'),
  ('A-6 Intruder', 'Mk 83'),
  ('A-6 Intruder', 'Mk 84'),
  ('A-6 Intruder', 'Zuni 127 mm'),
  ('A-7 Corsair II', 'AGM-45 Shrike'),
  ('A-7 Corsair II', 'AGM-62 Walleye'),
  ('A-7 Corsair II', 'AGM-65 Maverick'),
  ('A-7 Corsair II', 'AGM-88 HARM'),
  ('A-7 Corsair II', 'AIM-9 Sidewinder'),
  ('A-7 Corsair II', 'B28'),
  ('A-7 Corsair II', 'B43'),
  ('A-7 Corsair II', 'B57'),
  ('A-7 Corsair II', 'B61'),
  ('A-7 Corsair II', 'B83'),
  ('A-7 Corsair II', 'Canon de 20 mm'),
  ('A-7 Corsair II', 'GBU-10 Paveway II'),
  ('A-7 Corsair II', 'GBU-8 HOBOS'),
  ('A-7 Corsair II', 'M61 Vulcan'),
  ('A-7 Corsair II', 'Mk 82'),
  ('A-7 Corsair II', 'Zuni 127 mm'),
  ('AC-130 Spectre', 'AGM-114 Hellfire'),
  ('AC-130 Spectre', 'AGM-176 Griffin'),
  ('AC-130 Spectre', 'Bofors 40 mm L/60'),
  ('AC-130 Spectre', 'Canon M102 105 mm'),
  ('AC-130 Spectre', 'GAU-12 Equalizer'),
  ('AC-130 Spectre', 'GAU-23/A 30 mm'),
  ('AC-130 Spectre', 'GBU-39 SDB'),
  ('AC-130 Spectre', 'GBU-44/B Viper Strike'),
  ('AC-130 Spectre', 'GBU-53/B StormBreaker'),
  ('AC-130 Spectre', 'M134 Minigun'),
  ('AC-130 Spectre', 'M61 Vulcan'),
  ('AC-47 Spooky', 'M134 Minigun'),
  ('AC-47 Spooky', 'Mitrailleuse 12,7 mm'),
  ('AC-47 Spooky', 'Mitrailleuse 7,62 mm'),
  ('AF Guardian', 'Canon de 20 mm'),
  ('AF Guardian', 'Grenades sous-marines'),
  ('AF Guardian', 'HVAR 127 mm'),
  ('AIDC AT-3 Tzu Chung', 'AIM-9 Sidewinder'),
  ('AIDC AT-3 Tzu Chung', 'Canon de 20 mm'),
  ('AIDC AT-3 Tzu Chung', 'Hsiung Feng II'),
  ('AIDC AT-3 Tzu Chung', 'Mitrailleuse 12,7 mm'),
  ('AIDC AT-3 Tzu Chung', 'Mk 20 Rockeye II'),
  ('AIDC AT-3 Tzu Chung', 'Mk 82'),
  ('AIDC AT-3 Tzu Chung', 'Mk 84'),
  ('AIDC AT-3 Tzu Chung', 'Roquettes 127 mm'),
  ('AIDC AT-3 Tzu Chung', 'Roquettes 70 mm'),
  ('AIDC AT-3 Tzu Chung', 'TC-1 Tien Chien I'),
  ('AIDC F-CK-1 Ching-kuo', 'AGM-65 Maverick'),
  ('AIDC F-CK-1 Ching-kuo', 'AIM-9 Sidewinder'),
  ('AIDC F-CK-1 Ching-kuo', 'M61 Vulcan'),
  ('AIDC F-CK-1 Ching-kuo', 'Mk 20 Rockeye II'),
  ('AIDC F-CK-1 Ching-kuo', 'Mk 82'),
  ('AIDC F-CK-1 Ching-kuo', 'Mk 84'),
  ('AIDC F-CK-1 Ching-kuo', 'TC-1 Tien Chien I'),
  ('AIDC F-CK-1 Ching-kuo', 'TC-2 Tien Chien II'),
  ('AIDC F-CK-1 Ching-kuo', 'Wan Chien'),
  ('AMX A-1 Brésilien', 'AIM-9 Sidewinder'),
  ('AMX A-1 Brésilien', 'Bernardini Mk-164 30 mm'),
  ('AMX A-1 Brésilien', 'Lizard'),
  ('AMX A-1 Brésilien', 'MAA-1 Piranha'),
  ('AMX A-1 Brésilien', 'MAR-1'),
  ('AMX A-1 Brésilien', 'Mk 82'),
  ('AMX A-1 Brésilien', 'Mk 83'),
  ('AMX International AMX', 'AIM-9 Sidewinder'),
  ('AMX International AMX', 'GBU-12 Paveway II'),
  ('AMX International AMX', 'GBU-16 Paveway II'),
  ('AMX International AMX', 'JDAM'),
  ('AMX International AMX', 'M61 Vulcan'),
  ('AMX International AMX', 'Mk 82'),
  ('AMX International AMX', 'Mk 83'),
  ('AV-8B Harrier II', 'AGM-122 Sidearm'),
  ('AV-8B Harrier II', 'AGM-65 Maverick'),
  ('AV-8B Harrier II', 'AIM-120 AMRAAM'),
  ('AV-8B Harrier II', 'AIM-9 Sidewinder'),
  ('AV-8B Harrier II', 'APKWS II'),
  ('AV-8B Harrier II', 'GAU-12 Equalizer'),
  ('AV-8B Harrier II', 'GBU-12 Paveway II'),
  ('AV-8B Harrier II', 'GBU-16 Paveway II'),
  ('AV-8B Harrier II', 'GBU-32 JDAM'),
  ('AV-8B Harrier II', 'GBU-38 JDAM'),
  ('AV-8B Harrier II', 'GBU-54 Laser JDAM'),
  ('AV-8B Harrier II', 'Hydra 70'),
  ('AV-8B Harrier II', 'Mk 20 Rockeye II'),
  ('AV-8B Harrier II', 'Mk 77'),
  ('AV-8B Harrier II', 'Mk 81'),
  ('AV-8B Harrier II', 'Mk 82'),
  ('AV-8B Harrier II', 'Mk 83'),
  ('AV-8B Harrier II', 'Zuni 127 mm'),
  ('AVIC Cloud Shadow', 'AKD-10'),
  ('AVIC Cloud Shadow', 'CS/BBM3 (YL-12)'),
  ('AVIC Cloud Shadow', 'GB-4'),
  ('Aeritalia G.91Y', 'AIM-9 Sidewinder'),
  ('Aeritalia G.91Y', 'DEFA 552'),
  ('Aeritalia G.91Y', 'SNEB 68 mm'),
  ('Aermacchi MB-326', 'AS.12'),
  ('Aermacchi MB-326', 'DEFA 553'),
  ('Aermacchi MB-326', 'Mk 82'),
  ('Aermacchi MB-326', 'SNEB 68 mm'),
  ('Aermacchi MB-339', 'AGM-65 Maverick'),
  ('Aermacchi MB-339', 'AIM-9 Sidewinder'),
  ('Aermacchi MB-339', 'Canon de 30 mm'),
  ('Aermacchi MB-339', 'M2 Browning 12,7 mm'),
  ('Aermacchi MB-339', 'Marte Mk2A'),
  ('Aermacchi MB-339', 'Matra R550 Magic'),
  ('Aermacchi MB-339', 'Mk 82'),
  ('Aermacchi MB-339', 'Mk 83'),
  ('Aermacchi MB-339', 'SNEB 68 mm'),
  ('Aermacchi MB-339', 'Zuni 127 mm'),
  ('Aero L-159 ALCA', 'AGM-65 Maverick'),
  ('Aero L-159 ALCA', 'AIM-9 Sidewinder'),
  ('Aero L-159 ALCA', 'CBU-87'),
  ('Aero L-159 ALCA', 'CRV7'),
  ('Aero L-159 ALCA', 'GBU-12 Paveway II'),
  ('Aero L-159 ALCA', 'GBU-16 Paveway II'),
  ('Aero L-159 ALCA', 'Mk 82'),
  ('Aero L-159 ALCA', 'Mk 83'),
  ('Aero L-159 ALCA', 'ZVI PL-20 Plamen 20 mm'),
  ('Aero L-29 Delfín', 'Mitrailleuse 7,62 mm'),
  ('Aero L-29 Delfín', 'S-5'),
  ('Aero L-39 Albatros', 'FAB-250'),
  ('Aero L-39 Albatros', 'GSh-23'),
  ('Aero L-39 Albatros', 'R-3S'),
  ('Aero L-39 Albatros', 'S-5'),
  ('Aero L-39NG Skyfox', 'Canon de 20 mm'),
  ('Aero L-39NG Skyfox', 'FFAR Mighty Mouse'),
  ('Aero L-39NG Skyfox', 'FZ275 LGR'),
  ('Aero L-39NG Skyfox', 'Mitrailleuse 12,7 mm'),
  ('Aero L-39NG Skyfox', 'Mk 82'),
  ('Aero L-60 Brigadýr', 'MG 15 7,92 mm'),
  ('Alenia C-27J Spartan', 'Canon de 30 mm'),
  ('Alpha Jet Allemand', 'AGM-65 Maverick'),
  ('Alpha Jet Allemand', 'AIM-9 Sidewinder'),
  ('Alpha Jet Allemand', 'BL755'),
  ('Alpha Jet Allemand', 'Bombe lisse 250 kg'),
  ('Alpha Jet Allemand', 'Mauser BK-27'),
  ('Alpha Jet Allemand', 'SNEB 68 mm'),
  ('Anduril YFQ-44A Fury', 'AIM-120 AMRAAM'),
  ('Antonov An-12', 'NR-23'),
  ('Antonov An-26', 'Mk 82'),
  ('Antonov An-72', 'GSh-23'),
  ('Antonov An-8', 'Canon de 23 mm'),
  ('Atlas Cheetah', '1000 lb GP'),
  ('Atlas Cheetah', 'DEFA 552'),
  ('Atlas Cheetah', 'Matra R530'),
  ('Atlas Cheetah', 'Python 3'),
  ('Atlas Cheetah', 'R-Darter'),
  ('Atlas Cheetah', 'SNEB 68 mm'),
  ('Atlas Cheetah', 'U-Darter'),
  ('Atlas Cheetah', 'V3B Kukri'),
  ('Atlas Cheetah', 'V3C Darter'),
  ('Atlas Impala', 'ADEN 30 mm'),
  ('Atlas Impala', 'AS.12'),
  ('Atlas Impala', 'Bombe lisse 250 kg'),
  ('Atlas Impala', 'Matra R550 Magic'),
  ('Atlas Impala', 'SNEB 68 mm'),
  ('Avia S-199', 'Bombe lisse 250 kg'),
  ('Avia S-199', 'MG 131 13 mm'),
  ('Avia S-199', 'MG 151/20'),
  ('Avro Athena', 'Browning .303 7,7 mm'),
  ('Avro Athena', 'RP-3'),
  ('Avro Canada CF-100 Canuck', 'FFAR Mighty Mouse'),
  ('Avro Canada CF-100 Canuck', 'M3 Browning 12,7 mm'),
  ('Avro Lincoln', 'Grand Slam'),
  ('Avro Lincoln', 'Hispano Mk V 20 mm'),
  ('Avro Lincoln', 'M2 Browning 12,7 mm'),
  ('Avro Shackleton', '1000 lb GP'),
  ('Avro Shackleton', 'Grenades sous-marines'),
  ('Avro Shackleton', 'Hispano Mk V 20 mm'),
  ('Avro Shackleton', 'Mk 101 Lulu'),
  ('Avro Vulcan', '1000 lb GP'),
  ('Avro Vulcan', 'AGM-45 Shrike'),
  ('Avro Vulcan', 'Blue Danube'),
  ('Avro Vulcan', 'Blue Steel'),
  ('Avro Vulcan', 'Bombe nucléaire Mk 5'),
  ('Avro Vulcan', 'Red Beard'),
  ('Avro Vulcan', 'Violet Club'),
  ('Avro Vulcan', 'WE.177'),
  ('Avro Vulcan', 'Yellow Sun'),
  ('B-1 Lancer', 'AGM-154 JSOW'),
  ('B-1 Lancer', 'AGM-158 JASSM'),
  ('B-1 Lancer', 'AGM-158C LRASM'),
  ('B-1 Lancer', 'AGM-69 SRAM'),
  ('B-1 Lancer', 'B28'),
  ('B-1 Lancer', 'B61'),
  ('B-1 Lancer', 'B83'),
  ('B-1 Lancer', 'CBU-105'),
  ('B-1 Lancer', 'CBU-87'),
  ('B-1 Lancer', 'CBU-89'),
  ('B-1 Lancer', 'CBU-97'),
  ('B-1 Lancer', 'GBU-31 JDAM'),
  ('B-1 Lancer', 'GBU-38 JDAM'),
  ('B-1 Lancer', 'GBU-54 Laser JDAM'),
  ('B-1 Lancer', 'Mk 36 DST'),
  ('B-1 Lancer', 'Mk 62 Quickstrike'),
  ('B-1 Lancer', 'Mk 65'),
  ('B-1 Lancer', 'Mk 82'),
  ('B-1 Lancer', 'Mk 84'),
  ('B-2 Spirit', 'AGM-154 JSOW'),
  ('B-2 Spirit', 'AGM-158 JASSM'),
  ('B-2 Spirit', 'AGM-158C LRASM'),
  ('B-2 Spirit', 'B61'),
  ('B-2 Spirit', 'B83'),
  ('B-2 Spirit', 'CBU-87'),
  ('B-2 Spirit', 'CBU-89'),
  ('B-2 Spirit', 'CBU-97'),
  ('B-2 Spirit', 'GBU-31 JDAM'),
  ('B-2 Spirit', 'GBU-38 JDAM'),
  ('B-2 Spirit', 'GBU-39 SDB'),
  ('B-2 Spirit', 'GBU-57 MOP'),
  ('B-2 Spirit', 'Mk 82'),
  ('B-2 Spirit', 'Mk 84'),
  ('B-29 Superfortress', '1000 lb GP'),
  ('B-29 Superfortress', '2000 lb GP'),
  ('B-29 Superfortress', '500 lb GP'),
  ('B-29 Superfortress', 'M2 Browning 12,7 mm'),
  ('B-36 Peacemaker', '2000 lb GP'),
  ('B-36 Peacemaker', 'Bombe nucléaire Mk 14'),
  ('B-36 Peacemaker', 'Bombe nucléaire Mk 15'),
  ('B-36 Peacemaker', 'Bombe nucléaire Mk 17'),
  ('B-36 Peacemaker', 'Bombe nucléaire Mk 18'),
  ('B-36 Peacemaker', 'Bombe nucléaire Mk 21'),
  ('B-36 Peacemaker', 'Bombe nucléaire Mk 24'),
  ('B-36 Peacemaker', 'Bombe nucléaire Mk 36'),
  ('B-36 Peacemaker', 'Bombe nucléaire Mk 39'),
  ('B-36 Peacemaker', 'Bombe nucléaire Mk 4'),
  ('B-36 Peacemaker', 'Bombe nucléaire Mk 5'),
  ('B-36 Peacemaker', 'Bombe nucléaire Mk 6'),
  ('B-36 Peacemaker', 'M24A1 20 mm'),
  ('B-36 Peacemaker', 'T-12 Cloudmaker'),
  ('B-45 Tornado', 'M3 Browning 12,7 mm'),
  ('B-47 Stratojet', '1000 lb GP'),
  ('B-47 Stratojet', '500 lb GP'),
  ('B-47 Stratojet', 'B28'),
  ('B-47 Stratojet', 'B41'),
  ('B-47 Stratojet', 'B43'),
  ('B-47 Stratojet', 'B53'),
  ('B-47 Stratojet', 'Bombe nucléaire Mk 15'),
  ('B-47 Stratojet', 'Bombe nucléaire Mk 39'),
  ('B-47 Stratojet', 'M24A1 20 mm'),
  ('B-50 Superfortress', 'Canon de 20 mm'),
  ('B-50 Superfortress', 'Grand Slam'),
  ('B-50 Superfortress', 'M2 Browning 12,7 mm'),
  ('B-50 Superfortress', 'T-12 Cloudmaker'),
  ('B-50 Superfortress', 'Tallboy'),
  ('B-52 Stratofortress', '500 lb GP'),
  ('B-52 Stratofortress', 'AGM-129 ACM'),
  ('B-52 Stratofortress', 'AGM-154 JSOW'),
  ('B-52 Stratofortress', 'AGM-158 JASSM'),
  ('B-52 Stratofortress', 'AGM-28 Hound Dog'),
  ('B-52 Stratofortress', 'AGM-69 SRAM'),
  ('B-52 Stratofortress', 'AGM-84 Harpoon'),
  ('B-52 Stratofortress', 'AGM-86 ALCM'),
  ('B-52 Stratofortress', 'B28'),
  ('B-52 Stratofortress', 'B41'),
  ('B-52 Stratofortress', 'B53'),
  ('B-52 Stratofortress', 'B61'),
  ('B-52 Stratofortress', 'B83'),
  ('B-52 Stratofortress', 'Bombe nucléaire Mk 39'),
  ('B-52 Stratofortress', 'GBU-31 JDAM'),
  ('B-52 Stratofortress', 'M117'),
  ('B-52 Stratofortress', 'M61 Vulcan'),
  ('B-52 Stratofortress', 'Mines navales'),
  ('B-52 Stratofortress', 'Mk 84'),
  ('B-52 Stratofortress', 'Popeye'),
  ('B-58 Hustler', 'B43'),
  ('B-58 Hustler', 'B53'),
  ('B-58 Hustler', 'B61'),
  ('B-58 Hustler', 'Bombe nucléaire Mk 39'),
  ('B-58 Hustler', 'M61 Vulcan'),
  ('B-66 Destroyer', 'M24A1 20 mm'),
  ('B-66 Destroyer', 'Mk 83'),
  ('BAC Strikemaster', '500 lb GP'),
  ('BAC Strikemaster', 'Bombes au napalm'),
  ('BAC Strikemaster', 'Mitrailleuse 12,7 mm'),
  ('BAC Strikemaster', 'Mitrailleuse 7,62 mm'),
  ('BAC Strikemaster', 'SNEB 68 mm'),
  ('BAC Strikemaster', 'SURA 80 mm'),
  ('BAE Hawk', 'A-Darter'),
  ('BAE Hawk', 'ADEN 30 mm'),
  ('BAE Hawk', 'AIM-9 Sidewinder'),
  ('BAE Hawk', 'ASRAAM'),
  ('BAE Hawk', 'Al Tariq'),
  ('BAE Hawk', 'CRV7'),
  ('BAE Hawk', 'Mk 82'),
  ('BAE Hawk', 'R-60'),
  ('BAE Hawk', 'SAAW'),
  ('BAE Hawk', 'SNEB 68 mm'),
  ('BAE Hawk', 'Umbani'),
  ('BAE Sea Harrier', 'ADEN 30 mm'),
  ('BAE Sea Harrier', 'AIM-120 AMRAAM'),
  ('BAE Sea Harrier', 'AIM-9 Sidewinder'),
  ('BAE Sea Harrier', 'ALARM'),
  ('BAE Sea Harrier', 'BL755'),
  ('BAE Sea Harrier', 'Martel AS-37'),
  ('BAE Sea Harrier', 'SNEB 68 mm'),
  ('BAE Sea Harrier', 'Sea Eagle'),
  ('BAE Sea Harrier', 'WE.177'),
  ('BAE Systems Nimrod MRA4', 'Sting Ray'),
  ('Bayraktar Akıncı', 'EREN'),
  ('Bayraktar Akıncı', 'HGK'),
  ('Bayraktar Akıncı', 'KGK-82'),
  ('Bayraktar Akıncı', 'LGK-82'),
  ('Bayraktar Akıncı', 'MAM-L'),
  ('Bayraktar Akıncı', 'NEB'),
  ('Bayraktar Akıncı', 'Teber'),
  ('Bayraktar Kızılelma', 'Gökdoğan'),
  ('Bayraktar TB2', 'Bozok'),
  ('Bayraktar TB2', 'Cirit'),
  ('Bayraktar TB2', 'KAYI-30'),
  ('Bayraktar TB2', 'Kemankeş 1'),
  ('Bayraktar TB2', 'MAM-C'),
  ('Bayraktar TB2', 'MAM-L'),
  ('Bayraktar TB2', 'TOGAN'),
  ('Bayraktar TB2', 'UMTAS'),
  ('Bayraktar TB3', 'Bozok'),
  ('Bayraktar TB3', 'Cirit'),
  ('Bayraktar TB3', 'IHA-122'),
  ('Bayraktar TB3', 'KUZGUN'),
  ('Bayraktar TB3', 'Kemankeş 1'),
  ('Bayraktar TB3', 'MAM-C'),
  ('Bayraktar TB3', 'MAM-L'),
  ('Bayraktar TB3', 'MAM-T'),
  ('Bayraktar TB3', 'TOGAN'),
  ('Bayraktar TB3', 'UMTAS'),
  ('Beriev A-50', 'GSh-23'),
  ('Beriev Be-12 Chaïka', 'AT-1'),
  ('Beriev Be-12 Chaïka', 'Grenades sous-marines'),
  ('Beriev Be-12 Chaïka', 'SK-1'),
  ('Beriev Be-6', 'Berezin UB 12,7 mm'),
  ('Beriev Be-6', 'Mines navales'),
  ('Beriev Be-6', 'NR-23'),
  ('Blackburn Buccaneer', '1000 lb GP'),
  ('Blackburn Buccaneer', 'AIM-9 Sidewinder'),
  ('Blackburn Buccaneer', 'AS-30'),
  ('Blackburn Buccaneer', 'BL755'),
  ('Blackburn Buccaneer', 'GBU-16 Paveway II'),
  ('Blackburn Buccaneer', 'Martel AJ-168'),
  ('Blackburn Buccaneer', 'Martel AS-37'),
  ('Blackburn Buccaneer', 'Raptor'),
  ('Blackburn Buccaneer', 'Red Beard'),
  ('Blackburn Buccaneer', 'SNEB 68 mm'),
  ('Blackburn Buccaneer', 'Sea Eagle'),
  ('Blackburn Buccaneer', 'WE.177'),
  ('Boeing X-45', 'GBU-39 SDB'),
  ('Boeing YAL-1', 'Laser chimique oxygène-iode (COIL)'),
  ('Boulton Paul Balliol', 'Mitrailleuse 7,7 mm'),
  ('Boulton Paul Balliol', 'RP-3'),
  ('Breguet Alizé', 'AS.12'),
  ('Breguet Alizé', 'Grenades sous-marines'),
  ('Breguet Alizé', 'Mk 46'),
  ('Breguet Alizé', 'SNEB 68 mm'),
  ('Breguet Atlantique', 'AM39 Exocet'),
  ('Breguet Atlantique', 'GBU-12 Paveway II'),
  ('Breguet Atlantique', 'Grenades sous-marines'),
  ('Breguet Atlantique', 'Mines navales'),
  ('Breguet Atlantique', 'Mk 46'),
  ('Britten-Norman Defender', 'Mitrailleuse 7,62 mm'),
  ('C-123 Provider', 'CBU-68/B'),
  ('C-130 Hercules', 'AGM-158 JASSM'),
  ('C-130 Hercules', 'BLU-82'),
  ('C-130 Hercules', 'GBU-43/B MOAB'),
  ('C-130 Hercules', 'M-121'),
  ('CAC CA-27 Sabre', '1000 lb GP'),
  ('CAC CA-27 Sabre', 'ADEN 30 mm'),
  ('CAC CA-27 Sabre', 'AIM-9 Sidewinder'),
  ('CAC CA-27 Sabre', 'SURA 80 mm'),
  ('CAIG Wing Loong', 'AKD-10'),
  ('CAIG Wing Loong', 'BRM-1'),
  ('CAIG Wing Loong', 'FT-10'),
  ('CAIG Wing Loong', 'FT-7'),
  ('CAIG Wing Loong', 'FT-9'),
  ('CAIG Wing Loong', 'GB-4'),
  ('CAIG Wing Loong', 'GB-7'),
  ('CASA 2.111', 'Bombe lisse 250 kg'),
  ('CASA 2.111', 'Breda-SAFAT 12,7 mm'),
  ('CASA 2.111', 'MG 15 7,92 mm'),
  ('CASA C-101 Aviojet', 'AGM-65 Maverick'),
  ('CASA C-101 Aviojet', 'Bombe lisse 250 kg'),
  ('CASA C-101 Aviojet', 'DEFA 553'),
  ('CASA C-101 Aviojet', 'M3 Browning 12,7 mm'),
  ('CASA C-101 Aviojet', 'Shafrir 2'),
  ('CASA/IPTN CN-235', 'AGM-114 Hellfire'),
  ('CASA/IPTN CN-235', 'AM39 Exocet'),
  ('CASA/IPTN CN-235', 'Canon de 30 mm'),
  ('CASA/IPTN CN-235', 'Mk 46'),
  ('CASA/IPTN CN-235', 'Roquettes 70 mm'),
  ('CASC CH-4 Rainbow', 'AKD-10'),
  ('CASC CH-4 Rainbow', 'AR-1'),
  ('CASC CH-4 Rainbow', 'AR-2'),
  ('CASC CH-4 Rainbow', 'BRM-1'),
  ('CASC CH-4 Rainbow', 'FT-10'),
  ('CASC CH-4 Rainbow', 'FT-7'),
  ('CASC CH-4 Rainbow', 'FT-9'),
  ('CASC CH-4 Rainbow', 'GB-4'),
  ('CASC CH-4 Rainbow', 'GB-7'),
  ('CASC CH-5 Rainbow', 'AR-1'),
  ('Canadair CP-107 Argus', 'Grenade Mk 54'),
  ('Canadair CP-107 Argus', 'Mk 46'),
  ('Canadair CP-107 Argus', 'Torpille Mk 30'),
  ('Canadair CP-107 Argus', 'Torpille Mk 43'),
  ('Canadair CP-107 Argus', 'Torpille Mk 44'),
  ('Canadair Sabre', '1000 lb GP'),
  ('Canadair Sabre', 'AIM-9 Sidewinder'),
  ('Canadair Sabre', 'Bombes au napalm'),
  ('Canadair Sabre', 'HVAR 127 mm'),
  ('Canadair Sabre', 'M3 Browning 12,7 mm'),
  ('Canadair Sabre', 'SNEB 68 mm'),
  ('Cavalier Mustang', 'Mitrailleuse 12,7 mm'),
  ('Cessna AC-208 Combat Caravan', 'AGM-114 Hellfire'),
  ('Cessna O-2 Skymaster', 'FFAR Mighty Mouse'),
  ('Cessna O-2 Skymaster', 'M134 Minigun'),
  ('Chengdu FC-1/JF-17', 'C-705'),
  ('Chengdu FC-1/JF-17', 'C-802A'),
  ('Chengdu FC-1/JF-17', 'CM-102'),
  ('Chengdu FC-1/JF-17', 'CM-400AKG'),
  ('Chengdu FC-1/JF-17', 'GBU-10 Paveway II'),
  ('Chengdu FC-1/JF-17', 'GBU-12 Paveway II'),
  ('Chengdu FC-1/JF-17', 'GBU-16 Paveway II'),
  ('Chengdu FC-1/JF-17', 'GSh-23'),
  ('Chengdu FC-1/JF-17', 'H-2 SOW'),
  ('Chengdu FC-1/JF-17', 'H-4 SOW'),
  ('Chengdu FC-1/JF-17', 'HAFR-1'),
  ('Chengdu FC-1/JF-17', 'HAFR-2'),
  ('Chengdu FC-1/JF-17', 'LD-10'),
  ('Chengdu FC-1/JF-17', 'LS-6'),
  ('Chengdu FC-1/JF-17', 'LT-2'),
  ('Chengdu FC-1/JF-17', 'MAR-1'),
  ('Chengdu FC-1/JF-17', 'Matra Durandal'),
  ('Chengdu FC-1/JF-17', 'Mk 20 Rockeye II'),
  ('Chengdu FC-1/JF-17', 'Mk 82'),
  ('Chengdu FC-1/JF-17', 'Mk 83'),
  ('Chengdu FC-1/JF-17', 'Mk 84'),
  ('Chengdu FC-1/JF-17', 'PL-10'),
  ('Chengdu FC-1/JF-17', 'PL-12'),
  ('Chengdu FC-1/JF-17', 'PL-15'),
  ('Chengdu FC-1/JF-17', 'PL-5'),
  ('Chengdu FC-1/JF-17', 'PL-9'),
  ('Chengdu FC-1/JF-17', 'RPB-1'),
  ('Chengdu FC-1/JF-17', 'Ra''ad-II'),
  ('Chengdu FC-1/JF-17', 'Taimoor'),
  ('Chengdu J-10', 'Bombe lisse 250 kg'),
  ('Chengdu J-10', 'Bombe lisse 500 kg'),
  ('Chengdu J-10', 'FT-1'),
  ('Chengdu J-10', 'GBU-250'),
  ('Chengdu J-10', 'GSh-23'),
  ('Chengdu J-10', 'KD-88'),
  ('Chengdu J-10', 'LS-500J'),
  ('Chengdu J-10', 'LS-6'),
  ('Chengdu J-10', 'LT-2'),
  ('Chengdu J-10', 'PL-10'),
  ('Chengdu J-10', 'PL-12'),
  ('Chengdu J-10', 'PL-15'),
  ('Chengdu J-10', 'PL-8'),
  ('Chengdu J-10', 'Roquettes 90 mm'),
  ('Chengdu J-10', 'YJ-83'),
  ('Chengdu J-10', 'YJ-91'),
  ('Chengdu J-20', 'PL-10'),
  ('Chengdu J-20', 'PL-12'),
  ('Chengdu J-20', 'PL-15'),
  ('Chengdu J-7', 'AIM-9 Sidewinder'),
  ('Chengdu J-7', 'Bombe lisse 250 kg'),
  ('Chengdu J-7', 'Bombe lisse 50 kg'),
  ('Chengdu J-7', 'Bombe lisse 500 kg'),
  ('Chengdu J-7', 'Matra R550 Magic'),
  ('Chengdu J-7', 'NR-30'),
  ('Chengdu J-7', 'PL-2'),
  ('Chengdu J-7', 'PL-5'),
  ('Chengdu J-7', 'PL-7'),
  ('Chengdu J-7', 'PL-8'),
  ('Chengdu J-7', 'PL-9'),
  ('Chengdu J-7', 'R-3S'),
  ('Chengdu J-7', 'Roquettes 55 mm'),
  ('Chengdu J-7', 'Roquettes 90 mm'),
  ('Convair C-131 Samaritan', 'M134 Minigun'),
  ('Convair Model 48 Charger', 'Mitrailleuse 7,62 mm'),
  ('Dassault MD 315 Flamant', 'AS.11'),
  ('Dassault MD 315 Flamant', 'Mitrailleuse 12,7 mm'),
  ('Dassault MD 315 Flamant', 'Roquettes 105 mm'),
  ('Dassault MD 315 Flamant', 'SNEB 68 mm'),
  ('EA-18G Growler', 'AGM-88 HARM'),
  ('EA-18G Growler', 'AIM-120 AMRAAM'),
  ('EA-6B Prowler', 'AGM-45 Shrike'),
  ('EA-6B Prowler', 'AGM-88 HARM'),
  ('Elbit Hermes 450', 'Mikholit'),
  ('Elbit Hermes 450', 'Spike'),
  ('Embraer EMB 111 Bandeirulha', 'Roquettes 70 mm'),
  ('Embraer EMB-312 Tucano', 'Canon de 20 mm'),
  ('Embraer EMB-312 Tucano', 'HVAR 127 mm'),
  ('Embraer EMB-312 Tucano', 'M3 Browning 12,7 mm'),
  ('Embraer EMB-312 Tucano', 'Mitrailleuse 7,62 mm'),
  ('Embraer EMB-312 Tucano', 'Mk 81'),
  ('Embraer EMB-312 Tucano', 'Mk 82'),
  ('Embraer EMB-312 Tucano', 'Roquettes 37 mm'),
  ('Embraer EMB-312 Tucano', 'Roquettes 70 mm'),
  ('Embraer EMB-314 Super Tucano', 'AGM-65 Maverick'),
  ('Embraer EMB-314 Super Tucano', 'AIM-9 Sidewinder'),
  ('Embraer EMB-314 Super Tucano', 'APKWS II'),
  ('Embraer EMB-314 Super Tucano', 'BINC-300'),
  ('Embraer EMB-314 Super Tucano', 'BLG-252'),
  ('Embraer EMB-314 Super Tucano', 'Canon de 20 mm'),
  ('Embraer EMB-314 Super Tucano', 'Cirit'),
  ('Embraer EMB-314 Super Tucano', 'GBU-12 Paveway II'),
  ('Embraer EMB-314 Super Tucano', 'GBU-58 Paveway II'),
  ('Embraer EMB-314 Super Tucano', 'Griffin LGB'),
  ('Embraer EMB-314 Super Tucano', 'Lizard'),
  ('Embraer EMB-314 Super Tucano', 'M117'),
  ('Embraer EMB-314 Super Tucano', 'M3 Browning 12,7 mm'),
  ('Embraer EMB-314 Super Tucano', 'MAA-1 Piranha'),
  ('Embraer EMB-314 Super Tucano', 'Mk 81'),
  ('Embraer EMB-314 Super Tucano', 'Mk 82'),
  ('Embraer EMB-314 Super Tucano', 'Python 3'),
  ('Embraer EMB-314 Super Tucano', 'Python 4'),
  ('Embraer EMB-314 Super Tucano', 'Roquettes 70 mm'),
  ('Embraer EMB-326 Xavante', 'AS.12'),
  ('English Electric Canberra', '1000 lb GP'),
  ('English Electric Canberra', '500 lb GP'),
  ('English Electric Canberra', 'AS-30'),
  ('English Electric Canberra', 'B28'),
  ('English Electric Canberra', 'B43'),
  ('English Electric Canberra', 'B57'),
  ('English Electric Canberra', 'Bombe nucléaire Mk 7'),
  ('English Electric Canberra', 'Hispano Mk V 20 mm'),
  ('English Electric Canberra', 'Mitrailleuse 7,62 mm'),
  ('English Electric Canberra', 'Red Beard'),
  ('English Electric Canberra', 'Roquettes 51 mm'),
  ('English Electric Canberra', 'SNEB 68 mm'),
  ('English Electric Canberra', 'WE.177'),
  ('English Electric Lightning', '1000 lb GP'),
  ('English Electric Lightning', 'ADEN 30 mm'),
  ('English Electric Lightning', 'Firestreak'),
  ('English Electric Lightning', 'Red Top'),
  ('English Electric Lightning', 'SNEB 68 mm'),
  ('Eurofighter Typhoon Allemand', 'AIM-120 AMRAAM'),
  ('Eurofighter Typhoon Allemand', 'AIM-9 Sidewinder'),
  ('Eurofighter Typhoon Allemand', 'GBU-16 Paveway II'),
  ('Eurofighter Typhoon Allemand', 'IRIS-T'),
  ('Eurofighter Typhoon Allemand', 'Mauser BK-27'),
  ('Eurofighter Typhoon Allemand', 'Meteor'),
  ('Eurofighter Typhoon Anglais', 'AIM-120 AMRAAM'),
  ('Eurofighter Typhoon Anglais', 'ASRAAM'),
  ('Eurofighter Typhoon Anglais', 'Brimstone'),
  ('Eurofighter Typhoon Anglais', 'GBU-12 Paveway II'),
  ('Eurofighter Typhoon Anglais', 'GBU-16 Paveway II'),
  ('Eurofighter Typhoon Anglais', 'Mauser BK-27'),
  ('Eurofighter Typhoon Anglais', 'Meteor'),
  ('Eurofighter Typhoon Anglais', 'Paveway IV'),
  ('Eurofighter Typhoon Anglais', 'Storm Shadow'),
  ('Eurofighter Typhoon Italien', 'AIM-120 AMRAAM'),
  ('Eurofighter Typhoon Italien', 'AIM-9 Sidewinder'),
  ('Eurofighter Typhoon Italien', 'GBU-16 Paveway II'),
  ('Eurofighter Typhoon Italien', 'IRIS-T'),
  ('Eurofighter Typhoon Italien', 'Mauser BK-27'),
  ('Eurofighter Typhoon Italien', 'Meteor'),
  ('Eurofighter Typhoon Italien', 'Storm Shadow'),
  ('F-100 Super Sabre', 'AGM-12 Bullpup'),
  ('F-100 Super Sabre', 'AGM-45 Shrike'),
  ('F-100 Super Sabre', 'AIM-9 Sidewinder'),
  ('F-100 Super Sabre', 'B28'),
  ('F-100 Super Sabre', 'B43'),
  ('F-100 Super Sabre', 'Bombe nucléaire Mk 7'),
  ('F-100 Super Sabre', 'Bombes au napalm'),
  ('F-100 Super Sabre', 'FFAR Mighty Mouse'),
  ('F-100 Super Sabre', 'M39'),
  ('F-100 Super Sabre', 'Mk 82'),
  ('F-100 Super Sabre', 'Zuni 127 mm'),
  ('F-101 Voodoo', 'AIM-4 Falcon'),
  ('F-101 Voodoo', 'AIR-2 Genie'),
  ('F-101 Voodoo', 'B28'),
  ('F-101 Voodoo', 'B43'),
  ('F-101 Voodoo', 'B57'),
  ('F-101 Voodoo', 'Bombe nucléaire Mk 7'),
  ('F-101 Voodoo', 'M39'),
  ('F-102 Delta Dagger', 'AIM-26 Falcon'),
  ('F-102 Delta Dagger', 'AIM-4 Falcon'),
  ('F-102 Delta Dagger', 'FFAR Mighty Mouse'),
  ('F-104 Starfighter', 'AIM-9 Sidewinder'),
  ('F-104 Starfighter', 'B28'),
  ('F-104 Starfighter', 'B43'),
  ('F-104 Starfighter', 'Bombes au napalm'),
  ('F-104 Starfighter', 'FFAR Mighty Mouse'),
  ('F-104 Starfighter', 'M117'),
  ('F-104 Starfighter', 'M61 Vulcan'),
  ('F-104 Starfighter', 'Mk 82'),
  ('F-104 Starfighter Allemand', 'AIM-9 Sidewinder'),
  ('F-104 Starfighter Allemand', 'AS.34 Kormoran'),
  ('F-104 Starfighter Allemand', 'B43'),
  ('F-104 Starfighter Allemand', 'B61'),
  ('F-104 Starfighter Allemand', 'M61 Vulcan'),
  ('F-104 Starfighter Allemand', 'Mk 82'),
  ('F-104 Starfighter Allemand', 'SNEB 68 mm'),
  ('F-104S Starfighter Italien', '500 lb GP'),
  ('F-104S Starfighter Italien', 'AIM-7 Sparrow'),
  ('F-104S Starfighter Italien', 'AIM-9 Sidewinder'),
  ('F-104S Starfighter Italien', 'Aspide'),
  ('F-104S Starfighter Italien', 'Bombes au napalm'),
  ('F-104S Starfighter Italien', 'M61 Vulcan'),
  ('F-105 Thunderchief', '1000 lb GP'),
  ('F-105 Thunderchief', 'AGM-12 Bullpup'),
  ('F-105 Thunderchief', 'AGM-45 Shrike'),
  ('F-105 Thunderchief', 'AGM-78 Standard ARM'),
  ('F-105 Thunderchief', 'AIM-9 Sidewinder'),
  ('F-105 Thunderchief', 'B28'),
  ('F-105 Thunderchief', 'B43'),
  ('F-105 Thunderchief', 'B57'),
  ('F-105 Thunderchief', 'B61'),
  ('F-105 Thunderchief', 'CBU-24'),
  ('F-105 Thunderchief', 'FFAR Mighty Mouse'),
  ('F-105 Thunderchief', 'M117'),
  ('F-105 Thunderchief', 'M118'),
  ('F-105 Thunderchief', 'M61 Vulcan'),
  ('F-105 Thunderchief', 'Mk 82'),
  ('F-106 Delta Dart', 'AIM-4 Falcon'),
  ('F-106 Delta Dart', 'AIR-2 Genie'),
  ('F-106 Delta Dart', 'M61 Vulcan'),
  ('F-111 Aardvark', 'AGM-130'),
  ('F-111 Aardvark', 'AGM-69 SRAM'),
  ('F-111 Aardvark', 'AIM-9 Sidewinder'),
  ('F-111 Aardvark', 'B43'),
  ('F-111 Aardvark', 'B61'),
  ('F-111 Aardvark', 'BLU-109'),
  ('F-111 Aardvark', 'CBU-87'),
  ('F-111 Aardvark', 'GBU-10 Paveway II'),
  ('F-111 Aardvark', 'GBU-12 Paveway II'),
  ('F-111 Aardvark', 'GBU-15'),
  ('F-111 Aardvark', 'GBU-28'),
  ('F-111 Aardvark', 'M117'),
  ('F-111 Aardvark', 'M61 Vulcan'),
  ('F-111 Aardvark', 'Matra Durandal'),
  ('F-111 Aardvark', 'Mk 82'),
  ('F-111 Aardvark', 'Mk 83'),
  ('F-111 Aardvark', 'Mk 84'),
  ('F-111B', 'AIM-54 Phoenix'),
  ('F-117 Nighthawk', 'B57'),
  ('F-117 Nighthawk', 'B61'),
  ('F-117 Nighthawk', 'BLU-109'),
  ('F-117 Nighthawk', 'GBU-10 Paveway II'),
  ('F-117 Nighthawk', 'GBU-12 Paveway II'),
  ('F-117 Nighthawk', 'GBU-27 Paveway III'),
  ('F-117 Nighthawk', 'GBU-31 JDAM'),
  ('F-14 Tomcat', 'AIM-54 Phoenix'),
  ('F-14 Tomcat', 'AIM-7 Sparrow'),
  ('F-14 Tomcat', 'AIM-9 Sidewinder'),
  ('F-14 Tomcat', 'GBU-10 Paveway II'),
  ('F-14 Tomcat', 'GBU-12 Paveway II'),
  ('F-14 Tomcat', 'GBU-16 Paveway II'),
  ('F-14 Tomcat', 'GBU-24 Paveway III'),
  ('F-14 Tomcat', 'GBU-31 JDAM'),
  ('F-14 Tomcat', 'GBU-38 JDAM'),
  ('F-14 Tomcat', 'M61 Vulcan'),
  ('F-14 Tomcat', 'Mk 20 Rockeye II'),
  ('F-14 Tomcat', 'Mk 84'),
  ('F-14 Tomcat', 'Zuni 127 mm'),
  ('F-15 Eagle', 'AIM-120 AMRAAM'),
  ('F-15 Eagle', 'AIM-7 Sparrow'),
  ('F-15 Eagle', 'AIM-9 Sidewinder'),
  ('F-15 Eagle', 'GBU-15'),
  ('F-15 Eagle', 'JDAM'),
  ('F-15 Eagle', 'M61 Vulcan'),
  ('F-15 Eagle', 'Mk 82'),
  ('F-15 Eagle', 'Popeye'),
  ('F-15 Eagle', 'Python 3'),
  ('F-15 Eagle', 'Python 4'),
  ('F-15E Strike Eagle', 'AGM-130'),
  ('F-15E Strike Eagle', 'AGM-154 JSOW'),
  ('F-15E Strike Eagle', 'AGM-158 JASSM'),
  ('F-15E Strike Eagle', 'AGM-65 Maverick'),
  ('F-15E Strike Eagle', 'AGM-84H/K SLAM-ER'),
  ('F-15E Strike Eagle', 'AIM-120 AMRAAM'),
  ('F-15E Strike Eagle', 'AIM-7 Sparrow'),
  ('F-15E Strike Eagle', 'AIM-9 Sidewinder'),
  ('F-15E Strike Eagle', 'APKWS II'),
  ('F-15E Strike Eagle', 'B61'),
  ('F-15E Strike Eagle', 'CBU-105'),
  ('F-15E Strike Eagle', 'CBU-107'),
  ('F-15E Strike Eagle', 'CBU-87'),
  ('F-15E Strike Eagle', 'CBU-89'),
  ('F-15E Strike Eagle', 'CBU-97'),
  ('F-15E Strike Eagle', 'GBU-10 Paveway II'),
  ('F-15E Strike Eagle', 'GBU-12 Paveway II'),
  ('F-15E Strike Eagle', 'GBU-15'),
  ('F-15E Strike Eagle', 'GBU-24 Paveway III'),
  ('F-15E Strike Eagle', 'GBU-27 Paveway III'),
  ('F-15E Strike Eagle', 'GBU-28'),
  ('F-15E Strike Eagle', 'GBU-31 JDAM'),
  ('F-15E Strike Eagle', 'GBU-38 JDAM'),
  ('F-15E Strike Eagle', 'GBU-39 SDB'),
  ('F-15E Strike Eagle', 'GBU-54 Laser JDAM'),
  ('F-15E Strike Eagle', 'IRIS-T'),
  ('F-15E Strike Eagle', 'M61 Vulcan'),
  ('F-15E Strike Eagle', 'Matra Durandal'),
  ('F-15E Strike Eagle', 'Mk 82'),
  ('F-15E Strike Eagle', 'Mk 84'),
  ('F-15EX Eagle II', 'AGM-154 JSOW'),
  ('F-15EX Eagle II', 'AGM-158 JASSM'),
  ('F-15EX Eagle II', 'AGM-65 Maverick'),
  ('F-15EX Eagle II', 'AGM-88 HARM'),
  ('F-15EX Eagle II', 'AIM-120 AMRAAM'),
  ('F-15EX Eagle II', 'AIM-9 Sidewinder'),
  ('F-15EX Eagle II', 'B61'),
  ('F-15EX Eagle II', 'CBU-105'),
  ('F-15EX Eagle II', 'CBU-107'),
  ('F-15EX Eagle II', 'CBU-87'),
  ('F-15EX Eagle II', 'CBU-89'),
  ('F-15EX Eagle II', 'CBU-97'),
  ('F-15EX Eagle II', 'GBU-10 Paveway II'),
  ('F-15EX Eagle II', 'GBU-12 Paveway II'),
  ('F-15EX Eagle II', 'GBU-24 Paveway III'),
  ('F-15EX Eagle II', 'GBU-27 Paveway III'),
  ('F-15EX Eagle II', 'GBU-28'),
  ('F-15EX Eagle II', 'GBU-31 JDAM'),
  ('F-15EX Eagle II', 'GBU-38 JDAM'),
  ('F-15EX Eagle II', 'GBU-39 SDB'),
  ('F-15EX Eagle II', 'GBU-53/B StormBreaker'),
  ('F-15EX Eagle II', 'GBU-54 Laser JDAM'),
  ('F-15EX Eagle II', 'M61 Vulcan'),
  ('F-15EX Eagle II', 'Mk 82'),
  ('F-15EX Eagle II', 'Mk 84'),
  ('F-15I Ra''am', 'AIM-120 AMRAAM'),
  ('F-15I Ra''am', 'AIM-9 Sidewinder'),
  ('F-15I Ra''am', 'GBU-31 JDAM'),
  ('F-15I Ra''am', 'GBU-39 SDB'),
  ('F-15I Ra''am', 'M61 Vulcan'),
  ('F-15I Ra''am', 'Mk 84'),
  ('F-15I Ra''am', 'Popeye'),
  ('F-15I Ra''am', 'Python 5'),
  ('F-15I Ra''am', 'Spice'),
  ('F-16 Fighting Falcon', 'AGM-119 Penguin'),
  ('F-16 Fighting Falcon', 'AGM-154 JSOW'),
  ('F-16 Fighting Falcon', 'AGM-158 JASSM'),
  ('F-16 Fighting Falcon', 'AGM-65 Maverick'),
  ('F-16 Fighting Falcon', 'AGM-84 Harpoon'),
  ('F-16 Fighting Falcon', 'AGM-88 HARM'),
  ('F-16 Fighting Falcon', 'AIM-120 AMRAAM'),
  ('F-16 Fighting Falcon', 'AIM-7 Sparrow'),
  ('F-16 Fighting Falcon', 'AIM-9 Sidewinder'),
  ('F-16 Fighting Falcon', 'APKWS II'),
  ('F-16 Fighting Falcon', 'B61'),
  ('F-16 Fighting Falcon', 'B83'),
  ('F-16 Fighting Falcon', 'CBU-87'),
  ('F-16 Fighting Falcon', 'CBU-89'),
  ('F-16 Fighting Falcon', 'CBU-97'),
  ('F-16 Fighting Falcon', 'CRV7'),
  ('F-16 Fighting Falcon', 'GBU-10 Paveway II'),
  ('F-16 Fighting Falcon', 'GBU-12 Paveway II'),
  ('F-16 Fighting Falcon', 'GBU-24 Paveway III'),
  ('F-16 Fighting Falcon', 'GBU-27 Paveway III'),
  ('F-16 Fighting Falcon', 'GBU-39 SDB'),
  ('F-16 Fighting Falcon', 'Hydra 70'),
  ('F-16 Fighting Falcon', 'IRIS-T'),
  ('F-16 Fighting Falcon', 'JDAM'),
  ('F-16 Fighting Falcon', 'M61 Vulcan'),
  ('F-16 Fighting Falcon', 'Mk 82'),
  ('F-16 Fighting Falcon', 'Mk 83'),
  ('F-16 Fighting Falcon', 'Mk 84'),
  ('F-16 Fighting Falcon', 'Python 4'),
  ('F-16 Fighting Falcon', 'Python 5'),
  ('F-16 Fighting Falcon', 'Zuni 127 mm'),
  ('F-16I Sufa', 'AGM-65 Maverick'),
  ('F-16I Sufa', 'AIM-120 AMRAAM'),
  ('F-16I Sufa', 'AIM-9 Sidewinder'),
  ('F-16I Sufa', 'Delilah'),
  ('F-16I Sufa', 'Derby'),
  ('F-16I Sufa', 'GBU-12 Paveway II'),
  ('F-16I Sufa', 'GBU-31 JDAM'),
  ('F-16I Sufa', 'GBU-38 JDAM'),
  ('F-16I Sufa', 'GBU-39 SDB'),
  ('F-16I Sufa', 'M61 Vulcan'),
  ('F-16I Sufa', 'Popeye'),
  ('F-16I Sufa', 'Python 5'),
  ('F-16I Sufa', 'Rampage'),
  ('F-16I Sufa', 'Spice'),
  ('F-16XL', 'AIM-9 Sidewinder'),
  ('F-16XL', 'M61 Vulcan'),
  ('F-16XL', 'Mk 82'),
  ('F-20 Tigershark', 'AGM-65 Maverick'),
  ('F-20 Tigershark', 'AIM-7 Sparrow'),
  ('F-20 Tigershark', 'AIM-9 Sidewinder'),
  ('F-20 Tigershark', 'M39'),
  ('F-20 Tigershark', 'Mk 82'),
  ('F-22 Raptor', 'AIM-120 AMRAAM'),
  ('F-22 Raptor', 'AIM-9 Sidewinder'),
  ('F-22 Raptor', 'GBU-32 JDAM'),
  ('F-22 Raptor', 'GBU-39 SDB'),
  ('F-22 Raptor', 'M61 Vulcan'),
  ('F-35 Lightning II', 'AGM-154 JSOW'),
  ('F-35 Lightning II', 'AGM-158 JASSM'),
  ('F-35 Lightning II', 'AIM-120 AMRAAM'),
  ('F-35 Lightning II', 'AIM-9 Sidewinder'),
  ('F-35 Lightning II', 'ASRAAM'),
  ('F-35 Lightning II', 'B61'),
  ('F-35 Lightning II', 'GAU-22/A 25 mm'),
  ('F-35 Lightning II', 'GBU-12 Paveway II'),
  ('F-35 Lightning II', 'GBU-31 JDAM'),
  ('F-35 Lightning II', 'GBU-39 SDB'),
  ('F-35 Lightning II', 'GBU-53/B StormBreaker'),
  ('F-35 Lightning II Italien', 'AIM-120 AMRAAM'),
  ('F-35 Lightning II Italien', 'AIM-9 Sidewinder'),
  ('F-35 Lightning II Italien', 'GAU-22/A 25 mm'),
  ('F-35 Lightning II Italien', 'GBU-12 Paveway II'),
  ('F-35 Lightning II Italien', 'GBU-39 SDB'),
  ('F-35 Lightning II Italien', 'JDAM'),
  ('F-35B Lightning II Anglais', 'AIM-120 AMRAAM'),
  ('F-35B Lightning II Anglais', 'AIM-9 Sidewinder'),
  ('F-35B Lightning II Anglais', 'ASRAAM'),
  ('F-35B Lightning II Anglais', 'GAU-22/A 25 mm'),
  ('F-35B Lightning II Anglais', 'GBU-39 SDB'),
  ('F-35B Lightning II Anglais', 'JDAM'),
  ('F-35B Lightning II Anglais', 'Paveway IV'),
  ('F-35I Adir', 'AIM-120 AMRAAM'),
  ('F-35I Adir', 'AIM-9 Sidewinder'),
  ('F-35I Adir', 'GAU-22/A 25 mm'),
  ('F-35I Adir', 'GBU-31 JDAM'),
  ('F-35I Adir', 'GBU-39 SDB'),
  ('F-4 Phantom II', 'AGM-45 Shrike'),
  ('F-4 Phantom II', 'AGM-62 Walleye'),
  ('F-4 Phantom II', 'AGM-65 Maverick'),
  ('F-4 Phantom II', 'AGM-78 Standard ARM'),
  ('F-4 Phantom II', 'AGM-88 HARM'),
  ('F-4 Phantom II', 'AIM-4 Falcon'),
  ('F-4 Phantom II', 'AIM-7 Sparrow'),
  ('F-4 Phantom II', 'AIM-9 Sidewinder'),
  ('F-4 Phantom II', 'B28'),
  ('F-4 Phantom II', 'B43'),
  ('F-4 Phantom II', 'B57'),
  ('F-4 Phantom II', 'B61'),
  ('F-4 Phantom II', 'CBU-87'),
  ('F-4 Phantom II', 'GBU-10 Paveway II'),
  ('F-4 Phantom II', 'GBU-12 Paveway II'),
  ('F-4 Phantom II', 'GBU-15'),
  ('F-4 Phantom II', 'M61 Vulcan'),
  ('F-4 Phantom II', 'Mk 20 Rockeye II'),
  ('F-4 Phantom II', 'Mk 82'),
  ('F-4 Phantom II', 'Mk 84'),
  ('F-4 Phantom II Allemand', 'AGM-65 Maverick'),
  ('F-4 Phantom II Allemand', 'AIM-120 AMRAAM'),
  ('F-4 Phantom II Allemand', 'AIM-9 Sidewinder'),
  ('F-4 Phantom II Allemand', 'BL755'),
  ('F-4 Phantom II Allemand', 'M61 Vulcan'),
  ('F-4 Phantom II Allemand', 'Mk 82'),
  ('F-4E Kurnass', 'AGM-45 Shrike'),
  ('F-4E Kurnass', 'AGM-65 Maverick'),
  ('F-4E Kurnass', 'AGM-78 Standard ARM'),
  ('F-4E Kurnass', 'AIM-7 Sparrow'),
  ('F-4E Kurnass', 'AIM-9 Sidewinder'),
  ('F-4E Kurnass', 'M61 Vulcan'),
  ('F-4E Kurnass', 'Mk 82'),
  ('F-4E Kurnass', 'Popeye'),
  ('F-4E Kurnass', 'Python 3'),
  ('F-4EJ Kai', 'AAM-3'),
  ('F-4EJ Kai', 'AIM-7 Sparrow'),
  ('F-4EJ Kai', 'AIM-9 Sidewinder'),
  ('F-4EJ Kai', 'ASM-1'),
  ('F-4EJ Kai', 'ASM-2'),
  ('F-4EJ Kai', 'JM61A1'),
  ('F-4EJ Kai', 'Mk 82'),
  ('F-5 Freedom Fighter', 'AGM-65 Maverick'),
  ('F-5 Freedom Fighter', 'AIM-9 Sidewinder'),
  ('F-5 Freedom Fighter', 'Bombes au napalm'),
  ('F-5 Freedom Fighter', 'CBU-24'),
  ('F-5 Freedom Fighter', 'CBU-52'),
  ('F-5 Freedom Fighter', 'CBU-58'),
  ('F-5 Freedom Fighter', 'CRV7'),
  ('F-5 Freedom Fighter', 'Hydra 70'),
  ('F-5 Freedom Fighter', 'M117'),
  ('F-5 Freedom Fighter', 'M39'),
  ('F-5 Freedom Fighter', 'Mk 82'),
  ('F-5 Freedom Fighter', 'SNEB 68 mm'),
  ('F-5 Freedom Fighter', 'Zuni 127 mm'),
  ('F-5EM Tiger II', 'AIM-9 Sidewinder'),
  ('F-5EM Tiger II', 'Derby'),
  ('F-5EM Tiger II', 'M39'),
  ('F-5EM Tiger II', 'Python 4'),
  ('F-5EM Tiger II', 'Python 5'),
  ('F-5EM Tiger II', 'SMKB'),
  ('F-8 Crusader', 'AGM-12 Bullpup'),
  ('F-8 Crusader', 'AIM-9 Sidewinder'),
  ('F-8 Crusader', 'Colt Mk 12'),
  ('F-8 Crusader', 'FFAR Mighty Mouse'),
  ('F-8 Crusader', 'Mk 81'),
  ('F-8 Crusader', 'Mk 82'),
  ('F-8 Crusader', 'Mk 83'),
  ('F-8 Crusader', 'Mk 84'),
  ('F-8 Crusader', 'Zuni 127 mm'),
  ('F-80 Shooting Star', '1000 lb GP'),
  ('F-80 Shooting Star', '500 lb GP'),
  ('F-80 Shooting Star', 'HVAR 127 mm'),
  ('F-80 Shooting Star', 'M3 Browning 12,7 mm'),
  ('F-82 Twin Mustang', '1000 lb GP'),
  ('F-82 Twin Mustang', 'HVAR 127 mm'),
  ('F-82 Twin Mustang', 'M3 Browning 12,7 mm'),
  ('F-84 Thunderjet', '1000 lb GP'),
  ('F-84 Thunderjet', 'Bombe nucléaire Mk 7'),
  ('F-84 Thunderjet', 'HVAR 127 mm'),
  ('F-84 Thunderjet', 'M3 Browning 12,7 mm'),
  ('F-84F Thunderstreak', '1000 lb GP'),
  ('F-84F Thunderstreak', '500 lb GP'),
  ('F-84F Thunderstreak', 'Bombe nucléaire Mk 7'),
  ('F-84F Thunderstreak', 'HVAR 127 mm'),
  ('F-84F Thunderstreak', 'M3 Browning 12,7 mm'),
  ('F-86 Sabre', '1000 lb GP'),
  ('F-86 Sabre', 'AIM-9 Sidewinder'),
  ('F-86 Sabre', 'HVAR 127 mm'),
  ('F-86 Sabre', 'M3 Browning 12,7 mm'),
  ('F-86 Sabre', 'M39'),
  ('F-86 Sabre', 'SNEB 68 mm'),
  ('F-86D Sabre', 'FFAR Mighty Mouse'),
  ('F-86D Sabre', 'M24A1 20 mm'),
  ('F-89 Scorpion', 'AIM-4 Falcon'),
  ('F-89 Scorpion', 'AIR-2 Genie'),
  ('F-89 Scorpion', 'FFAR Mighty Mouse'),
  ('F-8E (FN) Crusader', 'AIM-9 Sidewinder'),
  ('F-8E (FN) Crusader', 'Colt Mk 12'),
  ('F-8E (FN) Crusader', 'Matra R530'),
  ('F-8E (FN) Crusader', 'Matra R550 Magic'),
  ('F-8E (FN) Crusader', 'Zuni 127 mm'),
  ('F-94 Starfire', '1000 lb GP'),
  ('F-94 Starfire', 'FFAR Mighty Mouse'),
  ('F-94 Starfire', 'M3 Browning 12,7 mm'),
  ('F/A-18 Hornet', 'AGM-154 JSOW'),
  ('F/A-18 Hornet', 'AGM-158 JASSM'),
  ('F/A-18 Hornet', 'AGM-65 Maverick'),
  ('F/A-18 Hornet', 'AGM-84 Harpoon'),
  ('F/A-18 Hornet', 'AGM-84H/K SLAM-ER'),
  ('F/A-18 Hornet', 'AGM-88 HARM'),
  ('F/A-18 Hornet', 'AIM-120 AMRAAM'),
  ('F/A-18 Hornet', 'AIM-7 Sparrow'),
  ('F/A-18 Hornet', 'AIM-9 Sidewinder'),
  ('F/A-18 Hornet', 'APKWS II'),
  ('F/A-18 Hornet', 'ASRAAM'),
  ('F/A-18 Hornet', 'B43'),
  ('F/A-18 Hornet', 'B61'),
  ('F/A-18 Hornet', 'CBU-78 Gator'),
  ('F/A-18 Hornet', 'CBU-87'),
  ('F/A-18 Hornet', 'CBU-97'),
  ('F/A-18 Hornet', 'GBU-12 Paveway II'),
  ('F/A-18 Hornet', 'Hydra 70'),
  ('F/A-18 Hornet', 'IRIS-T'),
  ('F/A-18 Hornet', 'JDAM'),
  ('F/A-18 Hornet', 'M61 Vulcan'),
  ('F/A-18 Hornet', 'Mk 20 Rockeye II'),
  ('F/A-18 Hornet', 'Mk 77'),
  ('F/A-18 Hornet', 'Mk 82'),
  ('F/A-18 Hornet', 'Taurus KEPD 350'),
  ('F/A-18 Hornet', 'Zuni 127 mm'),
  ('F/A-18E Super Hornet', 'AGM-154 JSOW'),
  ('F/A-18E Super Hornet', 'AGM-158 JASSM'),
  ('F/A-18E Super Hornet', 'AGM-158C LRASM'),
  ('F/A-18E Super Hornet', 'AGM-65 Maverick'),
  ('F/A-18E Super Hornet', 'AGM-84 Harpoon'),
  ('F/A-18E Super Hornet', 'AGM-84H/K SLAM-ER'),
  ('F/A-18E Super Hornet', 'AGM-88 HARM'),
  ('F/A-18E Super Hornet', 'AIM-120 AMRAAM'),
  ('F/A-18E Super Hornet', 'AIM-174B'),
  ('F/A-18E Super Hornet', 'AIM-7 Sparrow'),
  ('F/A-18E Super Hornet', 'AIM-9 Sidewinder'),
  ('F/A-18E Super Hornet', 'GBU-10 Paveway II'),
  ('F/A-18E Super Hornet', 'GBU-12 Paveway II'),
  ('F/A-18E Super Hornet', 'GBU-24 Paveway III'),
  ('F/A-18E Super Hornet', 'GBU-31 JDAM'),
  ('F/A-18E Super Hornet', 'GBU-32 JDAM'),
  ('F/A-18E Super Hornet', 'GBU-38 JDAM'),
  ('F/A-18E Super Hornet', 'GBU-54 Laser JDAM'),
  ('F/A-18E Super Hornet', 'M61 Vulcan'),
  ('F/A-18E Super Hornet', 'Mines navales'),
  ('F/A-18E Super Hornet', 'Mk 82'),
  ('F/A-18E Super Hornet', 'Mk 83'),
  ('F11F Tiger', 'AIM-9 Sidewinder'),
  ('F11F Tiger', 'Colt Mk 12'),
  ('F11F Tiger', 'FFAR Mighty Mouse'),
  ('F2H Banshee', '500 lb GP'),
  ('F2H Banshee', 'AIM-9 Sidewinder'),
  ('F2H Banshee', 'Bombe nucléaire Mk 7'),
  ('F2H Banshee', 'Bombe nucléaire Mk 8'),
  ('F2H Banshee', 'Colt Mk 12'),
  ('F2H Banshee', 'HVAR 127 mm'),
  ('F3D Skyknight', 'AIM-7 Sparrow'),
  ('F3D Skyknight', 'Hispano-Suiza HS.404'),
  ('F3D Skyknight', 'Tiny Tim'),
  ('F3H Demon', 'AIM-7 Sparrow'),
  ('F3H Demon', 'AIM-9 Sidewinder'),
  ('F3H Demon', 'Colt Mk 12'),
  ('F4D Skyray', '2000 lb GP'),
  ('F4D Skyray', 'AIM-9 Sidewinder'),
  ('F4D Skyray', 'Colt Mk 12'),
  ('F4D Skyray', 'FFAR Mighty Mouse'),
  ('F4U Corsair', '1000 lb GP'),
  ('F4U Corsair', 'Canon de 20 mm'),
  ('F4U Corsair', 'HVAR 127 mm'),
  ('F4U Corsair', 'Hispano-Suiza HS.404'),
  ('F4U Corsair', 'M2 Browning 12,7 mm'),
  ('F6U Pirate', 'Hispano-Suiza HS.404'),
  ('F7F Tigercat', '1000 lb GP'),
  ('F7F Tigercat', 'HVAR 127 mm'),
  ('F7F Tigercat', 'Hispano-Suiza HS.404'),
  ('F7F Tigercat', 'M2 Browning 12,7 mm'),
  ('F7U Cutlass', 'AIM-7 Sparrow'),
  ('F7U Cutlass', 'AN/M3 20 mm'),
  ('F7U Cutlass', 'FFAR Mighty Mouse'),
  ('F8F Bearcat', '1000 lb GP'),
  ('F8F Bearcat', 'HVAR 127 mm'),
  ('F8F Bearcat', 'Hispano-Suiza HS.404'),
  ('F8F Bearcat', 'M2 Browning 12,7 mm'),
  ('F9F Cougar', '1000 lb GP'),
  ('F9F Cougar', '500 lb GP'),
  ('F9F Cougar', 'AIM-9 Sidewinder'),
  ('F9F Cougar', 'AN/M3 20 mm'),
  ('F9F Cougar', 'HVAR 127 mm'),
  ('F9F Panther', '1000 lb GP'),
  ('F9F Panther', 'AN/M3 20 mm'),
  ('F9F Panther', 'HVAR 127 mm'),
  ('FFA P-16', 'Hispano-Suiza HS.825 30 mm'),
  ('FFA P-16', 'SNEB 68 mm'),
  ('FH-1 Phantom', 'HVAR 127 mm'),
  ('FH-1 Phantom', 'Mitrailleuse 12,7 mm'),
  ('FJ-2/-3 Fury', 'AIM-9 Sidewinder'),
  ('FJ-2/-3 Fury', 'Colt Mk 12'),
  ('FJ-4 Fury', 'AGM-12 Bullpup'),
  ('FJ-4 Fury', 'AIM-9 Sidewinder'),
  ('FJ-4 Fury', 'B28'),
  ('FJ-4 Fury', 'B43'),
  ('FJ-4 Fury', 'Bombe nucléaire Mk 12'),
  ('FJ-4 Fury', 'Bombe nucléaire Mk 7'),
  ('FJ-4 Fury', 'Colt Mk 12'),
  ('FJ-4 Fury', 'FFAR Mighty Mouse'),
  ('FJ-4 Fury', 'Zuni 127 mm'),
  ('FMA IA 58 Pucará', 'ARM-657 Mamboretá'),
  ('FMA IA 58 Pucará', 'Bombe lisse 250 kg'),
  ('FMA IA 58 Pucará', 'Bombes au napalm'),
  ('FMA IA 58 Pucará', 'FFAR Mighty Mouse'),
  ('FMA IA 58 Pucará', 'Hispano-Suiza HS.404'),
  ('FMA IA 58 Pucará', 'Mitrailleuse 7,62 mm'),
  ('FMA IA 58 Pucará', 'SNEB 68 mm'),
  ('FMA IA 63 Pampa', 'ARM-657 Mamboretá'),
  ('FMA IA 63 Pampa', 'DEFA 554'),
  ('FMA IA 63 Pampa', 'Mitrailleuse 7,62 mm'),
  ('FMA IA 63 Pampa', 'Mk 81'),
  ('FMA IA 63 Pampa', 'Mk 82'),
  ('FMA IA 63 Pampa', 'Zuni 127 mm'),
  ('Fairchild AC-119', 'M134 Minigun'),
  ('Fairchild AC-119', 'M61 Vulcan'),
  ('Fairey Firefly', '1000 lb GP'),
  ('Fairey Firefly', '500 lb GP'),
  ('Fairey Firefly', 'Hispano Mk V 20 mm'),
  ('Fairey Firefly', 'RP-3'),
  ('Fairey Gannet', '500 lb GP'),
  ('Fairey Gannet', 'Grenades sous-marines'),
  ('Fairey Gannet', 'Mines navales'),
  ('Fiat G.80', '500 lb GP'),
  ('Fiat G.80', 'HVAR 127 mm'),
  ('Fiat G.80', 'M3 Browning 12,7 mm'),
  ('Fiat G.91', 'AIM-9 Sidewinder'),
  ('Fiat G.91', 'AS-20'),
  ('Fiat G.91', 'Canon de 30 mm'),
  ('Fiat G.91', 'M2 Browning 12,7 mm'),
  ('Fiat G.91', 'M3 Browning 12,7 mm'),
  ('Fiat G.91', 'SNEB 68 mm'),
  ('Fiat G.91', 'SURA 80 mm'),
  ('Fletcher FD-25 Defender', 'FFAR Mighty Mouse'),
  ('Fletcher FD-25 Defender', 'HVAR 127 mm'),
  ('Fletcher FD-25 Defender', 'Mitrailleuse 7,62 mm'),
  ('Fletcher FD-25 Defender', 'Roquettes 80 mm'),
  ('Fokker F27 Maritime', 'Mk 46'),
  ('Folland Gnat', '500 lb GP'),
  ('Folland Gnat', 'ADEN 30 mm'),
  ('Folland Gnat', 'RP-3'),
  ('Fouga CM.170 Magister', 'AS.11'),
  ('Fouga CM.170 Magister', 'Mitrailleuse 7,5 mm'),
  ('Fouga CM.170 Magister', 'Mitrailleuse 7,62 mm'),
  ('Fouga CM.170 Magister', 'SNEB 68 mm'),
  ('Fouga CM.175 Zéphyr', 'Mitrailleuse 7,5 mm'),
  ('Fuji T-1', 'AIM-9 Sidewinder'),
  ('Fuji T-1', 'Mitrailleuse 12,7 mm'),
  ('Gloster Javelin', 'ADEN 30 mm'),
  ('Gloster Javelin', 'Firestreak'),
  ('Gloster Meteor', '1000 lb GP'),
  ('Gloster Meteor', 'HVAR 127 mm'),
  ('Gloster Meteor', 'Hispano Mk V 20 mm'),
  ('Gloster Meteor', 'RP-3'),
  ('Guizhou JL-9', 'Canon de 23 mm'),
  ('Guizhou JL-9', 'PL-8'),
  ('Guizhou JL-9', 'PL-9'),
  ('HAL Ajeet', 'ADEN 30 mm'),
  ('HAL Ajeet', 'Bombe lisse 250 kg'),
  ('HAL HF-24 Marut', '1000 lb GP'),
  ('HAL HF-24 Marut', '500 lb GP'),
  ('HAL HF-24 Marut', 'ADEN 30 mm'),
  ('HAL HF-24 Marut', 'Bombes au napalm'),
  ('HAL HF-24 Marut', 'SNEB 68 mm'),
  ('HAL HJT-16 Kiran', '500 lb GP'),
  ('HAL HJT-16 Kiran', 'Mitrailleuse 7,62 mm'),
  ('HAL HJT-16 Kiran', 'SNEB 68 mm'),
  ('HAL Tejas Mk1', '1000 lb GP'),
  ('HAL Tejas Mk1', 'AASM Hammer'),
  ('HAL Tejas Mk1', 'ASRAAM'),
  ('HAL Tejas Mk1', 'Astra Mk1'),
  ('HAL Tejas Mk1', 'Bombe lisse 500 kg'),
  ('HAL Tejas Mk1', 'Derby'),
  ('HAL Tejas Mk1', 'GBU-16 Paveway II'),
  ('HAL Tejas Mk1', 'GSh-23'),
  ('HAL Tejas Mk1', 'Griffin LGB'),
  ('HAL Tejas Mk1', 'JDAM'),
  ('HAL Tejas Mk1', 'Python 5'),
  ('HAL Tejas Mk1', 'R-73'),
  ('HAL Tejas Mk1', 'Spice'),
  ('HAL Tejas Mk1A', 'AASM Hammer'),
  ('HAL Tejas Mk1A', 'ASRAAM'),
  ('HAL Tejas Mk1A', 'Astra Mk1'),
  ('HAL Tejas Mk1A', 'Bombe lisse 500 kg'),
  ('HAL Tejas Mk1A', 'Derby'),
  ('HAL Tejas Mk1A', 'GBU-16 Paveway II'),
  ('HAL Tejas Mk1A', 'GSh-23'),
  ('HAL Tejas Mk1A', 'Griffin LGB'),
  ('HAL Tejas Mk1A', 'JDAM'),
  ('HAL Tejas Mk1A', 'Python 5'),
  ('HAL Tejas Mk1A', 'R-73'),
  ('HAL Tejas Mk1A', 'Spice'),
  ('HESA Ababil', 'Almas'),
  ('HESA Ababil', 'Qaem'),
  ('HESA Kowsar', 'Bombe lisse 250 kg'),
  ('HESA Kowsar', 'Canon de 20 mm'),
  ('HESA Kowsar', 'Fatir'),
  ('HESA Saeqeh', 'AIM-9 Sidewinder'),
  ('HESA Saeqeh', 'M39'),
  ('HU-16 Albatross', 'M2 Browning 12,7 mm'),
  ('Handley Page Victor', '1000 lb GP'),
  ('Handley Page Victor', 'Blue Danube'),
  ('Handley Page Victor', 'Blue Steel'),
  ('Handley Page Victor', 'Bombe nucléaire Mk 5'),
  ('Handley Page Victor', 'Mines navales'),
  ('Handley Page Victor', 'Red Beard'),
  ('Handley Page Victor', 'Yellow Sun'),
  ('Harbin SH-5', 'Grenades sous-marines'),
  ('Harbin SH-5', 'Mines navales'),
  ('Hawker Hunter', '1000 lb GP'),
  ('Hawker Hunter', 'ADEN 30 mm'),
  ('Hawker Hunter', 'AGM-65 Maverick'),
  ('Hawker Hunter', 'AIM-9 Sidewinder'),
  ('Hawker Hunter', 'BL755'),
  ('Hawker Hunter', 'Bombes au napalm'),
  ('Hawker Hunter', 'RP-3'),
  ('Hawker Hunter', 'SNEB 68 mm'),
  ('Hawker Hunter', 'SURA 80 mm'),
  ('Hawker Sea Fury', '1000 lb GP'),
  ('Hawker Sea Fury', 'Hispano Mk V 20 mm'),
  ('Hawker Sea Fury', 'Mines navales'),
  ('Hawker Sea Fury', 'RP-3'),
  ('Hawker Sea Hawk', '500 lb GP'),
  ('Hawker Sea Hawk', 'AIM-9 Sidewinder'),
  ('Hawker Sea Hawk', 'Hispano Mk V 20 mm'),
  ('Hawker Sea Hawk', 'Mines navales'),
  ('Hawker Sea Hawk', 'RP-3'),
  ('Hawker Siddeley Harrier', 'ADEN 30 mm'),
  ('Hawker Siddeley Harrier', 'AIM-9 Sidewinder'),
  ('Hawker Siddeley Harrier', 'BL755'),
  ('Hawker Siddeley Harrier', 'GBU-16 Paveway II'),
  ('Hawker Siddeley Harrier', 'Mk 82'),
  ('Hawker Siddeley Harrier', 'SNEB 68 mm'),
  ('Hawker Siddeley Nimrod', '1000 lb GP'),
  ('Hawker Siddeley Nimrod', 'AGM-65 Maverick'),
  ('Hawker Siddeley Nimrod', 'AGM-84 Harpoon'),
  ('Hawker Siddeley Nimrod', 'AIM-9 Sidewinder'),
  ('Hawker Siddeley Nimrod', 'AS.12'),
  ('Hawker Siddeley Nimrod', 'B57'),
  ('Hawker Siddeley Nimrod', 'Mines navales'),
  ('Hawker Siddeley Nimrod', 'Mk 46'),
  ('Hawker Siddeley Nimrod', 'Sting Ray'),
  ('Hawker Siddeley Nimrod', 'WE.177'),
  ('Hispano HA-1112 Buchón', 'Breda-SAFAT 12,7 mm'),
  ('Hispano HA-1112 Buchón', 'Hispano-Suiza HS.404'),
  ('Hispano HA-1112 Buchón', 'SURA 80 mm'),
  ('Hispano HA-200 Saeta', 'FFAR Mighty Mouse'),
  ('Hispano HA-200 Saeta', 'M3 Browning 12,7 mm'),
  ('Hongdu JL-8', 'AIM-9 Sidewinder'),
  ('Hongdu JL-8', 'Bombe lisse 250 kg'),
  ('Hongdu JL-8', 'Canon de 23 mm'),
  ('Hongdu JL-8', 'PL-5'),
  ('Hongdu JL-8', 'PL-7'),
  ('Hongdu JL-8', 'Roquettes 57 mm'),
  ('Hongdu K-8 Karakorum', 'AIM-9 Sidewinder'),
  ('Hongdu K-8 Karakorum', 'Bombe lisse 250 kg'),
  ('Hongdu K-8 Karakorum', 'Canon de 23 mm'),
  ('Hongdu K-8 Karakorum', 'PL-5'),
  ('Hongdu K-8 Karakorum', 'PL-7'),
  ('Hongdu K-8 Karakorum', 'Roquettes 57 mm'),
  ('Hongdu L-15', 'LS-6'),
  ('Hongdu L-15', 'PL-5'),
  ('Hongdu L-15', 'PL-8'),
  ('I.Ae. 24 Calquin', 'Hispano-Suiza HS.804'),
  ('I.Ae. 24 Calquin', 'Mitrailleuse 12,7 mm'),
  ('I.Ae. 24 Calquin', 'Roquettes 75 mm'),
  ('IA 35 Huanquero', 'Mitrailleuse 12,7 mm'),
  ('IAI Arava', 'Mitrailleuse 12,7 mm'),
  ('IAI Arava', 'Roquettes 82 mm'),
  ('IAI Kfir', 'AGM-65 Maverick'),
  ('IAI Kfir', 'AIM-9 Sidewinder'),
  ('IAI Kfir', 'DEFA 553'),
  ('IAI Kfir', 'Derby'),
  ('IAI Kfir', 'FFAR Mighty Mouse'),
  ('IAI Kfir', 'GBU-12 Paveway II'),
  ('IAI Kfir', 'Griffin LGB'),
  ('IAI Kfir', 'Matra Durandal'),
  ('IAI Kfir', 'Mk 20 Rockeye II'),
  ('IAI Kfir', 'Mk 82'),
  ('IAI Kfir', 'Mk 83'),
  ('IAI Kfir', 'Mk 84'),
  ('IAI Kfir', 'Python 3'),
  ('IAI Kfir', 'Python 5'),
  ('IAI Kfir', 'SMKB'),
  ('IAI Kfir', 'Shafrir 2'),
  ('IAI Kfir', 'Zuni 127 mm'),
  ('IAI Nesher', '1000 lb GP'),
  ('IAI Nesher', 'AIM-9 Sidewinder'),
  ('IAI Nesher', 'Bombe lisse 250 kg'),
  ('IAI Nesher', 'DEFA 552'),
  ('IAI Nesher', 'Shafrir 2'),
  ('IAR-93 Vultur', 'BE-100'),
  ('IAR-93 Vultur', 'BE-50'),
  ('IAR-93 Vultur', 'Bombe lisse 250 kg'),
  ('IAR-93 Vultur', 'Bombe lisse 500 kg'),
  ('IAR-93 Vultur', 'GSh-23'),
  ('IAR-93 Vultur', 'PRND-122'),
  ('IAR-93 Vultur', 'R-3S'),
  ('IAR-93 Vultur', 'S-5'),
  ('IAR-99 Șoim', 'BE-100'),
  ('IAR-99 Șoim', 'BE-50'),
  ('IAR-99 Șoim', 'Bombe lisse 250 kg'),
  ('IAR-99 Șoim', 'GSh-23'),
  ('IAR-99 Șoim', 'Matra R550 Magic'),
  ('IAR-99 Șoim', 'Mk 81'),
  ('IAR-99 Șoim', 'Mk 82'),
  ('IAR-99 Șoim', 'Opher'),
  ('IAR-99 Șoim', 'R-60'),
  ('IAR-99 Șoim', 'Roquettes 57 mm'),
  ('IAe 33 Pulqui II', 'Hispano Mk V 20 mm'),
  ('Ikarus 451', 'Hispano-Suiza HS.404'),
  ('Ikarus S-49', 'HVAR 127 mm'),
  ('Ikarus S-49', 'M2 Browning 12,7 mm'),
  ('Ikarus S-49', 'MG 151/20'),
  ('Il-28', 'FAB-1000'),
  ('Il-28', 'FAB-250'),
  ('Il-28', 'FAB-500'),
  ('Il-28', 'NR-23'),
  ('Il-28', 'NS-23'),
  ('Iliouchine Il-102', 'GSh-23'),
  ('Iliouchine Il-102', 'GSh-30-2'),
  ('Iliouchine Il-38', 'APR-3'),
  ('Iliouchine Il-38', 'FAB-250'),
  ('Iliouchine Il-38', 'Grenades sous-marines'),
  ('Iliouchine Il-38', 'Kh-35'),
  ('Iliouchine Il-38', 'Mines navales'),
  ('Iliouchine Il-38', 'Sea Eagle'),
  ('Iliouchine Il-76', 'Bombe lisse 500 kg'),
  ('Iliouchine Il-76', 'GSh-23'),
  ('Jaguar', '1000 lb GP'),
  ('Jaguar', 'ADEN 30 mm'),
  ('Jaguar', 'AIM-9 Sidewinder'),
  ('Jaguar', 'AN-52'),
  ('Jaguar', 'AS-30'),
  ('Jaguar', 'AS-30L'),
  ('Jaguar', 'BAP 100'),
  ('Jaguar', 'BL755'),
  ('Jaguar', 'Bombe lisse 250 kg'),
  ('Jaguar', 'CBU-87'),
  ('Jaguar', 'CRV7'),
  ('Jaguar', 'DEFA 553'),
  ('Jaguar', 'Martel AS-37'),
  ('Jaguar', 'Matra R550 Magic'),
  ('Jaguar', 'Mk 20 Rockeye II'),
  ('Jaguar', 'SNEB 68 mm'),
  ('Jaguar', 'WE.177'),
  ('Jaguar IS', '1000 lb GP'),
  ('Jaguar IS', 'ADEN 30 mm'),
  ('Jaguar IS', 'AGM-84 Harpoon'),
  ('Jaguar IS', 'AIM-9 Sidewinder'),
  ('Jaguar IS', 'ASRAAM'),
  ('Jaguar IS', 'Astra Mk1'),
  ('Jaguar IS', 'Rampage'),
  ('Jaguar IS', 'SNEB 68 mm'),
  ('Jaguar IS', 'Sea Eagle'),
  ('Jet Provost', '500 lb GP'),
  ('Jet Provost', 'Mitrailleuse 7,7 mm'),
  ('Jet Provost', 'RP-3'),
  ('Jet Provost', 'SNEB 68 mm'),
  ('KAI FA-50', 'AGM-65 Maverick'),
  ('KAI FA-50', 'AIM-120 AMRAAM'),
  ('KAI FA-50', 'AIM-9 Sidewinder'),
  ('KAI FA-50', 'CBU-58'),
  ('KAI FA-50', 'CBU-97'),
  ('KAI FA-50', 'GBU-12 Paveway II'),
  ('KAI FA-50', 'GBU-38 JDAM'),
  ('KAI FA-50', 'Hydra 70'),
  ('KAI FA-50', 'KGGB'),
  ('KAI FA-50', 'M197 20 mm'),
  ('KAI FA-50', 'Mk 20 Rockeye II'),
  ('KAI FA-50', 'Mk 82'),
  ('KAI FA-50', 'Mk 83'),
  ('KAI FA-50', 'Mk 84'),
  ('KAI FA-50', 'Spice'),
  ('KAI KF-21 Boramae', 'IRIS-T'),
  ('KAI KF-21 Boramae', 'M61 Vulcan'),
  ('KAI KF-21 Boramae', 'Meteor'),
  ('KAI KT-1 Woongbi', 'Hydra 70'),
  ('KAI KT-1 Woongbi', 'Mitrailleuse 12,7 mm'),
  ('KAI T-50 Golden Eagle', 'AGM-65 Maverick'),
  ('KAI T-50 Golden Eagle', 'AIM-9 Sidewinder'),
  ('KAI T-50 Golden Eagle', 'CBU-58'),
  ('KAI T-50 Golden Eagle', 'GBU-12 Paveway II'),
  ('KAI T-50 Golden Eagle', 'GBU-38 JDAM'),
  ('KAI T-50 Golden Eagle', 'Hydra 70'),
  ('KAI T-50 Golden Eagle', 'M197 20 mm'),
  ('KAI T-50 Golden Eagle', 'Mk 20 Rockeye II'),
  ('KAI T-50 Golden Eagle', 'Mk 82'),
  ('KAI T-50 Golden Eagle', 'Mk 83'),
  ('KAI T-50 Golden Eagle', 'Mk 84'),
  ('Kawasaki P-1', 'AGM-65 Maverick'),
  ('Kawasaki P-1', 'AGM-84 Harpoon'),
  ('Kawasaki P-1', 'ASM-1'),
  ('Kawasaki P-1', 'Grenades sous-marines'),
  ('Kawasaki P-1', 'Mines navales'),
  ('Kawasaki P-1', 'Mk 46'),
  ('Kawasaki P-1', 'Type 12'),
  ('Kawasaki P-1', 'Type 97'),
  ('Kawasaki P-2J', 'Grenades sous-marines'),
  ('Kawasaki P-2J', 'Roquettes 127 mm'),
  ('Kronshtadt Orion', 'S8000 Banderol'),
  ('Kronshtadt Orion', 'Vikhr'),
  ('L3Harris OA-1K Skyraider II', 'AGM-114 Hellfire'),
  ('L3Harris OA-1K Skyraider II', 'APKWS II'),
  ('L3Harris OA-1K Skyraider II', 'GBU-12 Paveway II'),
  ('La-11', 'NS-23'),
  ('La-15', 'NS-23'),
  ('La-9', 'NS-23'),
  ('Lazarov Laz-7', 'vz. 30 7,92 mm'),
  ('Lockheed CP-140 Aurora', 'Mk 46'),
  ('Lockheed YF-12', 'AIM-47 Falcon'),
  ('M-346 Master', 'AGM-65 Maverick'),
  ('M-346 Master', 'AIM-9 Sidewinder'),
  ('M-346 Master', 'Derby'),
  ('M-346 Master', 'IRIS-T'),
  ('M-346 Master', 'M621 20 mm'),
  ('M-346 Master', 'Marte Mk2A'),
  ('M-346 Master', 'Mitrailleuse 12,7 mm'),
  ('M-346 Master', 'Mk 82'),
  ('M-346 Master', 'Mk 83'),
  ('MC-130 Combat Talon', 'AGM-114 Hellfire'),
  ('MC-130 Combat Talon', 'AGM-176 Griffin'),
  ('MC-130 Combat Talon', 'BLU-82'),
  ('MC-130 Combat Talon', 'GAU-23/A 30 mm'),
  ('MC-130 Combat Talon', 'GBU-44/B Viper Strike'),
  ('MQ-1 Predator', 'AGM-114 Hellfire'),
  ('MQ-1 Predator', 'AGM-176 Griffin'),
  ('MQ-1 Predator', 'AIM-92 Stinger'),
  ('MQ-1C Gray Eagle', 'AGM-114 Hellfire'),
  ('MQ-1C Gray Eagle', 'AIM-92 Stinger'),
  ('MQ-1C Gray Eagle', 'GBU-44/B Viper Strike'),
  ('MQ-28 Ghost Bat', 'AIM-120 AMRAAM'),
  ('MQ-9 Reaper', 'AGM-114 Hellfire'),
  ('MQ-9 Reaper', 'AIM-9 Sidewinder'),
  ('MQ-9 Reaper', 'Brimstone'),
  ('MQ-9 Reaper', 'GBU-12 Paveway II'),
  ('MQ-9 Reaper', 'GBU-38 JDAM'),
  ('MQ-9 Reaper', 'GBU-39 SDB'),
  ('MQ-9 Reaper', 'Paveway IV'),
  ('Macchi M.B.323', 'Mitrailleuse 7,92 mm'),
  ('Martin AM Mauler', 'HVAR 127 mm'),
  ('Martin AM Mauler', 'T-31 20 mm'),
  ('Martin AM Mauler', 'Torpille Mk 13'),
  ('Martin B-57 Canberra', '500 lb GP'),
  ('Martin B-57 Canberra', 'Bombe nucléaire Mk 7'),
  ('Martin B-57 Canberra', 'Bombes au napalm'),
  ('Martin B-57 Canberra', 'M117'),
  ('Martin B-57 Canberra', 'M3 Browning 12,7 mm'),
  ('Martin B-57 Canberra', 'M39'),
  ('Martin P4M Mercator', 'Canon de 20 mm'),
  ('Martin P4M Mercator', 'Grenades sous-marines'),
  ('Martin P4M Mercator', 'Mines navales'),
  ('Martin P4M Mercator', 'Mitrailleuse 12,7 mm'),
  ('Martin P6M SeaMaster', 'B28'),
  ('Martin P6M SeaMaster', 'Bombe nucléaire Mk 91'),
  ('Martin P6M SeaMaster', 'Canon de 20 mm'),
  ('Martin P6M SeaMaster', 'Mines navales'),
  ('Martin PBM Mariner', 'Grenades sous-marines'),
  ('Martin PBM Mariner', 'M2 Browning 12,7 mm'),
  ('Martin PBM Mariner', 'Torpille Mk 13'),
  ('MiG I-250', 'Berezin B-20'),
  ('MiG-15', 'Bombe lisse 50 kg'),
  ('MiG-15', 'FAB-100'),
  ('MiG-15', 'FAB-250'),
  ('MiG-15', 'N-37 37 mm'),
  ('MiG-15', 'NR-23'),
  ('MiG-15', 'NS-23'),
  ('MiG-17', 'FAB-250'),
  ('MiG-17', 'N-37 37 mm'),
  ('MiG-17', 'NR-23'),
  ('MiG-17', 'R-3S'),
  ('MiG-17', 'RS-2US'),
  ('MiG-17', 'S-5'),
  ('MiG-19', 'FAB-250'),
  ('MiG-19', 'N-37 37 mm'),
  ('MiG-19', 'NR-23'),
  ('MiG-19', 'NR-30'),
  ('MiG-19', 'R-3S'),
  ('MiG-19', 'RS-2US'),
  ('MiG-19', 'S-5'),
  ('MiG-21', 'Bombes au napalm'),
  ('MiG-21', 'FAB-250'),
  ('MiG-21', 'FAB-500'),
  ('MiG-21', 'GSh-23'),
  ('MiG-21', 'NR-30'),
  ('MiG-21', 'R-13M'),
  ('MiG-21', 'R-3R'),
  ('MiG-21', 'R-3S'),
  ('MiG-21', 'R-55'),
  ('MiG-21', 'R-60'),
  ('MiG-21', 'RS-2US'),
  ('MiG-21', 'S-24'),
  ('MiG-21', 'S-5'),
  ('MiG-21 Allemand', 'FAB-250'),
  ('MiG-21 Allemand', 'FAB-500'),
  ('MiG-21 Allemand', 'GSh-23'),
  ('MiG-21 Allemand', 'R-13M'),
  ('MiG-21 Allemand', 'R-3S'),
  ('MiG-21 Allemand', 'R-55'),
  ('MiG-21 Allemand', 'R-60'),
  ('MiG-21 Allemand', 'S-24'),
  ('MiG-21 Allemand', 'S-5'),
  ('MiG-21 Bison', 'FAB-250'),
  ('MiG-21 Bison', 'FAB-500'),
  ('MiG-21 Bison', 'GSh-23'),
  ('MiG-21 Bison', 'R-60'),
  ('MiG-21 Bison', 'R-73'),
  ('MiG-21 Bison', 'R-77'),
  ('MiG-21 Bison', 'S-24'),
  ('MiG-21 Bison', 'S-5'),
  ('MiG-23', 'FAB-100'),
  ('MiG-23', 'FAB-250'),
  ('MiG-23', 'FAB-500'),
  ('MiG-23', 'GSh-23'),
  ('MiG-23', 'Kh-23'),
  ('MiG-23', 'R-13M'),
  ('MiG-23', 'R-23R'),
  ('MiG-23', 'R-23T'),
  ('MiG-23', 'R-24R'),
  ('MiG-23', 'R-24T'),
  ('MiG-23', 'R-3R'),
  ('MiG-23', 'R-3S'),
  ('MiG-23', 'R-60'),
  ('MiG-23', 'R-73'),
  ('MiG-23', 'RBK-500'),
  ('MiG-23', 'RN-24'),
  ('MiG-23', 'RN-40'),
  ('MiG-23', 'S-24'),
  ('MiG-23', 'S-5'),
  ('MiG-23', 'S-8'),
  ('MiG-23', 'ZAB-500'),
  ('MiG-23 Allemand', 'FAB-250'),
  ('MiG-23 Allemand', 'FAB-500'),
  ('MiG-23 Allemand', 'GSh-23'),
  ('MiG-23 Allemand', 'Kh-23'),
  ('MiG-23 Allemand', 'R-13M'),
  ('MiG-23 Allemand', 'R-23R'),
  ('MiG-23 Allemand', 'R-23T'),
  ('MiG-23 Allemand', 'R-24R'),
  ('MiG-23 Allemand', 'R-24T'),
  ('MiG-23 Allemand', 'R-3S'),
  ('MiG-23 Allemand', 'R-60'),
  ('MiG-23 Allemand', 'S-24'),
  ('MiG-23 Allemand', 'S-5'),
  ('MiG-25', 'FAB-500'),
  ('MiG-25', 'Kh-58'),
  ('MiG-25', 'R-40R'),
  ('MiG-25', 'R-40T'),
  ('MiG-25', 'R-60'),
  ('MiG-27', 'FAB-100'),
  ('MiG-27', 'FAB-250'),
  ('MiG-27', 'FAB-500'),
  ('MiG-27', 'GSh-23'),
  ('MiG-27', 'GSh-6-30'),
  ('MiG-27', 'KAB-500Kr'),
  ('MiG-27', 'KAB-500L'),
  ('MiG-27', 'Kh-23'),
  ('MiG-27', 'Kh-25ML'),
  ('MiG-27', 'Kh-27PS'),
  ('MiG-27', 'Kh-29L'),
  ('MiG-27', 'Kh-29T'),
  ('MiG-27', 'Kh-31P'),
  ('MiG-27', 'ODAB-500'),
  ('MiG-27', 'OFAB-100-120'),
  ('MiG-27', 'OFAB-250'),
  ('MiG-27', 'R-60'),
  ('MiG-27', 'S-24'),
  ('MiG-27', 'S-25'),
  ('MiG-27', 'S-5'),
  ('MiG-27', 'S-8'),
  ('MiG-27', 'ZAB-250'),
  ('MiG-29', 'AGM-88 HARM'),
  ('MiG-29', 'BetAB-500'),
  ('MiG-29', 'CM-400AKG'),
  ('MiG-29', 'FAB-250'),
  ('MiG-29', 'FAB-500'),
  ('MiG-29', 'GSh-30-1'),
  ('MiG-29', 'JDAM'),
  ('MiG-29', 'Kh-29T'),
  ('MiG-29', 'LS-6'),
  ('MiG-29', 'R-27R'),
  ('MiG-29', 'R-27T'),
  ('MiG-29', 'R-60'),
  ('MiG-29', 'R-73'),
  ('MiG-29', 'R-77'),
  ('MiG-29', 'RBK-500'),
  ('MiG-29', 'Rampage'),
  ('MiG-29', 'S-24'),
  ('MiG-29', 'S-5'),
  ('MiG-29', 'S-8'),
  ('MiG-29 Allemand', 'FAB-250'),
  ('MiG-29 Allemand', 'FAB-500'),
  ('MiG-29 Allemand', 'GSh-30-1'),
  ('MiG-29 Allemand', 'R-27R'),
  ('MiG-29 Allemand', 'R-27T'),
  ('MiG-29 Allemand', 'R-60'),
  ('MiG-29 Allemand', 'R-73'),
  ('MiG-29 Allemand', 'S-8'),
  ('MiG-29K', 'GSh-30-1'),
  ('MiG-29K', 'KAB-500Kr'),
  ('MiG-29K', 'KAB-500L'),
  ('MiG-29K', 'Kh-25ML'),
  ('MiG-29K', 'Kh-29T'),
  ('MiG-29K', 'Kh-31A'),
  ('MiG-29K', 'Kh-31P'),
  ('MiG-29K', 'Kh-35U'),
  ('MiG-29K', 'R-27R'),
  ('MiG-29K', 'R-27T'),
  ('MiG-29K', 'R-73'),
  ('MiG-29K', 'R-77'),
  ('MiG-29K', 'Rampage'),
  ('MiG-29K', 'S-24'),
  ('MiG-29K', 'S-5'),
  ('MiG-29K', 'S-8'),
  ('MiG-31', 'GSh-6-23'),
  ('MiG-31', 'Kh-31P'),
  ('MiG-31', 'Kh-47M2 Kinzhal'),
  ('MiG-31', 'Kh-58'),
  ('MiG-31', 'R-33'),
  ('MiG-31', 'R-37'),
  ('MiG-31', 'R-40R'),
  ('MiG-31', 'R-40T'),
  ('MiG-31', 'R-60'),
  ('MiG-31', 'R-73'),
  ('MiG-31', 'R-77'),
  ('MiG-35', 'GSh-30-1'),
  ('MiG-35', 'KAB-500Kr'),
  ('MiG-35', 'R-73'),
  ('MiG-35', 'R-77'),
  ('MiG-9', 'N-37 37 mm'),
  ('MiG-9', 'N-57 57 mm'),
  ('MiG-9', 'NS-23'),
  ('Mirage 2000', 'AASM Hammer'),
  ('Mirage 2000', 'AM39 Exocet'),
  ('Mirage 2000', 'AS-30L'),
  ('Mirage 2000', 'ASMP'),
  ('Mirage 2000', 'ASMP-A'),
  ('Mirage 2000', 'DEFA 554'),
  ('Mirage 2000', 'GBU-12 Paveway II'),
  ('Mirage 2000', 'GBU-16 Paveway II'),
  ('Mirage 2000', 'GBU-24 Paveway III'),
  ('Mirage 2000', 'GBU-49'),
  ('Mirage 2000', 'MICA EM'),
  ('Mirage 2000', 'MICA IR'),
  ('Mirage 2000', 'Matra R550 Magic'),
  ('Mirage 2000', 'Matra Super 530D'),
  ('Mirage 2000', 'Mk 82'),
  ('Mirage 2000', 'PGM 2000'),
  ('Mirage 2000', 'PGM 500'),
  ('Mirage 2000', 'Popeye'),
  ('Mirage 2000', 'SCALP EG'),
  ('Mirage 2000', 'SNEB 68 mm'),
  ('Mirage 2000', 'Spice'),
  ('Mirage 2000H Vajra', '1000 lb GP'),
  ('Mirage 2000H Vajra', 'DEFA 554'),
  ('Mirage 2000H Vajra', 'GBU-12 Paveway II'),
  ('Mirage 2000H Vajra', 'MICA EM'),
  ('Mirage 2000H Vajra', 'MICA IR'),
  ('Mirage 2000H Vajra', 'Matra R550 Magic'),
  ('Mirage 2000H Vajra', 'Matra Super 530D'),
  ('Mirage 2000H Vajra', 'Popeye'),
  ('Mirage 2000H Vajra', 'SNEB 68 mm'),
  ('Mirage 2000H Vajra', 'Spice'),
  ('Mirage 5', 'AIM-9 Sidewinder'),
  ('Mirage 5', 'AM39 Exocet'),
  ('Mirage 5', 'AS-30'),
  ('Mirage 5', 'Bombe lisse 400 kg'),
  ('Mirage 5', 'DEFA 552'),
  ('Mirage 5', 'Matra R550 Magic'),
  ('Mirage 5', 'Mk 82'),
  ('Mirage 5', 'SNEB 68 mm'),
  ('Mirage F1', 'AIM-9 Sidewinder'),
  ('Mirage F1', 'AM39 Exocet'),
  ('Mirage F1', 'AS-30'),
  ('Mirage F1', 'AS-30L'),
  ('Mirage F1', 'Bombe lisse 250 kg'),
  ('Mirage F1', 'DEFA 553'),
  ('Mirage F1', 'Matra R530'),
  ('Mirage F1', 'Matra R550 Magic'),
  ('Mirage F1', 'Matra Super 530F'),
  ('Mirage F1', 'Python 3'),
  ('Mirage F1', 'SNEB 68 mm'),
  ('Mirage III', 'AIM-26 Falcon'),
  ('Mirage III', 'AIM-9 Sidewinder'),
  ('Mirage III', 'AN-52'),
  ('Mirage III', 'AS-20'),
  ('Mirage III', 'AS-30'),
  ('Mirage III', 'Bombe lisse 400 kg'),
  ('Mirage III', 'DEFA 552'),
  ('Mirage III', 'Martel AS-37'),
  ('Mirage III', 'Matra R530'),
  ('Mirage III', 'Matra R550 Magic'),
  ('Mirage III', 'SNEB 68 mm'),
  ('Mirage IIICJ Shahak', 'AIM-9 Sidewinder'),
  ('Mirage IIICJ Shahak', 'Bombe lisse 500 kg'),
  ('Mirage IIICJ Shahak', 'DEFA 552'),
  ('Mirage IIICJ Shahak', 'Matra R530'),
  ('Mirage IIICJ Shahak', 'Shafrir 2'),
  ('Mirage IV', 'AN-11'),
  ('Mirage IV', 'AN-22'),
  ('Mirage IV', 'ASMP'),
  ('Mitsubishi F-1', 'AAM-1'),
  ('Mitsubishi F-1', 'AIM-9 Sidewinder'),
  ('Mitsubishi F-1', 'ASM-1'),
  ('Mitsubishi F-1', 'ASM-2'),
  ('Mitsubishi F-1', 'GCS-1'),
  ('Mitsubishi F-1', 'JM61A1'),
  ('Mitsubishi F-1', 'M117'),
  ('Mitsubishi F-1', 'Mk 82'),
  ('Mitsubishi F-1', 'Roquettes 70 mm'),
  ('Mitsubishi F-104J', 'AIM-9 Sidewinder'),
  ('Mitsubishi F-104J', 'M61 Vulcan'),
  ('Mitsubishi F-104J', 'Roquettes 70 mm'),
  ('Mitsubishi F-15J', 'AAM-3'),
  ('Mitsubishi F-15J', 'AAM-4'),
  ('Mitsubishi F-15J', 'AAM-5'),
  ('Mitsubishi F-15J', 'AIM-7 Sparrow'),
  ('Mitsubishi F-15J', 'AIM-9 Sidewinder'),
  ('Mitsubishi F-15J', 'CBU-87'),
  ('Mitsubishi F-15J', 'JM61A1'),
  ('Mitsubishi F-15J', 'Mk 82'),
  ('Mitsubishi F-2', 'AAM-3'),
  ('Mitsubishi F-2', 'AAM-4'),
  ('Mitsubishi F-2', 'AAM-5'),
  ('Mitsubishi F-2', 'AIM-7 Sparrow'),
  ('Mitsubishi F-2', 'AIM-9 Sidewinder'),
  ('Mitsubishi F-2', 'ASM-1'),
  ('Mitsubishi F-2', 'ASM-2'),
  ('Mitsubishi F-2', 'ASM-3'),
  ('Mitsubishi F-2', 'CBU-87'),
  ('Mitsubishi F-2', 'GCS-1'),
  ('Mitsubishi F-2', 'JDAM'),
  ('Mitsubishi F-2', 'JM61A1'),
  ('Mitsubishi F-2', 'Mk 82'),
  ('Mitsubishi F-2', 'Mk 84'),
  ('Mitsubishi F-2', 'Roquettes 70 mm'),
  ('Mitsubishi T-2', 'AIM-9 Sidewinder'),
  ('Mitsubishi T-2', 'JM61A1'),
  ('Morane-Saulnier MS.733 Alcyon', 'MAC 34 7,5 mm'),
  ('Morane-Saulnier MS.733 Alcyon', 'T-10 105 mm'),
  ('Morane-Saulnier MS.760 Paris', 'Roquettes 90 mm'),
  ('Myasishchev M-4', 'AM-23'),
  ('Myasishchev M-4', 'BRAB-6000'),
  ('Myasishchev M-4', 'FAB-100'),
  ('Myasishchev M-4', 'FAB-250'),
  ('Myasishchev M-4', 'FAB-3000'),
  ('Myasishchev M-4', 'FAB-500'),
  ('Myasishchev M-4', 'FAB-5000'),
  ('Myasishchev M-4', 'FAB-9000'),
  ('Myasishchev M-4', 'NR-23'),
  ('Mystère II', 'Canon de 30 mm'),
  ('Mystère II', 'Hispano-Suiza HS.404'),
  ('Mystère II', 'SNEB 68 mm'),
  ('Mystère IV', 'Bombe lisse 250 kg'),
  ('Mystère IV', 'Bombe lisse 500 kg'),
  ('Mystère IV', 'DEFA 552'),
  ('Mystère IV', 'Roquettes 105 mm'),
  ('Mystère IV', 'SNEB 68 mm'),
  ('Nanchang CJ-6', 'Mitrailleuse 7,62 mm'),
  ('Nanchang Q-5', 'BL755'),
  ('Nanchang Q-5', 'Bombe lisse 250 kg'),
  ('Nanchang Q-5', 'Bombe lisse 500 kg'),
  ('Nanchang Q-5', 'FAB-250'),
  ('Nanchang Q-5', 'FAB-500'),
  ('Nanchang Q-5', 'HF-16'),
  ('Nanchang Q-5', 'Kuangbiao-1'),
  ('Nanchang Q-5', 'Matra Durandal'),
  ('Nanchang Q-5', 'NR-23'),
  ('Nanchang Q-5', 'PL-2'),
  ('Nanchang Q-5', 'PL-5'),
  ('Nanchang Q-5', 'PL-7'),
  ('Nanchang Q-5', 'Roquettes 130 mm'),
  ('Nanchang Q-5', 'Type 90-1'),
  ('Neiva T-25 Universal', 'Mitrailleuse 7,62 mm'),
  ('North American AJ Savage', 'Bombe nucléaire Mk 4'),
  ('North American AJ Savage', 'Bombe nucléaire Mk 5'),
  ('North American AJ Savage', 'Mines navales'),
  ('North American F-107', 'M39'),
  ('North American FJ-1 Fury', 'M2 Browning 12,7 mm'),
  ('Northrop YA-9', 'AGM-65 Maverick'),
  ('Northrop YA-9', 'M61 Vulcan'),
  ('OKB-1 140', 'Canon de 23 mm'),
  ('OKB-1 150', 'Sh-23 23 mm'),
  ('OV-1 Mohawk', 'FFAR Mighty Mouse'),
  ('OV-1 Mohawk', 'Mitrailleuse 12,7 mm'),
  ('OV-10 Bronco', 'AIM-9 Sidewinder'),
  ('OV-10 Bronco', 'FFAR Mighty Mouse'),
  ('OV-10 Bronco', 'Hydra 70'),
  ('OV-10 Bronco', 'M197 20 mm'),
  ('OV-10 Bronco', 'M60C 7,62 mm'),
  ('OV-10 Bronco', 'Mk 82'),
  ('OV-10 Bronco', 'Zuni 127 mm'),
  ('Ouragan', '1000 lb GP'),
  ('Ouragan', '500 lb GP'),
  ('Ouragan', 'Bombes au napalm'),
  ('Ouragan', 'Hispano-Suiza HS.404'),
  ('Ouragan', 'SNEB 68 mm'),
  ('Ouragan', 'T-10 105 mm'),
  ('P-2 Neptune', '500 lb GP'),
  ('P-2 Neptune', 'FFAR Mighty Mouse'),
  ('P-2 Neptune', 'Grenades sous-marines'),
  ('P-2 Neptune', 'HVAR 127 mm'),
  ('P-2 Neptune', 'Little Boy'),
  ('P-2 Neptune', 'Mines navales'),
  ('P-2 Neptune', 'Mitrailleuse 12,7 mm'),
  ('P-3 Orion', 'AGM-12 Bullpup'),
  ('P-3 Orion', 'AGM-65 Maverick'),
  ('P-3 Orion', 'AGM-84 Harpoon'),
  ('P-3 Orion', 'AGM-84E SLAM'),
  ('P-3 Orion', 'AGM-84H/K SLAM-ER'),
  ('P-3 Orion', 'B57'),
  ('P-3 Orion', 'Grenades sous-marines'),
  ('P-3 Orion', 'MU90'),
  ('P-3 Orion', 'Mines navales'),
  ('P-3 Orion', 'Mk 101 Lulu'),
  ('P-3 Orion', 'Mk 20 Rockeye II'),
  ('P-3 Orion', 'Mk 46'),
  ('P-3 Orion', 'Mk 82'),
  ('P-3 Orion', 'Mk 83'),
  ('P-3 Orion', 'Mk 84'),
  ('P-3 Orion', 'Torpille Mk 44'),
  ('P-3 Orion', 'Torpille Mk 50'),
  ('P-3 Orion', 'Torpille Mk 54'),
  ('P-3 Orion', 'Zuni 127 mm'),
  ('P-8 Poseidon', 'AGM-158C LRASM'),
  ('P-8 Poseidon', 'AGM-84 Harpoon'),
  ('P-8 Poseidon', 'Grenades sous-marines'),
  ('P-8 Poseidon', 'Mines navales'),
  ('P-8 Poseidon', 'Mk 46'),
  ('P-8 Poseidon', 'Mk 82'),
  ('P-8 Poseidon', 'Sting Ray'),
  ('P-8 Poseidon', 'Torpille Mk 54'),
  ('P5M Marlin', 'Bombe nucléaire Mk 90'),
  ('P5M Marlin', 'Canon de 20 mm'),
  ('P5M Marlin', 'Grenades sous-marines'),
  ('P5M Marlin', 'M2 Browning 12,7 mm'),
  ('P5M Marlin', 'Mines navales'),
  ('PAC Super Mushshak', 'Barq'),
  ('PAC Super Mushshak', 'Mitrailleuse 7,62 mm'),
  ('PAC Super Mushshak', 'Roquettes 68 mm'),
  ('PAC Super Mushshak', 'Roquettes 75 mm'),
  ('PZL I-22 Iryda', 'FAB-250'),
  ('PZL I-22 Iryda', 'FAB-500'),
  ('PZL I-22 Iryda', 'GSh-23'),
  ('PZL I-22 Iryda', 'R-60'),
  ('PZL I-22 Iryda', 'S-5'),
  ('PZL TS-11 Iskra', 'Bombe lisse 50 kg'),
  ('PZL TS-11 Iskra', 'Mitrailleuse 12,7 mm'),
  ('PZL TS-11 Iskra', 'NR-23'),
  ('PZL TS-11 Iskra', 'NS-23'),
  ('PZL TS-11 Iskra', 'S-5'),
  ('PZL TS-8 Bies', 'Mitrailleuse 12,7 mm'),
  ('Panavia Tornado', 'AGM-88 HARM'),
  ('Panavia Tornado', 'AIM-120 AMRAAM'),
  ('Panavia Tornado', 'AIM-9 Sidewinder'),
  ('Panavia Tornado', 'ALARM'),
  ('Panavia Tornado', 'ASRAAM'),
  ('Panavia Tornado', 'B61'),
  ('Panavia Tornado', 'BL755'),
  ('Panavia Tornado', 'Brimstone'),
  ('Panavia Tornado', 'GBU-16 Paveway II'),
  ('Panavia Tornado', 'GBU-24 Paveway III'),
  ('Panavia Tornado', 'JDAM'),
  ('Panavia Tornado', 'JP233'),
  ('Panavia Tornado', 'MW-1'),
  ('Panavia Tornado', 'Mauser BK-27'),
  ('Panavia Tornado', 'Paveway IV'),
  ('Panavia Tornado', 'Skyflash'),
  ('Panavia Tornado', 'Storm Shadow'),
  ('Panavia Tornado', 'Taurus KEPD 350'),
  ('Panavia Tornado', 'WE.177'),
  ('Panavia Tornado Allemand', 'AGM-88 HARM'),
  ('Panavia Tornado Allemand', 'AIM-9 Sidewinder'),
  ('Panavia Tornado Allemand', 'AS.34 Kormoran'),
  ('Panavia Tornado Allemand', 'B61'),
  ('Panavia Tornado Allemand', 'GBU-24 Paveway III'),
  ('Panavia Tornado Allemand', 'IRIS-T'),
  ('Panavia Tornado Allemand', 'MW-1'),
  ('Panavia Tornado Allemand', 'Mauser BK-27'),
  ('Panavia Tornado Allemand', 'Mk 82'),
  ('Panavia Tornado Allemand', 'Mk 83'),
  ('Panavia Tornado Allemand', 'Taurus KEPD 350'),
  ('Panavia Tornado Italien', 'AGM-88 HARM'),
  ('Panavia Tornado Italien', 'AIM-9 Sidewinder'),
  ('Panavia Tornado Italien', 'B61'),
  ('Panavia Tornado Italien', 'GBU-16 Paveway II'),
  ('Panavia Tornado Italien', 'Mauser BK-27'),
  ('Panavia Tornado Italien', 'Mk 82'),
  ('Panavia Tornado Italien', 'Mk 83'),
  ('Panavia Tornado Italien', 'Storm Shadow'),
  ('Paramount Mwari', 'GI-2 20 mm'),
  ('Paramount Mwari', 'Mk 81'),
  ('Paramount Mwari', 'Mk 82'),
  ('Paramount Mwari', 'Mokopa'),
  ('Percival Provost', 'Mitrailleuse 7,62 mm'),
  ('Pilatus PC-6 Porter', 'M197 20 mm'),
  ('Pilatus PC-9', 'Mk 82'),
  ('Pilatus PC-9', 'Roquettes 70 mm'),
  ('Potez 75', 'Mitrailleuse 12,7 mm'),
  ('Potez 75', 'Mitrailleuse 7,5 mm'),
  ('Potez 75', 'Nord SS.10'),
  ('Punisher', 'Bombe FIST 75 mm'),
  ('RQ-5 Hunter', 'GBU-44/B Viper Strike'),
  ('Rafale', 'AASM Hammer'),
  ('Rafale', 'AM39 Exocet'),
  ('Rafale', 'AS-30L'),
  ('Rafale', 'ASMP-A'),
  ('Rafale', 'Apache'),
  ('Rafale', 'GBU-12 Paveway II'),
  ('Rafale', 'GBU-16 Paveway II'),
  ('Rafale', 'GBU-22 Paveway III'),
  ('Rafale', 'GBU-24 Paveway III'),
  ('Rafale', 'GBU-49'),
  ('Rafale', 'GIAT 30M791'),
  ('Rafale', 'MICA EM'),
  ('Rafale', 'MICA IR'),
  ('Rafale', 'Matra R550 Magic'),
  ('Rafale', 'Meteor'),
  ('Rafale', 'Mk 82'),
  ('Rafale', 'SCALP EG'),
  ('Rafale EH', 'AASM Hammer'),
  ('Rafale EH', 'GIAT 30M791'),
  ('Rafale EH', 'MICA EM'),
  ('Rafale EH', 'MICA IR'),
  ('Rafale EH', 'Meteor'),
  ('Rafale EH', 'SCALP EG'),
  ('Ryan FR Fireball', '1000 lb GP'),
  ('Ryan FR Fireball', 'M2 Browning 12,7 mm'),
  ('Ryan FR Fireball', 'Roquettes 127 mm'),
  ('S-2 Tracker', 'Grenades sous-marines'),
  ('S-2 Tracker', 'Mines navales'),
  ('S-2 Tracker', 'Mk 46'),
  ('S-2 Tracker', 'Torpille Mk 34'),
  ('S-2 Tracker', 'Torpille Mk 41'),
  ('S-2 Tracker', 'Torpille Mk 43'),
  ('S-2 Tracker', 'Torpille Mk 44'),
  ('S-3 Viking', 'AGM-65 Maverick'),
  ('S-3 Viking', 'AGM-84 Harpoon'),
  ('S-3 Viking', 'AGM-84E SLAM'),
  ('S-3 Viking', 'AGM-84H/K SLAM-ER'),
  ('S-3 Viking', 'B57'),
  ('S-3 Viking', 'B61'),
  ('S-3 Viking', 'Grenades sous-marines'),
  ('S-3 Viking', 'Mines navales'),
  ('S-3 Viking', 'Mk 20 Rockeye II'),
  ('S-3 Viking', 'Mk 46'),
  ('S-3 Viking', 'Mk 82'),
  ('S-3 Viking', 'Mk 83'),
  ('S-3 Viking', 'Mk 84'),
  ('S-3 Viking', 'Torpille Mk 50'),
  ('SF.260', 'Mitrailleuse 12,7 mm'),
  ('SIAI-Marchetti S.211', 'M3 Browning 12,7 mm'),
  ('SIAI-Marchetti S.211', 'SNEB 68 mm'),
  ('Saab 105', 'ADEN 30 mm'),
  ('Saab 105', 'AIM-9 Sidewinder'),
  ('Saab 105', 'Bofors 135 mm'),
  ('Saab 105', 'M/71 120 kg'),
  ('Saab 105', 'Roquettes 127 mm'),
  ('Saab 105', 'Roquettes 75 mm'),
  ('Saab 21R', 'Akan m/39 13,2 mm'),
  ('Saab 21R', 'Bofors m/45 20 mm'),
  ('Saab 21R', 'Ksp m/22 8 mm'),
  ('Saab 21R', 'RP-3'),
  ('Saab 21R', 'Roquettes 145 mm'),
  ('Saab 21R', 'Roquettes 150 mm'),
  ('Saab 21R', 'Roquettes 180 mm'),
  ('Saab 29 Tunnan', 'AIM-9 Sidewinder'),
  ('Saab 29 Tunnan', 'Bofors 135 mm'),
  ('Saab 29 Tunnan', 'Bombe incendiaire m/51'),
  ('Saab 29 Tunnan', 'Hispano Mk V 20 mm'),
  ('Saab 29 Tunnan', 'RP-3'),
  ('Saab 29 Tunnan', 'Roquettes 145 mm'),
  ('Saab 29 Tunnan', 'Roquettes 150 mm'),
  ('Saab 29 Tunnan', 'Roquettes 180 mm'),
  ('Saab 29 Tunnan', 'Roquettes 75 mm'),
  ('Saab 32 Lansen', 'ADEN 30 mm'),
  ('Saab 32 Lansen', 'AIM-9 Sidewinder'),
  ('Saab 32 Lansen', 'Bofors 135 mm'),
  ('Saab 32 Lansen', 'Bofors m/49 20 mm'),
  ('Saab 32 Lansen', 'Bombe lisse 250 kg'),
  ('Saab 32 Lansen', 'Bombe lisse 500 kg'),
  ('Saab 32 Lansen', 'Bombes au napalm'),
  ('Saab 32 Lansen', 'Rb 04E'),
  ('Saab 32 Lansen', 'Roquettes 145 mm'),
  ('Saab 32 Lansen', 'Roquettes 150 mm'),
  ('Saab 32 Lansen', 'Roquettes 180 mm'),
  ('Saab 32 Lansen', 'Roquettes 75 mm'),
  ('Saab 35 Draken', '1000 lb GP'),
  ('Saab 35 Draken', 'ADEN 30 mm'),
  ('Saab 35 Draken', 'AGM-12 Bullpup'),
  ('Saab 35 Draken', 'AIM-4 Falcon'),
  ('Saab 35 Draken', 'AIM-9 Sidewinder'),
  ('Saab 35 Draken', 'Bofors 135 mm'),
  ('Saab 35 Draken', 'Roquettes 75 mm'),
  ('Saab 37 Viggen', 'AIM-120 AMRAAM'),
  ('Saab 37 Viggen', 'AIM-9 Sidewinder'),
  ('Saab 37 Viggen', 'Bofors 135 mm'),
  ('Saab 37 Viggen', 'M/71 120 kg'),
  ('Saab 37 Viggen', 'Oerlikon KCA 30 mm'),
  ('Saab 37 Viggen', 'Rb 04E'),
  ('Saab 37 Viggen', 'Rb 05A'),
  ('Saab 37 Viggen', 'Rb 15F'),
  ('Saab 37 Viggen', 'Skyflash'),
  ('Saab JAS 39 Gripen', 'A-Darter'),
  ('Saab JAS 39 Gripen', 'AGM-65 Maverick'),
  ('Saab JAS 39 Gripen', 'AIM-120 AMRAAM'),
  ('Saab JAS 39 Gripen', 'AIM-9 Sidewinder'),
  ('Saab JAS 39 Gripen', 'GBU-12 Paveway II'),
  ('Saab JAS 39 Gripen', 'GBU-39 SDB'),
  ('Saab JAS 39 Gripen', 'GBU-49'),
  ('Saab JAS 39 Gripen', 'IRIS-T'),
  ('Saab JAS 39 Gripen', 'Mauser BK-27'),
  ('Saab JAS 39 Gripen', 'Meteor'),
  ('Saab JAS 39 Gripen', 'Mk 82'),
  ('Saab JAS 39 Gripen', 'Rb 15F'),
  ('Scaled Composites ARES', 'GAU-12 Equalizer'),
  ('Sea Vixen', '1000 lb GP'),
  ('Sea Vixen', '500 lb GP'),
  ('Sea Vixen', 'AGM-12 Bullpup'),
  ('Sea Vixen', 'Firestreak'),
  ('Sea Vixen', 'RP-3'),
  ('Sea Vixen', 'Red Beard'),
  ('Sea Vixen', 'Red Top'),
  ('Sea Vixen', 'Roquettes 51 mm'),
  ('Sea Vixen', 'SNEB 68 mm'),
  ('Selex ES Falco', 'Cirit'),
  ('Shaanxi Y-8', 'Canon de 23 mm'),
  ('Shenyang J-11', 'GSh-30-1'),
  ('Shenyang J-11', 'PL-10'),
  ('Shenyang J-11', 'PL-12'),
  ('Shenyang J-11', 'PL-15'),
  ('Shenyang J-11', 'PL-8'),
  ('Shenyang J-11', 'PL-9'),
  ('Shenyang J-11', 'R-27R'),
  ('Shenyang J-11', 'R-27T'),
  ('Shenyang J-11', 'R-73'),
  ('Shenyang J-11', 'R-77'),
  ('Shenyang J-15', 'AKF-98'),
  ('Shenyang J-15', 'GSh-30-1'),
  ('Shenyang J-15', 'KD-88'),
  ('Shenyang J-15', 'PL-10'),
  ('Shenyang J-15', 'PL-12'),
  ('Shenyang J-15', 'PL-15'),
  ('Shenyang J-15', 'PL-8'),
  ('Shenyang J-15', 'YJ-15'),
  ('Shenyang J-15', 'YJ-83'),
  ('Shenyang J-15', 'YJ-91'),
  ('Shenyang J-16', 'GSh-30-1'),
  ('Shenyang J-16', 'KD-88'),
  ('Shenyang J-16', 'LS-6'),
  ('Shenyang J-16', 'PL-10'),
  ('Shenyang J-16', 'PL-12'),
  ('Shenyang J-16', 'PL-15'),
  ('Shenyang J-16', 'PL-17'),
  ('Shenyang J-16', 'YJ-12'),
  ('Shenyang J-16', 'YJ-83'),
  ('Shenyang J-16', 'YJ-91'),
  ('Shenyang J-35', 'PL-10'),
  ('Shenyang J-35', 'PL-15'),
  ('Shenyang J-5', 'Bombe lisse 250 kg'),
  ('Shenyang J-5', 'N-37 37 mm'),
  ('Shenyang J-5', 'NR-23'),
  ('Shenyang J-5', 'Roquettes 55 mm'),
  ('Shenyang J-6', 'AIM-9 Sidewinder'),
  ('Shenyang J-6', 'Bombe lisse 250 kg'),
  ('Shenyang J-6', 'NR-30'),
  ('Shenyang J-6', 'PL-2'),
  ('Shenyang J-6', 'PL-5'),
  ('Shenyang J-6', 'S-5'),
  ('Shenyang J-6', 'SNEB 68 mm'),
  ('Shenyang J-8', 'Bombe lisse 250 kg'),
  ('Shenyang J-8', 'Bombe lisse 500 kg'),
  ('Shenyang J-8', 'GSh-23'),
  ('Shenyang J-8', 'Kh-31A'),
  ('Shenyang J-8', 'NR-30'),
  ('Shenyang J-8', 'PL-11'),
  ('Shenyang J-8', 'PL-2'),
  ('Shenyang J-8', 'PL-5'),
  ('Shenyang J-8', 'PL-9'),
  ('Shenyang J-8', 'R-27R'),
  ('Shenyang J-8', 'Type 90-1'),
  ('ShinMaywa PS-1', 'Grenades sous-marines'),
  ('ShinMaywa PS-1', 'Zuni 127 mm'),
  ('Short Seamew', 'Grenades sous-marines'),
  ('Soko 522', 'HVAR 127 mm'),
  ('Soko 522', 'M3 Browning 12,7 mm'),
  ('Soko 522', 'SCAR 57 mm'),
  ('Soko G-2 Galeb', 'M3 Browning 12,7 mm'),
  ('Soko G-4 Super Galeb', 'BL755'),
  ('Soko G-4 Super Galeb', 'GSh-23'),
  ('Soko G-4 Super Galeb', 'Mk 82'),
  ('Soko G-4 Super Galeb', 'S-5'),
  ('Soko J-20 Kraguj', 'Browning .303 7,7 mm'),
  ('Soko J-20 Kraguj', 'HVAR 127 mm'),
  ('Soko J-20 Kraguj', 'Roquettes 57 mm'),
  ('Soko J-21 Jastreb', 'Bombe lisse 250 kg'),
  ('Soko J-21 Jastreb', 'M3 Browning 12,7 mm'),
  ('Soko J-21 Jastreb', 'Roquettes 127 mm'),
  ('Soko J-21 Jastreb', 'Roquettes 57 mm'),
  ('Soko J-22 Orao', 'AGM-65 Maverick'),
  ('Soko J-22 Orao', 'BL755'),
  ('Soko J-22 Orao', 'Bombe lisse 250 kg'),
  ('Soko J-22 Orao', 'Bombe lisse 500 kg'),
  ('Soko J-22 Orao', 'FAB-250'),
  ('Soko J-22 Orao', 'GSh-23'),
  ('Soko J-22 Orao', 'Grom-1'),
  ('Soko J-22 Orao', 'LVB-250F'),
  ('Soko J-22 Orao', 'Matra Durandal'),
  ('Soko J-22 Orao', 'Mines navales'),
  ('Soko J-22 Orao', 'R-60'),
  ('Soko J-22 Orao', 'Roquettes 127 mm'),
  ('Soko J-22 Orao', 'Roquettes 128 mm'),
  ('Soko J-22 Orao', 'S-5'),
  ('Su-11', 'GSh-23'),
  ('Su-11', 'R-8'),
  ('Su-11', 'R-98'),
  ('Su-15', 'FAB-250'),
  ('Su-15', 'FAB-500'),
  ('Su-15', 'GSh-23'),
  ('Su-15', 'R-60'),
  ('Su-15', 'R-8'),
  ('Su-15', 'R-98'),
  ('Su-15', 'S-24'),
  ('Su-15', 'S-5'),
  ('Su-17', 'FAB-250'),
  ('Su-17', 'FAB-500'),
  ('Su-17', 'GSh-23'),
  ('Su-17', 'KAB-500Kr'),
  ('Su-17', 'Kh-23'),
  ('Su-17', 'Kh-25ML'),
  ('Su-17', 'Kh-27PS'),
  ('Su-17', 'Kh-28'),
  ('Su-17', 'Kh-29L'),
  ('Su-17', 'Kh-29T'),
  ('Su-17', 'Kh-58'),
  ('Su-17', 'NR-30'),
  ('Su-17', 'R-3S'),
  ('Su-17', 'R-60'),
  ('Su-17', 'R-73'),
  ('Su-17', 'S-13'),
  ('Su-17', 'S-24'),
  ('Su-17', 'S-25'),
  ('Su-17', 'S-5'),
  ('Su-17', 'S-8'),
  ('Su-17', 'ZB-500'),
  ('Su-24', 'BetAB-500'),
  ('Su-24', 'FAB-500'),
  ('Su-24', 'GSh-6-23'),
  ('Su-24', 'KAB-1500Kr'),
  ('Su-24', 'KAB-1500L'),
  ('Su-24', 'KAB-500Kr'),
  ('Su-24', 'KAB-500L'),
  ('Su-24', 'KAB-500S-E'),
  ('Su-24', 'Kh-23'),
  ('Su-24', 'Kh-25ML'),
  ('Su-24', 'Kh-25MP'),
  ('Su-24', 'Kh-27PS'),
  ('Su-24', 'Kh-28'),
  ('Su-24', 'Kh-29L'),
  ('Su-24', 'Kh-29T'),
  ('Su-24', 'Kh-31A'),
  ('Su-24', 'Kh-31P'),
  ('Su-24', 'Kh-58'),
  ('Su-24', 'Kh-59'),
  ('Su-24', 'ODAB-500'),
  ('Su-24', 'R-60'),
  ('Su-24', 'R-73'),
  ('Su-24', 'RBK-250'),
  ('Su-24', 'RBK-500'),
  ('Su-24', 'S-13'),
  ('Su-24', 'S-24'),
  ('Su-24', 'S-25'),
  ('Su-24', 'S-5'),
  ('Su-24', 'S-8'),
  ('Su-24', 'Storm Shadow'),
  ('Su-25', 'BetAB-500'),
  ('Su-25', 'FAB-250'),
  ('Su-25', 'FAB-500'),
  ('Su-25', 'FAN-500'),
  ('Su-25', 'GSh-23'),
  ('Su-25', 'GSh-30-2'),
  ('Su-25', 'KAB-500Kr'),
  ('Su-25', 'KAB-500L'),
  ('Su-25', 'Kh-23'),
  ('Su-25', 'Kh-25ML'),
  ('Su-25', 'Kh-28'),
  ('Su-25', 'Kh-29L'),
  ('Su-25', 'Kh-38'),
  ('Su-25', 'R-3S'),
  ('Su-25', 'R-60'),
  ('Su-25', 'R-73'),
  ('Su-25', 'S-24'),
  ('Su-25', 'S-25'),
  ('Su-25', 'S-5'),
  ('Su-25', 'S-8'),
  ('Su-25', 'Vikhr'),
  ('Su-25', 'ZAB-500'),
  ('Su-27', 'AGM-88 HARM'),
  ('Su-27', 'BetAB-500'),
  ('Su-27', 'FAB-250'),
  ('Su-27', 'FAB-500'),
  ('Su-27', 'GSh-30-1'),
  ('Su-27', 'JDAM'),
  ('Su-27', 'KAB-1500Kr'),
  ('Su-27', 'KAB-500Kr'),
  ('Su-27', 'Kh-29L'),
  ('Su-27', 'Kh-29T'),
  ('Su-27', 'Kh-31A'),
  ('Su-27', 'Kh-31P'),
  ('Su-27', 'R-27R'),
  ('Su-27', 'R-27T'),
  ('Su-27', 'R-73'),
  ('Su-27', 'R-77'),
  ('Su-27', 'RBK-250'),
  ('Su-27', 'RBK-500'),
  ('Su-27', 'S-13'),
  ('Su-27', 'S-25'),
  ('Su-27', 'S-8'),
  ('Su-30', 'BetAB-500'),
  ('Su-30', 'FAB-500'),
  ('Su-30', 'GSh-30-1'),
  ('Su-30', 'KAB-1500Kr'),
  ('Su-30', 'KAB-1500L'),
  ('Su-30', 'KAB-500Kr'),
  ('Su-30', 'Kh-29L'),
  ('Su-30', 'Kh-29T'),
  ('Su-30', 'Kh-31A'),
  ('Su-30', 'Kh-31P'),
  ('Su-30', 'Kh-59'),
  ('Su-30', 'ODAB-500'),
  ('Su-30', 'OFAB-100-120'),
  ('Su-30', 'OFAB-250'),
  ('Su-30', 'R-27R'),
  ('Su-30', 'R-27T'),
  ('Su-30', 'R-37'),
  ('Su-30', 'R-73'),
  ('Su-30', 'R-77'),
  ('Su-30', 'RBK-500'),
  ('Su-30', 'S-13'),
  ('Su-30', 'S-25'),
  ('Su-30', 'S-8'),
  ('Su-30', 'Yasin'),
  ('Su-30MKI', 'Astra Mk1'),
  ('Su-30MKI', 'BrahMos-A'),
  ('Su-30MKI', 'Derby'),
  ('Su-30MKI', 'FAB-500'),
  ('Su-30MKI', 'GSh-30-1'),
  ('Su-30MKI', 'KAB-1500L'),
  ('Su-30MKI', 'KAB-500L'),
  ('Su-30MKI', 'Kh-29L'),
  ('Su-30MKI', 'Kh-29T'),
  ('Su-30MKI', 'Kh-31A'),
  ('Su-30MKI', 'Kh-31P'),
  ('Su-30MKI', 'Kh-35'),
  ('Su-30MKI', 'Kh-59'),
  ('Su-30MKI', 'OFAB-100-120'),
  ('Su-30MKI', 'OFAB-250'),
  ('Su-30MKI', 'Popeye'),
  ('Su-30MKI', 'R-27R'),
  ('Su-30MKI', 'R-27T'),
  ('Su-30MKI', 'R-73'),
  ('Su-30MKI', 'R-77'),
  ('Su-30MKI', 'RBK-500'),
  ('Su-30MKI', 'Rampage'),
  ('Su-30MKI', 'Rudram-1'),
  ('Su-30MKI', 'S-13'),
  ('Su-30MKI', 'S-8'),
  ('Su-30MKI', 'SAAW'),
  ('Su-30MKI', 'Spice'),
  ('Su-30MKI', 'Sudarshan'),
  ('Su-33', 'GSh-30-1'),
  ('Su-33', 'Kh-25MP'),
  ('Su-33', 'Kh-31A'),
  ('Su-33', 'Kh-31P'),
  ('Su-33', 'Kh-41'),
  ('Su-33', 'R-27R'),
  ('Su-33', 'R-27T'),
  ('Su-33', 'R-73'),
  ('Su-33', 'RBK-500'),
  ('Su-33', 'S-13'),
  ('Su-33', 'S-25'),
  ('Su-33', 'S-8'),
  ('Su-34', 'BetAB-500'),
  ('Su-34', 'FAB-1500'),
  ('Su-34', 'FAB-250'),
  ('Su-34', 'FAB-3000'),
  ('Su-34', 'FAB-500'),
  ('Su-34', 'GSh-30-1'),
  ('Su-34', 'KAB-1500Kr'),
  ('Su-34', 'KAB-1500L'),
  ('Su-34', 'KAB-500Kr'),
  ('Su-34', 'KAB-500L'),
  ('Su-34', 'KAB-500S-E'),
  ('Su-34', 'Kh-25ML'),
  ('Su-34', 'Kh-25MP'),
  ('Su-34', 'Kh-29L'),
  ('Su-34', 'Kh-29T'),
  ('Su-34', 'Kh-31A'),
  ('Su-34', 'Kh-31P'),
  ('Su-34', 'Kh-35U'),
  ('Su-34', 'Kh-38'),
  ('Su-34', 'Kh-58'),
  ('Su-34', 'Kh-59'),
  ('Su-34', 'ODAB-500'),
  ('Su-34', 'OFAB-100-120'),
  ('Su-34', 'OFAB-250'),
  ('Su-34', 'R-27R'),
  ('Su-34', 'R-27T'),
  ('Su-34', 'R-73'),
  ('Su-34', 'R-77'),
  ('Su-34', 'RBK-500'),
  ('Su-34', 'S-13'),
  ('Su-34', 'S-25'),
  ('Su-34', 'S-8'),
  ('Su-34', 'UMPB D-30SN'),
  ('Su-35', 'GSh-30-1'),
  ('Su-35', 'KAB-1500Kr'),
  ('Su-35', 'KAB-1500L'),
  ('Su-35', 'KAB-500Kr'),
  ('Su-35', 'KAB-500L'),
  ('Su-35', 'KAB-500S-E'),
  ('Su-35', 'Kh-29L'),
  ('Su-35', 'Kh-29T'),
  ('Su-35', 'Kh-31A'),
  ('Su-35', 'Kh-31P'),
  ('Su-35', 'Kh-35U'),
  ('Su-35', 'Kh-58'),
  ('Su-35', 'Kh-59'),
  ('Su-35', 'R-27R'),
  ('Su-35', 'R-27T'),
  ('Su-35', 'R-37'),
  ('Su-35', 'R-73'),
  ('Su-35', 'R-74'),
  ('Su-35', 'R-77'),
  ('Su-35', 'S-13'),
  ('Su-35', 'S-25'),
  ('Su-57', 'GSh-30-1'),
  ('Su-57', 'KAB-250'),
  ('Su-57', 'KAB-500L'),
  ('Su-57', 'Kh-31A'),
  ('Su-57', 'Kh-35U'),
  ('Su-57', 'Kh-38'),
  ('Su-57', 'Kh-58'),
  ('Su-57', 'Kh-59'),
  ('Su-57', 'Kh-69'),
  ('Su-57', 'R-37'),
  ('Su-57', 'R-74'),
  ('Su-57', 'R-77'),
  ('Su-57', 'S-71K'),
  ('Su-7', '8U69'),
  ('Su-7', 'FAB-250'),
  ('Su-7', 'FAB-500'),
  ('Su-7', 'GSh-23'),
  ('Su-7', 'NR-30'),
  ('Su-7', 'RN-24'),
  ('Su-7', 'RN-28'),
  ('Su-7', 'S-24'),
  ('Su-7', 'S-5'),
  ('Su-9', 'R-55'),
  ('Su-9', 'RS-2US'),
  ('Sukhoi S-70 Okhotnik', 'UMPB D-30SN'),
  ('Super Mystère B2', 'Bombe lisse 250 kg'),
  ('Super Mystère B2', 'Bombes au napalm'),
  ('Super Mystère B2', 'DEFA 552'),
  ('Super Mystère B2', 'SNEB 68 mm'),
  ('Super Mystère B2', 'Shafrir 2'),
  ('Super Étendard', 'AM39 Exocet'),
  ('Super Étendard', 'AN-52'),
  ('Super Étendard', 'AS-30L'),
  ('Super Étendard', 'ASMP'),
  ('Super Étendard', 'Bombe lisse 250 kg'),
  ('Super Étendard', 'DEFA 552'),
  ('Super Étendard', 'GBU-12 Paveway II'),
  ('Super Étendard', 'GBU-49'),
  ('Super Étendard', 'Matra R550 Magic'),
  ('Super Étendard', 'Mk 81'),
  ('Super Étendard', 'SNEB 68 mm'),
  ('Supermarine Attacker', '1000 lb GP'),
  ('Supermarine Attacker', 'Hispano Mk V 20 mm'),
  ('Supermarine Attacker', 'RP-3'),
  ('Supermarine Scimitar', '1000 lb GP'),
  ('Supermarine Scimitar', 'ADEN 30 mm'),
  ('Supermarine Scimitar', 'AGM-12 Bullpup'),
  ('Supermarine Scimitar', 'AIM-9 Sidewinder'),
  ('Supermarine Scimitar', 'RP-3'),
  ('Supermarine Scimitar', 'Red Beard'),
  ('Supermarine Scimitar', 'Roquettes 51 mm'),
  ('Supermarine Seafang', '1000 lb GP'),
  ('Supermarine Seafang', 'Hispano Mk V 20 mm'),
  ('Supermarine Seafang', 'RP-3'),
  ('Supermarine Swift', 'ADEN 30 mm'),
  ('T-2 Buckeye', 'FFAR Mighty Mouse'),
  ('T-28 Trojan', 'M3 Browning 12,7 mm'),
  ('T-28 Trojan', 'Mk 82'),
  ('T-33 Shooting Star', 'M3 Browning 12,7 mm'),
  ('T-37 Tweet', 'AIM-9 Sidewinder'),
  ('T-37 Tweet', 'FFAR Mighty Mouse'),
  ('T-37 Tweet', 'Mitrailleuse 12,7 mm'),
  ('TAI Aksungur', 'Cirit'),
  ('TAI Aksungur', 'MAM-L'),
  ('TAI Aksungur', 'Teber'),
  ('TAI Anka', 'Bozok'),
  ('TAI Anka', 'Cirit'),
  ('TAI Anka', 'MAM-C'),
  ('TAI Anka', 'MAM-L'),
  ('TAI Anka', 'UMTAS'),
  ('TAI Hürkuş', 'Bozok'),
  ('TAI Hürkuş', 'Canon de 20 mm'),
  ('TAI Hürkuş', 'Cirit'),
  ('TAI Hürkuş', 'HGK'),
  ('TAI Hürkuş', 'Hydra 70'),
  ('TAI Hürkuş', 'KGK-82'),
  ('TAI Hürkuş', 'MAM-L'),
  ('TAI Hürkuş', 'Mitrailleuse 12,7 mm'),
  ('TAI Hürkuş', 'Mk 81'),
  ('TAI Hürkuş', 'Mk 82'),
  ('TAI Hürkuş', 'TOGAN'),
  ('TAI Hürkuş', 'UMTAS'),
  ('Temco T-35 Buckaroo', 'Mitrailleuse 7,62 mm'),
  ('Temco T-35 Buckaroo', 'Roquettes 70 mm'),
  ('Tengden TB-001', 'AR-3'),
  ('Tengden TB-001', 'AR-4'),
  ('Tengden TB-001', 'FT-10'),
  ('Tengden TB-001', 'FT-7'),
  ('Tengden TB-001', 'FT-8D'),
  ('Tengden TB-001', 'FT-9'),
  ('Textron AirLand Scorpion', 'AGM-114 Hellfire'),
  ('Textron AirLand Scorpion', 'APKWS II'),
  ('Textron AirLand Scorpion', 'GBU-12 Paveway II'),
  ('Tu-128', 'R-4'),
  ('Tu-14', 'Mines navales'),
  ('Tu-14', 'NR-23'),
  ('Tu-142', 'APR-3'),
  ('Tu-142', 'GSh-23'),
  ('Tu-142', 'Mines navales'),
  ('Tu-16', 'AM-23'),
  ('Tu-16', 'FAB-1500'),
  ('Tu-16', 'FAB-250'),
  ('Tu-16', 'FAB-3000'),
  ('Tu-16', 'FAB-500'),
  ('Tu-16', 'FAB-5000'),
  ('Tu-16', 'FAB-9000'),
  ('Tu-16', 'K-10S'),
  ('Tu-16', 'KS-1 Komet'),
  ('Tu-16', 'KSR-2'),
  ('Tu-16', 'KSR-5'),
  ('Tu-16', 'Mines navales'),
  ('Tu-160', 'Kh-101'),
  ('Tu-160', 'Kh-102'),
  ('Tu-160', 'Kh-15'),
  ('Tu-160', 'Kh-55'),
  ('Tu-160', 'Kh-555'),
  ('Tu-22', 'BRAB-6000'),
  ('Tu-22', 'FAB-1500'),
  ('Tu-22', 'FAB-250'),
  ('Tu-22', 'FAB-3000'),
  ('Tu-22', 'FAB-500'),
  ('Tu-22', 'FAB-5000'),
  ('Tu-22', 'FAB-9000'),
  ('Tu-22', 'Kh-22'),
  ('Tu-22', 'Mines navales'),
  ('Tu-22', 'R-23 23 mm'),
  ('Tu-22M', 'FAB-1500'),
  ('Tu-22M', 'FAB-250'),
  ('Tu-22M', 'FAB-3000'),
  ('Tu-22M', 'FAB-500'),
  ('Tu-22M', 'FAB-5000'),
  ('Tu-22M', 'GSh-23'),
  ('Tu-22M', 'Kh-15'),
  ('Tu-22M', 'Kh-22'),
  ('Tu-22M', 'Kh-32'),
  ('Tu-22M', 'Mines navales'),
  ('Tu-95', 'FAB-3000'),
  ('Tu-95', 'GSh-23'),
  ('Tu-95', 'Kh-101'),
  ('Tu-95', 'Kh-102'),
  ('Tu-95', 'Kh-20'),
  ('Tu-95', 'Kh-22'),
  ('Tu-95', 'Kh-55'),
  ('Tu-95', 'Kh-555'),
  ('Tupolev Tu-12', 'Berezin UB 12,7 mm'),
  ('Tupolev Tu-12', 'NS-23'),
  ('Tupolev Tu-4', 'FAB-1000'),
  ('Tupolev Tu-4', 'FAB-3000'),
  ('Tupolev Tu-4', 'KS-1 Komet'),
  ('Tupolev Tu-4', 'NS-23'),
  ('Tupolev Tu-4', 'RDS-1'),
  ('Tupolev Tu-4', 'RDS-3'),
  ('Tupolev Tu-4', 'RDS-5'),
  ('UTVA 75', 'Mitrailleuse 7,62 mm'),
  ('UTVA 75', 'Roquettes 128 mm'),
  ('UTVA 75', 'Roquettes 57 mm'),
  ('UTVA Lasta 95', 'Mitrailleuse 12,7 mm'),
  ('UTVA Lasta 95', 'Mitrailleuse 7,62 mm'),
  ('UTVA Lasta 95', 'Roquettes 57 mm'),
  ('UTVA Pegaz', 'FT-8D'),
  ('V-22 Osprey', 'AGM-176 Griffin'),
  ('V-22 Osprey', 'APKWS II'),
  ('V-22 Osprey', 'Hydra 70'),
  ('V-22 Osprey', 'M134 Minigun'),
  ('V-22 Osprey', 'M2 Browning 12,7 mm'),
  ('V-22 Osprey', 'M240 7,62 mm'),
  ('Valmet Vihuri', 'Browning .303 7,7 mm'),
  ('Vautour II', '1000 lb GP'),
  ('Vautour II', 'AN-11'),
  ('Vautour II', 'AN-22'),
  ('Vautour II', 'Bombes au napalm'),
  ('Vautour II', 'DEFA 552'),
  ('Vautour II', 'SNEB 68 mm'),
  ('Vestel Karayel', 'Bozok'),
  ('Vestel Karayel', 'Cirit'),
  ('Vestel Karayel', 'MAM-C'),
  ('Vestel Karayel', 'MAM-L'),
  ('Vestel Karayel', 'TOGAN'),
  ('Vestel Karayel', 'UMTAS'),
  ('Vickers Valiant', '1000 lb GP'),
  ('Vickers Valiant', 'B28'),
  ('Vickers Valiant', 'B43'),
  ('Vickers Valiant', 'Blue Danube'),
  ('Vickers Valiant', 'Blue Steel'),
  ('Vickers Valiant', 'Yellow Sun'),
  ('Westland Wyvern', '1000 lb GP'),
  ('Westland Wyvern', 'Hispano Mk V 20 mm'),
  ('Westland Wyvern', 'Mines navales'),
  ('Westland Wyvern', 'RP-3'),
  ('Westland Wyvern', 'Torpille Mk 15'),
  ('Westland Wyvern', 'Torpille Mk 17'),
  ('Wing Loong II', 'AKD-10'),
  ('Wing Loong II', 'BA-7'),
  ('Wing Loong II', 'BRM-1'),
  ('Wing Loong II', 'FT-10'),
  ('Wing Loong II', 'FT-7'),
  ('Wing Loong II', 'FT-9'),
  ('Wing Loong II', 'GB-4'),
  ('Wing Loong II', 'GB-7'),
  ('Xian H-6', 'C-601'),
  ('Xian H-6', 'CJ-10'),
  ('Xian H-6', 'CJ-20'),
  ('Xian H-6', 'CS/BBC5'),
  ('Xian H-6', 'FAB-500'),
  ('Xian H-6', 'GB-2A'),
  ('Xian H-6', 'GB-5'),
  ('Xian H-6', 'GB-6'),
  ('Xian H-6', 'JL-1'),
  ('Xian H-6', 'KD-88'),
  ('Xian H-6', 'NR-23'),
  ('Xian H-6', 'YJ-12'),
  ('Xian H-6', 'YJ-21'),
  ('Xian H-6', 'YJ-63'),
  ('Xian H-6', 'YJ-83'),
  ('Xian JH-7', 'AKF-088C'),
  ('Xian JH-7', 'AKF-98'),
  ('Xian JH-7', 'C-701'),
  ('Xian JH-7', 'C-704'),
  ('Xian JH-7', 'C-705'),
  ('Xian JH-7', 'CM-102'),
  ('Xian JH-7', 'CM-802AKG'),
  ('Xian JH-7', 'GB-6'),
  ('Xian JH-7', 'GSh-23'),
  ('Xian JH-7', 'KD-88'),
  ('Xian JH-7', 'Kh-31P'),
  ('Xian JH-7', 'LD-10'),
  ('Xian JH-7', 'LS-6'),
  ('Xian JH-7', 'LT-2'),
  ('Xian JH-7', 'PL-12'),
  ('Xian JH-7', 'PL-5'),
  ('Xian JH-7', 'PL-8'),
  ('Xian JH-7', 'PL-9'),
  ('Xian JH-7', 'Roquettes 57 mm'),
  ('Xian JH-7', 'Roquettes 90 mm'),
  ('Xian JH-7', 'YJ-1000-1'),
  ('Xian JH-7', 'YJ-81'),
  ('Xian JH-7', 'YJ-83'),
  ('Xian JH-7', 'YJ-91'),
  ('YF-17 Cobra', 'AIM-9 Sidewinder'),
  ('YF-22', 'AIM-120 AMRAAM'),
  ('YF-22', 'AIM-9 Sidewinder'),
  ('Yak-11', 'Berezin UB 12,7 mm'),
  ('Yak-11', 'Mitrailleuse 7,7 mm'),
  ('Yak-11', 'Roquettes Sakr 78 mm'),
  ('Yak-11', 'ShKAS 7,62 mm'),
  ('Yak-130', 'FAB-120'),
  ('Yak-130', 'FAB-250'),
  ('Yak-130', 'GSh-23'),
  ('Yak-130', 'KAB-500Kr'),
  ('Yak-130', 'Kh-38'),
  ('Yak-130', 'R-73'),
  ('Yak-130', 'R-74'),
  ('Yak-130', 'R-77'),
  ('Yak-130', 'S-25'),
  ('Yak-130', 'S-8'),
  ('Yak-130', 'ZB-500'),
  ('Yak-15', 'NS-23'),
  ('Yak-17', 'NS-23'),
  ('Yak-23', 'NR-23'),
  ('Yak-25', 'NL-37'),
  ('Yak-25', 'NR-23'),
  ('Yak-25', 'Roquettes 57 mm'),
  ('Yak-28', 'FAB-1500'),
  ('Yak-28', 'FAB-3000'),
  ('Yak-28', 'FAB-500'),
  ('Yak-28', 'GSh-23'),
  ('Yak-28', 'NR-23'),
  ('Yak-28', 'R-3S'),
  ('Yak-28', 'R-98'),
  ('Yak-38', 'FAB-100'),
  ('Yak-38', 'FAB-250'),
  ('Yak-38', 'FAB-500'),
  ('Yak-38', 'GSh-23'),
  ('Yak-38', 'Kh-23'),
  ('Yak-38', 'R-60'),
  ('Yak-38', 'RN-28'),
  ('Yak-38', 'S-24'),
  ('Yak-38', 'S-5'),
  ('Yak-38', 'S-8'),
  ('Yak-38', 'ZB-500'),
  ('Yak-52', 'S-5'),
  ('Yakovlev Yak-27', 'NR-23'),
  ('de Havilland Hornet', '1000 lb GP'),
  ('de Havilland Hornet', 'Hispano Mk V 20 mm'),
  ('de Havilland Hornet', 'RP-3'),
  ('de Havilland Sea Venom', '1000 lb GP'),
  ('de Havilland Sea Venom', 'Firestreak'),
  ('de Havilland Sea Venom', 'Hispano Mk V 20 mm'),
  ('de Havilland Sea Venom', 'RP-3'),
  ('de Havilland Vampire', '500 lb GP'),
  ('de Havilland Vampire', 'Hispano Mk V 20 mm'),
  ('de Havilland Vampire', 'RP-3'),
  ('de Havilland Venom', '1000 lb GP'),
  ('de Havilland Venom', 'Hispano Mk V 20 mm'),
  ('de Havilland Venom', 'RP-3'),
  ('nEUROn', 'Mk 82'),
  ('Étendard IV', 'AIM-9 Sidewinder'),
  ('Étendard IV', 'AS-20'),
  ('Étendard IV', 'AS-30'),
  ('Étendard IV', 'DEFA 552'),
  ('Étendard IV', 'Matra R550 Magic'),
  ('Étendard IV', 'SNEB 68 mm');

INSERT INTO armement (name)
SELECT v.name FROM v_armes v WHERE NOT EXISTS (SELECT 1 FROM armement a WHERE a.name = v.name);

UPDATE armement a SET (name_en, description, description_en, category, maker, service_year, mass_kg, range_km, caliber_mm, fire_rate, history, history_en, sources, image_url, image_credit, image_licence, image_source, image_width, image_height, country_id) = (v.name_en::text, v.description::text, v.description_en::text, v.category::text, v.maker::text, v.service_year::smallint, v.mass_kg::numeric, v.range_km::numeric, v.caliber_mm::numeric, v.fire_rate::integer, v.history::text, v.history_en::text, v.sources::text, v.image_url::text, v.image_credit::text, v.image_licence::text, v.image_source::text, v.image_width::smallint, v.image_height::smallint, c.id)
  FROM v_armes v LEFT JOIN countries c ON c.code = v.country
 WHERE a.name = v.name
   AND (a.name_en, a.description, a.description_en, a.category, a.maker, a.service_year, a.mass_kg, a.range_km, a.caliber_mm, a.fire_rate, a.history, a.history_en, a.sources, a.image_url, a.image_credit, a.image_licence, a.image_source, a.image_width, a.image_height, a.country_id) IS DISTINCT FROM (v.name_en::text, v.description::text, v.description_en::text, v.category::text, v.maker::text, v.service_year::smallint, v.mass_kg::numeric, v.range_km::numeric, v.caliber_mm::numeric, v.fire_rate::integer, v.history::text, v.history_en::text, v.sources::text, v.image_url::text, v.image_credit::text, v.image_licence::text, v.image_source::text, v.image_width::smallint, v.image_height::smallint, c.id);

-- Un appareil renommé ou absent perdrait ses armes sans bruit : le dire.
DO $$
DECLARE absents text;
BEGIN
  SELECT count(*) || ' appareil(s) sans fiche dans cette base : ' || left(string_agg(avion, ', ' ORDER BY avion), 300) INTO absents
    FROM (SELECT DISTINCT avion FROM v_liens v WHERE NOT EXISTS (SELECT 1 FROM airplanes p WHERE p.name = v.avion)) x
  HAVING count(*) > 0;
  IF absents IS NOT NULL THEN RAISE WARNING '%', absents; END IF;
END $$;

DELETE FROM airplane_armement l USING airplanes p, armement a
 WHERE p.id = l.id_airplane AND a.id = l.id_armement
   AND NOT EXISTS (SELECT 1 FROM v_liens v WHERE v.avion = p.name AND v.arme = a.name);

INSERT INTO airplane_armement (id_airplane, id_armement)
SELECT p.id, a.id FROM v_liens v JOIN airplanes p ON p.name = v.avion JOIN armement a ON a.name = v.arme
 WHERE NOT EXISTS (SELECT 1 FROM airplane_armement l WHERE l.id_airplane = p.id AND l.id_armement = a.id);

DELETE FROM armement a WHERE NOT EXISTS (SELECT 1 FROM v_armes v WHERE v.name = a.name)
   AND a.name IN ('AS-37 Martel', 'FFAR 70 mm');

COMMIT;

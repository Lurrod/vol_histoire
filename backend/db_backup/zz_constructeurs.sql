-- zz_constructeurs.sql — pages constructeurs. FICHIER GÉNÉRÉ par
-- tools/lots/constructeurs_build.py depuis tools/lots/constructeurs/*.json : ne
-- pas éditer à la main.
--
-- Joué APRÈS db.sql (ou les migrations 001 et 006) : il complète des lignes de
-- manufacturer existantes, repérées par leur code. Rejouable : un second
-- passage n'écrit rien.

BEGIN;

UPDATE manufacturer SET founded = 2014::smallint,
       ended = NULL::smallint,
       place = 'Taufkirchen, Allemagne',
       place_en = 'Taufkirchen, Germany',
       fate = 'Toujours en activité : division du groupe Airbus chargée de la défense et de l''espace.',
       fate_en = 'Still in business: the division of the Airbus group responsible for defence and space.',
       history = 'Airbus Defence and Space est une division récente, mais ses racines sont anciennes. En Allemagne, Daimler-Benz rassemble en 1989 Dornier, MTU et Messerschmitt-Bölkow-Blohm (MBB) dans une même société, la DASA. En 2000, la DASA, sans MTU, s''unit au français Aérospatiale-Matra et à l''espagnol CASA pour former EADS. Au 1er janvier 2014, EADS prend le nom d''Airbus Group et réunit dans une seule division ses activités militaires et spatiales : Cassidian, Astrium et Airbus Military.

Plusieurs avions présentés ici sont donc nés chez ses prédécesseurs. L''Alpha Jet Allemand était assemblé par Dornier. Le Tornado, auquel MBB participait à hauteur de 42,5 %, fit son premier vol à Manching, en Bavière, en 1974. La DASA fit voler le premier prototype de l''Eurofighter en 1994.

La division assemble à Manching les Eurofighter destinés à l''armée allemande. En Espagne, elle convertit à Getafe des avions de ligne en ravitailleurs Airbus A330 MRTT et assemble à Séville l''avion de transport Airbus A400M Atlas, livré à partir de 2013. Elle participe aussi au projet de drone européen Eurodrone. En octobre 2025, Airbus, Thales et Leonardo ont annoncé vouloir regrouper leurs activités spatiales dans une société commune, attendue en 2027 sous réserve des autorisations.',
       history_en = 'Airbus Defence and Space is a recent division with much older roots. In Germany, Daimler-Benz brought Dornier, MTU and Messerschmitt-Bölkow-Blohm (MBB) together in 1989 in a single company, DASA. In 2000 DASA, without MTU, joined France''s Aérospatiale-Matra and Spain''s CASA to form EADS. On 1 January 2014 EADS became Airbus Group and brought its military and space businesses, Cassidian, Astrium and Airbus Military, together in one division.

Several of the aircraft shown here were therefore born under its predecessors. The German Alpha Jet was assembled by Dornier. The Tornado, in which MBB had a 42.5% workshare, made its first flight at Manching, Bavaria, in 1974. DASA flew the first Eurofighter prototype in 1994.

The division assembles Eurofighters for the German armed forces at Manching. In Spain, it converts airliners into Airbus A330 MRTT tankers at Getafe and assembles the Airbus A400M Atlas transport, delivered since 2013, in Seville. It is also involved in the European Eurodrone project. In October 2025 Airbus, Thales and Leonardo announced plans to combine their space activities in a joint company, expected in 2027 if regulators approve.',
       sources = 'https://en.wikipedia.org/wiki/Airbus_Defence_and_Space
https://en.wikipedia.org/wiki/DASA
https://www.militaryaerospace.com/defense-executive/article/16715283/eads-combines-entities-in-single-defense-and-space-division-changes-name-to-airbus-group
https://www.airbus.com/en/about-us/our-worldwide-presence/airbus-in-europe/airbus-in-germany/airbus-defence-in-germany
https://en.wikipedia.org/wiki/Panavia_Tornado
https://en.wikipedia.org/wiki/Eurofighter_Typhoon
https://en.wikipedia.org/wiki/Dassault/Dornier_Alpha_Jet
https://en.wikipedia.org/wiki/Airbus_A330_MRTT
https://en.wikipedia.org/wiki/Airbus_A400M_Atlas'
 WHERE code = 'ADS'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (2014::smallint, NULL::smallint, 'Taufkirchen, Allemagne', 'Taufkirchen, Germany', 'Toujours en activité : division du groupe Airbus chargée de la défense et de l''espace.', 'Still in business: the division of the Airbus group responsible for defence and space.', 'Airbus Defence and Space est une division récente, mais ses racines sont anciennes. En Allemagne, Daimler-Benz rassemble en 1989 Dornier, MTU et Messerschmitt-Bölkow-Blohm (MBB) dans une même société, la DASA. En 2000, la DASA, sans MTU, s''unit au français Aérospatiale-Matra et à l''espagnol CASA pour former EADS. Au 1er janvier 2014, EADS prend le nom d''Airbus Group et réunit dans une seule division ses activités militaires et spatiales : Cassidian, Astrium et Airbus Military.

Plusieurs avions présentés ici sont donc nés chez ses prédécesseurs. L''Alpha Jet Allemand était assemblé par Dornier. Le Tornado, auquel MBB participait à hauteur de 42,5 %, fit son premier vol à Manching, en Bavière, en 1974. La DASA fit voler le premier prototype de l''Eurofighter en 1994.

La division assemble à Manching les Eurofighter destinés à l''armée allemande. En Espagne, elle convertit à Getafe des avions de ligne en ravitailleurs Airbus A330 MRTT et assemble à Séville l''avion de transport Airbus A400M Atlas, livré à partir de 2013. Elle participe aussi au projet de drone européen Eurodrone. En octobre 2025, Airbus, Thales et Leonardo ont annoncé vouloir regrouper leurs activités spatiales dans une société commune, attendue en 2027 sous réserve des autorisations.', 'Airbus Defence and Space is a recent division with much older roots. In Germany, Daimler-Benz brought Dornier, MTU and Messerschmitt-Bölkow-Blohm (MBB) together in 1989 in a single company, DASA. In 2000 DASA, without MTU, joined France''s Aérospatiale-Matra and Spain''s CASA to form EADS. On 1 January 2014 EADS became Airbus Group and brought its military and space businesses, Cassidian, Astrium and Airbus Military, together in one division.

Several of the aircraft shown here were therefore born under its predecessors. The German Alpha Jet was assembled by Dornier. The Tornado, in which MBB had a 42.5% workshare, made its first flight at Manching, Bavaria, in 1974. DASA flew the first Eurofighter prototype in 1994.

The division assembles Eurofighters for the German armed forces at Manching. In Spain, it converts airliners into Airbus A330 MRTT tankers at Getafe and assembles the Airbus A400M Atlas transport, delivered since 2013, in Seville. It is also involved in the European Eurodrone project. In October 2025 Airbus, Thales and Leonardo announced plans to combine their space activities in a joint company, expected in 2027 if regulators approve.', 'https://en.wikipedia.org/wiki/Airbus_Defence_and_Space
https://en.wikipedia.org/wiki/DASA
https://www.militaryaerospace.com/defense-executive/article/16715283/eads-combines-entities-in-single-defense-and-space-division-changes-name-to-airbus-group
https://www.airbus.com/en/about-us/our-worldwide-presence/airbus-in-europe/airbus-in-germany/airbus-defence-in-germany
https://en.wikipedia.org/wiki/Panavia_Tornado
https://en.wikipedia.org/wiki/Eurofighter_Typhoon
https://en.wikipedia.org/wiki/Dassault/Dornier_Alpha_Jet
https://en.wikipedia.org/wiki/Airbus_A330_MRTT
https://en.wikipedia.org/wiki/Airbus_A400M_Atlas');

UPDATE manufacturer SET founded = 1919::smallint,
       ended = NULL::smallint,
       place = 'Odolena Voda, Tchéquie',
       place_en = 'Odolena Voda, Czech Republic',
       fate = 'Toujours en activité, propriété de la société hongroise HSC Aerojet depuis 2021.',
       fate_en = 'Still active, owned by the Hungarian company HSC Aerojet since 2021.',
       history = 'Aero est fondée le 25 février 1919, quelques mois après l''indépendance de la Tchécoslovaquie. Installée en 1923 dans sa propre usine de Vysočany, à Prague, elle construit notamment des biplans militaires. Sous l''occupation allemande, elle doit produire des avions allemands en série.

En 1953, l''entreprise quitte Prague pour Vodochody, dont elle porte aujourd''hui le nom. Elle y fabrique sous licence soviétique environ 3 600 MiG. Elle s''impose surtout par l''avion-école à réaction. L''Aero L-29 Delfín, qui vole en 1959, l''emporte en 1961 sur des concurrents polonais et soviétique et équipe la plupart des pays du pacte de Varsovie ; 3 665 exemplaires sont construits, dont près de la moitié à Kunovice. L''Aero L-39 Albatros prend la suite en 1968 et approche les 3 000 exemplaires.

Les ventes reculent dans les années 1990. L''Aero L-159 ALCA, avion de combat léger essayé en 1997, est construit à 72 exemplaires pour l''armée tchèque, qui n''en garde que 24 ; l''Irak en achète une partie. Boeing est partenaire de 1998 à 2004, le groupe Penta reprend la société lors de sa privatisation en 2006, puis la cède en 2021 au hongrois HSC Aerojet. L''Aero L-39NG Skyfox, qui a volé en 2018, est aujourd''hui produit en série.',
       history_en = 'Aero was founded on 25 February 1919, a few months after Czechoslovakia became independent. In 1923 it moved into its own factory in Vysočany, Prague, where its output included military biplanes. Under German occupation it was made to mass-produce German aircraft.

In 1953 the company left Prague for Vodochody, whose name it bears today. There it built about 3,600 MiGs under Soviet licence. Above all, it made its name with jet trainers. The Aero L-29 Delfín, first flown in 1959, beat Polish and Soviet rivals in 1961 and equipped most Warsaw Pact countries; 3,665 were built, almost half of them in Kunovice. The Aero L-39 Albatros followed in 1968, and nearly 3,000 were produced.

Sales fell in the 1990s. The Aero L-159 ALCA, a light combat aircraft first flown in 1997, was built in 72 examples for the Czech forces, which kept only 24; Iraq bought some of the others. Boeing was a partner from 1998 to 2004. The Penta group took over the company when it was privatised in 2006 and sold it in 2021 to Hungary''s HSC Aerojet. The Aero L-39NG Skyfox, which flew in 2018, is now in series production.',
       sources = 'https://www.aero.cz/en/company/history
https://defence-industry.eu/aero-vodochody-105-years-of-development-and-production-of-czech-training-aircraft/
https://en.wikipedia.org/wiki/Aero_Vodochody
https://www.pentainvestments.com/en/penta-has-sold-aero-vodochody/
https://www.vg.hu/nemzetkozi-gazdasag/2026/06/repulogepgyarto-aero-vodochody-cseh-hadiipar-magyar
https://en.wikipedia.org/wiki/Aero_L-29_Delf%C3%ADn
https://en.wikipedia.org/wiki/Aero_L-39_Albatros
https://en.wikipedia.org/wiki/Aero_L-159_Alca'
 WHERE code = 'AERO'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1919::smallint, NULL::smallint, 'Odolena Voda, Tchéquie', 'Odolena Voda, Czech Republic', 'Toujours en activité, propriété de la société hongroise HSC Aerojet depuis 2021.', 'Still active, owned by the Hungarian company HSC Aerojet since 2021.', 'Aero est fondée le 25 février 1919, quelques mois après l''indépendance de la Tchécoslovaquie. Installée en 1923 dans sa propre usine de Vysočany, à Prague, elle construit notamment des biplans militaires. Sous l''occupation allemande, elle doit produire des avions allemands en série.

En 1953, l''entreprise quitte Prague pour Vodochody, dont elle porte aujourd''hui le nom. Elle y fabrique sous licence soviétique environ 3 600 MiG. Elle s''impose surtout par l''avion-école à réaction. L''Aero L-29 Delfín, qui vole en 1959, l''emporte en 1961 sur des concurrents polonais et soviétique et équipe la plupart des pays du pacte de Varsovie ; 3 665 exemplaires sont construits, dont près de la moitié à Kunovice. L''Aero L-39 Albatros prend la suite en 1968 et approche les 3 000 exemplaires.

Les ventes reculent dans les années 1990. L''Aero L-159 ALCA, avion de combat léger essayé en 1997, est construit à 72 exemplaires pour l''armée tchèque, qui n''en garde que 24 ; l''Irak en achète une partie. Boeing est partenaire de 1998 à 2004, le groupe Penta reprend la société lors de sa privatisation en 2006, puis la cède en 2021 au hongrois HSC Aerojet. L''Aero L-39NG Skyfox, qui a volé en 2018, est aujourd''hui produit en série.', 'Aero was founded on 25 February 1919, a few months after Czechoslovakia became independent. In 1923 it moved into its own factory in Vysočany, Prague, where its output included military biplanes. Under German occupation it was made to mass-produce German aircraft.

In 1953 the company left Prague for Vodochody, whose name it bears today. There it built about 3,600 MiGs under Soviet licence. Above all, it made its name with jet trainers. The Aero L-29 Delfín, first flown in 1959, beat Polish and Soviet rivals in 1961 and equipped most Warsaw Pact countries; 3,665 were built, almost half of them in Kunovice. The Aero L-39 Albatros followed in 1968, and nearly 3,000 were produced.

Sales fell in the 1990s. The Aero L-159 ALCA, a light combat aircraft first flown in 1997, was built in 72 examples for the Czech forces, which kept only 24; Iraq bought some of the others. Boeing was a partner from 1998 to 2004. The Penta group took over the company when it was privatised in 2006 and sold it in 2021 to Hungary''s HSC Aerojet. The Aero L-39NG Skyfox, which flew in 2018, is now in series production.', 'https://www.aero.cz/en/company/history
https://defence-industry.eu/aero-vodochody-105-years-of-development-and-production-of-czech-training-aircraft/
https://en.wikipedia.org/wiki/Aero_Vodochody
https://www.pentainvestments.com/en/penta-has-sold-aero-vodochody/
https://www.vg.hu/nemzetkozi-gazdasag/2026/06/repulogepgyarto-aero-vodochody-cseh-hadiipar-magyar
https://en.wikipedia.org/wiki/Aero_L-29_Delf%C3%ADn
https://en.wikipedia.org/wiki/Aero_L-39_Albatros
https://en.wikipedia.org/wiki/Aero_L-159_Alca');

UPDATE manufacturer SET founded = 1946::smallint,
       ended = NULL::smallint,
       place = 'Kyiv, Ukraine',
       place_en = 'Kyiv, Ukraine',
       fate = 'Toujours en activité : société publique ukrainienne, transformée en société par actions en 2024.',
       fate_en = 'Still active: a Ukrainian state-owned company, converted into a joint-stock company in 2024.',
       history = 'Le 31 mai 1946, l''État soviétique confie à Oleg Antonov, ancien concepteur de planeurs passé par l''équipe de Yakovlev, un nouveau bureau d''études à Novossibirsk, en Sibérie : l''OKB-153. Son premier avion, le biplan Antonov An-2, vole en août 1947. Le bureau déménage à Kyiv en 1952.

Antonov se fait surtout un nom dans le transport militaire. L''Antonov An-12, essayé en 1957, reste jusqu''à la fin de la guerre froide le transport moyen standard de l''armée de l''air soviétique ; l''URSS en construit 1 248, et la Chine en tire le Y-8. L''Antonov An-22 Antei, présenté au Bourget en 1965, puis l''Antonov An-124 Ruslan, qui vole en 1982, emportent des charges bien plus lourdes. L''Antonov An-225 Mriya, dérivé du précédent, vole en 1988 ; un seul exemplaire est achevé.

Oleg Antonov meurt en 1984 et le bureau prend son nom. À l''indépendance de l''Ukraine, en 1991, l''entreprise demeure publique. Elle absorbe l''usine Aviant de Kyiv en 2009 ; après l''annexion de la Crimée, en 2014, l''Ukraine annule les contrats avec la Russie. Le 24 février 2022, l''attaque russe contre Hostomel, son aérodrome d''essais, entraîne la destruction de l''An-225. Rattachée au groupe public de défense ukrainien, Antonov est devenue une société par actions en 2024.',
       history_en = 'On 31 May 1946 the Soviet state gave Oleg Antonov, a former glider designer who had worked in Yakovlev''s team, a new design bureau in Novosibirsk, Siberia: OKB-153. Its first aircraft, the Antonov An-2 biplane, flew in August 1947. The bureau moved to Kyiv in 1952.

Antonov made its name above all in military transport. The Antonov An-12, first flown in 1957, remained the Soviet air force''s standard medium transport until the end of the Cold War; the USSR built 1,248 of them, and China derived its Y-8 from the design. The Antonov An-22 Antei, shown at the 1965 Paris Air Show, and then the Antonov An-124 Ruslan, which flew in 1982, carried far heavier loads. The Antonov An-225 Mriya, developed from the An-124, flew in 1988; only one was completed.

Oleg Antonov died in 1984 and the bureau was named after him. When Ukraine became independent in 1991, the company stayed in state hands. It absorbed the Aviant factory in Kyiv in 2009; after the annexation of Crimea in 2014, Ukraine cancelled its contracts with Russia. On 24 February 2022 the Russian attack on Hostomel, its test airfield, led to the destruction of the An-225. Now part of Ukraine''s state defence group, Antonov became a joint-stock company in 2024.',
       sources = 'https://en.wikipedia.org/wiki/Antonov
https://encyclopedia.com/books/politics-and-business-magazines/antonov-design-bureau
https://www.ukrinform.net/rubric-economy/3851704-antonov-becomes-jointstock-company.html
https://en.wikipedia.org/wiki/Antonov_An-12
https://en.wikipedia.org/wiki/Antonov_An-124_Ruslan'
 WHERE code = 'ANT'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1946::smallint, NULL::smallint, 'Kyiv, Ukraine', 'Kyiv, Ukraine', 'Toujours en activité : société publique ukrainienne, transformée en société par actions en 2024.', 'Still active: a Ukrainian state-owned company, converted into a joint-stock company in 2024.', 'Le 31 mai 1946, l''État soviétique confie à Oleg Antonov, ancien concepteur de planeurs passé par l''équipe de Yakovlev, un nouveau bureau d''études à Novossibirsk, en Sibérie : l''OKB-153. Son premier avion, le biplan Antonov An-2, vole en août 1947. Le bureau déménage à Kyiv en 1952.

Antonov se fait surtout un nom dans le transport militaire. L''Antonov An-12, essayé en 1957, reste jusqu''à la fin de la guerre froide le transport moyen standard de l''armée de l''air soviétique ; l''URSS en construit 1 248, et la Chine en tire le Y-8. L''Antonov An-22 Antei, présenté au Bourget en 1965, puis l''Antonov An-124 Ruslan, qui vole en 1982, emportent des charges bien plus lourdes. L''Antonov An-225 Mriya, dérivé du précédent, vole en 1988 ; un seul exemplaire est achevé.

Oleg Antonov meurt en 1984 et le bureau prend son nom. À l''indépendance de l''Ukraine, en 1991, l''entreprise demeure publique. Elle absorbe l''usine Aviant de Kyiv en 2009 ; après l''annexion de la Crimée, en 2014, l''Ukraine annule les contrats avec la Russie. Le 24 février 2022, l''attaque russe contre Hostomel, son aérodrome d''essais, entraîne la destruction de l''An-225. Rattachée au groupe public de défense ukrainien, Antonov est devenue une société par actions en 2024.', 'On 31 May 1946 the Soviet state gave Oleg Antonov, a former glider designer who had worked in Yakovlev''s team, a new design bureau in Novosibirsk, Siberia: OKB-153. Its first aircraft, the Antonov An-2 biplane, flew in August 1947. The bureau moved to Kyiv in 1952.

Antonov made its name above all in military transport. The Antonov An-12, first flown in 1957, remained the Soviet air force''s standard medium transport until the end of the Cold War; the USSR built 1,248 of them, and China derived its Y-8 from the design. The Antonov An-22 Antei, shown at the 1965 Paris Air Show, and then the Antonov An-124 Ruslan, which flew in 1982, carried far heavier loads. The Antonov An-225 Mriya, developed from the An-124, flew in 1988; only one was completed.

Oleg Antonov died in 1984 and the bureau was named after him. When Ukraine became independent in 1991, the company stayed in state hands. It absorbed the Aviant factory in Kyiv in 2009; after the annexation of Crimea in 2014, Ukraine cancelled its contracts with Russia. On 24 February 2022 the Russian attack on Hostomel, its test airfield, led to the destruction of the An-225. Now part of Ukraine''s state defence group, Antonov became a joint-stock company in 2024.', 'https://en.wikipedia.org/wiki/Antonov
https://encyclopedia.com/books/politics-and-business-magazines/antonov-design-bureau
https://www.ukrinform.net/rubric-economy/3851704-antonov-becomes-jointstock-company.html
https://en.wikipedia.org/wiki/Antonov_An-12
https://en.wikipedia.org/wiki/Antonov_An-124_Ruslan');

UPDATE manufacturer SET founded = 1971::smallint,
       ended = NULL::smallint,
       place = 'Arlington (Virginie), États-Unis',
       place_en = 'Arlington, Virginia, United States',
       fate = 'Toujours en activité, société cotée au Nasdaq, élargie en 2025 par le rachat de BlueHalo.',
       fate_en = 'Still in business, listed on Nasdaq and enlarged in 2025 by the purchase of BlueHalo.',
       history = 'AeroVironment est créée en Californie en juillet 1971 par Paul MacCready, concepteur d''avions à propulsion humaine. Son Gossamer Condor remporte le premier prix Kremer en 1977 et son Gossamer Albatross traverse la Manche en 1979. L''entreprise passe ensuite à l''énergie solaire : pour un programme de recherche de la NASA, elle construit de grandes ailes volantes électriques, dont l''AeroVironment Helios, qui atteint 29 524 mètres d''altitude. Ce programme s''arrête en 2003.

Dans le domaine militaire, elle se spécialise dans les petits drones qu''un fantassin transporte et met en œuvre lui-même. Elle obtient en 2003 la production de l''AeroVironment RQ-14 Dragon Eye, conçu par des laboratoires de la Marine et des Marines. L''AeroVironment RQ-11 Raven, retenu par l''armée de Terre américaine en 2005, dépasse ensuite 19 000 exemplaires livrés. En 2011, un premier contrat envoie en Afghanistan l''AeroVironment Switchblade, une munition rôdeuse : un petit engin qui survole la zone avant de plonger sur sa cible. Les États-Unis en fournissent environ 700 à l''Ukraine à partir de 2022.

Entrée en Bourse en janvier 2007, alors que son siège est à Monrovia, en Californie, l''entreprise est aujourd''hui dirigée depuis Arlington, en Virginie. Elle rachète le fabricant de drones Arcturus UAV en 2021, puis BlueHalo en mai 2025, ce qui l''étend au spatial et aux armes à énergie dirigée.',
       history_en = 'AeroVironment was incorporated in California in July 1971 by Paul MacCready, a designer of human-powered aircraft. His Gossamer Condor won the first Kremer Prize in 1977, and the Gossamer Albatross crossed the English Channel in 1979. The company then turned to solar power. For a NASA research programme it built large electric flying wings, among them the AeroVironment Helios, which reached 96,863 feet. That programme ended in 2003.

Its military speciality is the small drone that an infantry soldier can carry and operate alone. In 2003 it won the production contract for the AeroVironment RQ-14 Dragon Eye, designed by Navy and Marine Corps laboratories. The AeroVironment RQ-11 Raven, chosen by the US Army in 2005, went on to pass 19,000 airframes delivered. In 2011 a first contract sent the AeroVironment Switchblade to Afghanistan. It is a loitering munition, a small craft that circles over an area before diving onto its target. The United States supplied about 700 of them to Ukraine from 2022.

The company went public in January 2007, when its head office was in Monrovia, California. It is now run from Arlington, Virginia. It bought the drone maker Arcturus UAV in 2021 and BlueHalo in May 2025, which took it into space systems and directed-energy weapons.',
       sources = 'https://en.wikipedia.org/wiki/AeroVironment
https://www.sec.gov/Archives/edgar/data/1368622/000095013407001059/a22303b4e424b4.htm
https://www.sec.gov/Archives/edgar/data/1368622/000155837025008838/avav-20250430x10k.htm
https://en.wikipedia.org/wiki/AeroVironment_RQ-11_Raven
https://en.wikipedia.org/wiki/AeroVironment_RQ-14_Dragon_Eye
https://en.wikipedia.org/wiki/AeroVironment_Switchblade'
 WHERE code = 'AV'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1971::smallint, NULL::smallint, 'Arlington (Virginie), États-Unis', 'Arlington, Virginia, United States', 'Toujours en activité, société cotée au Nasdaq, élargie en 2025 par le rachat de BlueHalo.', 'Still in business, listed on Nasdaq and enlarged in 2025 by the purchase of BlueHalo.', 'AeroVironment est créée en Californie en juillet 1971 par Paul MacCready, concepteur d''avions à propulsion humaine. Son Gossamer Condor remporte le premier prix Kremer en 1977 et son Gossamer Albatross traverse la Manche en 1979. L''entreprise passe ensuite à l''énergie solaire : pour un programme de recherche de la NASA, elle construit de grandes ailes volantes électriques, dont l''AeroVironment Helios, qui atteint 29 524 mètres d''altitude. Ce programme s''arrête en 2003.

Dans le domaine militaire, elle se spécialise dans les petits drones qu''un fantassin transporte et met en œuvre lui-même. Elle obtient en 2003 la production de l''AeroVironment RQ-14 Dragon Eye, conçu par des laboratoires de la Marine et des Marines. L''AeroVironment RQ-11 Raven, retenu par l''armée de Terre américaine en 2005, dépasse ensuite 19 000 exemplaires livrés. En 2011, un premier contrat envoie en Afghanistan l''AeroVironment Switchblade, une munition rôdeuse : un petit engin qui survole la zone avant de plonger sur sa cible. Les États-Unis en fournissent environ 700 à l''Ukraine à partir de 2022.

Entrée en Bourse en janvier 2007, alors que son siège est à Monrovia, en Californie, l''entreprise est aujourd''hui dirigée depuis Arlington, en Virginie. Elle rachète le fabricant de drones Arcturus UAV en 2021, puis BlueHalo en mai 2025, ce qui l''étend au spatial et aux armes à énergie dirigée.', 'AeroVironment was incorporated in California in July 1971 by Paul MacCready, a designer of human-powered aircraft. His Gossamer Condor won the first Kremer Prize in 1977, and the Gossamer Albatross crossed the English Channel in 1979. The company then turned to solar power. For a NASA research programme it built large electric flying wings, among them the AeroVironment Helios, which reached 96,863 feet. That programme ended in 2003.

Its military speciality is the small drone that an infantry soldier can carry and operate alone. In 2003 it won the production contract for the AeroVironment RQ-14 Dragon Eye, designed by Navy and Marine Corps laboratories. The AeroVironment RQ-11 Raven, chosen by the US Army in 2005, went on to pass 19,000 airframes delivered. In 2011 a first contract sent the AeroVironment Switchblade to Afghanistan. It is a loitering munition, a small craft that circles over an area before diving onto its target. The United States supplied about 700 of them to Ukraine from 2022.

The company went public in January 2007, when its head office was in Monrovia, California. It is now run from Arlington, Virginia. It bought the drone maker Arcturus UAV in 2021 and BlueHalo in May 2025, which took it into space systems and directed-energy weapons.', 'https://en.wikipedia.org/wiki/AeroVironment
https://www.sec.gov/Archives/edgar/data/1368622/000095013407001059/a22303b4e424b4.htm
https://www.sec.gov/Archives/edgar/data/1368622/000155837025008838/avav-20250430x10k.htm
https://en.wikipedia.org/wiki/AeroVironment_RQ-11_Raven
https://en.wikipedia.org/wiki/AeroVironment_RQ-14_Dragon_Eye
https://en.wikipedia.org/wiki/AeroVironment_Switchblade');

UPDATE manufacturer SET founded = 1910::smallint,
       ended = 1963::smallint,
       place = 'Manchester, Royaume-Uni',
       place_en = 'Manchester, United Kingdom',
       fate = 'Absorbée par Hawker Siddeley Aviation en 1963 ; le nom Avro cesse alors d''être utilisé.',
       fate_en = 'Absorbed into Hawker Siddeley Aviation in 1963, when the Avro name was dropped.',
       history = 'Alliott Verdon Roe et son frère Humphrey fondent A.V. Roe and Company à Manchester le 1er janvier 1910. L''entreprise se fait connaître avec le biplan Avro 504 de la Première Guerre mondiale. Son fondateur la quitte en 1928, année où elle passe sous le contrôle d''Armstrong Siddeley, puis elle entre en 1935 dans le groupe Hawker Siddeley. Elle garde néanmoins son nom et son bureau d''études, dirigé par Roy Chadwick jusqu''à sa mort dans un accident d''essai en août 1947.

Après la guerre, Avro reste un spécialiste des gros avions militaires. L''Avro Shackleton, dérivé du Lancaster et essayé à Woodford en mars 1949, surveille les mers pour la Royal Air Force ; sa version de détection aérienne avancée sert jusqu''en 1991. L''Avro Vulcan, bombardier à aile delta, vole en août 1952 après des essais menés sur un modèle réduit piloté, l''Avro 707. Il est l''élément principal de la dissuasion aérienne britannique, puis mène en 1982 des raids à très long rayon d''action contre les Malouines, avant son retrait en 1984.

En juillet 1963, Hawker Siddeley fond ses filiales en une seule marque et le nom Avro disparaît. Les usines de Chadderton et de Woodford passent ensuite à British Aerospace, en 1977. Celle-ci ressort le nom dans les années 1990 pour un avion de ligne régional, l''Avro RJ.',
       history_en = 'Alliott Verdon Roe and his brother Humphrey founded A.V. Roe and Company in Manchester on 1 January 1910. The firm made its name with the Avro 504 biplane of the First World War. Its founder left in 1928, the year it came under Armstrong Siddeley''s control, and in 1935 it became part of the Hawker Siddeley group. It nevertheless kept its own name and design office, led by Roy Chadwick until he died in a test-flight accident in August 1947.

After the war Avro remained a specialist in large military aircraft. The Avro Shackleton, derived from the Lancaster and first flown at Woodford in March 1949, patrolled the seas for the Royal Air Force; its airborne early warning version served until 1991. The Avro Vulcan, a delta-wing bomber, flew in August 1952, with the smaller Avro 707 built to test the wing. It was the key part of Britain''s airborne nuclear deterrent, then flew very long-range raids on the Falklands in 1982 before being retired in 1984.

In July 1963 Hawker Siddeley merged its subsidiaries into a single brand and the Avro name disappeared. The Chadderton and Woodford factories later passed to British Aerospace, in 1977. That company revived the name in the 1990s for a regional airliner, the Avro RJ.',
       sources = 'https://en.wikipedia.org/wiki/Avro
https://www.baesystems.com/heritage/page/av-roe-and-company-avro
https://www.baesystems.com/heritage/page/avro-shackleton
https://www.baesystems.com/heritage/page/avro-vulcan
https://en.wikipedia.org/wiki/Avro_Vulcan'
 WHERE code = 'AVR'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1910::smallint, 1963::smallint, 'Manchester, Royaume-Uni', 'Manchester, United Kingdom', 'Absorbée par Hawker Siddeley Aviation en 1963 ; le nom Avro cesse alors d''être utilisé.', 'Absorbed into Hawker Siddeley Aviation in 1963, when the Avro name was dropped.', 'Alliott Verdon Roe et son frère Humphrey fondent A.V. Roe and Company à Manchester le 1er janvier 1910. L''entreprise se fait connaître avec le biplan Avro 504 de la Première Guerre mondiale. Son fondateur la quitte en 1928, année où elle passe sous le contrôle d''Armstrong Siddeley, puis elle entre en 1935 dans le groupe Hawker Siddeley. Elle garde néanmoins son nom et son bureau d''études, dirigé par Roy Chadwick jusqu''à sa mort dans un accident d''essai en août 1947.

Après la guerre, Avro reste un spécialiste des gros avions militaires. L''Avro Shackleton, dérivé du Lancaster et essayé à Woodford en mars 1949, surveille les mers pour la Royal Air Force ; sa version de détection aérienne avancée sert jusqu''en 1991. L''Avro Vulcan, bombardier à aile delta, vole en août 1952 après des essais menés sur un modèle réduit piloté, l''Avro 707. Il est l''élément principal de la dissuasion aérienne britannique, puis mène en 1982 des raids à très long rayon d''action contre les Malouines, avant son retrait en 1984.

En juillet 1963, Hawker Siddeley fond ses filiales en une seule marque et le nom Avro disparaît. Les usines de Chadderton et de Woodford passent ensuite à British Aerospace, en 1977. Celle-ci ressort le nom dans les années 1990 pour un avion de ligne régional, l''Avro RJ.', 'Alliott Verdon Roe and his brother Humphrey founded A.V. Roe and Company in Manchester on 1 January 1910. The firm made its name with the Avro 504 biplane of the First World War. Its founder left in 1928, the year it came under Armstrong Siddeley''s control, and in 1935 it became part of the Hawker Siddeley group. It nevertheless kept its own name and design office, led by Roy Chadwick until he died in a test-flight accident in August 1947.

After the war Avro remained a specialist in large military aircraft. The Avro Shackleton, derived from the Lancaster and first flown at Woodford in March 1949, patrolled the seas for the Royal Air Force; its airborne early warning version served until 1991. The Avro Vulcan, a delta-wing bomber, flew in August 1952, with the smaller Avro 707 built to test the wing. It was the key part of Britain''s airborne nuclear deterrent, then flew very long-range raids on the Falklands in 1982 before being retired in 1984.

In July 1963 Hawker Siddeley merged its subsidiaries into a single brand and the Avro name disappeared. The Chadderton and Woodford factories later passed to British Aerospace, in 1977. That company revived the name in the 1990s for a regional airliner, the Avro RJ.', 'https://en.wikipedia.org/wiki/Avro
https://www.baesystems.com/heritage/page/av-roe-and-company-avro
https://www.baesystems.com/heritage/page/avro-shackleton
https://www.baesystems.com/heritage/page/avro-vulcan
https://en.wikipedia.org/wiki/Avro_Vulcan');

UPDATE manufacturer SET founded = 1999::smallint,
       ended = NULL::smallint,
       place = 'Londres, Royaume-Uni',
       place_en = 'London, United Kingdom',
       fate = 'Toujours en activité, groupe de défense britannique associé au futur avion de combat GCAP.',
       fate_en = 'Still active; a British defence group and a partner in the future GCAP combat aircraft.',
       history = 'BAE Systems naît le 30 novembre 1999, quand British Aerospace rachète Marconi Electronic Systems, la branche d''électronique de défense du groupe GEC. British Aerospace avait elle-même été créée le 29 avril 1977 par la nationalisation et la réunion de British Aircraft Corporation, des branches avions et missiles de Hawker Siddeley et de Scottish Aviation, puis privatisée en deux temps, en 1981 et en 1985. Le groupe hérite ainsi de nombreux grands noms de l''aéronautique britannique.

Ses avions de combat sont le fruit de coopérations européennes. Le Panavia Tornado, essayé en 1974 avec l''Allemagne et l''Italie, vient de British Aircraft Corporation ; l''Eurofighter Typhoon, qui vole en 1994, a été préparé par British Aerospace, et BAE Systems détient 33 % du consortium Eurofighter. L''entreprise participe aussi au F-35 de Lockheed Martin. Tous ses programmes n''aboutissent pas : l''avion de patrouille maritime Nimrod MRA4, essayé en 2004, est abandonné en 2010 en raison de ses retards et de ses surcoûts.

Elle explore en parallèle le vol sans pilote. Le petit BAE Systems Demon vole en 2010 en se passant, pendant une partie du vol, de gouvernes classiques, et le démonstrateur furtif Taranis le suit en 2013. En juin 2025, BAE Systems fonde avec l''italien Leonardo et le japonais JAIEC la société Edgewing, chargée de concevoir un avion de combat attendu pour 2035.',
       history_en = 'BAE Systems was formed on 30 November 1999, when British Aerospace bought Marconi Electronic Systems, the defence electronics arm of the GEC group. British Aerospace had itself been created on 29 April 1977 by nationalising and merging the British Aircraft Corporation, Hawker Siddeley''s aviation and missile businesses and Scottish Aviation, then privatised in two stages, in 1981 and 1985. The group is therefore heir to many of the great names of British aviation.

Its combat aircraft come from European partnerships. The Panavia Tornado, first flown in 1974 with Germany and Italy, originated with the British Aircraft Corporation; the Eurofighter Typhoon, which flew in 1994, was prepared by British Aerospace, and BAE Systems holds 33% of the Eurofighter consortium. The company also has a share in Lockheed Martin''s F-35. Not every programme succeeded: the Nimrod MRA4 maritime patrol aircraft, flown in 2004, was cancelled in 2010 after delays and cost overruns.

It has also explored unmanned flight. The small BAE Systems Demon flew in 2010 without using conventional control surfaces for part of the flight, and the stealthy Taranis demonstrator followed in 2013. In June 2025 BAE Systems, Italy''s Leonardo and Japan''s JAIEC launched Edgewing, a joint company set up to design a combat aircraft due in 2035.',
       sources = 'https://en.wikipedia.org/wiki/BAE_Systems
https://en.wikipedia.org/wiki/British_Aerospace
https://www.baesystems.com/heritage/page/british-aerospace
https://www.gracesguide.co.uk/BAE_Systems
https://en.wikipedia.org/wiki/Panavia_Tornado
https://en.wikipedia.org/wiki/BAE_Systems_Nimrod_MRA4
https://en.wikipedia.org/wiki/BAE_Systems_Demon
https://en.wikipedia.org/wiki/BAE_Systems_Taranis
https://www.baesystems.com/en/article/industry-partners-launch-joint-venture-company-edgewing-to-deliver-next-generation-combat-aircraft
https://en.wikipedia.org/wiki/BAE_Systems_Phoenix
https://en.wikipedia.org/wiki/BAE_Systems_Silver_Fox'
 WHERE code = 'BAE'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1999::smallint, NULL::smallint, 'Londres, Royaume-Uni', 'London, United Kingdom', 'Toujours en activité, groupe de défense britannique associé au futur avion de combat GCAP.', 'Still active; a British defence group and a partner in the future GCAP combat aircraft.', 'BAE Systems naît le 30 novembre 1999, quand British Aerospace rachète Marconi Electronic Systems, la branche d''électronique de défense du groupe GEC. British Aerospace avait elle-même été créée le 29 avril 1977 par la nationalisation et la réunion de British Aircraft Corporation, des branches avions et missiles de Hawker Siddeley et de Scottish Aviation, puis privatisée en deux temps, en 1981 et en 1985. Le groupe hérite ainsi de nombreux grands noms de l''aéronautique britannique.

Ses avions de combat sont le fruit de coopérations européennes. Le Panavia Tornado, essayé en 1974 avec l''Allemagne et l''Italie, vient de British Aircraft Corporation ; l''Eurofighter Typhoon, qui vole en 1994, a été préparé par British Aerospace, et BAE Systems détient 33 % du consortium Eurofighter. L''entreprise participe aussi au F-35 de Lockheed Martin. Tous ses programmes n''aboutissent pas : l''avion de patrouille maritime Nimrod MRA4, essayé en 2004, est abandonné en 2010 en raison de ses retards et de ses surcoûts.

Elle explore en parallèle le vol sans pilote. Le petit BAE Systems Demon vole en 2010 en se passant, pendant une partie du vol, de gouvernes classiques, et le démonstrateur furtif Taranis le suit en 2013. En juin 2025, BAE Systems fonde avec l''italien Leonardo et le japonais JAIEC la société Edgewing, chargée de concevoir un avion de combat attendu pour 2035.', 'BAE Systems was formed on 30 November 1999, when British Aerospace bought Marconi Electronic Systems, the defence electronics arm of the GEC group. British Aerospace had itself been created on 29 April 1977 by nationalising and merging the British Aircraft Corporation, Hawker Siddeley''s aviation and missile businesses and Scottish Aviation, then privatised in two stages, in 1981 and 1985. The group is therefore heir to many of the great names of British aviation.

Its combat aircraft come from European partnerships. The Panavia Tornado, first flown in 1974 with Germany and Italy, originated with the British Aircraft Corporation; the Eurofighter Typhoon, which flew in 1994, was prepared by British Aerospace, and BAE Systems holds 33% of the Eurofighter consortium. The company also has a share in Lockheed Martin''s F-35. Not every programme succeeded: the Nimrod MRA4 maritime patrol aircraft, flown in 2004, was cancelled in 2010 after delays and cost overruns.

It has also explored unmanned flight. The small BAE Systems Demon flew in 2010 without using conventional control surfaces for part of the flight, and the stealthy Taranis demonstrator followed in 2013. In June 2025 BAE Systems, Italy''s Leonardo and Japan''s JAIEC launched Edgewing, a joint company set up to design a combat aircraft due in 2035.', 'https://en.wikipedia.org/wiki/BAE_Systems
https://en.wikipedia.org/wiki/British_Aerospace
https://www.baesystems.com/heritage/page/british-aerospace
https://www.gracesguide.co.uk/BAE_Systems
https://en.wikipedia.org/wiki/Panavia_Tornado
https://en.wikipedia.org/wiki/BAE_Systems_Nimrod_MRA4
https://en.wikipedia.org/wiki/BAE_Systems_Demon
https://en.wikipedia.org/wiki/BAE_Systems_Taranis
https://www.baesystems.com/en/article/industry-partners-launch-joint-venture-company-edgewing-to-deliver-next-generation-combat-aircraft
https://en.wikipedia.org/wiki/BAE_Systems_Phoenix
https://en.wikipedia.org/wiki/BAE_Systems_Silver_Fox');

UPDATE manufacturer SET founded = 1984::smallint,
       ended = NULL::smallint,
       place = 'Istanbul, Turquie',
       place_en = 'Istanbul, Turkey',
       fate = 'Toujours en activité, entreprise privée dirigée par la famille Bayraktar ; elle a repris l''italien Piaggio Aerospace en 2025.',
       fate_en = 'Still in business as a private firm run by the Bayraktar family; it took over Italy''s Piaggio Aerospace in 2025.',
       history = 'Baykar Makina est fondée en 1984 par Özdemir Bayraktar pour usiner des pièces destinées à l''industrie automobile turque. L''entreprise se tourne vers les avions sans pilote au début des années 2000, avec l''aide de Selçuk Bayraktar, fils du fondateur. Le petit Bayraktar Mini, qui vole en 2006, entre l''année suivante dans l''armée turque, qui l''emploie pour la reconnaissance à courte distance.

Le Bayraktar TB2 change l''échelle de l''entreprise. Ce drone de moyenne altitude vole en 2014 et tire ses premiers missiles d''essai en 2015. Son développement doit beaucoup au refus américain de vendre des drones armés à la Turquie. Engagé en Syrie, en Libye, au Haut-Karabagh puis en Ukraine, il est vendu à plus de trente pays. Baykar tire dès lors l''essentiel de ses revenus de l''exportation : 1,8 milliard de dollars en 2023.

La gamme s''étend ensuite vers le haut. Le bimoteur Bayraktar Akıncı, qui vole en 2019, emporte plus d''une tonne et demie de charge. Le Bayraktar Kızılelma, avion de combat sans pilote à réaction, effectue son premier vol en décembre 2022. Le Bayraktar TB3, à ailes repliables, décolle du navire turc TCG Anadolu et s''y pose en novembre 2024. En 2025, Baykar achève le rachat de Piaggio Aerospace et crée une société commune avec l''italien Leonardo.',
       history_en = 'Baykar Makina was founded in 1984 by Özdemir Bayraktar to machine parts for the Turkish car industry. The company turned to unmanned aircraft in the early 2000s, with the help of the founder''s son Selçuk Bayraktar. The small Bayraktar Mini, first flown in 2006, entered Turkish army service the following year for short-range reconnaissance.

The Bayraktar TB2 put the firm on a different scale. This medium-altitude drone flew in 2014 and test-fired its first missiles in 2015. Its development owed much to the American refusal to sell armed drones to Turkey. Used in Syria, Libya, Nagorno-Karabakh and then Ukraine, it has been sold to more than thirty countries. Exports have since provided most of Baykar''s revenue, reaching 1.8 billion dollars in 2023.

The range then grew upwards. The twin-engined Bayraktar Akıncı, first flown in 2019, carries a load of more than one and a half tonnes. The Bayraktar Kızılelma, a jet-powered unmanned combat aircraft, made its first flight in December 2022. The Bayraktar TB3, which has folding wings, took off from and landed on the Turkish ship TCG Anadolu in November 2024. In 2025 Baykar completed its purchase of Piaggio Aerospace and set up a joint venture with Italy''s Leonardo.',
       sources = 'https://en.wikipedia.org/wiki/Baykar
https://www.trtworld.com/magazine/the-early-architect-of-turkey-s-drone-success-ozdemir-bayraktar-50879
https://www.baykartech.com/en/press/turkiyes-first-indigenous-ucav-bayraktar-tb2-exceeds-1-million-flight-hours/
https://baykartech.com/en/press/baykar-finalizes-acquisition-of-italian-aviation-giant-piaggio/
https://en.wikipedia.org/wiki/Bayraktar_Mini_UAV
https://en.wikipedia.org/wiki/Baykar_Bayraktar_TB2
https://en.wikipedia.org/wiki/Baykar_Bayraktar_Ak%C4%B1nc%C4%B1
https://en.wikipedia.org/wiki/Baykar_Bayraktar_K%C4%B1z%C4%B1lelma
https://en.wikipedia.org/wiki/Baykar_Bayraktar_TB3'
 WHERE code = 'BAY'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1984::smallint, NULL::smallint, 'Istanbul, Turquie', 'Istanbul, Turkey', 'Toujours en activité, entreprise privée dirigée par la famille Bayraktar ; elle a repris l''italien Piaggio Aerospace en 2025.', 'Still in business as a private firm run by the Bayraktar family; it took over Italy''s Piaggio Aerospace in 2025.', 'Baykar Makina est fondée en 1984 par Özdemir Bayraktar pour usiner des pièces destinées à l''industrie automobile turque. L''entreprise se tourne vers les avions sans pilote au début des années 2000, avec l''aide de Selçuk Bayraktar, fils du fondateur. Le petit Bayraktar Mini, qui vole en 2006, entre l''année suivante dans l''armée turque, qui l''emploie pour la reconnaissance à courte distance.

Le Bayraktar TB2 change l''échelle de l''entreprise. Ce drone de moyenne altitude vole en 2014 et tire ses premiers missiles d''essai en 2015. Son développement doit beaucoup au refus américain de vendre des drones armés à la Turquie. Engagé en Syrie, en Libye, au Haut-Karabagh puis en Ukraine, il est vendu à plus de trente pays. Baykar tire dès lors l''essentiel de ses revenus de l''exportation : 1,8 milliard de dollars en 2023.

La gamme s''étend ensuite vers le haut. Le bimoteur Bayraktar Akıncı, qui vole en 2019, emporte plus d''une tonne et demie de charge. Le Bayraktar Kızılelma, avion de combat sans pilote à réaction, effectue son premier vol en décembre 2022. Le Bayraktar TB3, à ailes repliables, décolle du navire turc TCG Anadolu et s''y pose en novembre 2024. En 2025, Baykar achève le rachat de Piaggio Aerospace et crée une société commune avec l''italien Leonardo.', 'Baykar Makina was founded in 1984 by Özdemir Bayraktar to machine parts for the Turkish car industry. The company turned to unmanned aircraft in the early 2000s, with the help of the founder''s son Selçuk Bayraktar. The small Bayraktar Mini, first flown in 2006, entered Turkish army service the following year for short-range reconnaissance.

The Bayraktar TB2 put the firm on a different scale. This medium-altitude drone flew in 2014 and test-fired its first missiles in 2015. Its development owed much to the American refusal to sell armed drones to Turkey. Used in Syria, Libya, Nagorno-Karabakh and then Ukraine, it has been sold to more than thirty countries. Exports have since provided most of Baykar''s revenue, reaching 1.8 billion dollars in 2023.

The range then grew upwards. The twin-engined Bayraktar Akıncı, first flown in 2019, carries a load of more than one and a half tonnes. The Bayraktar Kızılelma, a jet-powered unmanned combat aircraft, made its first flight in December 2022. The Bayraktar TB3, which has folding wings, took off from and landed on the Turkish ship TCG Anadolu in November 2024. In 2025 Baykar completed its purchase of Piaggio Aerospace and set up a joint venture with Italy''s Leonardo.', 'https://en.wikipedia.org/wiki/Baykar
https://www.trtworld.com/magazine/the-early-architect-of-turkey-s-drone-success-ozdemir-bayraktar-50879
https://www.baykartech.com/en/press/turkiyes-first-indigenous-ucav-bayraktar-tb2-exceeds-1-million-flight-hours/
https://baykartech.com/en/press/baykar-finalizes-acquisition-of-italian-aviation-giant-piaggio/
https://en.wikipedia.org/wiki/Bayraktar_Mini_UAV
https://en.wikipedia.org/wiki/Baykar_Bayraktar_TB2
https://en.wikipedia.org/wiki/Baykar_Bayraktar_Ak%C4%B1nc%C4%B1
https://en.wikipedia.org/wiki/Baykar_Bayraktar_K%C4%B1z%C4%B1lelma
https://en.wikipedia.org/wiki/Baykar_Bayraktar_TB3');

UPDATE manufacturer SET founded = 1932::smallint,
       ended = 2014::smallint,
       place = 'Wichita (Kansas), États-Unis',
       place_en = 'Wichita, Kansas, United States',
       fate = 'Rachetée par Textron en 2014 et réunie à Cessna dans Textron Aviation, où la marque Beechcraft subsiste.',
       fate_en = 'Bought by Textron in 2014 and combined with Cessna in Textron Aviation, where the Beechcraft brand lives on.',
       history = 'Beech Aircraft est fondée à Wichita en 1932 par Walter et Olive Ann Beech, avec l''ingénieur Ted Wells. Le biplan Model 17 lance la maison, et le bimoteur Model 18 sert aux Alliés de transport et d''avion-école pendant la Seconde Guerre mondiale. À la mort de son mari, en 1950, Olive Ann Beech prend la présidence.

Après 1945, Beechcraft tire surtout ses avions militaires de sa gamme civile. Le T-34 Mentor, dérivé du monomoteur Bonanza, vole en décembre 1948 ; il forme les élèves de l''US Air Force et de l''US Navy et il est construit sous licence au Canada, au Japon et en Argentine. Le Beechcraft C-12 Huron, version militaire du Super King Air, entre en service dans l''armée de Terre américaine en 1974. La même famille donne le Beechcraft MC-12W Liberty, avion de surveillance engagé dès juin 2009.

L''entreprise devient une filiale de Raytheon en 1980. C''est sous ce propriétaire que vole en 1998 le T-6 Texan II, avion-école à turbopropulseur issu du Pilatus PC-9 suisse. Revendue et rebaptisée Hawker Beechcraft en 2007, elle dépose le bilan en mai 2012 et reparaît en 2013 sous le nom de Beechcraft Corporation. Textron l''achète en mars 2014 et la réunit à Cessna. La date de fin retenue ici est celle de ce rachat ; la marque, elle, existe toujours.',
       history_en = 'Beech Aircraft was founded in Wichita in 1932 by Walter and Olive Ann Beech, together with the engineer Ted Wells. The Model 17 biplane launched the firm, and the twin-engined Model 18 served the Allies as a transport and trainer during the Second World War. When her husband died in 1950, Olive Ann Beech became president of the company.

After 1945 most of Beechcraft''s military aircraft grew out of its civil range. The T-34 Mentor, derived from the single-engined Bonanza, flew in December 1948. It trained US Air Force and US Navy students and was built under licence in Canada, Japan and Argentina. The Beechcraft C-12 Huron, a military Super King Air, entered US Army service in 1974. The same family produced the Beechcraft MC-12W Liberty, a surveillance aircraft in action from June 2009.

The company became a Raytheon subsidiary in 1980. Under that owner the T-6 Texan II, a turboprop trainer based on the Swiss Pilatus PC-9, flew in 1998. Sold and renamed Hawker Beechcraft in 2007, the business filed for bankruptcy in May 2012 and re-emerged in 2013 as Beechcraft Corporation. Textron bought it in March 2014 and combined it with Cessna. That purchase is the end date used here, although the brand still exists.',
       sources = 'https://en.wikipedia.org/wiki/Beechcraft
https://www.kansashistory.gov/kansapedia/beech-aircraft-company/16726
https://www.sec.gov/Archives/edgar/data/0000217346/000110465914019616/a14-8147_1ex99d1.htm
https://en.wikipedia.org/wiki/Beechcraft_T-34_Mentor
https://en.wikipedia.org/wiki/Beechcraft_T-6_Texan_II
https://en.wikipedia.org/wiki/Beechcraft_C-12_Huron'
 WHERE code = 'BEE'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1932::smallint, 2014::smallint, 'Wichita (Kansas), États-Unis', 'Wichita, Kansas, United States', 'Rachetée par Textron en 2014 et réunie à Cessna dans Textron Aviation, où la marque Beechcraft subsiste.', 'Bought by Textron in 2014 and combined with Cessna in Textron Aviation, where the Beechcraft brand lives on.', 'Beech Aircraft est fondée à Wichita en 1932 par Walter et Olive Ann Beech, avec l''ingénieur Ted Wells. Le biplan Model 17 lance la maison, et le bimoteur Model 18 sert aux Alliés de transport et d''avion-école pendant la Seconde Guerre mondiale. À la mort de son mari, en 1950, Olive Ann Beech prend la présidence.

Après 1945, Beechcraft tire surtout ses avions militaires de sa gamme civile. Le T-34 Mentor, dérivé du monomoteur Bonanza, vole en décembre 1948 ; il forme les élèves de l''US Air Force et de l''US Navy et il est construit sous licence au Canada, au Japon et en Argentine. Le Beechcraft C-12 Huron, version militaire du Super King Air, entre en service dans l''armée de Terre américaine en 1974. La même famille donne le Beechcraft MC-12W Liberty, avion de surveillance engagé dès juin 2009.

L''entreprise devient une filiale de Raytheon en 1980. C''est sous ce propriétaire que vole en 1998 le T-6 Texan II, avion-école à turbopropulseur issu du Pilatus PC-9 suisse. Revendue et rebaptisée Hawker Beechcraft en 2007, elle dépose le bilan en mai 2012 et reparaît en 2013 sous le nom de Beechcraft Corporation. Textron l''achète en mars 2014 et la réunit à Cessna. La date de fin retenue ici est celle de ce rachat ; la marque, elle, existe toujours.', 'Beech Aircraft was founded in Wichita in 1932 by Walter and Olive Ann Beech, together with the engineer Ted Wells. The Model 17 biplane launched the firm, and the twin-engined Model 18 served the Allies as a transport and trainer during the Second World War. When her husband died in 1950, Olive Ann Beech became president of the company.

After 1945 most of Beechcraft''s military aircraft grew out of its civil range. The T-34 Mentor, derived from the single-engined Bonanza, flew in December 1948. It trained US Air Force and US Navy students and was built under licence in Canada, Japan and Argentina. The Beechcraft C-12 Huron, a military Super King Air, entered US Army service in 1974. The same family produced the Beechcraft MC-12W Liberty, a surveillance aircraft in action from June 2009.

The company became a Raytheon subsidiary in 1980. Under that owner the T-6 Texan II, a turboprop trainer based on the Swiss Pilatus PC-9, flew in 1998. Sold and renamed Hawker Beechcraft in 2007, the business filed for bankruptcy in May 2012 and re-emerged in 2013 as Beechcraft Corporation. Textron bought it in March 2014 and combined it with Cessna. That purchase is the end date used here, although the brand still exists.', 'https://en.wikipedia.org/wiki/Beechcraft
https://www.kansashistory.gov/kansapedia/beech-aircraft-company/16726
https://www.sec.gov/Archives/edgar/data/0000217346/000110465914019616/a14-8147_1ex99d1.htm
https://en.wikipedia.org/wiki/Beechcraft_T-34_Mentor
https://en.wikipedia.org/wiki/Beechcraft_T-6_Texan_II
https://en.wikipedia.org/wiki/Beechcraft_C-12_Huron');

UPDATE manufacturer SET founded = 1935::smallint,
       ended = NULL::smallint,
       place = 'Fort Worth (Texas), États-Unis',
       place_en = 'Fort Worth, Texas, United States',
       fate = 'Racheté par Textron en 1960, toujours en activité sous le nom de Bell : hélicoptères et convertibles.',
       fate_en = 'Bought by Textron in 1960 and still active under the name Bell, building helicopters and tiltrotors.',
       history = 'Lawrence « Larry » Bell crée Bell Aircraft à Buffalo, dans l''État de New York, le 10 juillet 1935, dans une usine laissée libre par Consolidated, parti en Californie. Pendant la guerre, l''entreprise construit le chasseur P-39 Airacobra et fait voler en 1942 le P-59 Airacomet, premier avion à réaction américain.

Après 1945, Bell se distingue par ses avions expérimentaux. Le 14 octobre 1947, Charles Yeager franchit le mur du son en palier à bord du Bell X-1, propulsé par fusée ; le Bell X-2 atteint ensuite Mach 3. L''hélicoptère, étudié depuis 1941, prend peu à peu le dessus : cette activité s''installe au Texas en 1951 et devient une filiale distincte en 1957. Textron la rachète en juillet 1960 avec les autres activités aéronautiques de Bell.

La maison garde un pied dans l''avion grâce au convertible, dont les rotors basculent pour décoller comme un hélicoptère et voler comme un avion. Le Bell XV-3 de 1955 et le Bell XV-15 de 1977 préparent le V-22 Osprey, réalisé avec Boeing et mis en service par les Marines en 2007. Le Bell V-280 Valor, qui vole en 2017, a servi de base à l''appareil choisi par l''armée de Terre américaine en décembre 2022, désigné MV-75.',
       history_en = 'Lawrence "Larry" Bell set up Bell Aircraft in Buffalo, New York, on 10 July 1935, in a factory left empty when Consolidated moved to California. During the war the company built the P-39 Airacobra fighter and in 1942 flew the P-59 Airacomet, the first American jet aircraft.

After 1945 Bell stood out for its experimental aircraft. On 14 October 1947 Charles Yeager broke the sound barrier in level flight in the rocket-powered Bell X-1; the Bell X-2 later reached Mach 3. Helicopters, under study since 1941, gradually took over: that business moved to Texas in 1951 and became a separate subsidiary in 1957. Textron bought it in July 1960 along with Bell''s other aerospace activities.

The company kept a foothold in fixed-wing flight through the tiltrotor, whose rotors swivel so that it takes off like a helicopter and cruises like an aeroplane. The Bell XV-3 of 1955 and the Bell XV-15 of 1977 paved the way for the V-22 Osprey, built with Boeing and fielded by the Marine Corps in 2007. The Bell V-280 Valor, first flown in 2017, was the basis for the aircraft chosen by the U.S. Army in December 2022 and designated MV-75.',
       sources = 'https://en.wikipedia.org/wiki/Bell_Aircraft
https://en.wikipedia.org/wiki/Bell_Textron
https://www.encyclopedia.com/books/politics-and-business-magazines/bell-helicopter-textron-inc
https://news.bellflight.com/en-US/265752-75-years-of-bell-in-fort-worth-texas/
https://en.wikipedia.org/wiki/Bell_X-1
https://en.wikipedia.org/wiki/Bell_X-2
https://en.wikipedia.org/wiki/Bell_XV-15
https://en.wikipedia.org/wiki/Bell_Boeing_V-22_Osprey
https://en.wikipedia.org/wiki/Bell_V-280_Valor
https://www.army.mil/article/285828/army_designates_mv_75_as_mission_design_series_for_future_long_range_assault_aircraft'
 WHERE code = 'BEL'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1935::smallint, NULL::smallint, 'Fort Worth (Texas), États-Unis', 'Fort Worth, Texas, United States', 'Racheté par Textron en 1960, toujours en activité sous le nom de Bell : hélicoptères et convertibles.', 'Bought by Textron in 1960 and still active under the name Bell, building helicopters and tiltrotors.', 'Lawrence « Larry » Bell crée Bell Aircraft à Buffalo, dans l''État de New York, le 10 juillet 1935, dans une usine laissée libre par Consolidated, parti en Californie. Pendant la guerre, l''entreprise construit le chasseur P-39 Airacobra et fait voler en 1942 le P-59 Airacomet, premier avion à réaction américain.

Après 1945, Bell se distingue par ses avions expérimentaux. Le 14 octobre 1947, Charles Yeager franchit le mur du son en palier à bord du Bell X-1, propulsé par fusée ; le Bell X-2 atteint ensuite Mach 3. L''hélicoptère, étudié depuis 1941, prend peu à peu le dessus : cette activité s''installe au Texas en 1951 et devient une filiale distincte en 1957. Textron la rachète en juillet 1960 avec les autres activités aéronautiques de Bell.

La maison garde un pied dans l''avion grâce au convertible, dont les rotors basculent pour décoller comme un hélicoptère et voler comme un avion. Le Bell XV-3 de 1955 et le Bell XV-15 de 1977 préparent le V-22 Osprey, réalisé avec Boeing et mis en service par les Marines en 2007. Le Bell V-280 Valor, qui vole en 2017, a servi de base à l''appareil choisi par l''armée de Terre américaine en décembre 2022, désigné MV-75.', 'Lawrence "Larry" Bell set up Bell Aircraft in Buffalo, New York, on 10 July 1935, in a factory left empty when Consolidated moved to California. During the war the company built the P-39 Airacobra fighter and in 1942 flew the P-59 Airacomet, the first American jet aircraft.

After 1945 Bell stood out for its experimental aircraft. On 14 October 1947 Charles Yeager broke the sound barrier in level flight in the rocket-powered Bell X-1; the Bell X-2 later reached Mach 3. Helicopters, under study since 1941, gradually took over: that business moved to Texas in 1951 and became a separate subsidiary in 1957. Textron bought it in July 1960 along with Bell''s other aerospace activities.

The company kept a foothold in fixed-wing flight through the tiltrotor, whose rotors swivel so that it takes off like a helicopter and cruises like an aeroplane. The Bell XV-3 of 1955 and the Bell XV-15 of 1977 paved the way for the V-22 Osprey, built with Boeing and fielded by the Marine Corps in 2007. The Bell V-280 Valor, first flown in 2017, was the basis for the aircraft chosen by the U.S. Army in December 2022 and designated MV-75.', 'https://en.wikipedia.org/wiki/Bell_Aircraft
https://en.wikipedia.org/wiki/Bell_Textron
https://www.encyclopedia.com/books/politics-and-business-magazines/bell-helicopter-textron-inc
https://news.bellflight.com/en-US/265752-75-years-of-bell-in-fort-worth-texas/
https://en.wikipedia.org/wiki/Bell_X-1
https://en.wikipedia.org/wiki/Bell_X-2
https://en.wikipedia.org/wiki/Bell_XV-15
https://en.wikipedia.org/wiki/Bell_Boeing_V-22_Osprey
https://en.wikipedia.org/wiki/Bell_V-280_Valor
https://www.army.mil/article/285828/army_designates_mv_75_as_mission_design_series_for_future_long_range_assault_aircraft');

UPDATE manufacturer SET founded = 1934::smallint,
       ended = NULL::smallint,
       place = 'Taganrog, Russie',
       place_en = 'Taganrog, Russia',
       fate = 'Toujours en activité à Taganrog, au sein du groupe public russe OAK.',
       fate_en = 'Still active in Taganrog, within the Russian state-controlled group UAC.',
       history = 'En octobre 1934, l''ingénieur Gueorgui Beriev prend à Taganrog, au bord de la mer d''Azov, la tête d''un bureau central chargé de concevoir des hydravions. L''avance allemande arrête la production en octobre 1941 ; l''équipe est repliée à Krasnoïarsk, en Sibérie, en 1942, puis revient à Taganrog en 1945.

La spécialité de la maison reste rare après la guerre : l''avion militaire qui se pose sur l''eau. L''hydravion à coque Beriev Be-6 vole en 1949. Le Beriev Be-12 Chaïka, amphibie de lutte anti-sous-marine, suit en 1960. Gueorgui Beriev quitte la direction en 1968. Le bureau collabore ensuite avec Robert Bartini au Bartini-Beriev VVA-14, engin expérimental prévu pour décoller à la verticale et voler au ras de l''eau ; faute de moteurs de sustentation, le décollage vertical n''est jamais essayé. Le grand amphibie à réaction Beriev A-40 Albatros, essayé en 1986, n''est jamais produit en série : le programme est suspendu après la chute de l''URSS.

Taganrog a aussi un second métier : transformer des avions existants en appareils spécialisés. Le Beriev A-50, avion radar installé sur une cellule d''Iliouchine Il-76, vole en 1978. Son successeur prévu, le Beriev A-100, a volé en 2017. L''entreprise, qui construit aussi l''amphibie Beriev Be-200, appartient au groupe public OAK.',
       history_en = 'In October 1934 the engineer Georgy Beriev took charge of a central bureau in Taganrog, on the Sea of Azov, set up to design seaplanes. The German advance halted production in October 1941; the team was moved to Krasnoyarsk in Siberia in 1942 and returned to Taganrog in 1945.

Its speciality remained an unusual one after the war: military aircraft that land on water. The Beriev Be-6 flying boat flew in 1949. The Beriev Be-12 Chaika, an anti-submarine amphibian, followed in 1960. Georgy Beriev stepped down in 1968. The bureau then worked with Robert Bartini on the Bartini-Beriev VVA-14, an experimental machine meant to take off vertically and skim the water; its lift engines were never delivered, so vertical take-off was never tested. The large jet amphibian Beriev A-40 Albatros, first flown in 1986, never reached series production: the programme was suspended after the Soviet collapse.

Taganrog also has a second trade: turning existing aircraft into specialised ones. The Beriev A-50, a radar aircraft based on the Ilyushin Il-76 airframe, flew in 1978. Its intended successor, the Beriev A-100, flew in 2017. The company, which also builds the Beriev Be-200 amphibian, belongs to the state-controlled group UAC.',
       sources = 'https://en.wikipedia.org/wiki/Beriev
https://nuke.fas.org/guide/russia/industry/tantk.htm
https://en.wikipedia.org/wiki/Georgy_Beriev
https://en.wikipedia.org/wiki/Beriev_Be-12
https://en.wikipedia.org/wiki/Bartini_Beriev_VVA-14
https://en.wikipedia.org/wiki/Beriev_A-40
https://en.wikipedia.org/wiki/Beriev_A-50
https://en.wikipedia.org/wiki/Beriev_A-100'
 WHERE code = 'BER'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1934::smallint, NULL::smallint, 'Taganrog, Russie', 'Taganrog, Russia', 'Toujours en activité à Taganrog, au sein du groupe public russe OAK.', 'Still active in Taganrog, within the Russian state-controlled group UAC.', 'En octobre 1934, l''ingénieur Gueorgui Beriev prend à Taganrog, au bord de la mer d''Azov, la tête d''un bureau central chargé de concevoir des hydravions. L''avance allemande arrête la production en octobre 1941 ; l''équipe est repliée à Krasnoïarsk, en Sibérie, en 1942, puis revient à Taganrog en 1945.

La spécialité de la maison reste rare après la guerre : l''avion militaire qui se pose sur l''eau. L''hydravion à coque Beriev Be-6 vole en 1949. Le Beriev Be-12 Chaïka, amphibie de lutte anti-sous-marine, suit en 1960. Gueorgui Beriev quitte la direction en 1968. Le bureau collabore ensuite avec Robert Bartini au Bartini-Beriev VVA-14, engin expérimental prévu pour décoller à la verticale et voler au ras de l''eau ; faute de moteurs de sustentation, le décollage vertical n''est jamais essayé. Le grand amphibie à réaction Beriev A-40 Albatros, essayé en 1986, n''est jamais produit en série : le programme est suspendu après la chute de l''URSS.

Taganrog a aussi un second métier : transformer des avions existants en appareils spécialisés. Le Beriev A-50, avion radar installé sur une cellule d''Iliouchine Il-76, vole en 1978. Son successeur prévu, le Beriev A-100, a volé en 2017. L''entreprise, qui construit aussi l''amphibie Beriev Be-200, appartient au groupe public OAK.', 'In October 1934 the engineer Georgy Beriev took charge of a central bureau in Taganrog, on the Sea of Azov, set up to design seaplanes. The German advance halted production in October 1941; the team was moved to Krasnoyarsk in Siberia in 1942 and returned to Taganrog in 1945.

Its speciality remained an unusual one after the war: military aircraft that land on water. The Beriev Be-6 flying boat flew in 1949. The Beriev Be-12 Chaika, an anti-submarine amphibian, followed in 1960. Georgy Beriev stepped down in 1968. The bureau then worked with Robert Bartini on the Bartini-Beriev VVA-14, an experimental machine meant to take off vertically and skim the water; its lift engines were never delivered, so vertical take-off was never tested. The large jet amphibian Beriev A-40 Albatros, first flown in 1986, never reached series production: the programme was suspended after the Soviet collapse.

Taganrog also has a second trade: turning existing aircraft into specialised ones. The Beriev A-50, a radar aircraft based on the Ilyushin Il-76 airframe, flew in 1978. Its intended successor, the Beriev A-100, flew in 2017. The company, which also builds the Beriev Be-200 amphibian, belongs to the state-controlled group UAC.', 'https://en.wikipedia.org/wiki/Beriev
https://nuke.fas.org/guide/russia/industry/tantk.htm
https://en.wikipedia.org/wiki/Georgy_Beriev
https://en.wikipedia.org/wiki/Beriev_Be-12
https://en.wikipedia.org/wiki/Bartini_Beriev_VVA-14
https://en.wikipedia.org/wiki/Beriev_A-40
https://en.wikipedia.org/wiki/Beriev_A-50
https://en.wikipedia.org/wiki/Beriev_A-100');

UPDATE manufacturer SET founded = 1916::smallint,
       ended = NULL::smallint,
       place = 'Arlington (Virginie), États-Unis',
       place_en = 'Arlington, Virginia, United States',
       fate = 'Toujours en activité ; sa branche militaire a de nouveau son siège à Saint-Louis depuis 2026.',
       fate_en = 'Still in business; its defence division has been headquartered in St. Louis again since 2026.',
       history = 'William Boeing crée Pacific Aero Products à Seattle en juillet 1916 ; l''entreprise devient Boeing Airplane Company l''année suivante. Intégrée en 1929 à un groupe qui réunit avionneurs, motoristes et compagnies aériennes, elle retrouve son indépendance en 1934, quand la loi américaine sépare la construction des avions du transport aérien.

Après les B-17 et B-29 de la guerre, Boeing fournit à l''US Air Force ses grands bombardiers à réaction. Le B-47 Stratojet vole en 1947, le B-52 Stratofortress en 1952 ; 744 B-52 sont construits jusqu''en 1962 et les derniers doivent servir jusque dans les années 2050. Un même prototype conduit au ravitailleur KC-135 Stratotanker et à l''avion de ligne 707. Cette parenté avec les avions civils se retrouve plus tard sur le P-8 Poseidon et le KC-46 Pegasus.

Boeing change de dimension avec le rachat des activités aérospatiales et de défense de Rockwell, en décembre 1996, puis la fusion avec McDonnell Douglas, en août 1997. Il hérite ainsi d''avions nés ailleurs : le B-1 Lancer, le C-17 Globemaster III et le F/A-18E Super Hornet. Battu en 2001 par Lockheed Martin pour le futur F-35, il est choisi en 2025 pour le chasseur F-47 de l''US Air Force, puis en septembre 2026 pour le F/A-XX de l''US Navy.',
       history_en = 'William Boeing founded Pacific Aero Products in Seattle in July 1916, and the firm became the Boeing Airplane Company the following year. In 1929 it joined a group that combined aircraft makers, engine builders and airlines. It became independent again in 1934, when US law separated aircraft manufacturing from air transport.

After its wartime B-17s and B-29s, Boeing supplied the US Air Force with its large jet bombers. The B-47 Stratojet flew in 1947 and the B-52 Stratofortress in 1952; 744 B-52s were built up to 1962, and the last of them are expected to serve into the 2050s. A single prototype led to both the KC-135 Stratotanker and the 707 airliner. The same kinship with civil aircraft later reappeared in the P-8 Poseidon and the KC-46 Pegasus.

Boeing grew sharply when it bought Rockwell''s aerospace and defence businesses in December 1996 and merged with McDonnell Douglas in August 1997. It thereby inherited aircraft born elsewhere: the B-1 Lancer, the C-17 Globemaster III and the F/A-18E Super Hornet. Beaten by Lockheed Martin in 2001 for what became the F-35, it was chosen in 2025 to build the Air Force''s F-47 fighter, then in September 2026 the Navy''s F/A-XX.',
       sources = 'https://en.wikipedia.org/wiki/Boeing
https://en.wikipedia.org/wiki/History_of_Boeing
https://www.encyclopedia.com/books/politics-and-business-magazines/boeing-company
https://en.wikipedia.org/wiki/Boeing_B-52_Stratofortress
https://en.wikipedia.org/wiki/Rockwell_B-1_Lancer
https://en.wikipedia.org/wiki/Boeing_F/A-18E/F_Super_Hornet
https://en.wikipedia.org/wiki/Boeing_C-17_Globemaster_III
https://investors.boeing.com/investors/news/press-release-details/2025/Boeing-Completes-Acquisition-of-Spirit-AeroSystems/default.aspx
https://www.boeing.com/features/2026/02/boeing-defense-space-and-security-headquarters-returns-to-st-louis
https://investors.boeing.com/investors/news/press-release-details/2026/U-S--Navy-Selects-Boeing-for-FA-XX-Program/default.aspx'
 WHERE code = 'BOE'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1916::smallint, NULL::smallint, 'Arlington (Virginie), États-Unis', 'Arlington, Virginia, United States', 'Toujours en activité ; sa branche militaire a de nouveau son siège à Saint-Louis depuis 2026.', 'Still in business; its defence division has been headquartered in St. Louis again since 2026.', 'William Boeing crée Pacific Aero Products à Seattle en juillet 1916 ; l''entreprise devient Boeing Airplane Company l''année suivante. Intégrée en 1929 à un groupe qui réunit avionneurs, motoristes et compagnies aériennes, elle retrouve son indépendance en 1934, quand la loi américaine sépare la construction des avions du transport aérien.

Après les B-17 et B-29 de la guerre, Boeing fournit à l''US Air Force ses grands bombardiers à réaction. Le B-47 Stratojet vole en 1947, le B-52 Stratofortress en 1952 ; 744 B-52 sont construits jusqu''en 1962 et les derniers doivent servir jusque dans les années 2050. Un même prototype conduit au ravitailleur KC-135 Stratotanker et à l''avion de ligne 707. Cette parenté avec les avions civils se retrouve plus tard sur le P-8 Poseidon et le KC-46 Pegasus.

Boeing change de dimension avec le rachat des activités aérospatiales et de défense de Rockwell, en décembre 1996, puis la fusion avec McDonnell Douglas, en août 1997. Il hérite ainsi d''avions nés ailleurs : le B-1 Lancer, le C-17 Globemaster III et le F/A-18E Super Hornet. Battu en 2001 par Lockheed Martin pour le futur F-35, il est choisi en 2025 pour le chasseur F-47 de l''US Air Force, puis en septembre 2026 pour le F/A-XX de l''US Navy.', 'William Boeing founded Pacific Aero Products in Seattle in July 1916, and the firm became the Boeing Airplane Company the following year. In 1929 it joined a group that combined aircraft makers, engine builders and airlines. It became independent again in 1934, when US law separated aircraft manufacturing from air transport.

After its wartime B-17s and B-29s, Boeing supplied the US Air Force with its large jet bombers. The B-47 Stratojet flew in 1947 and the B-52 Stratofortress in 1952; 744 B-52s were built up to 1962, and the last of them are expected to serve into the 2050s. A single prototype led to both the KC-135 Stratotanker and the 707 airliner. The same kinship with civil aircraft later reappeared in the P-8 Poseidon and the KC-46 Pegasus.

Boeing grew sharply when it bought Rockwell''s aerospace and defence businesses in December 1996 and merged with McDonnell Douglas in August 1997. It thereby inherited aircraft born elsewhere: the B-1 Lancer, the C-17 Globemaster III and the F/A-18E Super Hornet. Beaten by Lockheed Martin in 2001 for what became the F-35, it was chosen in 2025 to build the Air Force''s F-47 fighter, then in September 2026 the Navy''s F/A-XX.', 'https://en.wikipedia.org/wiki/Boeing
https://en.wikipedia.org/wiki/History_of_Boeing
https://www.encyclopedia.com/books/politics-and-business-magazines/boeing-company
https://en.wikipedia.org/wiki/Boeing_B-52_Stratofortress
https://en.wikipedia.org/wiki/Rockwell_B-1_Lancer
https://en.wikipedia.org/wiki/Boeing_F/A-18E/F_Super_Hornet
https://en.wikipedia.org/wiki/Boeing_C-17_Globemaster_III
https://investors.boeing.com/investors/news/press-release-details/2025/Boeing-Completes-Acquisition-of-Spirit-AeroSystems/default.aspx
https://www.boeing.com/features/2026/02/boeing-defense-space-and-security-headquarters-returns-to-st-louis
https://investors.boeing.com/investors/news/press-release-details/2026/U-S--Navy-Selects-Boeing-for-FA-XX-Program/default.aspx');

UPDATE manufacturer SET founded = 1911::smallint,
       ended = 1971::smallint,
       place = 'Vélizy-Villacoublay, France',
       place_en = 'Vélizy-Villacoublay, France',
       fate = 'Contrôlée par Dassault dès 1967, fusionnée avec lui en 1971 ; l''ensemble est devenu Dassault Aviation.',
       fate_en = 'Controlled by Dassault from 1967 and merged with it in 1971; the combined firm is now Dassault Aviation.',
       history = 'Louis Breguet construit son premier avion en 1909 et donne son nom à une société d''ateliers d''aviation en 1911. L''entreprise s''installe à Villacoublay en 1913. La nationalisation de 1936 lui retire ses usines du Havre et de Bouguenais, mais Breguet garde Vélizy et reprend en 1939 les établissements Latécoère de Montaudran, à Toulouse.

Après la guerre, elle construit le quadrimoteur Breguet Deux-Ponts, dont une version cargo sert dans l''armée de l''air. Elle se distingue surtout dans l''aéronavale. Du Breguet 960 Vultur, avion d''attaque embarqué resté à l''état de prototype, elle tire le Breguet Alizé, chasseur de sous-marins que la marine française utilise jusqu''en 2000 et que l''Inde achète aussi. À la fin de 1958, son projet de patrouilleur maritime à long rayon d''action remporte un concours de l''OTAN : c''est le Breguet Atlantique, construit en coopération européenne et adopté par la France, l''Allemagne, les Pays-Bas et l''Italie.

Louis Breguet meurt en 1955 et Sylvain Floirat prend la direction. En 1966, la société s''associe à la British Aircraft Corporation pour produire le Jaguar. Inquiet pour ce programme, l''État demande à Marcel Dassault de racheter Breguet, ce qu''il fait en juin 1967. La fusion est conclue en décembre 1971. Juridiquement, c''est Breguet qui reçoit les actifs de Dassault avant de changer de nom.',
       history_en = 'Louis Breguet built his first aeroplane in 1909 and gave his name to an aircraft company in 1911. The firm set up at Villacoublay in 1913. The nationalisation of 1936 took away its factories at Le Havre and Bouguenais, but Breguet kept Vélizy and in 1939 acquired the Latécoère works at Montaudran, in Toulouse.

After the war it built the four-engined Breguet Deux-Ponts, a freighter version of which served with the French Air Force. Its main strength, however, was naval aviation. From the Breguet 960 Vultur, a carrier-based attack aircraft that never went beyond prototypes, it derived the Breguet Alizé, a submarine hunter flown by the French Navy until 2000 and also bought by India. In late 1958 its design for a long-range maritime patrol aircraft won a NATO competition. This became the Breguet Atlantique, built by a European consortium and adopted by France, Germany, the Netherlands and Italy.

Louis Breguet died in 1955 and Sylvain Floirat took over. In 1966 the company joined the British Aircraft Corporation to produce the Jaguar. Worried about that programme, the French government asked Marcel Dassault to buy Breguet, which he did in June 1967. The merger was completed in December 1971. In legal terms, it was Breguet that received Dassault''s assets before changing its name.',
       sources = 'https://en.wikipedia.org/wiki/Breguet_Aviation
https://fr.wikipedia.org/wiki/Breguet_Aviation
https://www.dassault-aviation.com/en/passion/history/1916-to-2000/1965-1986/
https://en.wikipedia.org/wiki/Breguet_Atlantic
https://en.wikipedia.org/wiki/Breguet_Aliz%C3%A9
https://en.wikipedia.org/wiki/Breguet_Deux-Ponts
https://en.wikipedia.org/wiki/SEPECAT_Jaguar
https://en.wikipedia.org/wiki/Breguet_Vultur'
 WHERE code = 'BRG'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1911::smallint, 1971::smallint, 'Vélizy-Villacoublay, France', 'Vélizy-Villacoublay, France', 'Contrôlée par Dassault dès 1967, fusionnée avec lui en 1971 ; l''ensemble est devenu Dassault Aviation.', 'Controlled by Dassault from 1967 and merged with it in 1971; the combined firm is now Dassault Aviation.', 'Louis Breguet construit son premier avion en 1909 et donne son nom à une société d''ateliers d''aviation en 1911. L''entreprise s''installe à Villacoublay en 1913. La nationalisation de 1936 lui retire ses usines du Havre et de Bouguenais, mais Breguet garde Vélizy et reprend en 1939 les établissements Latécoère de Montaudran, à Toulouse.

Après la guerre, elle construit le quadrimoteur Breguet Deux-Ponts, dont une version cargo sert dans l''armée de l''air. Elle se distingue surtout dans l''aéronavale. Du Breguet 960 Vultur, avion d''attaque embarqué resté à l''état de prototype, elle tire le Breguet Alizé, chasseur de sous-marins que la marine française utilise jusqu''en 2000 et que l''Inde achète aussi. À la fin de 1958, son projet de patrouilleur maritime à long rayon d''action remporte un concours de l''OTAN : c''est le Breguet Atlantique, construit en coopération européenne et adopté par la France, l''Allemagne, les Pays-Bas et l''Italie.

Louis Breguet meurt en 1955 et Sylvain Floirat prend la direction. En 1966, la société s''associe à la British Aircraft Corporation pour produire le Jaguar. Inquiet pour ce programme, l''État demande à Marcel Dassault de racheter Breguet, ce qu''il fait en juin 1967. La fusion est conclue en décembre 1971. Juridiquement, c''est Breguet qui reçoit les actifs de Dassault avant de changer de nom.', 'Louis Breguet built his first aeroplane in 1909 and gave his name to an aircraft company in 1911. The firm set up at Villacoublay in 1913. The nationalisation of 1936 took away its factories at Le Havre and Bouguenais, but Breguet kept Vélizy and in 1939 acquired the Latécoère works at Montaudran, in Toulouse.

After the war it built the four-engined Breguet Deux-Ponts, a freighter version of which served with the French Air Force. Its main strength, however, was naval aviation. From the Breguet 960 Vultur, a carrier-based attack aircraft that never went beyond prototypes, it derived the Breguet Alizé, a submarine hunter flown by the French Navy until 2000 and also bought by India. In late 1958 its design for a long-range maritime patrol aircraft won a NATO competition. This became the Breguet Atlantique, built by a European consortium and adopted by France, Germany, the Netherlands and Italy.

Louis Breguet died in 1955 and Sylvain Floirat took over. In 1966 the company joined the British Aircraft Corporation to produce the Jaguar. Worried about that programme, the French government asked Marcel Dassault to buy Breguet, which he did in June 1967. The merger was completed in December 1971. In legal terms, it was Breguet that received Dassault''s assets before changing its name.', 'https://en.wikipedia.org/wiki/Breguet_Aviation
https://fr.wikipedia.org/wiki/Breguet_Aviation
https://www.dassault-aviation.com/en/passion/history/1916-to-2000/1965-1986/
https://en.wikipedia.org/wiki/Breguet_Atlantic
https://en.wikipedia.org/wiki/Breguet_Aliz%C3%A9
https://en.wikipedia.org/wiki/Breguet_Deux-Ponts
https://en.wikipedia.org/wiki/SEPECAT_Jaguar
https://en.wikipedia.org/wiki/Breguet_Vultur');

UPDATE manufacturer SET founded = 1958::smallint,
       ended = NULL::smallint,
       place = 'Chengdu, Chine',
       place_en = 'Chengdu, China',
       fate = 'Toujours en activité, filiale du groupe public AVIC, intégrée à une société cotée à Shenzhen.',
       fate_en = 'Still active, a subsidiary of the state group AVIC, held through a company listed in Shenzhen.',
       history = 'L''usine 132 est prévue par un accord de coopération signé avec l''Union soviétique en 1956. Le chantier s''ouvre à Chengdu en octobre 1958 et s''achève pour l''essentiel en 1964, année où vole le premier J-5 sorti de ses ateliers. Placée sous contrôle militaire de 1966 à 1972, pendant la Révolution culturelle, l''usine se consacre ensuite au Chengdu J-7. Ce dérivé du MiG-21 avait été lancé à Shenyang, mais c''est Chengdu qui en développe les versions suivantes et les exporte dans plus de dix pays.

L''usine se présente à l''étranger sous le nom de Chengdu Aircraft Company à partir de 1979. Elle fabrique aussi des motos dans les années 1980, puis des éléments d''avions de ligne pour McDonnell Douglas, Boeing et Airbus. Le Chengdu J-10, qui vole en 1998, la fait passer de la copie à la conception d''un chasseur moderne. Le Chengdu FC-1/JF-17, mis en vol en 2003, est développé avec le Pakistan.

En 2011, le Chengdu J-20 fait son premier vol. Livré à l''armée de l''air chinoise à partir de 2017, il est le premier avion de combat furtif du pays. L''entreprise reste une filiale d''AVIC. Un rapprochement annoncé en 2023 l''a fait entrer dans une société cotée du groupe, rebaptisée AVIC Chengdu Aircraft en janvier 2025.',
       history_en = 'Factory 132 was planned under a cooperation agreement signed with the Soviet Union in 1956. Construction began in Chengdu in October 1958 and was largely complete in 1964, the year the first J-5 built there took to the air. Placed under military control from 1966 to 1972, during the Cultural Revolution, the plant then concentrated on the Chengdu J-7. This MiG-21 derivative had been started at Shenyang, but it was Chengdu that developed the later versions and exported them to more than ten countries.

The plant presented itself abroad as Chengdu Aircraft Company from 1979. It also made motorcycles in the 1980s, then airliner components for McDonnell Douglas, Boeing and Airbus. The Chengdu J-10, which flew in 1998, took it from copying to designing a modern fighter. The Chengdu FC-1/JF-17, first flown in 2003, was developed with Pakistan.

The Chengdu J-20 made its first flight in 2011. Delivered to the Chinese air force from 2017, it is the country''s first stealth combat aircraft. The company remains a subsidiary of AVIC. A deal announced in 2023 brought it into one of the group''s listed companies, which was renamed AVIC Chengdu Aircraft in January 2025.',
       sources = 'https://en.wikipedia.org/wiki/Chengdu_Aircraft_Corporation
https://en.wikipedia.org/wiki/Chengdu_J-7
https://en.wikipedia.org/wiki/CAC/PAC_JF-17_Thunder
https://idsa.in/?p=92783
https://www.yicaiglobal.com/news/chinese-fighter-jet-pioneer-caig-prepares-for-backdoor-listing-via-zhonghang
https://stockanalysis.com/quote/she/302132/company/'
 WHERE code = 'CAC'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1958::smallint, NULL::smallint, 'Chengdu, Chine', 'Chengdu, China', 'Toujours en activité, filiale du groupe public AVIC, intégrée à une société cotée à Shenzhen.', 'Still active, a subsidiary of the state group AVIC, held through a company listed in Shenzhen.', 'L''usine 132 est prévue par un accord de coopération signé avec l''Union soviétique en 1956. Le chantier s''ouvre à Chengdu en octobre 1958 et s''achève pour l''essentiel en 1964, année où vole le premier J-5 sorti de ses ateliers. Placée sous contrôle militaire de 1966 à 1972, pendant la Révolution culturelle, l''usine se consacre ensuite au Chengdu J-7. Ce dérivé du MiG-21 avait été lancé à Shenyang, mais c''est Chengdu qui en développe les versions suivantes et les exporte dans plus de dix pays.

L''usine se présente à l''étranger sous le nom de Chengdu Aircraft Company à partir de 1979. Elle fabrique aussi des motos dans les années 1980, puis des éléments d''avions de ligne pour McDonnell Douglas, Boeing et Airbus. Le Chengdu J-10, qui vole en 1998, la fait passer de la copie à la conception d''un chasseur moderne. Le Chengdu FC-1/JF-17, mis en vol en 2003, est développé avec le Pakistan.

En 2011, le Chengdu J-20 fait son premier vol. Livré à l''armée de l''air chinoise à partir de 2017, il est le premier avion de combat furtif du pays. L''entreprise reste une filiale d''AVIC. Un rapprochement annoncé en 2023 l''a fait entrer dans une société cotée du groupe, rebaptisée AVIC Chengdu Aircraft en janvier 2025.', 'Factory 132 was planned under a cooperation agreement signed with the Soviet Union in 1956. Construction began in Chengdu in October 1958 and was largely complete in 1964, the year the first J-5 built there took to the air. Placed under military control from 1966 to 1972, during the Cultural Revolution, the plant then concentrated on the Chengdu J-7. This MiG-21 derivative had been started at Shenyang, but it was Chengdu that developed the later versions and exported them to more than ten countries.

The plant presented itself abroad as Chengdu Aircraft Company from 1979. It also made motorcycles in the 1980s, then airliner components for McDonnell Douglas, Boeing and Airbus. The Chengdu J-10, which flew in 1998, took it from copying to designing a modern fighter. The Chengdu FC-1/JF-17, first flown in 2003, was developed with Pakistan.

The Chengdu J-20 made its first flight in 2011. Delivered to the Chinese air force from 2017, it is the country''s first stealth combat aircraft. The company remains a subsidiary of AVIC. A deal announced in 2023 brought it into one of the group''s listed companies, which was renamed AVIC Chengdu Aircraft in January 2025.', 'https://en.wikipedia.org/wiki/Chengdu_Aircraft_Corporation
https://en.wikipedia.org/wiki/Chengdu_J-7
https://en.wikipedia.org/wiki/CAC/PAC_JF-17_Thunder
https://idsa.in/?p=92783
https://www.yicaiglobal.com/news/chinese-fighter-jet-pioneer-caig-prepares-for-backdoor-listing-via-zhonghang
https://stockanalysis.com/quote/she/302132/company/');

UPDATE manufacturer SET founded = 1923::smallint,
       ended = 2000::smallint,
       place = 'Getafe, Espagne',
       place_en = 'Getafe, Spain',
       fate = 'Fondue en 2000 dans le groupe européen EADS ; ses activités sont aujourd''hui celles d''Airbus Defence and Space en Espagne.',
       fate_en = 'Merged into the European group EADS in 2000; its business is now part of Airbus Defence and Space in Spain.',
       history = 'Construcciones Aeronáuticas SA est fondée en mars 1923 par José Ortiz Echagüe. Son usine de Getafe, près de Madrid, commence par assembler des Breguet 19 sous licence, puis une seconde usine ouvre à Cadix pour les hydravions Dornier Wal. L''État espagnol entre au capital en 1943 et finit par détenir la quasi-totalité des actions.

Après la guerre, CASA continue d''abord à produire des modèles allemands. Le CASA 2.111, version espagnole du bombardier Heinkel He 111, sort d''usine jusqu''en 1956 à 236 exemplaires. Un bureau d''études rouvert en 1946 conçoit ensuite des avions maison, dont le bimoteur de transport CASA C-207 Azor. En 1971, CASA absorbe Hispano Aviación ; la même année vole le CASA C-212 Aviocar, petit transport à décollage court également produit sous licence en Indonésie. L''avion d''entraînement à réaction CASA C-101 Aviojet suit en 1977, avec l''aide de l''allemand MBB et de l''américain Northrop.

L''entreprise s''est surtout distinguée dans le transport militaire léger et moyen. Avec l''indonésien IPTN, elle développe le CN-235, dont elle tire seule une version agrandie qui vole en 1997 : l''actuel Airbus C295. Membre d''Airbus depuis 1972, CASA s''unit en 2000 à Aerospatiale Matra et à l''allemand DASA pour former EADS. Getafe assemble depuis lors les Eurofighter espagnols.',
       history_en = 'Construcciones Aeronáuticas SA was founded in March 1923 by José Ortiz Echagüe. Its factory at Getafe, near Madrid, began by building Breguet 19s under licence, and a second plant opened in Cádiz to produce Dornier Wal flying boats. The Spanish state took a stake in 1943 and eventually held almost all the shares.

After the war CASA at first kept building German types. The CASA 2.111, a Spanish version of the Heinkel He 111 bomber, stayed in production until 1956, with 236 completed. A design office reopened in 1946 then produced home-grown aircraft, among them the CASA C-207 Azor twin-engined transport. In 1971 CASA absorbed Hispano Aviación. That same year saw the first flight of the CASA C-212 Aviocar, a small short-take-off transport also built under licence in Indonesia. The CASA C-101 Aviojet jet trainer followed in 1977, with help from MBB of Germany and Northrop of the United States.

Light and medium military transports became the company''s speciality. With Indonesia''s IPTN it developed the CN-235, then stretched the design on its own into an aircraft that flew in 1997 and is now the Airbus C295. An Airbus partner since 1972, CASA joined Aerospatiale Matra and Germany''s DASA in 2000 to form EADS. Spain''s Eurofighters have since been assembled at Getafe.',
       sources = 'https://en.wikipedia.org/wiki/Construcciones_Aeron%C3%A1uticas_SA
https://es.wikipedia.org/wiki/Construcciones_Aeron%C3%A1uticas_S.A.
https://snl.no/CASA
https://en.wikipedia.org/wiki/CASA_2.111
https://en.wikipedia.org/wiki/CASA_C-212_Aviocar
https://en.wikipedia.org/wiki/CASA_C-101_Aviojet'
 WHERE code = 'CASA'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1923::smallint, 2000::smallint, 'Getafe, Espagne', 'Getafe, Spain', 'Fondue en 2000 dans le groupe européen EADS ; ses activités sont aujourd''hui celles d''Airbus Defence and Space en Espagne.', 'Merged into the European group EADS in 2000; its business is now part of Airbus Defence and Space in Spain.', 'Construcciones Aeronáuticas SA est fondée en mars 1923 par José Ortiz Echagüe. Son usine de Getafe, près de Madrid, commence par assembler des Breguet 19 sous licence, puis une seconde usine ouvre à Cadix pour les hydravions Dornier Wal. L''État espagnol entre au capital en 1943 et finit par détenir la quasi-totalité des actions.

Après la guerre, CASA continue d''abord à produire des modèles allemands. Le CASA 2.111, version espagnole du bombardier Heinkel He 111, sort d''usine jusqu''en 1956 à 236 exemplaires. Un bureau d''études rouvert en 1946 conçoit ensuite des avions maison, dont le bimoteur de transport CASA C-207 Azor. En 1971, CASA absorbe Hispano Aviación ; la même année vole le CASA C-212 Aviocar, petit transport à décollage court également produit sous licence en Indonésie. L''avion d''entraînement à réaction CASA C-101 Aviojet suit en 1977, avec l''aide de l''allemand MBB et de l''américain Northrop.

L''entreprise s''est surtout distinguée dans le transport militaire léger et moyen. Avec l''indonésien IPTN, elle développe le CN-235, dont elle tire seule une version agrandie qui vole en 1997 : l''actuel Airbus C295. Membre d''Airbus depuis 1972, CASA s''unit en 2000 à Aerospatiale Matra et à l''allemand DASA pour former EADS. Getafe assemble depuis lors les Eurofighter espagnols.', 'Construcciones Aeronáuticas SA was founded in March 1923 by José Ortiz Echagüe. Its factory at Getafe, near Madrid, began by building Breguet 19s under licence, and a second plant opened in Cádiz to produce Dornier Wal flying boats. The Spanish state took a stake in 1943 and eventually held almost all the shares.

After the war CASA at first kept building German types. The CASA 2.111, a Spanish version of the Heinkel He 111 bomber, stayed in production until 1956, with 236 completed. A design office reopened in 1946 then produced home-grown aircraft, among them the CASA C-207 Azor twin-engined transport. In 1971 CASA absorbed Hispano Aviación. That same year saw the first flight of the CASA C-212 Aviocar, a small short-take-off transport also built under licence in Indonesia. The CASA C-101 Aviojet jet trainer followed in 1977, with help from MBB of Germany and Northrop of the United States.

Light and medium military transports became the company''s speciality. With Indonesia''s IPTN it developed the CN-235, then stretched the design on its own into an aircraft that flew in 1997 and is now the Airbus C295. An Airbus partner since 1972, CASA joined Aerospatiale Matra and Germany''s DASA in 2000 to form EADS. Spain''s Eurofighters have since been assembled at Getafe.', 'https://en.wikipedia.org/wiki/Construcciones_Aeron%C3%A1uticas_SA
https://es.wikipedia.org/wiki/Construcciones_Aeron%C3%A1uticas_S.A.
https://snl.no/CASA
https://en.wikipedia.org/wiki/CASA_2.111
https://en.wikipedia.org/wiki/CASA_C-212_Aviocar
https://en.wikipedia.org/wiki/CASA_C-101_Aviojet');

UPDATE manufacturer SET founded = 1944::smallint,
       ended = 1986::smallint,
       place = 'Montréal (Québec), Canada',
       place_en = 'Montreal, Quebec, Canada',
       fate = 'Vendue par l''État canadien à Bombardier en 1986, elle devient le cœur de Bombardier Aéronautique.',
       fate_en = 'Sold by the Canadian government to Bombardier in 1986, it became the core of Bombardier Aerospace.',
       history = 'Canadair naît à la fin de 1944, lorsque le gouvernement canadien sépare de Canadian Vickers son activité aéronautique, installée à l''aéroport de Cartierville, à Montréal. L''entreprise passe peu après la guerre sous le contrôle de l''américaine Electric Boat, qui devient General Dynamics en 1952.

Elle grandit grâce à la production sous licence. Entre 1950 et 1958, elle construit 1 815 Canadair Sabre, version du chasseur américain F-86, dont une partie reçoit un réacteur canadien Orenda. Elle fabrique ensuite des CF-104 et des CF-5, que ce catalogue range chez leurs concepteurs, Lockheed et Northrop. Canadair développe aussi ses propres appareils. Le Canadair CP-107 Argus, avion de patrouille maritime de 1957, est tiré du Bristol Britannia britannique. Le Canadair CT-114 Tutor, conçu par la maison, forme les pilotes militaires canadiens pendant plus de trente ans.

L''entreprise se distingue enfin par des projets moins classiques. Le Canadair CL-89, drone de reconnaissance étudié avec le Royaume-Uni, est livré à partir de 1969 et adopté par plusieurs armées européennes. Le Canadair CL-84 Dynavert, à aile basculante, ne dépasse pas les essais. Le Canadair CL-215 est conçu dès l''origine pour lutter contre les incendies. L''État canadien rachète Canadair en 1976. Les pertes causées par l''avion d''affaires Challenger le conduisent à la vendre à Bombardier en 1986, date de fin retenue ici.',
       history_en = 'Canadair was born in late 1944, when the Canadian government separated the aircraft business of Canadian Vickers, based at Cartierville Airport in Montreal, from its parent. Soon after the war the company came under the control of the American firm Electric Boat, which became General Dynamics in 1952.

Licence production made it grow. Between 1950 and 1958 it built 1,815 examples of the Canadair Sabre, a version of the American F-86 fighter, some of them with a Canadian Orenda jet engine. It later built the CF-104 and CF-5, which this catalogue lists under their designers, Lockheed and Northrop. Canadair also developed aircraft of its own. The Canadair CP-107 Argus, a maritime patrol aircraft of 1957, was based on the British Bristol Britannia. The Canadair CT-114 Tutor, an in-house design, trained Canadian military pilots for more than thirty years.

The company also took on less conventional projects. The Canadair CL-89, a reconnaissance drone developed with British support, was delivered from 1969 and adopted by several European armies. The tilt-wing Canadair CL-84 Dynavert never went beyond trials. The Canadair CL-215 was designed from the outset to fight fires. The Canadian government bought Canadair back in 1976. Losses on the Challenger business jet led it to sell the company to Bombardier in 1986, the end date used here.',
       sources = 'https://en.wikipedia.org/wiki/Canadair
https://encyclopedia.com/books/politics-and-business-magazines/canadair-inc
https://en.wikipedia.org/wiki/Canadair_Sabre
https://en.wikipedia.org/wiki/Canadair_CL-89'
 WHERE code = 'CDR'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1944::smallint, 1986::smallint, 'Montréal (Québec), Canada', 'Montreal, Quebec, Canada', 'Vendue par l''État canadien à Bombardier en 1986, elle devient le cœur de Bombardier Aéronautique.', 'Sold by the Canadian government to Bombardier in 1986, it became the core of Bombardier Aerospace.', 'Canadair naît à la fin de 1944, lorsque le gouvernement canadien sépare de Canadian Vickers son activité aéronautique, installée à l''aéroport de Cartierville, à Montréal. L''entreprise passe peu après la guerre sous le contrôle de l''américaine Electric Boat, qui devient General Dynamics en 1952.

Elle grandit grâce à la production sous licence. Entre 1950 et 1958, elle construit 1 815 Canadair Sabre, version du chasseur américain F-86, dont une partie reçoit un réacteur canadien Orenda. Elle fabrique ensuite des CF-104 et des CF-5, que ce catalogue range chez leurs concepteurs, Lockheed et Northrop. Canadair développe aussi ses propres appareils. Le Canadair CP-107 Argus, avion de patrouille maritime de 1957, est tiré du Bristol Britannia britannique. Le Canadair CT-114 Tutor, conçu par la maison, forme les pilotes militaires canadiens pendant plus de trente ans.

L''entreprise se distingue enfin par des projets moins classiques. Le Canadair CL-89, drone de reconnaissance étudié avec le Royaume-Uni, est livré à partir de 1969 et adopté par plusieurs armées européennes. Le Canadair CL-84 Dynavert, à aile basculante, ne dépasse pas les essais. Le Canadair CL-215 est conçu dès l''origine pour lutter contre les incendies. L''État canadien rachète Canadair en 1976. Les pertes causées par l''avion d''affaires Challenger le conduisent à la vendre à Bombardier en 1986, date de fin retenue ici.', 'Canadair was born in late 1944, when the Canadian government separated the aircraft business of Canadian Vickers, based at Cartierville Airport in Montreal, from its parent. Soon after the war the company came under the control of the American firm Electric Boat, which became General Dynamics in 1952.

Licence production made it grow. Between 1950 and 1958 it built 1,815 examples of the Canadair Sabre, a version of the American F-86 fighter, some of them with a Canadian Orenda jet engine. It later built the CF-104 and CF-5, which this catalogue lists under their designers, Lockheed and Northrop. Canadair also developed aircraft of its own. The Canadair CP-107 Argus, a maritime patrol aircraft of 1957, was based on the British Bristol Britannia. The Canadair CT-114 Tutor, an in-house design, trained Canadian military pilots for more than thirty years.

The company also took on less conventional projects. The Canadair CL-89, a reconnaissance drone developed with British support, was delivered from 1969 and adopted by several European armies. The tilt-wing Canadair CL-84 Dynavert never went beyond trials. The Canadair CL-215 was designed from the outset to fight fires. The Canadian government bought Canadair back in 1976. Losses on the Challenger business jet led it to sell the company to Bombardier in 1986, the end date used here.', 'https://en.wikipedia.org/wiki/Canadair
https://encyclopedia.com/books/politics-and-business-magazines/canadair-inc
https://en.wikipedia.org/wiki/Canadair_Sabre
https://en.wikipedia.org/wiki/Canadair_CL-89');

UPDATE manufacturer SET founded = 1927::smallint,
       ended = 2014::smallint,
       place = 'Wichita (Kansas), États-Unis',
       place_en = 'Wichita, Kansas, United States',
       fate = 'Devenue en 2014 l''une des marques de Textron Aviation, sous laquelle ses avions sont toujours produits.',
       fate_en = 'Since 2014 one of the brands of Textron Aviation, which still builds aircraft under the Cessna name.',
       history = 'Clyde Cessna, agriculteur du Kansas devenu constructeur d''avions, quitte Travel Air et fonde sa propre entreprise à Wichita en septembre 1927. La crise économique entraîne la fermeture de l''usine au début des années 1930. Ses neveux Dwane et Dwight Wallace la relancent en 1934. Pendant la Seconde Guerre mondiale, leur bimoteur T-50 sert d''avion-école aux États-Unis et au Canada.

Connue surtout pour ses avions de tourisme, dont le Cessna 172, l''entreprise fournit aussi des appareils simples et légers aux forces américaines. Le Cessna O-1 Bird Dog, qui vole en décembre 1949, est un avion d''observation dérivé d''un modèle civil ; Cessna en construit 3 431, employés en Corée puis au Viêt Nam. Le T-37 Tweet, biplace d''entraînement à réaction de 1954, forme les pilotes de l''US Air Force jusqu''en 2009. Des moteurs bien plus puissants en font un avion d''attaque, l''A-37 Dragonfly, engagé au Viêt Nam à partir de 1967. La même année apparaît le Cessna O-2 Skymaster, version militaire du bimoteur civil 337, chargé de guider les frappes aériennes.

General Dynamics achète Cessna en 1985, puis la cède à Textron en 1992. En mars 2014, Cessna cesse d''être une société distincte : elle est réunie à Beechcraft dans Textron Aviation. C''est la date de fin retenue ici, bien que des avions Cessna sortent toujours d''usine.',
       history_en = 'Clyde Cessna, a Kansas farmer turned aircraft builder, left Travel Air and founded his own company in Wichita in September 1927. The economic crisis closed the plant in the early 1930s. His nephews Dwane and Dwight Wallace revived it in 1934. During the Second World War their twin-engined T-50 was used as a trainer in the United States and Canada.

Best known for light aircraft such as the Cessna 172, the company also supplied simple, light machines to the American forces. The Cessna O-1 Bird Dog, first flown in December 1949, was an observation aircraft derived from a civil model. Cessna built 3,431 of them, and they served in Korea and then in Vietnam. The T-37 Tweet, a two-seat jet trainer of 1954, taught US Air Force pilots until 2009. Far more powerful engines turned it into an attack aircraft, the A-37 Dragonfly, which was in action in Vietnam from 1967. That year also saw the Cessna O-2 Skymaster, a military version of the civil Model 337 twin, used to direct air strikes.

General Dynamics bought Cessna in 1985 and sold it to Textron in 1992. In March 2014 Cessna ceased to be a separate company and was combined with Beechcraft in Textron Aviation. That is the end date used here, even though Cessna aircraft are still being built.',
       sources = 'https://en.wikipedia.org/wiki/Cessna
https://www.kansashistory.gov/kansapedia/cessna-aircraft-company/16743
https://www.encyclopedia.com/books/politics-and-business-magazines/cessna-aircraft-company-0
https://www.sec.gov/Archives/edgar/data/0000217346/000110465914019616/a14-8147_1ex99d1.htm
https://en.wikipedia.org/wiki/Cessna_O-1_Bird_Dog
https://en.wikipedia.org/wiki/Cessna_T-37_Tweet
https://en.wikipedia.org/wiki/Cessna_A-37_Dragonfly
https://en.wikipedia.org/wiki/Cessna_O-2_Skymaster'
 WHERE code = 'CES'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1927::smallint, 2014::smallint, 'Wichita (Kansas), États-Unis', 'Wichita, Kansas, United States', 'Devenue en 2014 l''une des marques de Textron Aviation, sous laquelle ses avions sont toujours produits.', 'Since 2014 one of the brands of Textron Aviation, which still builds aircraft under the Cessna name.', 'Clyde Cessna, agriculteur du Kansas devenu constructeur d''avions, quitte Travel Air et fonde sa propre entreprise à Wichita en septembre 1927. La crise économique entraîne la fermeture de l''usine au début des années 1930. Ses neveux Dwane et Dwight Wallace la relancent en 1934. Pendant la Seconde Guerre mondiale, leur bimoteur T-50 sert d''avion-école aux États-Unis et au Canada.

Connue surtout pour ses avions de tourisme, dont le Cessna 172, l''entreprise fournit aussi des appareils simples et légers aux forces américaines. Le Cessna O-1 Bird Dog, qui vole en décembre 1949, est un avion d''observation dérivé d''un modèle civil ; Cessna en construit 3 431, employés en Corée puis au Viêt Nam. Le T-37 Tweet, biplace d''entraînement à réaction de 1954, forme les pilotes de l''US Air Force jusqu''en 2009. Des moteurs bien plus puissants en font un avion d''attaque, l''A-37 Dragonfly, engagé au Viêt Nam à partir de 1967. La même année apparaît le Cessna O-2 Skymaster, version militaire du bimoteur civil 337, chargé de guider les frappes aériennes.

General Dynamics achète Cessna en 1985, puis la cède à Textron en 1992. En mars 2014, Cessna cesse d''être une société distincte : elle est réunie à Beechcraft dans Textron Aviation. C''est la date de fin retenue ici, bien que des avions Cessna sortent toujours d''usine.', 'Clyde Cessna, a Kansas farmer turned aircraft builder, left Travel Air and founded his own company in Wichita in September 1927. The economic crisis closed the plant in the early 1930s. His nephews Dwane and Dwight Wallace revived it in 1934. During the Second World War their twin-engined T-50 was used as a trainer in the United States and Canada.

Best known for light aircraft such as the Cessna 172, the company also supplied simple, light machines to the American forces. The Cessna O-1 Bird Dog, first flown in December 1949, was an observation aircraft derived from a civil model. Cessna built 3,431 of them, and they served in Korea and then in Vietnam. The T-37 Tweet, a two-seat jet trainer of 1954, taught US Air Force pilots until 2009. Far more powerful engines turned it into an attack aircraft, the A-37 Dragonfly, which was in action in Vietnam from 1967. That year also saw the Cessna O-2 Skymaster, a military version of the civil Model 337 twin, used to direct air strikes.

General Dynamics bought Cessna in 1985 and sold it to Textron in 1992. In March 2014 Cessna ceased to be a separate company and was combined with Beechcraft in Textron Aviation. That is the end date used here, even though Cessna aircraft are still being built.', 'https://en.wikipedia.org/wiki/Cessna
https://www.kansashistory.gov/kansapedia/cessna-aircraft-company/16743
https://www.encyclopedia.com/books/politics-and-business-magazines/cessna-aircraft-company-0
https://www.sec.gov/Archives/edgar/data/0000217346/000110465914019616/a14-8147_1ex99d1.htm
https://en.wikipedia.org/wiki/Cessna_O-1_Bird_Dog
https://en.wikipedia.org/wiki/Cessna_T-37_Tweet
https://en.wikipedia.org/wiki/Cessna_A-37_Dragonfly
https://en.wikipedia.org/wiki/Cessna_O-2_Skymaster');

UPDATE manufacturer SET founded = 1943::smallint,
       ended = 1996::smallint,
       place = 'San Diego (Californie), États-Unis',
       place_en = 'San Diego, California, United States',
       fate = 'Division de General Dynamics à partir de 1954, vendue par morceaux puis dissoute en 1996.',
       fate_en = 'A division of General Dynamics from 1954, sold off in parts and then closed down in 1996.',
       history = 'Convair naît en 1943 de la fusion de deux constructeurs américains, Consolidated Aircraft, l''auteur du bombardier B-24, et Vultee Aircraft. Le nom contracte celui de Consolidated Vultee. Installée à San Diego, avec une grande usine à Fort Worth, au Texas, l''entreprise fait voler dès 1946 le B-36 Peacemaker, bombardier stratégique construit à 384 exemplaires. General Dynamics en prend le contrôle en 1953 et en fait officiellement une division en avril 1954.

Sa marque dans l''aviation militaire est l''aile delta, de forme triangulaire. Essayée sur le Convair XF-92 en 1948, elle passe sur l''intercepteur F-102 Delta Dagger, premier avion à aile delta en service dans l''armée de l''Air américaine, puis sur le F-106 Delta Dart. Le B-58 Hustler, qui vole en 1956, est le premier bombardier supersonique opérationnel de cette armée ; 116 exemplaires seulement sont produits. Convair explore aussi des voies sans suite, comme le F2Y Sea Dart, un chasseur à réaction posé sur l''eau.

L''entreprise conçoit également le missile intercontinental Atlas, mais ses avions de ligne 880 et 990 lui coûtent 425 millions de dollars. En 1965, General Dynamics concentre la construction d''avions complets à Fort Worth. Convair continue avec les fusées, les missiles et les fuselages, jusqu''à la vente de ses activités en 1994 et sa dissolution en 1996.',
       history_en = 'Convair was created in 1943 by the merger of two American manufacturers, Consolidated Aircraft, builder of the B-24 bomber, and Vultee Aircraft. The name is a contraction of Consolidated Vultee. Based in San Diego, with a large plant in Fort Worth, Texas, the company flew the B-36 Peacemaker in 1946, a strategic bomber of which 384 were built. General Dynamics took control in 1953 and formally made it a division in April 1954.

Its mark on military aviation was the triangular delta wing. Tested on the Convair XF-92 in 1948, it was carried over to the F-102 Delta Dagger interceptor, the first delta-wing aircraft in U.S. Air Force service, and then to the F-106 Delta Dart. The B-58 Hustler, first flown in 1956, was that service''s first operational supersonic bomber, though only 116 were produced. Convair also explored paths that led nowhere, such as the F2Y Sea Dart, a jet fighter that operated from water.

The company also designed the Atlas intercontinental missile, but its 880 and 990 airliners lost 425 million dollars. In 1965 General Dynamics decided to build all its complete aircraft at Fort Worth. Convair carried on with rockets, missiles and fuselages until its businesses were sold in 1994 and the division was closed in 1996.',
       sources = 'https://en.wikipedia.org/wiki/Convair
https://centennialofflight.net/essay/Aerospace/convair/Aero36.htm
https://en.wikipedia.org/wiki/Convair_XF-92
http://www.fundinguniverse.com/company-histories/general-dynamics-corporation-history/'
 WHERE code = 'CVR'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1943::smallint, 1996::smallint, 'San Diego (Californie), États-Unis', 'San Diego, California, United States', 'Division de General Dynamics à partir de 1954, vendue par morceaux puis dissoute en 1996.', 'A division of General Dynamics from 1954, sold off in parts and then closed down in 1996.', 'Convair naît en 1943 de la fusion de deux constructeurs américains, Consolidated Aircraft, l''auteur du bombardier B-24, et Vultee Aircraft. Le nom contracte celui de Consolidated Vultee. Installée à San Diego, avec une grande usine à Fort Worth, au Texas, l''entreprise fait voler dès 1946 le B-36 Peacemaker, bombardier stratégique construit à 384 exemplaires. General Dynamics en prend le contrôle en 1953 et en fait officiellement une division en avril 1954.

Sa marque dans l''aviation militaire est l''aile delta, de forme triangulaire. Essayée sur le Convair XF-92 en 1948, elle passe sur l''intercepteur F-102 Delta Dagger, premier avion à aile delta en service dans l''armée de l''Air américaine, puis sur le F-106 Delta Dart. Le B-58 Hustler, qui vole en 1956, est le premier bombardier supersonique opérationnel de cette armée ; 116 exemplaires seulement sont produits. Convair explore aussi des voies sans suite, comme le F2Y Sea Dart, un chasseur à réaction posé sur l''eau.

L''entreprise conçoit également le missile intercontinental Atlas, mais ses avions de ligne 880 et 990 lui coûtent 425 millions de dollars. En 1965, General Dynamics concentre la construction d''avions complets à Fort Worth. Convair continue avec les fusées, les missiles et les fuselages, jusqu''à la vente de ses activités en 1994 et sa dissolution en 1996.', 'Convair was created in 1943 by the merger of two American manufacturers, Consolidated Aircraft, builder of the B-24 bomber, and Vultee Aircraft. The name is a contraction of Consolidated Vultee. Based in San Diego, with a large plant in Fort Worth, Texas, the company flew the B-36 Peacemaker in 1946, a strategic bomber of which 384 were built. General Dynamics took control in 1953 and formally made it a division in April 1954.

Its mark on military aviation was the triangular delta wing. Tested on the Convair XF-92 in 1948, it was carried over to the F-102 Delta Dagger interceptor, the first delta-wing aircraft in U.S. Air Force service, and then to the F-106 Delta Dart. The B-58 Hustler, first flown in 1956, was that service''s first operational supersonic bomber, though only 116 were produced. Convair also explored paths that led nowhere, such as the F2Y Sea Dart, a jet fighter that operated from water.

The company also designed the Atlas intercontinental missile, but its 880 and 990 airliners lost 425 million dollars. In 1965 General Dynamics decided to build all its complete aircraft at Fort Worth. Convair carried on with rockets, missiles and fuselages until its businesses were sold in 1994 and the division was closed in 1996.', 'https://en.wikipedia.org/wiki/Convair
https://centennialofflight.net/essay/Aerospace/convair/Aero36.htm
https://en.wikipedia.org/wiki/Convair_XF-92
http://www.fundinguniverse.com/company-histories/general-dynamics-corporation-history/');

UPDATE manufacturer SET founded = 1929::smallint,
       ended = NULL::smallint,
       place = 'Saint-Cloud, France',
       place_en = 'Saint-Cloud, France',
       fate = 'Toujours en activité : société cotée, contrôlée par la famille Dassault à travers son groupe industriel.',
       fate_en = 'Still in business: a listed company controlled by the Dassault family through its industrial group.',
       history = 'L''entreprise descend de la Société des Avions Marcel Bloch, fondée en 1929. Ses usines sont nationalisées en 1936 et 1937 au profit de la SNCASO. Déporté à Buchenwald pendant la guerre, Marcel Bloch relance ensuite son affaire et prend le nom de Dassault, que la société adopte en 1947.

Elle se spécialise dans l''avion de combat à réaction. L''Ouragan, qui vole en 1949, est le premier avion à réaction de conception française produit en série. Le Mirage III, apparu en 1956, dépasse Mach 2 en palier deux ans plus tard ; construit à plus de 1 400 exemplaires, il installe la marque à l''exportation. Le Mirage IV sert de bombardier stratégique, puis viennent le Mirage F1 et le Mirage 2000.

En 1967, à la demande de l''État, Dassault prend le contrôle de Breguet. La fusion de 1971 donne naissance aux Avions Marcel Dassault-Breguet Aviation, devenus Dassault Aviation en 1990. L''État entre au capital en 1979 et porte sa part à environ 46 % en 1981. Cette participation passe à Aérospatiale en 1998, puis à EADS, futur Airbus, qui en revend ensuite l''essentiel. La famille Dassault détient aujourd''hui environ les deux tiers du capital. L''entreprise construit le Rafale, vendu à l''étranger depuis la commande égyptienne de 2015, et les avions d''affaires Falcon.',
       history_en = 'The company descends from Société des Avions Marcel Bloch, founded in 1929. Its factories were nationalised in 1936 and 1937 and went to SNCASO. Marcel Bloch was deported to Buchenwald during the war. He then rebuilt his business and took the name Dassault, which the company adopted in 1947.

It made jet combat aircraft its speciality. The Ouragan, first flown in 1949, was the first French-designed jet to enter series production. The Mirage III appeared in 1956 and exceeded Mach 2 in level flight two years later; more than 1,400 were built, and it established the firm on export markets. The Mirage IV served as a strategic bomber, and was followed by the Mirage F1 and the Mirage 2000.

In 1967, at the government''s request, Dassault took control of Breguet. The 1971 merger created Avions Marcel Dassault-Breguet Aviation, renamed Dassault Aviation in 1990. The state bought into the company in 1979 and raised its share to about 46% in 1981. That holding passed to Aérospatiale in 1998 and then to EADS, the future Airbus, which later sold most of it. The Dassault family now owns about two thirds of the capital. The company builds the Rafale, sold abroad since Egypt''s order in 2015, and the Falcon business jets.',
       sources = 'https://en.wikipedia.org/wiki/Dassault_Aviation
https://fr.wikipedia.org/wiki/Dassault_Aviation
https://www.dassault-aviation.com/en/passion/history/1916-to-2000/1965-1986/
https://encyclopedia.com/books/politics-and-business-magazines/avions-marcel-dassault-breguet-aviation
https://en.wikipedia.org/wiki/Dassault_Mirage_III
https://en.wikipedia.org/wiki/Dassault_Rafale
https://en.wikipedia.org/wiki/Soci%C3%A9t%C3%A9_des_Avions_Marcel_Bloch'
 WHERE code = 'DAS'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1929::smallint, NULL::smallint, 'Saint-Cloud, France', 'Saint-Cloud, France', 'Toujours en activité : société cotée, contrôlée par la famille Dassault à travers son groupe industriel.', 'Still in business: a listed company controlled by the Dassault family through its industrial group.', 'L''entreprise descend de la Société des Avions Marcel Bloch, fondée en 1929. Ses usines sont nationalisées en 1936 et 1937 au profit de la SNCASO. Déporté à Buchenwald pendant la guerre, Marcel Bloch relance ensuite son affaire et prend le nom de Dassault, que la société adopte en 1947.

Elle se spécialise dans l''avion de combat à réaction. L''Ouragan, qui vole en 1949, est le premier avion à réaction de conception française produit en série. Le Mirage III, apparu en 1956, dépasse Mach 2 en palier deux ans plus tard ; construit à plus de 1 400 exemplaires, il installe la marque à l''exportation. Le Mirage IV sert de bombardier stratégique, puis viennent le Mirage F1 et le Mirage 2000.

En 1967, à la demande de l''État, Dassault prend le contrôle de Breguet. La fusion de 1971 donne naissance aux Avions Marcel Dassault-Breguet Aviation, devenus Dassault Aviation en 1990. L''État entre au capital en 1979 et porte sa part à environ 46 % en 1981. Cette participation passe à Aérospatiale en 1998, puis à EADS, futur Airbus, qui en revend ensuite l''essentiel. La famille Dassault détient aujourd''hui environ les deux tiers du capital. L''entreprise construit le Rafale, vendu à l''étranger depuis la commande égyptienne de 2015, et les avions d''affaires Falcon.', 'The company descends from Société des Avions Marcel Bloch, founded in 1929. Its factories were nationalised in 1936 and 1937 and went to SNCASO. Marcel Bloch was deported to Buchenwald during the war. He then rebuilt his business and took the name Dassault, which the company adopted in 1947.

It made jet combat aircraft its speciality. The Ouragan, first flown in 1949, was the first French-designed jet to enter series production. The Mirage III appeared in 1956 and exceeded Mach 2 in level flight two years later; more than 1,400 were built, and it established the firm on export markets. The Mirage IV served as a strategic bomber, and was followed by the Mirage F1 and the Mirage 2000.

In 1967, at the government''s request, Dassault took control of Breguet. The 1971 merger created Avions Marcel Dassault-Breguet Aviation, renamed Dassault Aviation in 1990. The state bought into the company in 1979 and raised its share to about 46% in 1981. That holding passed to Aérospatiale in 1998 and then to EADS, the future Airbus, which later sold most of it. The Dassault family now owns about two thirds of the capital. The company builds the Rafale, sold abroad since Egypt''s order in 2015, and the Falcon business jets.', 'https://en.wikipedia.org/wiki/Dassault_Aviation
https://fr.wikipedia.org/wiki/Dassault_Aviation
https://www.dassault-aviation.com/en/passion/history/1916-to-2000/1965-1986/
https://encyclopedia.com/books/politics-and-business-magazines/avions-marcel-dassault-breguet-aviation
https://en.wikipedia.org/wiki/Dassault_Mirage_III
https://en.wikipedia.org/wiki/Dassault_Rafale
https://en.wikipedia.org/wiki/Soci%C3%A9t%C3%A9_des_Avions_Marcel_Bloch');

UPDATE manufacturer SET founded = 1920::smallint,
       ended = 1963::smallint,
       place = 'Hatfield, Royaume-Uni',
       place_en = 'Hatfield, United Kingdom',
       fate = 'Rachetée par Hawker Siddeley en 1960, elle perd son nom en 1963.',
       fate_en = 'Bought by Hawker Siddeley in 1960; it lost its separate identity in 1963.',
       history = 'Geoffrey de Havilland fonde son entreprise au nord de Londres en septembre 1920, avec l''appui financier de son ancien employeur, George Holt Thomas. Elle doit sa stabilité aux avions légers de la famille Moth, à partir de 1925, puis fait de Hatfield son site principal. Pendant la guerre, elle produit le Mosquito, bimoteur dont le ministère de l''Air avait d''abord jugé la formule trop radicale.

Elle passe tôt au réacteur. Le de Havilland Vampire vole en septembre 1943 et devient le deuxième chasseur à réaction de la Royal Air Force, après le Gloster Meteor ; le 3 décembre 1945, une version navale réussit le premier appontage d''un avion à réaction. Le de Havilland Venom en reprend la formule avec une aile plus mince, et la Suisse le construit sous licence. Le Sea Vixen, chasseur embarqué essayé en 1951, est armé de missiles. Les recherches coûtent cher : le de Havilland DH 108 tue Geoffrey de Havilland Junior en 1946, et un DH 110 s''écrase au salon de Farnborough en 1952.

Le de Havilland Comet, premier avion de ligne à réaction en service, est retiré en 1954 après des accidents liés à la fatigue du métal ; il fournira plus tard la base du Nimrod. Hawker Siddeley rachète l''entreprise en 1960 et supprime son nom en 1963. L''usine de Hatfield ferme en 1993.',
       history_en = 'Geoffrey de Havilland founded his company in north London in September 1920, with financial backing from his former employer, George Holt Thomas. It found stability with the Moth family of light aircraft from 1925, then made Hatfield its main site. During the war it produced the Mosquito, a twin-engined design the Air Ministry had at first considered too radical.

It moved to jets early. The de Havilland Vampire flew in September 1943 and became the Royal Air Force''s second jet fighter, after the Gloster Meteor; on 3 December 1945 a naval version made the first carrier landing by a jet. The de Havilland Venom kept the layout with a thinner wing, and Switzerland built it under licence. The Sea Vixen, a carrier fighter first flown in 1951, was armed with missiles. Research came at a price: the de Havilland DH 108 killed Geoffrey de Havilland Junior in 1946, and a DH 110 crashed at the 1952 Farnborough air show.

The de Havilland Comet, the first jet airliner in service, was withdrawn in 1954 after accidents linked to metal fatigue; it later provided the basis for the Nimrod. Hawker Siddeley bought the company in 1960 and dropped its name in 1963. The Hatfield factory closed in 1993.',
       sources = 'https://en.wikipedia.org/wiki/De_Havilland
https://www.baesystems.com/heritage/page/de-havilland-aircraft-company
https://en.wikipedia.org/wiki/De_Havilland_Vampire
https://www.baesystems.com/heritage/page/de-havilland-dh-112-venom-sea-venom
https://www.baesystems.com/heritage/page/de-havilland-dh-110-sea-vixen
https://en.wikipedia.org/wiki/Hawker_Siddeley_Nimrod'
 WHERE code = 'DH'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1920::smallint, 1963::smallint, 'Hatfield, Royaume-Uni', 'Hatfield, United Kingdom', 'Rachetée par Hawker Siddeley en 1960, elle perd son nom en 1963.', 'Bought by Hawker Siddeley in 1960; it lost its separate identity in 1963.', 'Geoffrey de Havilland fonde son entreprise au nord de Londres en septembre 1920, avec l''appui financier de son ancien employeur, George Holt Thomas. Elle doit sa stabilité aux avions légers de la famille Moth, à partir de 1925, puis fait de Hatfield son site principal. Pendant la guerre, elle produit le Mosquito, bimoteur dont le ministère de l''Air avait d''abord jugé la formule trop radicale.

Elle passe tôt au réacteur. Le de Havilland Vampire vole en septembre 1943 et devient le deuxième chasseur à réaction de la Royal Air Force, après le Gloster Meteor ; le 3 décembre 1945, une version navale réussit le premier appontage d''un avion à réaction. Le de Havilland Venom en reprend la formule avec une aile plus mince, et la Suisse le construit sous licence. Le Sea Vixen, chasseur embarqué essayé en 1951, est armé de missiles. Les recherches coûtent cher : le de Havilland DH 108 tue Geoffrey de Havilland Junior en 1946, et un DH 110 s''écrase au salon de Farnborough en 1952.

Le de Havilland Comet, premier avion de ligne à réaction en service, est retiré en 1954 après des accidents liés à la fatigue du métal ; il fournira plus tard la base du Nimrod. Hawker Siddeley rachète l''entreprise en 1960 et supprime son nom en 1963. L''usine de Hatfield ferme en 1993.', 'Geoffrey de Havilland founded his company in north London in September 1920, with financial backing from his former employer, George Holt Thomas. It found stability with the Moth family of light aircraft from 1925, then made Hatfield its main site. During the war it produced the Mosquito, a twin-engined design the Air Ministry had at first considered too radical.

It moved to jets early. The de Havilland Vampire flew in September 1943 and became the Royal Air Force''s second jet fighter, after the Gloster Meteor; on 3 December 1945 a naval version made the first carrier landing by a jet. The de Havilland Venom kept the layout with a thinner wing, and Switzerland built it under licence. The Sea Vixen, a carrier fighter first flown in 1951, was armed with missiles. Research came at a price: the de Havilland DH 108 killed Geoffrey de Havilland Junior in 1946, and a DH 110 crashed at the 1952 Farnborough air show.

The de Havilland Comet, the first jet airliner in service, was withdrawn in 1954 after accidents linked to metal fatigue; it later provided the basis for the Nimrod. Hawker Siddeley bought the company in 1960 and dropped its name in 1963. The Hatfield factory closed in 1993.', 'https://en.wikipedia.org/wiki/De_Havilland
https://www.baesystems.com/heritage/page/de-havilland-aircraft-company
https://en.wikipedia.org/wiki/De_Havilland_Vampire
https://www.baesystems.com/heritage/page/de-havilland-dh-112-venom-sea-venom
https://www.baesystems.com/heritage/page/de-havilland-dh-110-sea-vixen
https://en.wikipedia.org/wiki/Hawker_Siddeley_Nimrod');

UPDATE manufacturer SET founded = 1928::smallint,
       ended = NULL::smallint,
       place = 'Toronto (Ontario), Canada',
       place_en = 'Toronto, Ontario, Canada',
       fate = 'Absorbée par Bombardier dans les années 1990, relancée sous son nom en 2019 ; siège actuel à Calgary.',
       fate_en = 'Absorbed by Bombardier in the 1990s and revived under its own name in 2019; now based in Calgary.',
       history = 'De Havilland Canada est créée à Toronto en 1928 comme filiale du constructeur britannique de Havilland, pour fournir des avions-écoles Moth. Elle s''installe à Downsview en 1929. Pendant la Seconde Guerre mondiale, elle y construit 1 134 chasseurs-bombardiers Mosquito.

Après 1945, elle dessine ses propres avions. Le DHC-1 Chipmunk, de 1946, est un avion-école adopté par les forces aériennes canadienne et britannique. Viennent ensuite des appareils robustes, adaptés aux pistes courtes. L''armée de Terre et l''armée de l''Air américaines achètent 968 DHC-2 Beaver, plus de la moitié de la production. Le DHC-4 Caribou, bimoteur de transport de 1958, répond à un besoin de l''armée de Terre américaine, qui en reçoit 159 et l''emploie au Viêt Nam avant de le céder à l''US Air Force en 1967. Le DHC-5 Buffalo, son successeur à turbopropulseurs, ne dépasse pas 122 exemplaires.

Passée sous le contrôle du groupe britannique Hawker Siddeley, l''entreprise est achetée par l''État canadien en 1974, revendue à Boeing en 1986, puis à Bombardier et à l''Ontario en 1992. Elle se consacre alors aux avions de ligne régionaux Dash 8. En 2019, le groupe canadien Longview rachète ce programme et le nom de Havilland. La nouvelle société De Havilland Aircraft of Canada, qui a quitté Downsview en 2022, assure la continuité avec l''ancienne ; aucune date de fin n''est donc indiquée.',
       history_en = 'De Havilland Canada was set up in Toronto in 1928 as a subsidiary of the British manufacturer de Havilland, to supply Moth trainers. It moved to Downsview in 1929. During the Second World War it built 1,134 Mosquito fighter-bombers there.

After 1945 it designed aircraft of its own. The DHC-1 Chipmunk of 1946 was a trainer adopted by the Canadian and British air forces. Rugged machines suited to short strips came next. The US Army and US Air Force bought 968 examples of the DHC-2 Beaver, more than half of all those built. The DHC-4 Caribou, a twin-engined transport of 1958, met a requirement of the US Army, which received 159 and used them in Vietnam before handing the type to the US Air Force in 1967. Its turboprop successor, the DHC-5 Buffalo, stopped at 122 aircraft.

The company came under the British group Hawker Siddeley, was bought by the Canadian government in 1974, sold to Boeing in 1986 and then to Bombardier and Ontario in 1992. From then on it concentrated on Dash 8 regional airliners. In 2019 the Canadian group Longview bought that programme and the de Havilland name. The new company, De Havilland Aircraft of Canada, left Downsview in 2022 and carries on from the old one, so no end date is given here.',
       sources = 'https://en.wikipedia.org/wiki/De_Havilland_Canada
https://en.wikipedia.org/wiki/De_Havilland_Canada_(1928%E2%80%931986)
https://www.thecanadianencyclopedia.ca/en/article/de-havilland-aircraft-of-canada-limited
https://dehavilland.com/about/
https://en.wikipedia.org/wiki/De_Havilland_Canada_DHC-4_Caribou'
 WHERE code = 'DHC'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1928::smallint, NULL::smallint, 'Toronto (Ontario), Canada', 'Toronto, Ontario, Canada', 'Absorbée par Bombardier dans les années 1990, relancée sous son nom en 2019 ; siège actuel à Calgary.', 'Absorbed by Bombardier in the 1990s and revived under its own name in 2019; now based in Calgary.', 'De Havilland Canada est créée à Toronto en 1928 comme filiale du constructeur britannique de Havilland, pour fournir des avions-écoles Moth. Elle s''installe à Downsview en 1929. Pendant la Seconde Guerre mondiale, elle y construit 1 134 chasseurs-bombardiers Mosquito.

Après 1945, elle dessine ses propres avions. Le DHC-1 Chipmunk, de 1946, est un avion-école adopté par les forces aériennes canadienne et britannique. Viennent ensuite des appareils robustes, adaptés aux pistes courtes. L''armée de Terre et l''armée de l''Air américaines achètent 968 DHC-2 Beaver, plus de la moitié de la production. Le DHC-4 Caribou, bimoteur de transport de 1958, répond à un besoin de l''armée de Terre américaine, qui en reçoit 159 et l''emploie au Viêt Nam avant de le céder à l''US Air Force en 1967. Le DHC-5 Buffalo, son successeur à turbopropulseurs, ne dépasse pas 122 exemplaires.

Passée sous le contrôle du groupe britannique Hawker Siddeley, l''entreprise est achetée par l''État canadien en 1974, revendue à Boeing en 1986, puis à Bombardier et à l''Ontario en 1992. Elle se consacre alors aux avions de ligne régionaux Dash 8. En 2019, le groupe canadien Longview rachète ce programme et le nom de Havilland. La nouvelle société De Havilland Aircraft of Canada, qui a quitté Downsview en 2022, assure la continuité avec l''ancienne ; aucune date de fin n''est donc indiquée.', 'De Havilland Canada was set up in Toronto in 1928 as a subsidiary of the British manufacturer de Havilland, to supply Moth trainers. It moved to Downsview in 1929. During the Second World War it built 1,134 Mosquito fighter-bombers there.

After 1945 it designed aircraft of its own. The DHC-1 Chipmunk of 1946 was a trainer adopted by the Canadian and British air forces. Rugged machines suited to short strips came next. The US Army and US Air Force bought 968 examples of the DHC-2 Beaver, more than half of all those built. The DHC-4 Caribou, a twin-engined transport of 1958, met a requirement of the US Army, which received 159 and used them in Vietnam before handing the type to the US Air Force in 1967. Its turboprop successor, the DHC-5 Buffalo, stopped at 122 aircraft.

The company came under the British group Hawker Siddeley, was bought by the Canadian government in 1974, sold to Boeing in 1986 and then to Bombardier and Ontario in 1992. From then on it concentrated on Dash 8 regional airliners. In 2019 the Canadian group Longview bought that programme and the de Havilland name. The new company, De Havilland Aircraft of Canada, left Downsview in 2022 and carries on from the old one, so no end date is given here.', 'https://en.wikipedia.org/wiki/De_Havilland_Canada
https://en.wikipedia.org/wiki/De_Havilland_Canada_(1928%E2%80%931986)
https://www.thecanadianencyclopedia.ca/en/article/de-havilland-aircraft-of-canada-limited
https://dehavilland.com/about/
https://en.wikipedia.org/wiki/De_Havilland_Canada_DHC-4_Caribou');

UPDATE manufacturer SET founded = 1922::smallint,
       ended = 2002::smallint,
       place = 'Friedrichshafen, Allemagne',
       place_en = 'Friedrichshafen, Germany',
       fate = 'Branche avions vendue à Fairchild en 1996, insolvable en 2002 ; les activités de défense sont allées à EADS.',
       fate_en = 'Aircraft business sold to Fairchild in 1996, insolvent in 2002; the defence activities went to EADS.',
       history = 'Claude Dornier travaille pour le comte Zeppelin, qui lui confie son propre service au bord du lac de Constance. De ce service, actif à partir de 1914, naît en 1922 la société Dornier Metallbauten, connue pour ses avions métalliques et ses hydravions. Dornier en devient l''unique propriétaire en 1932.

Après 1945, la construction d''avions est interdite en Allemagne et le bureau d''études travaille en Espagne. Il y met au point le Do 25, dont dérive le Dornier Do 27, petit avion à décollage court qui vole en 1955 et devient le premier avion construit en grande série en Allemagne après la guerre. Dornier assemble aussi les Fiat G.91 produits sous licence pour la Luftwaffe. Il étudie le décollage vertical avec le Dornier Do 31, avion de transport à réaction expérimental dont le programme s''arrête en 1970. L''entreprise s''associe ensuite à Dassault pour l''Alpha Jet, puis fait voler en 1981 le Dornier 228, également fabriqué en Inde par HAL.

Daimler-Benz prend la majorité du capital en 1985 et intègre Dornier à sa filiale aérospatiale, la DASA, en 1989. L''essentiel de la branche avions est cédé en 1996 à l''américain Fairchild. Fairchild Dornier devient insolvable en 2002. Les activités militaires et spatiales, passées chez EADS, appartiennent aujourd''hui à Airbus Defence and Space.',
       history_en = 'Claude Dornier worked for Count Zeppelin, who gave him his own department on Lake Constance. That department, active from 1914, gave rise in 1922 to the company Dornier Metallbauten, known for its metal aircraft and flying boats. Dornier became its sole owner in 1932.

After 1945 aircraft production was banned in Germany and the design team worked in Spain. There it developed the Do 25, from which came the Dornier Do 27, a small short take-off aircraft that flew in 1955 and became the first aircraft mass-produced in Germany after the war. Dornier also assembled the Fiat G.91s built under licence for the Luftwaffe. It studied vertical take-off with the Dornier Do 31, an experimental jet transport whose programme ended in 1970. The company then joined Dassault on the Alpha Jet, and in 1981 flew the Dornier 228, also manufactured in India by HAL.

Daimler-Benz took a majority stake in 1985 and placed Dornier in its aerospace subsidiary, DASA, in 1989. Most of the aircraft business was sold to the American firm Fairchild in 1996. Fairchild Dornier became insolvent in 2002. The military and space activities passed to EADS and now belong to Airbus Defence and Space.',
       sources = 'https://en.wikipedia.org/wiki/Dornier_Flugzeugwerke
https://de.wikipedia.org/wiki/Dornier-Werke
https://www.dorniermuseum.de/en/claude-dornier
https://en.wikipedia.org/wiki/DASA
https://en.wikipedia.org/wiki/Dornier_Do_27
https://en.wikipedia.org/wiki/Dornier_Do_31
https://en.wikipedia.org/wiki/Fiat_G.91
https://en.wikipedia.org/wiki/Dassault/Dornier_Alpha_Jet
https://en.wikipedia.org/wiki/Dornier_228'
 WHERE code = 'DOR'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1922::smallint, 2002::smallint, 'Friedrichshafen, Allemagne', 'Friedrichshafen, Germany', 'Branche avions vendue à Fairchild en 1996, insolvable en 2002 ; les activités de défense sont allées à EADS.', 'Aircraft business sold to Fairchild in 1996, insolvent in 2002; the defence activities went to EADS.', 'Claude Dornier travaille pour le comte Zeppelin, qui lui confie son propre service au bord du lac de Constance. De ce service, actif à partir de 1914, naît en 1922 la société Dornier Metallbauten, connue pour ses avions métalliques et ses hydravions. Dornier en devient l''unique propriétaire en 1932.

Après 1945, la construction d''avions est interdite en Allemagne et le bureau d''études travaille en Espagne. Il y met au point le Do 25, dont dérive le Dornier Do 27, petit avion à décollage court qui vole en 1955 et devient le premier avion construit en grande série en Allemagne après la guerre. Dornier assemble aussi les Fiat G.91 produits sous licence pour la Luftwaffe. Il étudie le décollage vertical avec le Dornier Do 31, avion de transport à réaction expérimental dont le programme s''arrête en 1970. L''entreprise s''associe ensuite à Dassault pour l''Alpha Jet, puis fait voler en 1981 le Dornier 228, également fabriqué en Inde par HAL.

Daimler-Benz prend la majorité du capital en 1985 et intègre Dornier à sa filiale aérospatiale, la DASA, en 1989. L''essentiel de la branche avions est cédé en 1996 à l''américain Fairchild. Fairchild Dornier devient insolvable en 2002. Les activités militaires et spatiales, passées chez EADS, appartiennent aujourd''hui à Airbus Defence and Space.', 'Claude Dornier worked for Count Zeppelin, who gave him his own department on Lake Constance. That department, active from 1914, gave rise in 1922 to the company Dornier Metallbauten, known for its metal aircraft and flying boats. Dornier became its sole owner in 1932.

After 1945 aircraft production was banned in Germany and the design team worked in Spain. There it developed the Do 25, from which came the Dornier Do 27, a small short take-off aircraft that flew in 1955 and became the first aircraft mass-produced in Germany after the war. Dornier also assembled the Fiat G.91s built under licence for the Luftwaffe. It studied vertical take-off with the Dornier Do 31, an experimental jet transport whose programme ended in 1970. The company then joined Dassault on the Alpha Jet, and in 1981 flew the Dornier 228, also manufactured in India by HAL.

Daimler-Benz took a majority stake in 1985 and placed Dornier in its aerospace subsidiary, DASA, in 1989. Most of the aircraft business was sold to the American firm Fairchild in 1996. Fairchild Dornier became insolvent in 2002. The military and space activities passed to EADS and now belong to Airbus Defence and Space.', 'https://en.wikipedia.org/wiki/Dornier_Flugzeugwerke
https://de.wikipedia.org/wiki/Dornier-Werke
https://www.dorniermuseum.de/en/claude-dornier
https://en.wikipedia.org/wiki/DASA
https://en.wikipedia.org/wiki/Dornier_Do_27
https://en.wikipedia.org/wiki/Dornier_Do_31
https://en.wikipedia.org/wiki/Fiat_G.91
https://en.wikipedia.org/wiki/Dassault/Dornier_Alpha_Jet
https://en.wikipedia.org/wiki/Dornier_228');

UPDATE manufacturer SET founded = 1921::smallint,
       ended = 1967::smallint,
       place = 'Santa Monica (Californie), États-Unis',
       place_en = 'Santa Monica, California, United States',
       fate = 'Fusionnée le 28 avril 1967 avec McDonnell Aircraft pour former McDonnell Douglas.',
       fate_en = 'Merged with McDonnell Aircraft on 28 April 1967 to form McDonnell Douglas.',
       history = 'Donald Douglas fonde la Douglas Company en juillet 1921 à Santa Monica, en Californie, après une première association, Davis-Douglas. Ses avions accomplissent en 1924 le premier tour du monde aérien. La société prend le nom de Douglas Aircraft Company en 1928. L''avion de ligne DC-3 et sa version militaire C-47, produite à environ 10 000 exemplaires, en font un géant : près de 30 000 avions sortent de ses usines pendant la guerre.

Après 1945, Douglas devient un grand fournisseur de l''US Navy, avec les avions de l''ingénieur en chef Ed Heinemann. L''A-1 Skyraider, à moteur à pistons, l''A-3 Skywarrior et surtout l''A-4 Skyhawk, petit avion d''attaque construit à près de 3 000 exemplaires jusqu''en 1979, équipent ses porte-avions. L''US Air Force reçoit de son côté le gros transport C-124 Globemaster II à partir de 1950. L''avion de recherche D-558-2 Skyrocket est le premier à dépasser Mach 2, le 20 novembre 1953.

Dans les années 1960, le coût et les retards des avions de ligne DC-8 et DC-9 épuisent la trésorerie. Douglas accepte en janvier 1967 l''offre de McDonnell, et McDonnell Douglas naît le 28 avril. Le nom Douglas subsiste dans la branche civile de Long Beach jusqu''à la fusion avec Boeing, en 1997.',
       history_en = 'Donald Douglas founded the Douglas Company in Santa Monica, California, in July 1921, after a first partnership, Davis-Douglas. In 1924 its aircraft completed the first flight around the world. The firm became the Douglas Aircraft Company in 1928. The DC-3 airliner and its military version, the C-47, of which about 10,000 were built, made it a giant: almost 30,000 aircraft left its plants during the war.

After 1945 Douglas became a major supplier to the US Navy, with aircraft designed by chief engineer Ed Heinemann. The piston-engined A-1 Skyraider, the A-3 Skywarrior and above all the A-4 Skyhawk, a small attack aircraft of which nearly 3,000 were built up to 1979, equipped its carriers. The US Air Force, meanwhile, received the large C-124 Globemaster II transport from 1950. The D-558-2 Skyrocket research aircraft was the first to exceed Mach 2, on 20 November 1953.

In the 1960s the cost and delays of the DC-8 and DC-9 airliners drained the company''s cash. Douglas accepted McDonnell''s offer in January 1967, and McDonnell Douglas came into being on 28 April. The Douglas name survived in the civil division at Long Beach until the merger with Boeing in 1997.',
       sources = 'https://en.wikipedia.org/wiki/Douglas_Aircraft_Company
https://centennialofflight.net/essay/Aerospace/Douglas_later/Aero30.htm
https://en.wikipedia.org/wiki/McDonnell_Douglas
https://en.wikipedia.org/wiki/Ed_Heinemann
https://en.wikipedia.org/wiki/Douglas_D-558-2_Skyrocket
https://www.boeing.com/features/2026/04/3-california-companies-that-helped-shape-boeing'
 WHERE code = 'DOU'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1921::smallint, 1967::smallint, 'Santa Monica (Californie), États-Unis', 'Santa Monica, California, United States', 'Fusionnée le 28 avril 1967 avec McDonnell Aircraft pour former McDonnell Douglas.', 'Merged with McDonnell Aircraft on 28 April 1967 to form McDonnell Douglas.', 'Donald Douglas fonde la Douglas Company en juillet 1921 à Santa Monica, en Californie, après une première association, Davis-Douglas. Ses avions accomplissent en 1924 le premier tour du monde aérien. La société prend le nom de Douglas Aircraft Company en 1928. L''avion de ligne DC-3 et sa version militaire C-47, produite à environ 10 000 exemplaires, en font un géant : près de 30 000 avions sortent de ses usines pendant la guerre.

Après 1945, Douglas devient un grand fournisseur de l''US Navy, avec les avions de l''ingénieur en chef Ed Heinemann. L''A-1 Skyraider, à moteur à pistons, l''A-3 Skywarrior et surtout l''A-4 Skyhawk, petit avion d''attaque construit à près de 3 000 exemplaires jusqu''en 1979, équipent ses porte-avions. L''US Air Force reçoit de son côté le gros transport C-124 Globemaster II à partir de 1950. L''avion de recherche D-558-2 Skyrocket est le premier à dépasser Mach 2, le 20 novembre 1953.

Dans les années 1960, le coût et les retards des avions de ligne DC-8 et DC-9 épuisent la trésorerie. Douglas accepte en janvier 1967 l''offre de McDonnell, et McDonnell Douglas naît le 28 avril. Le nom Douglas subsiste dans la branche civile de Long Beach jusqu''à la fusion avec Boeing, en 1997.', 'Donald Douglas founded the Douglas Company in Santa Monica, California, in July 1921, after a first partnership, Davis-Douglas. In 1924 its aircraft completed the first flight around the world. The firm became the Douglas Aircraft Company in 1928. The DC-3 airliner and its military version, the C-47, of which about 10,000 were built, made it a giant: almost 30,000 aircraft left its plants during the war.

After 1945 Douglas became a major supplier to the US Navy, with aircraft designed by chief engineer Ed Heinemann. The piston-engined A-1 Skyraider, the A-3 Skywarrior and above all the A-4 Skyhawk, a small attack aircraft of which nearly 3,000 were built up to 1979, equipped its carriers. The US Air Force, meanwhile, received the large C-124 Globemaster II transport from 1950. The D-558-2 Skyrocket research aircraft was the first to exceed Mach 2, on 20 November 1953.

In the 1960s the cost and delays of the DC-8 and DC-9 airliners drained the company''s cash. Douglas accepted McDonnell''s offer in January 1967, and McDonnell Douglas came into being on 28 April. The Douglas name survived in the civil division at Long Beach until the merger with Boeing in 1997.', 'https://en.wikipedia.org/wiki/Douglas_Aircraft_Company
https://centennialofflight.net/essay/Aerospace/Douglas_later/Aero30.htm
https://en.wikipedia.org/wiki/McDonnell_Douglas
https://en.wikipedia.org/wiki/Ed_Heinemann
https://en.wikipedia.org/wiki/Douglas_D-558-2_Skyrocket
https://www.boeing.com/features/2026/04/3-california-companies-that-helped-shape-boeing');

UPDATE manufacturer SET founded = 1969::smallint,
       ended = NULL::smallint,
       place = 'São José dos Campos, Brésil',
       place_en = 'São José dos Campos, Brazil',
       fate = 'Toujours en activité, société cotée, privatisée en 1994 ; l''État brésilien garde un droit de veto.',
       fate_en = 'Still active, a listed company privatised in 1994; the Brazilian state keeps a veto right.',
       history = 'Embraer est créée le 19 août 1969 par le gouvernement militaire brésilien, qui veut réduire sa dépendance envers les fournisseurs étrangers. Son premier président est Ozires Silva. L''entreprise s''installe à São José dos Campos, où se trouve déjà l''institut national de technologie aéronautique. Elle doit d''abord produire un avion qui la précède : l''Embraer EMB-110 Bandeirante, dessiné par le Français Max Holste, a volé dès octobre 1968.

La fabrication sous licence d''un avion à réaction italien d''Aermacchi, l''Embraer EMB-326 Xavante, l''initie aux avions militaires. L''Embraer EMB-312 Tucano, avion d''entraînement à turbopropulseur qui vole en 1980, est l''un de ses premiers succès à l''étranger : 637 exemplaires sont construits, dont 160 au Royaume-Uni par Short. Avec les Italiens Aeritalia et Aermacchi, elle participe aussi à l''avion d''attaque AMX.

Proche de la faillite, Embraer est privatisée en décembre 1994. Elle se développe ensuite grâce aux avions de ligne régionaux et aux jets d''affaires, sans quitter le domaine militaire. L''Embraer EMB-314 Super Tucano reprend la formule du Tucano pour l''attaque légère. L''Embraer KC-390 Millennium, avion de transport biréacteur qui vole en 2015, est commandé par plusieurs pays européens, dont le Portugal et les Pays-Bas. En 2020, Boeing renonce au rachat de sa branche d''avions de ligne.',
       history_en = 'Embraer was created on 19 August 1969 by Brazil''s military government, which wanted to depend less on foreign suppliers. Its first president was Ozires Silva. The company settled in São José dos Campos, already home to the national institute of aeronautical technology. Its first task was to produce an aircraft older than itself: the Embraer EMB-110 Bandeirante, designed by the Frenchman Max Holste, had flown in October 1968.

Licensed production of an Italian jet from Aermacchi, the Embraer EMB-326 Xavante, introduced it to military aircraft. The Embraer EMB-312 Tucano, a turboprop trainer that flew in 1980, was one of its first successes abroad: 637 were built, 160 of them in the United Kingdom by Short. It also took part in the AMX attack aircraft with the Italian firms Aeritalia and Aermacchi.

Close to bankruptcy, Embraer was privatised in December 1994. It then grew through regional airliners and business jets, without leaving the military field. The Embraer EMB-314 Super Tucano adapted the Tucano formula to light attack. The Embraer KC-390 Millennium, a twin-jet transport that flew in 2015, has been ordered by several European countries, including Portugal and the Netherlands. In 2020 Boeing dropped its plan to buy the airliner business.',
       sources = 'https://en.wikipedia.org/wiki/Embraer
https://revistapesquisa.fapesp.br/wp-content/revista_embeds/embraer_en/index.html
https://en.wikipedia.org/wiki/Embraer_EMB_110_Bandeirante
https://en.wikipedia.org/wiki/Embraer_EMB_312_Tucano
https://en.wikipedia.org/wiki/Embraer_EMB_314_Super_Tucano
https://en.wikipedia.org/wiki/AMX_International_AMX'
 WHERE code = 'EMB'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1969::smallint, NULL::smallint, 'São José dos Campos, Brésil', 'São José dos Campos, Brazil', 'Toujours en activité, société cotée, privatisée en 1994 ; l''État brésilien garde un droit de veto.', 'Still active, a listed company privatised in 1994; the Brazilian state keeps a veto right.', 'Embraer est créée le 19 août 1969 par le gouvernement militaire brésilien, qui veut réduire sa dépendance envers les fournisseurs étrangers. Son premier président est Ozires Silva. L''entreprise s''installe à São José dos Campos, où se trouve déjà l''institut national de technologie aéronautique. Elle doit d''abord produire un avion qui la précède : l''Embraer EMB-110 Bandeirante, dessiné par le Français Max Holste, a volé dès octobre 1968.

La fabrication sous licence d''un avion à réaction italien d''Aermacchi, l''Embraer EMB-326 Xavante, l''initie aux avions militaires. L''Embraer EMB-312 Tucano, avion d''entraînement à turbopropulseur qui vole en 1980, est l''un de ses premiers succès à l''étranger : 637 exemplaires sont construits, dont 160 au Royaume-Uni par Short. Avec les Italiens Aeritalia et Aermacchi, elle participe aussi à l''avion d''attaque AMX.

Proche de la faillite, Embraer est privatisée en décembre 1994. Elle se développe ensuite grâce aux avions de ligne régionaux et aux jets d''affaires, sans quitter le domaine militaire. L''Embraer EMB-314 Super Tucano reprend la formule du Tucano pour l''attaque légère. L''Embraer KC-390 Millennium, avion de transport biréacteur qui vole en 2015, est commandé par plusieurs pays européens, dont le Portugal et les Pays-Bas. En 2020, Boeing renonce au rachat de sa branche d''avions de ligne.', 'Embraer was created on 19 August 1969 by Brazil''s military government, which wanted to depend less on foreign suppliers. Its first president was Ozires Silva. The company settled in São José dos Campos, already home to the national institute of aeronautical technology. Its first task was to produce an aircraft older than itself: the Embraer EMB-110 Bandeirante, designed by the Frenchman Max Holste, had flown in October 1968.

Licensed production of an Italian jet from Aermacchi, the Embraer EMB-326 Xavante, introduced it to military aircraft. The Embraer EMB-312 Tucano, a turboprop trainer that flew in 1980, was one of its first successes abroad: 637 were built, 160 of them in the United Kingdom by Short. It also took part in the AMX attack aircraft with the Italian firms Aeritalia and Aermacchi.

Close to bankruptcy, Embraer was privatised in December 1994. It then grew through regional airliners and business jets, without leaving the military field. The Embraer EMB-314 Super Tucano adapted the Tucano formula to light attack. The Embraer KC-390 Millennium, a twin-jet transport that flew in 2015, has been ordered by several European countries, including Portugal and the Netherlands. In 2020 Boeing dropped its plan to buy the airliner business.', 'https://en.wikipedia.org/wiki/Embraer
https://revistapesquisa.fapesp.br/wp-content/revista_embeds/embraer_en/index.html
https://en.wikipedia.org/wiki/Embraer_EMB_110_Bandeirante
https://en.wikipedia.org/wiki/Embraer_EMB_312_Tucano
https://en.wikipedia.org/wiki/Embraer_EMB_314_Super_Tucano
https://en.wikipedia.org/wiki/AMX_International_AMX');

UPDATE manufacturer SET founded = 1915::smallint,
       ended = 1960::smallint,
       place = 'Hayes (Londres), Royaume-Uni',
       place_en = 'Hayes (London), United Kingdom',
       fate = 'Branche aéronautique reprise par Westland en 1960 ; le reste du groupe est devenu Spectris en 2001.',
       fate_en = 'Aircraft business taken over by Westland in 1960; the rest of the group became Spectris in 2001.',
       history = 'Charles Richard Fairey fonde son entreprise en 1915 avec l''ingénieur belge Ernest Oscar Tips, après leur départ de Short Brothers. Ils fabriquent d''abord les avions des autres, puis les leurs, et se tournent très vite vers l''aviation navale. La production s''installe à Hayes, à l''ouest de Londres, et une seconde usine ouvre près de Manchester dans les années 1930.

Après 1945, la Royal Navy reste son grand client. Le Fairey Firefly, conçu pendant la guerre, continue d''être produit. Le Fairey Gannet, essayé en 1949, réunit dans un même avion embarqué la recherche et l''attaque des sous-marins ; ses deux turbines accolées entraînent des hélices contrarotatives, et l''une peut être coupée pour économiser le carburant. Le Fairey Gannet AEW.3, version de guet radar, sert jusqu''en décembre 1978. Fairey explore aussi les grandes vitesses : le Fairey Delta 2 porte le record du monde à 1 822 km/h le 10 mars 1956, et l''un des deux exemplaires, transformé, servira aux études de l''aile de Concorde.

Quand le gouvernement pousse les constructeurs à se regrouper, Fairey cède ses activités aéronautiques à Westland, en 1960. Son dernier pari, le Fairey Rotodyne, mi-autogire mi-avion, perd ses crédits publics en février 1962. Le groupe industriel qui subsiste est placé sous administration judiciaire en 1977, revendu, puis rebaptisé Spectris en 2001.',
       history_en = 'Charles Richard Fairey founded his company in 1915 with the Belgian engineer Ernest Oscar Tips, after both had left Short Brothers. They first built other firms'' aircraft, then their own, and soon turned to naval aviation. Production settled at Hayes, west of London, and a second factory opened near Manchester in the 1930s.

After 1945 the Royal Navy remained its main customer. The Fairey Firefly, designed during the war, stayed in production. The Fairey Gannet, first flown in 1949, combined the search for submarines and the attack on them in a single carrier aircraft; its two side-by-side turbines drove contra-rotating propellers, and one could be shut down to save fuel. The Fairey Gannet AEW.3, a radar early warning version, served until December 1978. Fairey also explored high speed: the Fairey Delta 2 raised the world record to 1,132 mph (1,822 km/h) on 10 March 1956, and one of the two built was later converted to study Concorde''s wing.

As the government pressed manufacturers to merge, Fairey gave up its aircraft business to Westland in 1960. Its last gamble, the Fairey Rotodyne, part autogyro and part aeroplane, lost its public funding in February 1962. The remaining engineering group went into receivership in 1977, was sold on, and was renamed Spectris in 2001.',
       sources = 'https://en.wikipedia.org/wiki/Fairey_Aviation_Company
https://collection.sciencemuseumgroup.org.uk/people/cp34878/fairey-aviation-company-limited
https://en.wikipedia.org/wiki/Fairey_Gannet
https://en.wikipedia.org/wiki/Fairey_Delta_2
https://en.wikipedia.org/wiki/Fairey_Rotodyne'
 WHERE code = 'FAI'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1915::smallint, 1960::smallint, 'Hayes (Londres), Royaume-Uni', 'Hayes (London), United Kingdom', 'Branche aéronautique reprise par Westland en 1960 ; le reste du groupe est devenu Spectris en 2001.', 'Aircraft business taken over by Westland in 1960; the rest of the group became Spectris in 2001.', 'Charles Richard Fairey fonde son entreprise en 1915 avec l''ingénieur belge Ernest Oscar Tips, après leur départ de Short Brothers. Ils fabriquent d''abord les avions des autres, puis les leurs, et se tournent très vite vers l''aviation navale. La production s''installe à Hayes, à l''ouest de Londres, et une seconde usine ouvre près de Manchester dans les années 1930.

Après 1945, la Royal Navy reste son grand client. Le Fairey Firefly, conçu pendant la guerre, continue d''être produit. Le Fairey Gannet, essayé en 1949, réunit dans un même avion embarqué la recherche et l''attaque des sous-marins ; ses deux turbines accolées entraînent des hélices contrarotatives, et l''une peut être coupée pour économiser le carburant. Le Fairey Gannet AEW.3, version de guet radar, sert jusqu''en décembre 1978. Fairey explore aussi les grandes vitesses : le Fairey Delta 2 porte le record du monde à 1 822 km/h le 10 mars 1956, et l''un des deux exemplaires, transformé, servira aux études de l''aile de Concorde.

Quand le gouvernement pousse les constructeurs à se regrouper, Fairey cède ses activités aéronautiques à Westland, en 1960. Son dernier pari, le Fairey Rotodyne, mi-autogire mi-avion, perd ses crédits publics en février 1962. Le groupe industriel qui subsiste est placé sous administration judiciaire en 1977, revendu, puis rebaptisé Spectris en 2001.', 'Charles Richard Fairey founded his company in 1915 with the Belgian engineer Ernest Oscar Tips, after both had left Short Brothers. They first built other firms'' aircraft, then their own, and soon turned to naval aviation. Production settled at Hayes, west of London, and a second factory opened near Manchester in the 1930s.

After 1945 the Royal Navy remained its main customer. The Fairey Firefly, designed during the war, stayed in production. The Fairey Gannet, first flown in 1949, combined the search for submarines and the attack on them in a single carrier aircraft; its two side-by-side turbines drove contra-rotating propellers, and one could be shut down to save fuel. The Fairey Gannet AEW.3, a radar early warning version, served until December 1978. Fairey also explored high speed: the Fairey Delta 2 raised the world record to 1,132 mph (1,822 km/h) on 10 March 1956, and one of the two built was later converted to study Concorde''s wing.

As the government pressed manufacturers to merge, Fairey gave up its aircraft business to Westland in 1960. Its last gamble, the Fairey Rotodyne, part autogyro and part aeroplane, lost its public funding in February 1962. The remaining engineering group went into receivership in 1977, was sold on, and was renamed Spectris in 2001.', 'https://en.wikipedia.org/wiki/Fairey_Aviation_Company
https://collection.sciencemuseumgroup.org.uk/people/cp34878/fairey-aviation-company-limited
https://en.wikipedia.org/wiki/Fairey_Gannet
https://en.wikipedia.org/wiki/Fairey_Delta_2
https://en.wikipedia.org/wiki/Fairey_Rotodyne');

UPDATE manufacturer SET founded = 1916::smallint,
       ended = 1969::smallint,
       place = 'Turin, Italie',
       place_en = 'Turin, Italy',
       fate = 'Activité avions apportée à Aeritalia en 1969 ; la branche moteurs, devenue Avio, a poursuivi sa route.',
       fate_en = 'Aircraft business transferred to Aeritalia in 1969; the engine business, later Avio, carried on separately.',
       history = 'Fiat fabrique des moteurs d''avion à Turin dès 1908. En 1916, le groupe crée une société consacrée aux avions, la Società Italiana Aviazione, rebaptisée Fiat Aviazione en 1918. L''ingénieur Giuseppe Gabrielli, recruté en 1931, dirige son bureau technique et signe ses principaux avions d''après-guerre, dont les noms commencent par la lettre G.

Fiat revient à l''aviation militaire avec des appareils à hélice comme le Fiat G.46, puis fait voler en 1951 le Fiat G.80, premier avion à réaction italien. Le Fiat G.91, avion d''attaque léger apparu en 1956, est déclaré vainqueur d''un concours de l''OTAN en janvier 1958. Il équipe l''Italie, l''Allemagne de l''Ouest, où il est aussi construit sous licence, et le Portugal. En 1961, l''entreprise devient le maître d''œuvre italien du F-104G, conçu par Lockheed. Elle en tire le F-104S Starfighter Italien, dont le prototype vole en décembre 1966 et que l''Italie garde en service jusqu''en 2004.

En 1969, Fiat et le groupe public Finmeccanica fondent Aeritalia, qui reprend les avions de Fiat et ceux d''Aerfer. C''est elle qui construit le G.91Y de série et poursuit la production du F-104S. Aeritalia devient Alenia en 1990. Les moteurs restent chez Fiat jusqu''à la vente de Fiat Avio en 2003 ; General Electric en rachète l''activité aéronautique en 2013.',
       history_en = 'Fiat was building aircraft engines in Turin as early as 1908. In 1916 the group created a company devoted to aeroplanes, Società Italiana Aviazione, renamed Fiat Aviazione in 1918. The engineer Giuseppe Gabrielli, hired in 1931, ran its technical office and designed its main post-war aircraft, whose names begin with the letter G.

Fiat returned to military aviation with propeller aircraft such as the Fiat G.46, then in 1951 flew the Fiat G.80, Italy''s first jet. The Fiat G.91, a light attack aircraft that appeared in 1956, was declared the winner of a NATO competition in January 1958. It served with Italy, West Germany, where it was also built under licence, and Portugal. In 1961 the company became the Italian prime contractor for the Lockheed-designed F-104G. From it came the Italian F-104S Starfighter, whose prototype flew in December 1966 and which Italy kept in service until 2004.

In 1969 Fiat and the state-owned group Finmeccanica founded Aeritalia, which took over the aircraft of both Fiat and Aerfer. It was Aeritalia that built the production G.91Y and continued production of the F-104S. Aeritalia became Alenia in 1990. The engines stayed with Fiat until Fiat Avio was sold in 2003; General Electric bought its aviation business in 2013.',
       sources = 'https://en.wikipedia.org/wiki/Fiat_Aviazione
https://it.wikipedia.org/wiki/Fiat_Aviazione
https://en.wikipedia.org/wiki/Aeritalia
https://it.wikipedia.org/wiki/Aeritalia
https://en.wikipedia.org/wiki/Fiat_G.91
https://en.wikipedia.org/wiki/Fiat_G.80
https://en.wikipedia.org/wiki/Aeritalia_F-104S_Starfighter'
 WHERE code = 'FIAT'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1916::smallint, 1969::smallint, 'Turin, Italie', 'Turin, Italy', 'Activité avions apportée à Aeritalia en 1969 ; la branche moteurs, devenue Avio, a poursuivi sa route.', 'Aircraft business transferred to Aeritalia in 1969; the engine business, later Avio, carried on separately.', 'Fiat fabrique des moteurs d''avion à Turin dès 1908. En 1916, le groupe crée une société consacrée aux avions, la Società Italiana Aviazione, rebaptisée Fiat Aviazione en 1918. L''ingénieur Giuseppe Gabrielli, recruté en 1931, dirige son bureau technique et signe ses principaux avions d''après-guerre, dont les noms commencent par la lettre G.

Fiat revient à l''aviation militaire avec des appareils à hélice comme le Fiat G.46, puis fait voler en 1951 le Fiat G.80, premier avion à réaction italien. Le Fiat G.91, avion d''attaque léger apparu en 1956, est déclaré vainqueur d''un concours de l''OTAN en janvier 1958. Il équipe l''Italie, l''Allemagne de l''Ouest, où il est aussi construit sous licence, et le Portugal. En 1961, l''entreprise devient le maître d''œuvre italien du F-104G, conçu par Lockheed. Elle en tire le F-104S Starfighter Italien, dont le prototype vole en décembre 1966 et que l''Italie garde en service jusqu''en 2004.

En 1969, Fiat et le groupe public Finmeccanica fondent Aeritalia, qui reprend les avions de Fiat et ceux d''Aerfer. C''est elle qui construit le G.91Y de série et poursuit la production du F-104S. Aeritalia devient Alenia en 1990. Les moteurs restent chez Fiat jusqu''à la vente de Fiat Avio en 2003 ; General Electric en rachète l''activité aéronautique en 2013.', 'Fiat was building aircraft engines in Turin as early as 1908. In 1916 the group created a company devoted to aeroplanes, Società Italiana Aviazione, renamed Fiat Aviazione in 1918. The engineer Giuseppe Gabrielli, hired in 1931, ran its technical office and designed its main post-war aircraft, whose names begin with the letter G.

Fiat returned to military aviation with propeller aircraft such as the Fiat G.46, then in 1951 flew the Fiat G.80, Italy''s first jet. The Fiat G.91, a light attack aircraft that appeared in 1956, was declared the winner of a NATO competition in January 1958. It served with Italy, West Germany, where it was also built under licence, and Portugal. In 1961 the company became the Italian prime contractor for the Lockheed-designed F-104G. From it came the Italian F-104S Starfighter, whose prototype flew in December 1966 and which Italy kept in service until 2004.

In 1969 Fiat and the state-owned group Finmeccanica founded Aeritalia, which took over the aircraft of both Fiat and Aerfer. It was Aeritalia that built the production G.91Y and continued production of the F-104S. Aeritalia became Alenia in 1990. The engines stayed with Fiat until Fiat Avio was sold in 2003; General Electric bought its aviation business in 2013.', 'https://en.wikipedia.org/wiki/Fiat_Aviazione
https://it.wikipedia.org/wiki/Fiat_Aviazione
https://en.wikipedia.org/wiki/Aeritalia
https://it.wikipedia.org/wiki/Aeritalia
https://en.wikipedia.org/wiki/Fiat_G.91
https://en.wikipedia.org/wiki/Fiat_G.80
https://en.wikipedia.org/wiki/Aeritalia_F-104S_Starfighter');

UPDATE manufacturer SET founded = 1927::smallint,
       ended = 1995::smallint,
       place = 'Córdoba, Argentine',
       place_en = 'Córdoba, Argentina',
       fate = 'Confiée à Lockheed en 1995, renationalisée en 2009 sous le nom de FAdeA, toujours en activité.',
       fate_en = 'Handed to Lockheed in 1995, renationalised in 2009 as FAdeA, which is still active.',
       history = 'La Fábrica Militar de Aviones ouvre à Córdoba le 10 octobre 1927. Cette usine d''État commence par des modèles étrangers sous licence, à partir de l''Avro 504 en 1928, avant de dessiner les siens. Elle change plusieurs fois de nom : Instituto Aerotécnico en 1943, IAME en 1952, DINFIA en 1957, puis de nouveau FMA en 1968. Les préfixes I.Ae. et IA de ses avions viennent de l''Instituto Aerotécnico.

L''après-guerre est sa période la plus ambitieuse. Le bombardier léger I.Ae. 24 Calquin est construit à une centaine d''exemplaires. L''IAe 27 Pulqui I, conçu par l''équipe du Français Émile Dewoitine, vole en août 1947 : c''est le premier avion à réaction d''Amérique latine. L''IAe 33 Pulqui II à aile en flèche, œuvre de l''Allemand Kurt Tank, suit en 1950. Le premier déçoit, le second n''est pas produit en série, faute de moyens, et l''usine se tourne en partie vers l''automobile.

Le FMA IA 58 Pucará, avion d''attaque à deux turbopropulseurs mis en vol en août 1969, est produit en série et combat aux Malouines en 1982. L''avion d''entraînement à réaction FMA IA 63 Pampa vole en 1984. En 1995, l''usine est privatisée et confiée à Lockheed, ce qui met fin à la FMA. L''État la reprend en 2009 et la renomme Fábrica Argentina de Aviones (FAdeA).',
       history_en = 'The Fábrica Militar de Aviones opened in Córdoba on 10 October 1927. This state factory started with foreign types built under licence, beginning with the Avro 504 in 1928, before designing its own. It changed name several times: Instituto Aerotécnico in 1943, IAME in 1952, DINFIA in 1957, then FMA again in 1968. The I.Ae. and IA prefixes of its aircraft come from Instituto Aerotécnico.

The post-war years were its most ambitious. About a hundred I.Ae. 24 Calquin light bombers were built. The IAe 27 Pulqui I, designed by a team under the Frenchman Émile Dewoitine, flew in August 1947 and was the first jet aircraft built in Latin America. The swept-wing IAe 33 Pulqui II, the work of the German Kurt Tank, followed in 1950. The first was a disappointment, the second never reached series production for lack of resources, and the factory turned partly to cars.

The FMA IA 58 Pucará, a twin-turboprop attack aircraft first flown in August 1969, went into series production and fought in the Falklands in 1982. The FMA IA 63 Pampa jet trainer flew in 1984. In 1995 the factory was privatised and handed to Lockheed, which brought the FMA to an end. The state took it back in 2009 and renamed it Fábrica Argentina de Aviones (FAdeA).',
       sources = 'https://en.wikipedia.org/wiki/F%C3%A1brica_Argentina_de_Aviones
https://all-aero.com/2025/01/03/fma-fabrica-militar-de-aviones-aerotecnico-dinfia-lmmasa
https://www.redalyc.org/pdf/2791/279126239007.pdf
https://www.lanacion.com.ar/politica/la-fabrica-militar-de-aviones-de-cordoba-otro-eje-de-los-cruces-entre-el-kirchnerismo-y-el-macrismo-nid25062021/
https://www.argentina.gob.ar/noticias/la-fabrica-argentina-de-aviones-brig-san-martin-cumple-91-anos
https://en.wikipedia.org/wiki/FMA_IA_58_Pucar%C3%A1
https://en.wikipedia.org/wiki/FMA_I.Ae._27_Pulqui_I
https://en.wikipedia.org/wiki/FMA_IA-63_Pampa'
 WHERE code = 'FMA'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1927::smallint, 1995::smallint, 'Córdoba, Argentine', 'Córdoba, Argentina', 'Confiée à Lockheed en 1995, renationalisée en 2009 sous le nom de FAdeA, toujours en activité.', 'Handed to Lockheed in 1995, renationalised in 2009 as FAdeA, which is still active.', 'La Fábrica Militar de Aviones ouvre à Córdoba le 10 octobre 1927. Cette usine d''État commence par des modèles étrangers sous licence, à partir de l''Avro 504 en 1928, avant de dessiner les siens. Elle change plusieurs fois de nom : Instituto Aerotécnico en 1943, IAME en 1952, DINFIA en 1957, puis de nouveau FMA en 1968. Les préfixes I.Ae. et IA de ses avions viennent de l''Instituto Aerotécnico.

L''après-guerre est sa période la plus ambitieuse. Le bombardier léger I.Ae. 24 Calquin est construit à une centaine d''exemplaires. L''IAe 27 Pulqui I, conçu par l''équipe du Français Émile Dewoitine, vole en août 1947 : c''est le premier avion à réaction d''Amérique latine. L''IAe 33 Pulqui II à aile en flèche, œuvre de l''Allemand Kurt Tank, suit en 1950. Le premier déçoit, le second n''est pas produit en série, faute de moyens, et l''usine se tourne en partie vers l''automobile.

Le FMA IA 58 Pucará, avion d''attaque à deux turbopropulseurs mis en vol en août 1969, est produit en série et combat aux Malouines en 1982. L''avion d''entraînement à réaction FMA IA 63 Pampa vole en 1984. En 1995, l''usine est privatisée et confiée à Lockheed, ce qui met fin à la FMA. L''État la reprend en 2009 et la renomme Fábrica Argentina de Aviones (FAdeA).', 'The Fábrica Militar de Aviones opened in Córdoba on 10 October 1927. This state factory started with foreign types built under licence, beginning with the Avro 504 in 1928, before designing its own. It changed name several times: Instituto Aerotécnico in 1943, IAME in 1952, DINFIA in 1957, then FMA again in 1968. The I.Ae. and IA prefixes of its aircraft come from Instituto Aerotécnico.

The post-war years were its most ambitious. About a hundred I.Ae. 24 Calquin light bombers were built. The IAe 27 Pulqui I, designed by a team under the Frenchman Émile Dewoitine, flew in August 1947 and was the first jet aircraft built in Latin America. The swept-wing IAe 33 Pulqui II, the work of the German Kurt Tank, followed in 1950. The first was a disappointment, the second never reached series production for lack of resources, and the factory turned partly to cars.

The FMA IA 58 Pucará, a twin-turboprop attack aircraft first flown in August 1969, went into series production and fought in the Falklands in 1982. The FMA IA 63 Pampa jet trainer flew in 1984. In 1995 the factory was privatised and handed to Lockheed, which brought the FMA to an end. The state took it back in 2009 and renamed it Fábrica Argentina de Aviones (FAdeA).', 'https://en.wikipedia.org/wiki/F%C3%A1brica_Argentina_de_Aviones
https://all-aero.com/2025/01/03/fma-fabrica-militar-de-aviones-aerotecnico-dinfia-lmmasa
https://www.redalyc.org/pdf/2791/279126239007.pdf
https://www.lanacion.com.ar/politica/la-fabrica-militar-de-aviones-de-cordoba-otro-eje-de-los-cruces-entre-el-kirchnerismo-y-el-macrismo-nid25062021/
https://www.argentina.gob.ar/noticias/la-fabrica-argentina-de-aviones-brig-san-martin-cumple-91-anos
https://en.wikipedia.org/wiki/FMA_IA_58_Pucar%C3%A1
https://en.wikipedia.org/wiki/FMA_I.Ae._27_Pulqui_I
https://en.wikipedia.org/wiki/FMA_IA-63_Pampa');

UPDATE manufacturer SET founded = 1925::smallint,
       ended = 2003::smallint,
       place = 'Hagerstown (Maryland), États-Unis',
       place_en = 'Hagerstown, Maryland, United States',
       fate = 'Arrête ses avions militaires en 1987 ; les derniers actifs du nom sont repris par M7 Aerospace en 2003.',
       fate_en = 'Stopped building military aircraft in 1987; the last assets under the name went to M7 Aerospace in 2003.',
       history = 'Sherman Fairchild fabrique des appareils de photographie aérienne. Faute d''avion adapté à la prise de vue, il crée au milieu des années 1920 sa propre société aéronautique, d''abord établie à Farmingdale, près de New York, puis installée à Hagerstown, dans le Maryland, en 1931.

Fairchild trouve sa place dans le transport militaire. Le Fairchild C-82 Packet, à double poutre et large porte arrière, est conçu dès l''origine pour le fret. Il conduit au C-119 Flying Boxcar, produit à plus de 1 100 exemplaires et transformé plus tard en avion d''appui armé, l''AC-119, pour le Vietnam. Le C-123 Provider vient au contraire d''un dessin de Chase Aircraft, dont Fairchild reprend la production. Devenue Fairchild Hiller en 1964, l''entreprise achète Republic Aviation l''année suivante. De cette union naît l''A-10 Thunderbolt II, avion d''attaque au sol construit autour d''un canon de forte puissance : 716 exemplaires sont produits jusqu''en 1984.

L''avion d''entraînement Fairchild T-46, qui vole en 1985, devait prendre la suite. Son annulation, en mars 1987, entraîne la fermeture de l''usine de Farmingdale et met fin à l''activité militaire. Le nom subsiste dans l''aviation régionale, sous la forme Fairchild Dornier à partir de 1996, jusqu''au rachat des actifs par M7 Aerospace en 2003.',
       history_en = 'Sherman Fairchild made aerial cameras. Finding no aircraft suited to photography, he set up his own aviation company in the mid-1920s, first at Farmingdale, near New York, then at Hagerstown, Maryland, from 1931.

Fairchild found its place in military transport. The Fairchild C-82 Packet, with twin booms and a wide rear door, was designed for cargo from the outset. It led to the C-119 Flying Boxcar, of which more than 1,100 were built and some later converted into the AC-119 gunship for Vietnam. The C-123 Provider, by contrast, was a Chase Aircraft design whose production Fairchild took over. Renamed Fairchild Hiller in 1964, the company bought Republic Aviation the following year. That union produced the A-10 Thunderbolt II, a ground-attack aircraft built around a very powerful gun: 716 were made up to 1984.

The Fairchild T-46 trainer, first flown in 1985, was meant to follow. Its cancellation in March 1987 led to the closure of the Farmingdale plant and ended the company''s military aircraft work. The name survived in regional aviation, as Fairchild Dornier from 1996, until M7 Aerospace bought the assets in 2003.',
       sources = 'https://en.wikipedia.org/wiki/Fairchild_Aircraft
https://centennialofflight.net/essay/Aerospace/Fairchild/Aero25.htm
https://en.wikipedia.org/wiki/Fairchild_T-46
https://en.wikipedia.org/wiki/Fairchild_Republic_A-10_Thunderbolt_II
https://en.wikipedia.org/wiki/Fairchild_Dornier'
 WHERE code = 'FRC'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1925::smallint, 2003::smallint, 'Hagerstown (Maryland), États-Unis', 'Hagerstown, Maryland, United States', 'Arrête ses avions militaires en 1987 ; les derniers actifs du nom sont repris par M7 Aerospace en 2003.', 'Stopped building military aircraft in 1987; the last assets under the name went to M7 Aerospace in 2003.', 'Sherman Fairchild fabrique des appareils de photographie aérienne. Faute d''avion adapté à la prise de vue, il crée au milieu des années 1920 sa propre société aéronautique, d''abord établie à Farmingdale, près de New York, puis installée à Hagerstown, dans le Maryland, en 1931.

Fairchild trouve sa place dans le transport militaire. Le Fairchild C-82 Packet, à double poutre et large porte arrière, est conçu dès l''origine pour le fret. Il conduit au C-119 Flying Boxcar, produit à plus de 1 100 exemplaires et transformé plus tard en avion d''appui armé, l''AC-119, pour le Vietnam. Le C-123 Provider vient au contraire d''un dessin de Chase Aircraft, dont Fairchild reprend la production. Devenue Fairchild Hiller en 1964, l''entreprise achète Republic Aviation l''année suivante. De cette union naît l''A-10 Thunderbolt II, avion d''attaque au sol construit autour d''un canon de forte puissance : 716 exemplaires sont produits jusqu''en 1984.

L''avion d''entraînement Fairchild T-46, qui vole en 1985, devait prendre la suite. Son annulation, en mars 1987, entraîne la fermeture de l''usine de Farmingdale et met fin à l''activité militaire. Le nom subsiste dans l''aviation régionale, sous la forme Fairchild Dornier à partir de 1996, jusqu''au rachat des actifs par M7 Aerospace en 2003.', 'Sherman Fairchild made aerial cameras. Finding no aircraft suited to photography, he set up his own aviation company in the mid-1920s, first at Farmingdale, near New York, then at Hagerstown, Maryland, from 1931.

Fairchild found its place in military transport. The Fairchild C-82 Packet, with twin booms and a wide rear door, was designed for cargo from the outset. It led to the C-119 Flying Boxcar, of which more than 1,100 were built and some later converted into the AC-119 gunship for Vietnam. The C-123 Provider, by contrast, was a Chase Aircraft design whose production Fairchild took over. Renamed Fairchild Hiller in 1964, the company bought Republic Aviation the following year. That union produced the A-10 Thunderbolt II, a ground-attack aircraft built around a very powerful gun: 716 were made up to 1984.

The Fairchild T-46 trainer, first flown in 1985, was meant to follow. Its cancellation in March 1987 led to the closure of the Farmingdale plant and ended the company''s military aircraft work. The name survived in regional aviation, as Fairchild Dornier from 1996, until M7 Aerospace bought the assets in 2003.', 'https://en.wikipedia.org/wiki/Fairchild_Aircraft
https://centennialofflight.net/essay/Aerospace/Fairchild/Aero25.htm
https://en.wikipedia.org/wiki/Fairchild_T-46
https://en.wikipedia.org/wiki/Fairchild_Republic_A-10_Thunderbolt_II
https://en.wikipedia.org/wiki/Fairchild_Dornier');

UPDATE manufacturer SET founded = 1953::smallint,
       ended = 2017::smallint,
       place = 'Tokyo, Japon',
       place_en = 'Tokyo, Japan',
       fate = 'Rebaptisée Subaru Corporation le 1er avril 2017 ; sa branche aéronautique reste en activité.',
       fate_en = 'Renamed Subaru Corporation on 1 April 2017; its aerospace division remains active.',
       history = 'Fuji Heavy Industries est l''héritière de Nakajima, l''un des grands avionneurs japonais de la Seconde Guerre mondiale, issu d''un laboratoire fondé en 1917 par Chikuhei Nakajima. Rebaptisée Fuji Sangyo en 1945 et privée d''aviation, l''entreprise est divisée en douze sociétés en 1950. Cinq d''entre elles créent Fuji Heavy Industries en juillet 1953. Le grand public la connaît surtout pour ses automobiles Subaru, lancées en 1958.

Elle revient à l''aviation en construisant sous licence 176 avions d''entraînement Beechcraft T-34 Mentor. Elle en tire un appareil de liaison à quatre places, le Fuji LM-1 Nikko, en 1955. Le Fuji T-1, qui vole en janvier 1958, est le premier avion à réaction conçu au Japon depuis la guerre. Il n''est construit qu''à 66 exemplaires, mais sert jusqu''en 2006.

L''entreprise reste ensuite fidèle à l''avion d''école à hélice : le Fuji T-3, le Fuji T-5 de la marine et le Fuji T-7 descendent tous du Mentor. Elle construit aussi des hélicoptères sous licence et, depuis 1970, des appareils sans pilote, dont le Fuji TACOM. Elle fournit enfin des éléments de voilure à Boeing et aux avions Kawasaki P-1 et C-2. Le 1er avril 2017, elle prend le nom de sa marque la plus connue et devient Subaru Corporation.',
       history_en = 'Fuji Heavy Industries was the heir to Nakajima, one of Japan''s main aircraft makers of the Second World War, which grew out of a laboratory founded in 1917 by Chikuhei Nakajima. Renamed Fuji Sangyo in 1945 and barred from aviation, the company was split into twelve firms in 1950. Five of them set up Fuji Heavy Industries in July 1953. The general public knows it mainly for its Subaru cars, launched in 1958.

It returned to aviation by building 176 Beechcraft T-34 Mentor trainers under licence. From the Mentor it derived a four-seat liaison aircraft, the Fuji LM-1 Nikko, in 1955. The Fuji T-1, which flew in January 1958, was the first jet designed in Japan since the war. Only 66 were built, but it served until 2006.

The company then stayed with propeller-driven trainers: the Fuji T-3, the navy''s Fuji T-5 and the Fuji T-7 all descend from the Mentor. It also built helicopters under licence and, from 1970, unmanned aircraft, including the Fuji TACOM. It supplies wing structures to Boeing and for the Kawasaki P-1 and C-2 as well. On 1 April 2017 it took the name of its best-known brand and became Subaru Corporation.',
       sources = 'https://en.wikipedia.org/wiki/Subaru_Corporation
https://media.subaru.com/pressrelease/947/1/fuji-heavy-industries-ltd-change-company-name-subaru
https://subaru.co.jp/en/outline/about/aerospace
https://en.wikipedia.org/wiki/Fuji_T-1
https://en.wikipedia.org/wiki/Fuji_LM-1_Nikko
https://en.wikipedia.org/wiki/Fuji_T-5
https://en.wikipedia.org/wiki/Fuji_T-7'
 WHERE code = 'FUJ'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1953::smallint, 2017::smallint, 'Tokyo, Japon', 'Tokyo, Japan', 'Rebaptisée Subaru Corporation le 1er avril 2017 ; sa branche aéronautique reste en activité.', 'Renamed Subaru Corporation on 1 April 2017; its aerospace division remains active.', 'Fuji Heavy Industries est l''héritière de Nakajima, l''un des grands avionneurs japonais de la Seconde Guerre mondiale, issu d''un laboratoire fondé en 1917 par Chikuhei Nakajima. Rebaptisée Fuji Sangyo en 1945 et privée d''aviation, l''entreprise est divisée en douze sociétés en 1950. Cinq d''entre elles créent Fuji Heavy Industries en juillet 1953. Le grand public la connaît surtout pour ses automobiles Subaru, lancées en 1958.

Elle revient à l''aviation en construisant sous licence 176 avions d''entraînement Beechcraft T-34 Mentor. Elle en tire un appareil de liaison à quatre places, le Fuji LM-1 Nikko, en 1955. Le Fuji T-1, qui vole en janvier 1958, est le premier avion à réaction conçu au Japon depuis la guerre. Il n''est construit qu''à 66 exemplaires, mais sert jusqu''en 2006.

L''entreprise reste ensuite fidèle à l''avion d''école à hélice : le Fuji T-3, le Fuji T-5 de la marine et le Fuji T-7 descendent tous du Mentor. Elle construit aussi des hélicoptères sous licence et, depuis 1970, des appareils sans pilote, dont le Fuji TACOM. Elle fournit enfin des éléments de voilure à Boeing et aux avions Kawasaki P-1 et C-2. Le 1er avril 2017, elle prend le nom de sa marque la plus connue et devient Subaru Corporation.', 'Fuji Heavy Industries was the heir to Nakajima, one of Japan''s main aircraft makers of the Second World War, which grew out of a laboratory founded in 1917 by Chikuhei Nakajima. Renamed Fuji Sangyo in 1945 and barred from aviation, the company was split into twelve firms in 1950. Five of them set up Fuji Heavy Industries in July 1953. The general public knows it mainly for its Subaru cars, launched in 1958.

It returned to aviation by building 176 Beechcraft T-34 Mentor trainers under licence. From the Mentor it derived a four-seat liaison aircraft, the Fuji LM-1 Nikko, in 1955. The Fuji T-1, which flew in January 1958, was the first jet designed in Japan since the war. Only 66 were built, but it served until 2006.

The company then stayed with propeller-driven trainers: the Fuji T-3, the navy''s Fuji T-5 and the Fuji T-7 all descend from the Mentor. It also built helicopters under licence and, from 1970, unmanned aircraft, including the Fuji TACOM. It supplies wing structures to Boeing and for the Kawasaki P-1 and C-2 as well. On 1 April 2017 it took the name of its best-known brand and became Subaru Corporation.', 'https://en.wikipedia.org/wiki/Subaru_Corporation
https://media.subaru.com/pressrelease/947/1/fuji-heavy-industries-ltd-change-company-name-subaru
https://subaru.co.jp/en/outline/about/aerospace
https://en.wikipedia.org/wiki/Fuji_T-1
https://en.wikipedia.org/wiki/Fuji_LM-1_Nikko
https://en.wikipedia.org/wiki/Fuji_T-5
https://en.wikipedia.org/wiki/Fuji_T-7');

UPDATE manufacturer SET founded = 1955::smallint,
       ended = NULL::smallint,
       place = 'San Diego (Californie), États-Unis',
       place_en = 'San Diego, California, United States',
       fate = 'Toujours en activité, entreprise privée de la famille Blue ; ses drones sont produits par sa société sœur GA-ASI.',
       fate_en = 'Still in business and privately owned by the Blue family; its drones are built by its affiliate GA-ASI.',
       history = 'General Atomics naît en juillet 1955 à San Diego comme division de General Dynamics consacrée aux usages pacifiques de l''atome. Vendue à Gulf Oil en 1967, elle passe à Chevron en 1984, puis aux frères Neal et Linden Blue en 1986.

En 1990, elle rachète les actifs de Leading Systems, la société en faillite de l''ingénieur Abraham Karem, et embauche une partie de son équipe. Au début des années 1990, elle confie ses drones à une société spécialisée, General Atomics Aeronautical Systems (GA-ASI), établie à Poway, près de San Diego. Le MQ-1 Predator, dérivé du Gnat 750 de Karem, vole en juillet 1994 et surveille la Bosnie dès 1995. Équipé de missiles Hellfire, il effectue en octobre 2001, en Afghanistan, un tir considéré comme le premier emploi opérationnel réussi d''une arme guidée de précision depuis un drone.

Le MQ-9 Reaper, plus grand, vole en 2001 et entre en opérations en 2007 ; plusieurs armées européennes l''achètent, dont celles du Royaume-Uni, de l''Italie et de la France. L''armée de Terre américaine reçoit de son côté le MQ-1C Gray Eagle. L''entreprise passe aussi au réacteur avec le MQ-20 Avenger, en 2009. En août 2025, elle fait voler le General Atomics YFQ-42A Dark Merlin, l''un des deux prototypes de drones de combat évalués par l''US Air Force pour accompagner ses chasseurs.',
       history_en = 'General Atomics began in San Diego in July 1955 as a division of General Dynamics devoted to the peaceful uses of atomic energy. It was sold to Gulf Oil in 1967, passed to Chevron in 1984 and was bought by the brothers Neal and Linden Blue in 1986.

In 1990 it bought the assets of Leading Systems, the bankrupt company of the engineer Abraham Karem, and hired part of his team. In the early 1990s it placed its drones in a specialised company, General Atomics Aeronautical Systems (GA-ASI), based in Poway, near San Diego. The MQ-1 Predator, derived from Karem''s Gnat 750, flew in July 1994 and was watching over Bosnia by 1995. Armed with Hellfire missiles, it made a strike in Afghanistan in October 2001 that is considered the first successful operational use of a precision-guided weapon from a drone.

The larger MQ-9 Reaper flew in 2001 and entered operations in 2007. Several European forces bought it, including those of the United Kingdom, Italy and France. The US Army, for its part, received the MQ-1C Gray Eagle. The company also moved to jet power with the MQ-20 Avenger in 2009. In August 2025 it flew the General Atomics YFQ-42A Dark Merlin, one of two combat drone prototypes that the US Air Force is evaluating to accompany its fighters.',
       sources = 'https://en.wikipedia.org/wiki/General_Atomics
https://www.ga.com/about/history
http://www.fundinguniverse.com/company-histories/general-atomics-history/
https://sandiegoairandspace.org/hall-of-fame/honoree/general-atomics-aeronautical-systems-inc
https://en.wikipedia.org/wiki/General_Atomics_Aeronautical_Systems
https://en.wikipedia.org/wiki/Abraham_Karem
https://airandspace.si.edu/collection-objects/x/nasm_A20040180000
https://en.wikipedia.org/wiki/General_Atomics_MQ-1_Predator
https://en.wikipedia.org/wiki/General_Atomics_MQ-9_Reaper
https://www.flightglobal.com/military-uavs/general-atomics-yfq-42a-logs-first-flight-in-collaborative-combat-aircraft-effort/164287.article'
 WHERE code = 'GA'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1955::smallint, NULL::smallint, 'San Diego (Californie), États-Unis', 'San Diego, California, United States', 'Toujours en activité, entreprise privée de la famille Blue ; ses drones sont produits par sa société sœur GA-ASI.', 'Still in business and privately owned by the Blue family; its drones are built by its affiliate GA-ASI.', 'General Atomics naît en juillet 1955 à San Diego comme division de General Dynamics consacrée aux usages pacifiques de l''atome. Vendue à Gulf Oil en 1967, elle passe à Chevron en 1984, puis aux frères Neal et Linden Blue en 1986.

En 1990, elle rachète les actifs de Leading Systems, la société en faillite de l''ingénieur Abraham Karem, et embauche une partie de son équipe. Au début des années 1990, elle confie ses drones à une société spécialisée, General Atomics Aeronautical Systems (GA-ASI), établie à Poway, près de San Diego. Le MQ-1 Predator, dérivé du Gnat 750 de Karem, vole en juillet 1994 et surveille la Bosnie dès 1995. Équipé de missiles Hellfire, il effectue en octobre 2001, en Afghanistan, un tir considéré comme le premier emploi opérationnel réussi d''une arme guidée de précision depuis un drone.

Le MQ-9 Reaper, plus grand, vole en 2001 et entre en opérations en 2007 ; plusieurs armées européennes l''achètent, dont celles du Royaume-Uni, de l''Italie et de la France. L''armée de Terre américaine reçoit de son côté le MQ-1C Gray Eagle. L''entreprise passe aussi au réacteur avec le MQ-20 Avenger, en 2009. En août 2025, elle fait voler le General Atomics YFQ-42A Dark Merlin, l''un des deux prototypes de drones de combat évalués par l''US Air Force pour accompagner ses chasseurs.', 'General Atomics began in San Diego in July 1955 as a division of General Dynamics devoted to the peaceful uses of atomic energy. It was sold to Gulf Oil in 1967, passed to Chevron in 1984 and was bought by the brothers Neal and Linden Blue in 1986.

In 1990 it bought the assets of Leading Systems, the bankrupt company of the engineer Abraham Karem, and hired part of his team. In the early 1990s it placed its drones in a specialised company, General Atomics Aeronautical Systems (GA-ASI), based in Poway, near San Diego. The MQ-1 Predator, derived from Karem''s Gnat 750, flew in July 1994 and was watching over Bosnia by 1995. Armed with Hellfire missiles, it made a strike in Afghanistan in October 2001 that is considered the first successful operational use of a precision-guided weapon from a drone.

The larger MQ-9 Reaper flew in 2001 and entered operations in 2007. Several European forces bought it, including those of the United Kingdom, Italy and France. The US Army, for its part, received the MQ-1C Gray Eagle. The company also moved to jet power with the MQ-20 Avenger in 2009. In August 2025 it flew the General Atomics YFQ-42A Dark Merlin, one of two combat drone prototypes that the US Air Force is evaluating to accompany its fighters.', 'https://en.wikipedia.org/wiki/General_Atomics
https://www.ga.com/about/history
http://www.fundinguniverse.com/company-histories/general-atomics-history/
https://sandiegoairandspace.org/hall-of-fame/honoree/general-atomics-aeronautical-systems-inc
https://en.wikipedia.org/wiki/General_Atomics_Aeronautical_Systems
https://en.wikipedia.org/wiki/Abraham_Karem
https://airandspace.si.edu/collection-objects/x/nasm_A20040180000
https://en.wikipedia.org/wiki/General_Atomics_MQ-1_Predator
https://en.wikipedia.org/wiki/General_Atomics_MQ-9_Reaper
https://www.flightglobal.com/military-uavs/general-atomics-yfq-42a-logs-first-flight-in-collaborative-combat-aircraft-effort/164287.article');

UPDATE manufacturer SET founded = 1952::smallint,
       ended = NULL::smallint,
       place = 'Reston (Virginie), États-Unis',
       place_en = 'Reston, Virginia, United States',
       fate = 'Toujours en activité dans la défense et les jets d''affaires ; avions de combat vendus à Lockheed en 1993.',
       fate_en = 'Still active in defence and business jets; its combat aircraft business was sold to Lockheed in 1993.',
       history = 'General Dynamics vient de la construction navale. En février 1952, Electric Boat, fabricant de sous-marins depuis 1899, se réorganise en société mère et prend ce nom, plus conforme à ses activités élargies : elle possède déjà l''avionneur canadien Canadair. Le rachat de Convair, conclu en 1954, lui ouvre les contrats de l''aviation militaire américaine. Les appareils de cette division gardent le nom de Convair.

En 1965, le groupe concentre la construction d''avions complets à Fort Worth, au Texas. Deux programmes y dominent. Le F-111 Aardvark, qui vole en décembre 1964, est le premier avion de série à géométrie variable, c''est-à-dire dont la flèche des ailes se règle en vol ; 563 exemplaires sont construits, mais la marine abandonne sa version, le F-111B, en 1968. Le F-16 Fighting Falcon, qui vole en 1974, est retenu par l''armée de l''Air en janvier 1975, puis par la Belgique, le Danemark, les Pays-Bas et la Norvège. Ses commandes de vol électriques en font un chasseur de série novateur.

Le 1er mars 1993, General Dynamics vend sa division de Fort Worth, et le F-16 avec elle, à Lockheed pour 1,5 milliard de dollars. Le groupe fabrique aujourd''hui des sous-marins, des navires, des chars Abrams et, depuis l''achat de Gulfstream en 1999, des avions d''affaires.',
       history_en = 'General Dynamics came out of shipbuilding. In February 1952 Electric Boat, a submarine maker since 1899, reorganised itself as a parent company and took this name to reflect a wider business: it already owned the Canadian aircraft builder Canadair. The purchase of Convair, completed in 1954, opened the door to American military aircraft contracts. Aircraft from that division kept the Convair name.

In 1965 the group decided to build all its complete aircraft at Fort Worth, Texas. Two programmes dominated there. The F-111 Aardvark, first flown in December 1964, was the first production aircraft with variable-sweep wings, whose angle can be changed in flight; 563 were built, but the Navy dropped its version, the F-111B, in 1968. The F-16 Fighting Falcon, first flown in 1974, was chosen by the U.S. Air Force in January 1975, then by Belgium, Denmark, the Netherlands and Norway. Its electronic flight controls, known as fly-by-wire, were new on a production fighter.

On 1 March 1993 General Dynamics sold its Fort Worth division, and the F-16 with it, to Lockheed for 1.5 billion dollars. Today the group builds submarines, ships, Abrams tanks and, since buying Gulfstream in 1999, business jets.',
       sources = 'https://en.wikipedia.org/wiki/General_Dynamics
http://www.fundinguniverse.com/company-histories/general-dynamics-corporation-history/
https://www.gd.com/about-gd/our-history
https://www.airandspaceforces.com/this-day-in-airpower/march-01-1993
https://centennialofflight.net/essay/Aerospace/convair/Aero36.htm
https://en.wikipedia.org/wiki/General_Dynamics_F-111_Aardvark
https://en.wikipedia.org/wiki/General_Dynamics_F-16_Fighting_Falcon'
 WHERE code = 'GD'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1952::smallint, NULL::smallint, 'Reston (Virginie), États-Unis', 'Reston, Virginia, United States', 'Toujours en activité dans la défense et les jets d''affaires ; avions de combat vendus à Lockheed en 1993.', 'Still active in defence and business jets; its combat aircraft business was sold to Lockheed in 1993.', 'General Dynamics vient de la construction navale. En février 1952, Electric Boat, fabricant de sous-marins depuis 1899, se réorganise en société mère et prend ce nom, plus conforme à ses activités élargies : elle possède déjà l''avionneur canadien Canadair. Le rachat de Convair, conclu en 1954, lui ouvre les contrats de l''aviation militaire américaine. Les appareils de cette division gardent le nom de Convair.

En 1965, le groupe concentre la construction d''avions complets à Fort Worth, au Texas. Deux programmes y dominent. Le F-111 Aardvark, qui vole en décembre 1964, est le premier avion de série à géométrie variable, c''est-à-dire dont la flèche des ailes se règle en vol ; 563 exemplaires sont construits, mais la marine abandonne sa version, le F-111B, en 1968. Le F-16 Fighting Falcon, qui vole en 1974, est retenu par l''armée de l''Air en janvier 1975, puis par la Belgique, le Danemark, les Pays-Bas et la Norvège. Ses commandes de vol électriques en font un chasseur de série novateur.

Le 1er mars 1993, General Dynamics vend sa division de Fort Worth, et le F-16 avec elle, à Lockheed pour 1,5 milliard de dollars. Le groupe fabrique aujourd''hui des sous-marins, des navires, des chars Abrams et, depuis l''achat de Gulfstream en 1999, des avions d''affaires.', 'General Dynamics came out of shipbuilding. In February 1952 Electric Boat, a submarine maker since 1899, reorganised itself as a parent company and took this name to reflect a wider business: it already owned the Canadian aircraft builder Canadair. The purchase of Convair, completed in 1954, opened the door to American military aircraft contracts. Aircraft from that division kept the Convair name.

In 1965 the group decided to build all its complete aircraft at Fort Worth, Texas. Two programmes dominated there. The F-111 Aardvark, first flown in December 1964, was the first production aircraft with variable-sweep wings, whose angle can be changed in flight; 563 were built, but the Navy dropped its version, the F-111B, in 1968. The F-16 Fighting Falcon, first flown in 1974, was chosen by the U.S. Air Force in January 1975, then by Belgium, Denmark, the Netherlands and Norway. Its electronic flight controls, known as fly-by-wire, were new on a production fighter.

On 1 March 1993 General Dynamics sold its Fort Worth division, and the F-16 with it, to Lockheed for 1.5 billion dollars. Today the group builds submarines, ships, Abrams tanks and, since buying Gulfstream in 1999, business jets.', 'https://en.wikipedia.org/wiki/General_Dynamics
http://www.fundinguniverse.com/company-histories/general-dynamics-corporation-history/
https://www.gd.com/about-gd/our-history
https://www.airandspaceforces.com/this-day-in-airpower/march-01-1993
https://centennialofflight.net/essay/Aerospace/convair/Aero36.htm
https://en.wikipedia.org/wiki/General_Dynamics_F-111_Aardvark
https://en.wikipedia.org/wiki/General_Dynamics_F-16_Fighting_Falcon');

UPDATE manufacturer SET founded = 1929::smallint,
       ended = 1994::smallint,
       place = 'Bethpage (New York), États-Unis',
       place_en = 'Bethpage, New York, United States',
       fate = 'Rachetée en avril 1994 par Northrop, qui devient Northrop Grumman.',
       fate_en = 'Bought in April 1994 by Northrop, which became Northrop Grumman.',
       history = 'Leroy Grumman et d''anciens collègues de l''avionneur Loening enregistrent leur société en décembre 1929 et ouvrent en janvier 1930 un atelier à Baldwin, sur Long Island. Dès le début des années 1930, elle livre un chasseur à l''US Navy, qui restera son grand client. Installée ensuite à Bethpage, elle construit pendant la guerre les chasseurs Wildcat et Hellcat et l''avion torpilleur Avenger.

Après 1945, Grumman équipe les porte-avions américains dans presque tous les rôles. Le F9F Panther combat en Corée, où il affronte en novembre 1950 un avion à réaction adverse. Le S-2 Tracker chasse les sous-marins, l''A-6 Intruder assure l''attaque et l''E-2 Hawkeye la surveillance radar. L''entreprise construit aussi le module lunaire du programme Apollo, commandé en 1962.

Choisi en 1969, le F-14 Tomcat, à ailes à géométrie variable, vole en décembre 1970. Son contrat fait perdre à Grumman environ un million de dollars par avion, jusqu''à ce que le département de la Défense accepte de couvrir les pertes. Fragilisée à partir des années 1980, l''entreprise est achetée en avril 1994 par Northrop pour 2,1 milliards de dollars, contre une offre de Martin Marietta. Presque tous les sites de Long Island ferment ensuite ; la Navy retire ses derniers F-14 en 2006.',
       history_en = 'Leroy Grumman and former colleagues from the aircraft maker Loening registered their company in December 1929 and opened a workshop in Baldwin, Long Island, in January 1930. By the early 1930s it was supplying a fighter to the US Navy, which would remain its main customer. Later based in Bethpage, it built the Wildcat and Hellcat fighters and the Avenger torpedo bomber during the war.

After 1945 Grumman equipped American carriers for almost every role. The F9F Panther fought in Korea, where it met an enemy jet in November 1950. The S-2 Tracker hunted submarines, the A-6 Intruder handled attack and the E-2 Hawkeye radar surveillance. The company also built the Apollo programme''s Lunar Module, ordered in 1962.

Selected in 1969, the variable-sweep F-14 Tomcat flew in December 1970. Its contract cost Grumman about a million dollars per aircraft until the Defense Department agreed to cover the losses. Weakened from the 1980s on, the company was bought by Northrop in April 1994 for $2.1 billion, against a rival bid from Martin Marietta. Almost all the Long Island sites then closed; the Navy retired its last F-14s in 2006.',
       sources = 'https://en.wikipedia.org/wiki/Grumman
https://centennialofflight.net/essay/Aerospace/Grumman-II/Aero39.htm
https://www.encyclopedia.com/books/politics-and-business-magazines/grumman-corporation-0
https://www.fundinguniverse.com/company-histories/grumman-corporation-history/
https://en.wikipedia.org/wiki/Grumman_F-14_Tomcat
https://en.wikipedia.org/wiki/Bethpage,_New_York'
 WHERE code = 'GRU'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1929::smallint, 1994::smallint, 'Bethpage (New York), États-Unis', 'Bethpage, New York, United States', 'Rachetée en avril 1994 par Northrop, qui devient Northrop Grumman.', 'Bought in April 1994 by Northrop, which became Northrop Grumman.', 'Leroy Grumman et d''anciens collègues de l''avionneur Loening enregistrent leur société en décembre 1929 et ouvrent en janvier 1930 un atelier à Baldwin, sur Long Island. Dès le début des années 1930, elle livre un chasseur à l''US Navy, qui restera son grand client. Installée ensuite à Bethpage, elle construit pendant la guerre les chasseurs Wildcat et Hellcat et l''avion torpilleur Avenger.

Après 1945, Grumman équipe les porte-avions américains dans presque tous les rôles. Le F9F Panther combat en Corée, où il affronte en novembre 1950 un avion à réaction adverse. Le S-2 Tracker chasse les sous-marins, l''A-6 Intruder assure l''attaque et l''E-2 Hawkeye la surveillance radar. L''entreprise construit aussi le module lunaire du programme Apollo, commandé en 1962.

Choisi en 1969, le F-14 Tomcat, à ailes à géométrie variable, vole en décembre 1970. Son contrat fait perdre à Grumman environ un million de dollars par avion, jusqu''à ce que le département de la Défense accepte de couvrir les pertes. Fragilisée à partir des années 1980, l''entreprise est achetée en avril 1994 par Northrop pour 2,1 milliards de dollars, contre une offre de Martin Marietta. Presque tous les sites de Long Island ferment ensuite ; la Navy retire ses derniers F-14 en 2006.', 'Leroy Grumman and former colleagues from the aircraft maker Loening registered their company in December 1929 and opened a workshop in Baldwin, Long Island, in January 1930. By the early 1930s it was supplying a fighter to the US Navy, which would remain its main customer. Later based in Bethpage, it built the Wildcat and Hellcat fighters and the Avenger torpedo bomber during the war.

After 1945 Grumman equipped American carriers for almost every role. The F9F Panther fought in Korea, where it met an enemy jet in November 1950. The S-2 Tracker hunted submarines, the A-6 Intruder handled attack and the E-2 Hawkeye radar surveillance. The company also built the Apollo programme''s Lunar Module, ordered in 1962.

Selected in 1969, the variable-sweep F-14 Tomcat flew in December 1970. Its contract cost Grumman about a million dollars per aircraft until the Defense Department agreed to cover the losses. Weakened from the 1980s on, the company was bought by Northrop in April 1994 for $2.1 billion, against a rival bid from Martin Marietta. Almost all the Long Island sites then closed; the Navy retired its last F-14s in 2006.', 'https://en.wikipedia.org/wiki/Grumman
https://centennialofflight.net/essay/Aerospace/Grumman-II/Aero39.htm
https://www.encyclopedia.com/books/politics-and-business-magazines/grumman-corporation-0
https://www.fundinguniverse.com/company-histories/grumman-corporation-history/
https://en.wikipedia.org/wiki/Grumman_F-14_Tomcat
https://en.wikipedia.org/wiki/Bethpage,_New_York');

UPDATE manufacturer SET founded = 1940::smallint,
       ended = NULL::smallint,
       place = 'Bangalore, Inde',
       place_en = 'Bengaluru, India',
       fate = 'Toujours en activité, société cotée détenue à environ 71 % par l''État indien.',
       fate_en = 'Still active, a listed company about 71% owned by the Indian government.',
       history = 'Hindustan Aircraft Limited est fondée à Bangalore en décembre 1940 par l''industriel Walchand Hirachand, avec l''aide du royaume de Mysore. Le gouvernement en prend le contrôle en 1942, et l''usine sert surtout, jusqu''à la fin de la guerre, à réparer les avions alliés. Le nom actuel, Hindustan Aeronautics Limited, date du 1er octobre 1964, lorsque la société est réunie avec le dépôt de fabrication de Kanpur et le groupe chargé de produire le MiG-21 sous licence.

Son premier avion de série de conception propre est un appareil d''entraînement, le HAL HT-2, qui vole en 1951. Vient ensuite le HAL HF-24 Marut, dessiné sous la direction de l''ingénieur allemand Kurt Tank et mis en vol en juin 1961 : c''est le premier avion de combat à réaction développé en Inde. Faute de moteurs assez puissants, il ne dépasse pas Mach 1, et 147 exemplaires seulement sont construits.

L''essentiel de l''activité repose longtemps sur la production sous licence, du MiG-21 au Jaguar et au Su-30MKI, à côté d''avions d''entraînement maison comme le HAL HJT-16 Kiran. Le retour au chasseur national passe par le HAL Tejas Mk1, conçu par l''agence publique ADA et fabriqué par HAL, qui vole en 2001. Sa version améliorée, le HAL Tejas Mk1A, prend l''air en mars 2024.',
       history_en = 'Hindustan Aircraft Limited was founded in Bangalore in December 1940 by the industrialist Walchand Hirachand, with help from the kingdom of Mysore. The government took it over in 1942, and until the end of the war the factory mostly repaired Allied aircraft. The present name, Hindustan Aeronautics Limited, dates from 1 October 1964, when the company was combined with the manufacturing depot at Kanpur and the group set up to build the MiG-21 under licence.

The first aircraft of its own design to reach production was a trainer, the HAL HT-2, which flew in 1951. Next came the HAL HF-24 Marut, designed under the German engineer Kurt Tank and first flown in June 1961. It was the first jet fighter developed in India, but for want of powerful enough engines it never exceeded Mach 1, and only 147 were built.

For decades most of the work was licensed production, from the MiG-21 to the Jaguar and the Su-30MKI, alongside home-grown trainers such as the HAL HJT-16 Kiran. The return to a national fighter came with the HAL Tejas Mk1, designed by the government agency ADA and built by HAL, which flew in 2001. An improved version, the HAL Tejas Mk1A, first flew in March 2024.',
       sources = 'https://en.wikipedia.org/wiki/Hindustan_Aeronautics_Limited
https://en.wikipedia.org/wiki/HAL_HF-24_Marut
https://en.wikipedia.org/wiki/HAL_HT-2
https://en.wikipedia.org/wiki/HAL_Tejas
https://www.omanobserver.om/ampArticle/53162'
 WHERE code = 'HAL'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1940::smallint, NULL::smallint, 'Bangalore, Inde', 'Bengaluru, India', 'Toujours en activité, société cotée détenue à environ 71 % par l''État indien.', 'Still active, a listed company about 71% owned by the Indian government.', 'Hindustan Aircraft Limited est fondée à Bangalore en décembre 1940 par l''industriel Walchand Hirachand, avec l''aide du royaume de Mysore. Le gouvernement en prend le contrôle en 1942, et l''usine sert surtout, jusqu''à la fin de la guerre, à réparer les avions alliés. Le nom actuel, Hindustan Aeronautics Limited, date du 1er octobre 1964, lorsque la société est réunie avec le dépôt de fabrication de Kanpur et le groupe chargé de produire le MiG-21 sous licence.

Son premier avion de série de conception propre est un appareil d''entraînement, le HAL HT-2, qui vole en 1951. Vient ensuite le HAL HF-24 Marut, dessiné sous la direction de l''ingénieur allemand Kurt Tank et mis en vol en juin 1961 : c''est le premier avion de combat à réaction développé en Inde. Faute de moteurs assez puissants, il ne dépasse pas Mach 1, et 147 exemplaires seulement sont construits.

L''essentiel de l''activité repose longtemps sur la production sous licence, du MiG-21 au Jaguar et au Su-30MKI, à côté d''avions d''entraînement maison comme le HAL HJT-16 Kiran. Le retour au chasseur national passe par le HAL Tejas Mk1, conçu par l''agence publique ADA et fabriqué par HAL, qui vole en 2001. Sa version améliorée, le HAL Tejas Mk1A, prend l''air en mars 2024.', 'Hindustan Aircraft Limited was founded in Bangalore in December 1940 by the industrialist Walchand Hirachand, with help from the kingdom of Mysore. The government took it over in 1942, and until the end of the war the factory mostly repaired Allied aircraft. The present name, Hindustan Aeronautics Limited, dates from 1 October 1964, when the company was combined with the manufacturing depot at Kanpur and the group set up to build the MiG-21 under licence.

The first aircraft of its own design to reach production was a trainer, the HAL HT-2, which flew in 1951. Next came the HAL HF-24 Marut, designed under the German engineer Kurt Tank and first flown in June 1961. It was the first jet fighter developed in India, but for want of powerful enough engines it never exceeded Mach 1, and only 147 were built.

For decades most of the work was licensed production, from the MiG-21 to the Jaguar and the Su-30MKI, alongside home-grown trainers such as the HAL HJT-16 Kiran. The return to a national fighter came with the HAL Tejas Mk1, designed by the government agency ADA and built by HAL, which flew in 2001. An improved version, the HAL Tejas Mk1A, first flew in March 2024.', 'https://en.wikipedia.org/wiki/Hindustan_Aeronautics_Limited
https://en.wikipedia.org/wiki/HAL_HF-24_Marut
https://en.wikipedia.org/wiki/HAL_HT-2
https://en.wikipedia.org/wiki/HAL_Tejas
https://www.omanobserver.om/ampArticle/53162');

UPDATE manufacturer SET founded = 1935::smallint,
       ended = 1977::smallint,
       place = 'Kingston upon Thames, Royaume-Uni',
       place_en = 'Kingston upon Thames, United Kingdom',
       fate = 'Activités aéronautiques nationalisées et fondues dans British Aerospace en 1977.',
       fate_en = 'Aviation businesses nationalised and merged into British Aerospace in 1977.',
       history = 'Hawker Siddeley naît en 1935, quand Hawker Aircraft rachète les sociétés de J. D. Siddeley et réunit dans un même groupe Armstrong Whitworth, Avro et Gloster. Hawker descend elle-même de l''atelier fondé en 1920 par Harry Hawker et Thomas Sopwith. Pendant près de trente ans, chaque maison continue de signer ses avions : le Hawker Sea Hawk de 1947 et le Hawker Hunter de 1951 portent donc le nom de Hawker.

Le groupe acquiert Folland en 1959, puis de Havilland et Blackburn en 1960, au moment où l''État réserve ses commandes aux grands ensembles. En 1963, les anciennes marques disparaissent au profit de la seule Hawker Siddeley. Son avion le plus marquant est le Hawker Siddeley Harrier, premier avion de combat à décollage vertical opérationnel. Issu du Hawker P.1127 de 1960, il entre dans la Royal Air Force en avril 1969, puis chez les Marines américains en 1971. Le Hawker Siddeley Nimrod transforme l''avion de ligne Comet en patrouilleur maritime, et le Hawk, avion d''entraînement essayé en 1974, dépassera les mille exemplaires vendus sous ses constructeurs successifs.

Le 29 avril 1977, la loi nationalise les branches avions et missiles, réunies à British Aircraft Corporation et à Scottish Aviation dans British Aerospace. Les autres activités du groupe, dont le matériel ferroviaire, restent privées jusqu''à leur rachat par BTR en 1992.',
       history_en = 'Hawker Siddeley was formed in 1935, when Hawker Aircraft bought J. D. Siddeley''s companies and brought Armstrong Whitworth, Avro and Gloster into one group. Hawker itself descended from the firm set up in 1920 by Harry Hawker and Thomas Sopwith. For nearly thirty years each house went on signing its own aircraft, which is why the Hawker Sea Hawk of 1947 and the Hawker Hunter of 1951 bear the Hawker name.

The group acquired Folland in 1959, then de Havilland and Blackburn in 1960, as the government began reserving contracts for larger organisations. In 1963 the old brands gave way to the single name Hawker Siddeley. Its most significant aircraft was the Hawker Siddeley Harrier, the first operational vertical take-off combat jet. Developed from the Hawker P.1127 of 1960, it joined the Royal Air Force in April 1969 and the US Marine Corps in 1971. The Hawker Siddeley Nimrod turned the Comet airliner into a maritime patrol aircraft, while the Hawk trainer, first flown in 1974, went on to sell more than a thousand under successive manufacturers.

On 29 April 1977 the aircraft and missile divisions were nationalised and joined with the British Aircraft Corporation and Scottish Aviation to form British Aerospace. The group''s other businesses, including railway equipment, stayed private until BTR bought them in 1992.',
       sources = 'https://en.wikipedia.org/wiki/Hawker_Siddeley
https://www.baesystems.com/heritage/page/hawker-siddeley
https://en.wikipedia.org/wiki/Hawker_Aircraft
https://en.wikipedia.org/wiki/Hawker_Siddeley_Harrier
https://en.wikipedia.org/wiki/Hawker_Siddeley_Nimrod
https://en.wikipedia.org/wiki/BAE_Systems_Hawk'
 WHERE code = 'HS'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1935::smallint, 1977::smallint, 'Kingston upon Thames, Royaume-Uni', 'Kingston upon Thames, United Kingdom', 'Activités aéronautiques nationalisées et fondues dans British Aerospace en 1977.', 'Aviation businesses nationalised and merged into British Aerospace in 1977.', 'Hawker Siddeley naît en 1935, quand Hawker Aircraft rachète les sociétés de J. D. Siddeley et réunit dans un même groupe Armstrong Whitworth, Avro et Gloster. Hawker descend elle-même de l''atelier fondé en 1920 par Harry Hawker et Thomas Sopwith. Pendant près de trente ans, chaque maison continue de signer ses avions : le Hawker Sea Hawk de 1947 et le Hawker Hunter de 1951 portent donc le nom de Hawker.

Le groupe acquiert Folland en 1959, puis de Havilland et Blackburn en 1960, au moment où l''État réserve ses commandes aux grands ensembles. En 1963, les anciennes marques disparaissent au profit de la seule Hawker Siddeley. Son avion le plus marquant est le Hawker Siddeley Harrier, premier avion de combat à décollage vertical opérationnel. Issu du Hawker P.1127 de 1960, il entre dans la Royal Air Force en avril 1969, puis chez les Marines américains en 1971. Le Hawker Siddeley Nimrod transforme l''avion de ligne Comet en patrouilleur maritime, et le Hawk, avion d''entraînement essayé en 1974, dépassera les mille exemplaires vendus sous ses constructeurs successifs.

Le 29 avril 1977, la loi nationalise les branches avions et missiles, réunies à British Aircraft Corporation et à Scottish Aviation dans British Aerospace. Les autres activités du groupe, dont le matériel ferroviaire, restent privées jusqu''à leur rachat par BTR en 1992.', 'Hawker Siddeley was formed in 1935, when Hawker Aircraft bought J. D. Siddeley''s companies and brought Armstrong Whitworth, Avro and Gloster into one group. Hawker itself descended from the firm set up in 1920 by Harry Hawker and Thomas Sopwith. For nearly thirty years each house went on signing its own aircraft, which is why the Hawker Sea Hawk of 1947 and the Hawker Hunter of 1951 bear the Hawker name.

The group acquired Folland in 1959, then de Havilland and Blackburn in 1960, as the government began reserving contracts for larger organisations. In 1963 the old brands gave way to the single name Hawker Siddeley. Its most significant aircraft was the Hawker Siddeley Harrier, the first operational vertical take-off combat jet. Developed from the Hawker P.1127 of 1960, it joined the Royal Air Force in April 1969 and the US Marine Corps in 1971. The Hawker Siddeley Nimrod turned the Comet airliner into a maritime patrol aircraft, while the Hawk trainer, first flown in 1974, went on to sell more than a thousand under successive manufacturers.

On 29 April 1977 the aircraft and missile divisions were nationalised and joined with the British Aircraft Corporation and Scottish Aviation to form British Aerospace. The group''s other businesses, including railway equipment, stayed private until BTR bought them in 1992.', 'https://en.wikipedia.org/wiki/Hawker_Siddeley
https://www.baesystems.com/heritage/page/hawker-siddeley
https://en.wikipedia.org/wiki/Hawker_Aircraft
https://en.wikipedia.org/wiki/Hawker_Siddeley_Harrier
https://en.wikipedia.org/wiki/Hawker_Siddeley_Nimrod
https://en.wikipedia.org/wiki/BAE_Systems_Hawk');

UPDATE manufacturer SET founded = 1933::smallint,
       ended = 1964::smallint,
       place = 'Luton, Royaume-Uni',
       place_en = 'Luton, United Kingdom',
       fate = 'Rachetée par British Aircraft Corporation en 1960, devenue sa division de Luton en 1964.',
       fate_en = 'Bought by the British Aircraft Corporation in 1960; became its Luton Division in 1964.',
       history = 'L''entreprise est d''abord celle d''Edgar Percival, qui la crée à Gravesend en 1933 pour construire ses propres avions. Elle s''installe à l''aéroport de Luton en 1936. Le groupe Hunting en prend le contrôle en 1944 et son fondateur vend alors ses dernières parts. Percival devient Hunting Percival en 1954, puis Hunting Aircraft en 1957.

Son domaine militaire est la formation des pilotes. Le Percival Prentice, essayé en 1946, équipe les écoles de la Royal Air Force au sortir de la guerre. Le Percival Provost, plus exigeant, le remplace à partir de 1953 et permet aux élèves de passer directement sur Vampire ; 461 exemplaires sont construits. Doté d''un réacteur, il devient le Jet Provost, qui vole à Luton le 26 juin 1954 et forme des pilotes britanniques jusque dans les années 1990. L''entreprise produit aussi un petit bimoteur de transport et de liaison, le Percival Pembroke, livré à plusieurs armées européennes.

British Aircraft Corporation rachète Hunting Aircraft en 1960, l''année de sa propre création. Le nom survit un temps : le Hunting H.126, avion de recherche qui souffle de l''air sur ses volets pour voler très lentement, décolle en mars 1963. Le site devient la division de Luton de BAC en janvier 1964, puis ferme vers la fin de 1965. Le Jet Provost poursuit sa carrière sous la marque BAC.',
       history_en = 'The company began as Edgar Percival''s own, set up at Gravesend in 1933 to build his own designs. It moved to Luton Airport in 1936. The Hunting group took control in 1944, when the founder sold his remaining stake. The name followed later: Percival became Hunting Percival in 1954, then Hunting Aircraft in 1957.

Its military speciality was pilot training. The Percival Prentice, first flown in 1946, equipped Royal Air Force schools just after the war. The more demanding Percival Provost replaced it from 1953 and allowed students to move straight on to the Vampire; 461 were built. Given a jet engine, it became the Jet Provost, which flew at Luton on 26 June 1954 and trained British pilots into the 1990s. The company also produced a small twin-engined transport and communications aircraft, the Percival Pembroke, delivered to several European forces.

The British Aircraft Corporation bought Hunting Aircraft in 1960, the year BAC itself was created. The name lingered for a while: the Hunting H.126, a research aircraft that blew air over its flaps in order to fly very slowly, took off in March 1963. The site became BAC''s Luton Division in January 1964 and closed around the end of 1965. The Jet Provost carried on under the BAC name.',
       sources = 'https://en.wikipedia.org/wiki/Hunting_Aircraft
https://www.gracesguide.co.uk/Hunting_Aircraft
https://www.baesystems.com/heritage/page/jet-provost
https://www.britishaviation-ptp.com/Companies/B/bac.html
https://en.wikipedia.org/wiki/British_Aircraft_Corporation
https://en.wikipedia.org/wiki/Percival_Prentice
https://en.wikipedia.org/wiki/Percival_Provost
https://en.wikipedia.org/wiki/Percival_Pembroke
https://en.wikipedia.org/wiki/Hunting_H.126'
 WHERE code = 'HUN'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1933::smallint, 1964::smallint, 'Luton, Royaume-Uni', 'Luton, United Kingdom', 'Rachetée par British Aircraft Corporation en 1960, devenue sa division de Luton en 1964.', 'Bought by the British Aircraft Corporation in 1960; became its Luton Division in 1964.', 'L''entreprise est d''abord celle d''Edgar Percival, qui la crée à Gravesend en 1933 pour construire ses propres avions. Elle s''installe à l''aéroport de Luton en 1936. Le groupe Hunting en prend le contrôle en 1944 et son fondateur vend alors ses dernières parts. Percival devient Hunting Percival en 1954, puis Hunting Aircraft en 1957.

Son domaine militaire est la formation des pilotes. Le Percival Prentice, essayé en 1946, équipe les écoles de la Royal Air Force au sortir de la guerre. Le Percival Provost, plus exigeant, le remplace à partir de 1953 et permet aux élèves de passer directement sur Vampire ; 461 exemplaires sont construits. Doté d''un réacteur, il devient le Jet Provost, qui vole à Luton le 26 juin 1954 et forme des pilotes britanniques jusque dans les années 1990. L''entreprise produit aussi un petit bimoteur de transport et de liaison, le Percival Pembroke, livré à plusieurs armées européennes.

British Aircraft Corporation rachète Hunting Aircraft en 1960, l''année de sa propre création. Le nom survit un temps : le Hunting H.126, avion de recherche qui souffle de l''air sur ses volets pour voler très lentement, décolle en mars 1963. Le site devient la division de Luton de BAC en janvier 1964, puis ferme vers la fin de 1965. Le Jet Provost poursuit sa carrière sous la marque BAC.', 'The company began as Edgar Percival''s own, set up at Gravesend in 1933 to build his own designs. It moved to Luton Airport in 1936. The Hunting group took control in 1944, when the founder sold his remaining stake. The name followed later: Percival became Hunting Percival in 1954, then Hunting Aircraft in 1957.

Its military speciality was pilot training. The Percival Prentice, first flown in 1946, equipped Royal Air Force schools just after the war. The more demanding Percival Provost replaced it from 1953 and allowed students to move straight on to the Vampire; 461 were built. Given a jet engine, it became the Jet Provost, which flew at Luton on 26 June 1954 and trained British pilots into the 1990s. The company also produced a small twin-engined transport and communications aircraft, the Percival Pembroke, delivered to several European forces.

The British Aircraft Corporation bought Hunting Aircraft in 1960, the year BAC itself was created. The name lingered for a while: the Hunting H.126, a research aircraft that blew air over its flaps in order to fly very slowly, took off in March 1963. The site became BAC''s Luton Division in January 1964 and closed around the end of 1965. The Jet Provost carried on under the BAC name.', 'https://en.wikipedia.org/wiki/Hunting_Aircraft
https://www.gracesguide.co.uk/Hunting_Aircraft
https://www.baesystems.com/heritage/page/jet-provost
https://www.britishaviation-ptp.com/Companies/B/bac.html
https://en.wikipedia.org/wiki/British_Aircraft_Corporation
https://en.wikipedia.org/wiki/Percival_Prentice
https://en.wikipedia.org/wiki/Percival_Provost
https://en.wikipedia.org/wiki/Percival_Pembroke
https://en.wikipedia.org/wiki/Hunting_H.126');

UPDATE manufacturer SET founded = 1953::smallint,
       ended = NULL::smallint,
       place = 'Lod, Israël',
       place_en = 'Lod, Israel',
       fate = 'Toujours en activité, entreprise publique détenue par l''État d''Israël.',
       fate_en = 'Still active, a company owned by the State of Israel.',
       history = 'L''entreprise naît en 1953 sous le nom de Bedek Aviation Company, un atelier d''environ 70 personnes créé pour entretenir les avions de l''armée israélienne. Son premier président est l''Américain Al Schwimmer, soutenu par Shimon Peres, alors directeur général du ministère de la Défense. En 1959, elle passe à la fabrication avec un avion d''entraînement français, le Fouga Magister. L''IAI Arava, qui vole en 1969, est le premier appareil entièrement conçu par ses équipes.

L''embargo français décrété après la guerre des Six Jours la pousse vers les avions de combat. L''IAI Nesher, dérivé du Mirage 5, entre en service en 1971, puis l''IAI Kfir en 1975. Le programme suivant, l''IAI Lavi, vole en décembre 1986 ; le gouvernement l''abandonne en août 1987, à une voix près, pour des raisons de coût. L''entreprise supprime 5 500 emplois l''année suivante.

Elle se tourne alors vers l''exportation, la modernisation d''avions existants, les radars, les missiles et les satellites. Les drones, commencés dans les années 1970 avec l''IAI Scout, deviennent l''une de ses spécialités : l''IAI Heron vole en 1994. Israel Aircraft Industries prend en novembre 2006 le nom d''Israel Aerospace Industries, qui reflète mieux ces activités.',
       history_en = 'The company began in 1953 as Bedek Aviation Company, a workshop of about 70 people set up to maintain the aircraft of the Israeli military. Its first president was the American Al Schwimmer, backed by Shimon Peres, then director general of the Ministry of Defense. In 1959 it moved into manufacturing with a French trainer, the Fouga Magister. The IAI Arava, which flew in 1969, was the first aircraft designed entirely by its own teams.

The French embargo that followed the Six-Day War pushed it towards combat aircraft. The IAI Nesher, derived from the Mirage 5, entered service in 1971, followed by the IAI Kfir in 1975. The next programme, the IAI Lavi, flew in December 1986, but the government cancelled it on cost grounds in August 1987, by a single vote. The company cut 5,500 jobs the following year.

It then turned to exports, upgrades of existing aircraft, radars, missiles and satellites. Unmanned aircraft, begun in the 1970s with the IAI Scout, became one of its specialities, and the IAI Heron flew in 1994. In November 2006 Israel Aircraft Industries became Israel Aerospace Industries, a name that better matched this range of work.',
       sources = 'https://en.wikipedia.org/wiki/Israel_Aerospace_Industries
https://www.iai.co.il/about/history/
https://www.fundinguniverse.com/company-histories/israel-aircraft-industries-ltd-history/'
 WHERE code = 'IAI'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1953::smallint, NULL::smallint, 'Lod, Israël', 'Lod, Israel', 'Toujours en activité, entreprise publique détenue par l''État d''Israël.', 'Still active, a company owned by the State of Israel.', 'L''entreprise naît en 1953 sous le nom de Bedek Aviation Company, un atelier d''environ 70 personnes créé pour entretenir les avions de l''armée israélienne. Son premier président est l''Américain Al Schwimmer, soutenu par Shimon Peres, alors directeur général du ministère de la Défense. En 1959, elle passe à la fabrication avec un avion d''entraînement français, le Fouga Magister. L''IAI Arava, qui vole en 1969, est le premier appareil entièrement conçu par ses équipes.

L''embargo français décrété après la guerre des Six Jours la pousse vers les avions de combat. L''IAI Nesher, dérivé du Mirage 5, entre en service en 1971, puis l''IAI Kfir en 1975. Le programme suivant, l''IAI Lavi, vole en décembre 1986 ; le gouvernement l''abandonne en août 1987, à une voix près, pour des raisons de coût. L''entreprise supprime 5 500 emplois l''année suivante.

Elle se tourne alors vers l''exportation, la modernisation d''avions existants, les radars, les missiles et les satellites. Les drones, commencés dans les années 1970 avec l''IAI Scout, deviennent l''une de ses spécialités : l''IAI Heron vole en 1994. Israel Aircraft Industries prend en novembre 2006 le nom d''Israel Aerospace Industries, qui reflète mieux ces activités.', 'The company began in 1953 as Bedek Aviation Company, a workshop of about 70 people set up to maintain the aircraft of the Israeli military. Its first president was the American Al Schwimmer, backed by Shimon Peres, then director general of the Ministry of Defense. In 1959 it moved into manufacturing with a French trainer, the Fouga Magister. The IAI Arava, which flew in 1969, was the first aircraft designed entirely by its own teams.

The French embargo that followed the Six-Day War pushed it towards combat aircraft. The IAI Nesher, derived from the Mirage 5, entered service in 1971, followed by the IAI Kfir in 1975. The next programme, the IAI Lavi, flew in December 1986, but the government cancelled it on cost grounds in August 1987, by a single vote. The company cut 5,500 jobs the following year.

It then turned to exports, upgrades of existing aircraft, radars, missiles and satellites. Unmanned aircraft, begun in the 1970s with the IAI Scout, became one of its specialities, and the IAI Heron flew in 1994. In November 2006 Israel Aircraft Industries became Israel Aerospace Industries, a name that better matched this range of work.', 'https://en.wikipedia.org/wiki/Israel_Aerospace_Industries
https://www.iai.co.il/about/history/
https://www.fundinguniverse.com/company-histories/israel-aircraft-industries-ltd-history/');

UPDATE manufacturer SET founded = 1925::smallint,
       ended = NULL::smallint,
       place = 'Ghimbav, près de Brașov, Roumanie',
       place_en = 'Ghimbav, near Brașov, Romania',
       fate = 'Recréée en 1968 après vingt ans d''interruption, elle entretient et modernise surtout des hélicoptères à Ghimbav.',
       fate_en = 'Re-established in 1968 after a twenty-year break, it now mainly overhauls and upgrades helicopters at Ghimbav.',
       history = 'Industria Aeronautică Română est créée à Brașov le 1er novembre 1925 par l''État roumain, les firmes françaises Blériot-SPAD et Lorraine-Dietrich et la société Astra d''Arad. Devenue entièrement publique en 1938, elle construit pendant la guerre le chasseur IAR 80, qui a volé en 1939. Les bombardements de 1944 puis les conditions imposées à la Roumanie mettent fin à la production d''avions : l''usine passe aux tracteurs et devient Uzina Tractorul Brașov en 1948.

L''ingénieur Radu Manicatide maintient pourtant une activité de conception à Brașov. Le biplace d''école IAR-811 vole en 1949 et mène à l''IAR-813, construit à 80 exemplaires, dont 50 pour l''armée de l''air. En 1968, une nouvelle entreprise, ICA, est établie à Ghimbav à partir d''un fabricant de planeurs ; elle reprendra plus tard le nom d''IAR. Elle réalise l''avion d''entraînement IAR-823 et surtout des hélicoptères français sous licence, l''Alouette III et le Puma.

Le sigle IAR désigne aussi des avions produits ailleurs. L''avion d''attaque IAR-93 Vultur, étudié avec la Yougoslavie, et l''avion d''école à réaction IAR-99 Șoim sont sortis de l''usine de Craiova, aujourd''hui Avioane Craiova, une entreprise distincte fondée en 1972. IAR, elle, se consacre à la révision et à la modernisation d''hélicoptères et d''avions légers.',
       history_en = 'Industria Aeronautică Română was created in Brașov on 1 November 1925 by the Romanian state, the French firms Blériot-SPAD and Lorraine-Dietrich, and the Astra works of Arad. Fully state-owned from 1938, it spent the war building the IAR 80 fighter, first flown in 1939. The bombing of 1944 and the terms then imposed on Romania ended aircraft production. The factory switched to tractors and became Uzina Tractorul Brașov in 1948.

The engineer Radu Manicatide nevertheless kept design work alive in Brașov. The two-seat IAR-811 trainer flew in 1949 and led to the IAR-813, of which 80 were built, 50 of them for the air force. In 1968 a new company, ICA, was set up at Ghimbav out of a glider manufacturer, and it later took back the IAR name. It produced the IAR-823 trainer and, above all, French helicopters under licence: the Alouette III and the Puma.

The IAR prefix also covers aircraft built elsewhere. The IAR-93 Vultur attack aircraft, developed with Yugoslavia, and the IAR-99 Șoim jet trainer came from the Craiova plant, now Avioane Craiova, a separate company founded in 1972. IAR itself concentrates on overhauling and upgrading helicopters and light aircraft.',
       sources = 'https://en.wikipedia.org/wiki/Industria_Aeronautic%C4%83_Rom%C3%A2n%C4%83
https://ro.wikipedia.org/wiki/Industria_Aeronautic%C4%83_Rom%C3%A2n%C4%83
https://en.wikipedia.org/wiki/Avioane_Craiova
https://en.wikipedia.org/wiki/IAR-93_Vultur
https://en.wikipedia.org/wiki/IAR_99
https://en.wikipedia.org/wiki/IAR_813
https://en.wikipedia.org/wiki/IAR_823
https://en.wikipedia.org/wiki/IAR_80
https://www.bzi.ro/activitatea-de-conceptie-aeronautica-a-lui-radu-manicatide-769677'
 WHERE code = 'IAR'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1925::smallint, NULL::smallint, 'Ghimbav, près de Brașov, Roumanie', 'Ghimbav, near Brașov, Romania', 'Recréée en 1968 après vingt ans d''interruption, elle entretient et modernise surtout des hélicoptères à Ghimbav.', 'Re-established in 1968 after a twenty-year break, it now mainly overhauls and upgrades helicopters at Ghimbav.', 'Industria Aeronautică Română est créée à Brașov le 1er novembre 1925 par l''État roumain, les firmes françaises Blériot-SPAD et Lorraine-Dietrich et la société Astra d''Arad. Devenue entièrement publique en 1938, elle construit pendant la guerre le chasseur IAR 80, qui a volé en 1939. Les bombardements de 1944 puis les conditions imposées à la Roumanie mettent fin à la production d''avions : l''usine passe aux tracteurs et devient Uzina Tractorul Brașov en 1948.

L''ingénieur Radu Manicatide maintient pourtant une activité de conception à Brașov. Le biplace d''école IAR-811 vole en 1949 et mène à l''IAR-813, construit à 80 exemplaires, dont 50 pour l''armée de l''air. En 1968, une nouvelle entreprise, ICA, est établie à Ghimbav à partir d''un fabricant de planeurs ; elle reprendra plus tard le nom d''IAR. Elle réalise l''avion d''entraînement IAR-823 et surtout des hélicoptères français sous licence, l''Alouette III et le Puma.

Le sigle IAR désigne aussi des avions produits ailleurs. L''avion d''attaque IAR-93 Vultur, étudié avec la Yougoslavie, et l''avion d''école à réaction IAR-99 Șoim sont sortis de l''usine de Craiova, aujourd''hui Avioane Craiova, une entreprise distincte fondée en 1972. IAR, elle, se consacre à la révision et à la modernisation d''hélicoptères et d''avions légers.', 'Industria Aeronautică Română was created in Brașov on 1 November 1925 by the Romanian state, the French firms Blériot-SPAD and Lorraine-Dietrich, and the Astra works of Arad. Fully state-owned from 1938, it spent the war building the IAR 80 fighter, first flown in 1939. The bombing of 1944 and the terms then imposed on Romania ended aircraft production. The factory switched to tractors and became Uzina Tractorul Brașov in 1948.

The engineer Radu Manicatide nevertheless kept design work alive in Brașov. The two-seat IAR-811 trainer flew in 1949 and led to the IAR-813, of which 80 were built, 50 of them for the air force. In 1968 a new company, ICA, was set up at Ghimbav out of a glider manufacturer, and it later took back the IAR name. It produced the IAR-823 trainer and, above all, French helicopters under licence: the Alouette III and the Puma.

The IAR prefix also covers aircraft built elsewhere. The IAR-93 Vultur attack aircraft, developed with Yugoslavia, and the IAR-99 Șoim jet trainer came from the Craiova plant, now Avioane Craiova, a separate company founded in 1972. IAR itself concentrates on overhauling and upgrading helicopters and light aircraft.', 'https://en.wikipedia.org/wiki/Industria_Aeronautic%C4%83_Rom%C3%A2n%C4%83
https://ro.wikipedia.org/wiki/Industria_Aeronautic%C4%83_Rom%C3%A2n%C4%83
https://en.wikipedia.org/wiki/Avioane_Craiova
https://en.wikipedia.org/wiki/IAR-93_Vultur
https://en.wikipedia.org/wiki/IAR_99
https://en.wikipedia.org/wiki/IAR_813
https://en.wikipedia.org/wiki/IAR_823
https://en.wikipedia.org/wiki/IAR_80
https://www.bzi.ro/activitatea-de-conceptie-aeronautica-a-lui-radu-manicatide-769677');

UPDATE manufacturer SET founded = 1933::smallint,
       ended = NULL::smallint,
       place = 'Moscou, Russie',
       place_en = 'Moscow, Russia',
       fate = 'Toujours en activité : l''entreprise dirige la branche transport du groupe public russe OAK.',
       fate_en = 'Still active: the company heads the transport aircraft division of the Russian state-controlled group UAC.',
       history = 'Le bureau d''études voit le jour à Moscou le 13 janvier 1933, par un ordre officiel signé de Piotr Baranov. Installé à l''usine n° 39, Sergueï Iliouchine y dirige d''abord la section des bombardiers à long rayon d''action, qui devient un bureau complet en 1935. Deux de ses avions comptent pendant la guerre : l''Il-2 blindé d''attaque au sol et le bombardier Il-4.

Après 1945, Iliouchine partage son activité entre l''armée et le transport civil. L''Il-28, essayé en 1948, est le premier bombardier à réaction soviétique construit en grande série, avec plus de 6 300 exemplaires en URSS ; la Chine en produit aussi une copie. L''Iliouchine Il-38, dérivé d''un avion de ligne, recherche les sous-marins. L''Iliouchine Il-76, qui vole en 1971 et rejoint l''armée de l''air en 1974, devient le principal avion de transport stratégique soviétique. Sa cellule sert aussi au ravitailleur Iliouchine Il-78 Midas et à l''avion radar Beriev A-50. L''avion d''attaque Iliouchine Il-102, lui, reste expérimental.

Guenrikh Novojilov succède au fondateur en 1970. L''entreprise intègre en 2006 OAK, le groupe public des avionneurs russes, et prend la tête de sa branche transport. L''Il-76, longtemps assemblé à Tachkent, en Ouzbékistan, est désormais produit à Oulianovsk, en Russie, dans une version modernisée.',
       history_en = 'The design bureau came into being in Moscow on 13 January 1933, under an official order signed by Pyotr Baranov. Based at Plant No. 39, Sergey Ilyushin first headed its long-range bomber section, which became a full bureau in 1935. Two of its aircraft mattered during the war: the armoured Il-2 ground-attack aircraft and the Il-4 bomber.

After 1945 Ilyushin divided its work between the armed forces and civil transport. The Il-28, first flown in 1948, was the first Soviet jet bomber to enter large-scale production, with more than 6,300 built in the USSR; China also produced a copy. The Ilyushin Il-38, derived from an airliner, hunts submarines. The Ilyushin Il-76, which flew in 1971 and reached the air force in 1974, became the main Soviet strategic transport. Its airframe is also used for the Ilyushin Il-78 Midas tanker and the Beriev A-50 radar aircraft. The Ilyushin Il-102 attack aircraft, by contrast, remained experimental.

Genrikh Novozhilov succeeded the founder in 1970. In 2006 the company joined United Aircraft Corporation (UAC), the state-controlled group of Russian aircraft makers, and it now heads the group''s transport division. The Il-76, long assembled in Tashkent, Uzbekistan, is now built in modernised form in Ulyanovsk, Russia.',
       sources = 'https://en.wikipedia.org/wiki/Ilyushin
https://nuke.fas.org/guide/russia/industry/ilyushin.htm
https://finance.rambler.ru/business/53003206-oak-obedinyaet-predpriyatiya-diviziona-transportnoy-aviatsii/
https://en.wikipedia.org/wiki/Ilyushin_Il-28
https://en.wikipedia.org/wiki/Ilyushin_Il-38
https://en.wikipedia.org/wiki/Ilyushin_Il-76'
 WHERE code = 'ILY'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1933::smallint, NULL::smallint, 'Moscou, Russie', 'Moscow, Russia', 'Toujours en activité : l''entreprise dirige la branche transport du groupe public russe OAK.', 'Still active: the company heads the transport aircraft division of the Russian state-controlled group UAC.', 'Le bureau d''études voit le jour à Moscou le 13 janvier 1933, par un ordre officiel signé de Piotr Baranov. Installé à l''usine n° 39, Sergueï Iliouchine y dirige d''abord la section des bombardiers à long rayon d''action, qui devient un bureau complet en 1935. Deux de ses avions comptent pendant la guerre : l''Il-2 blindé d''attaque au sol et le bombardier Il-4.

Après 1945, Iliouchine partage son activité entre l''armée et le transport civil. L''Il-28, essayé en 1948, est le premier bombardier à réaction soviétique construit en grande série, avec plus de 6 300 exemplaires en URSS ; la Chine en produit aussi une copie. L''Iliouchine Il-38, dérivé d''un avion de ligne, recherche les sous-marins. L''Iliouchine Il-76, qui vole en 1971 et rejoint l''armée de l''air en 1974, devient le principal avion de transport stratégique soviétique. Sa cellule sert aussi au ravitailleur Iliouchine Il-78 Midas et à l''avion radar Beriev A-50. L''avion d''attaque Iliouchine Il-102, lui, reste expérimental.

Guenrikh Novojilov succède au fondateur en 1970. L''entreprise intègre en 2006 OAK, le groupe public des avionneurs russes, et prend la tête de sa branche transport. L''Il-76, longtemps assemblé à Tachkent, en Ouzbékistan, est désormais produit à Oulianovsk, en Russie, dans une version modernisée.', 'The design bureau came into being in Moscow on 13 January 1933, under an official order signed by Pyotr Baranov. Based at Plant No. 39, Sergey Ilyushin first headed its long-range bomber section, which became a full bureau in 1935. Two of its aircraft mattered during the war: the armoured Il-2 ground-attack aircraft and the Il-4 bomber.

After 1945 Ilyushin divided its work between the armed forces and civil transport. The Il-28, first flown in 1948, was the first Soviet jet bomber to enter large-scale production, with more than 6,300 built in the USSR; China also produced a copy. The Ilyushin Il-38, derived from an airliner, hunts submarines. The Ilyushin Il-76, which flew in 1971 and reached the air force in 1974, became the main Soviet strategic transport. Its airframe is also used for the Ilyushin Il-78 Midas tanker and the Beriev A-50 radar aircraft. The Ilyushin Il-102 attack aircraft, by contrast, remained experimental.

Genrikh Novozhilov succeeded the founder in 1970. In 2006 the company joined United Aircraft Corporation (UAC), the state-controlled group of Russian aircraft makers, and it now heads the group''s transport division. The Il-76, long assembled in Tashkent, Uzbekistan, is now built in modernised form in Ulyanovsk, Russia.', 'https://en.wikipedia.org/wiki/Ilyushin
https://nuke.fas.org/guide/russia/industry/ilyushin.htm
https://finance.rambler.ru/business/53003206-oak-obedinyaet-predpriyatiya-diviziona-transportnoy-aviatsii/
https://en.wikipedia.org/wiki/Ilyushin_Il-28
https://en.wikipedia.org/wiki/Ilyushin_Il-38
https://en.wikipedia.org/wiki/Ilyushin_Il-76');

UPDATE manufacturer SET founded = 1896::smallint,
       ended = NULL::smallint,
       place = 'Tokyo, Japon',
       place_en = 'Tokyo, Japan',
       fate = 'Toujours en activité, groupe industriel dont une branche construit avions et hélicoptères militaires.',
       fate_en = 'Still active, an industrial group with a division building military aircraft and helicopters.',
       history = 'Kawasaki est d''abord un chantier naval, ouvert à Tokyo en 1878 par Shōzō Kawasaki, déplacé près de Kobe et constitué en société en 1896. Un service d''aviation y est créé en 1918, puis une usine s''ouvre en 1922 à Kakamigahara, dans la préfecture de Gifu. Devenue en 1937 une société distincte, Kawasaki Aircraft, cette branche fournit surtout l''armée de terre japonaise, avec notamment le chasseur Hien.

La production d''avions est interdite après 1945. Kawasaki Aircraft renaît en 1954, l''année où vole l''avion d''entraînement Kawasaki KAT-1, et fabrique sous licence des appareils américains. De l''un d''eux, le Neptune de Lockheed, elle tire le Kawasaki P-2J de patrouille maritime, qui vole en 1966. En 1969, la société fusionne avec le chantier naval et le constructeur ferroviaire du groupe pour former Kawasaki Heavy Industries dans sa forme actuelle.

L''entreprise devient alors le spécialiste japonais du transport et de la patrouille. Le Kawasaki C-1, en 1970, est le premier avion de transport à réaction développé au Japon. Le Kawasaki T-4, en 1985, équipe les écoles de pilotage à 212 exemplaires. Le Kawasaki P-1, en 2007, et le Kawasaki C-2, en 2010, ont été conçus ensemble et partagent une partie de leurs composants, ce qui a réduit leur coût de développement.',
       history_en = 'Kawasaki began as a shipyard, opened in Tokyo in 1878 by Shōzō Kawasaki, moved to the Kobe area and incorporated in 1896. An aircraft department was set up in 1918, and a factory opened in 1922 at Kakamigahara, in Gifu Prefecture. This branch became a separate company, Kawasaki Aircraft, in 1937 and mainly supplied the Japanese army, notably with the Hien fighter.

Aircraft production was banned after 1945. Kawasaki Aircraft was revived in 1954, the year the Kawasaki KAT-1 trainer flew, and built American aircraft under licence. From one of them, Lockheed''s Neptune, it derived the Kawasaki P-2J maritime patrol aircraft, which flew in 1966. In 1969 the company merged with the group''s shipyard and its rolling stock builder to form Kawasaki Heavy Industries as it exists today.

It then became Japan''s specialist in transport and patrol aircraft. The Kawasaki C-1 of 1970 was the first jet transport developed in Japan. The Kawasaki T-4 of 1985 went to the flying schools, with 212 delivered. The Kawasaki P-1 of 2007 and the Kawasaki C-2 of 2010 were designed together and share some of their components, which reduced their development cost.',
       sources = 'https://global.kawasaki.com/en/history/business/aero.html
https://global.kawasaki.com/en/corp/profile/division/aero/history.html
https://global.kawasaki.com/en/corp/history/02.html
https://en.wikipedia.org/wiki/Kawasaki_Heavy_Industries
https://en.wikipedia.org/wiki/Kawasaki_Aerospace_Systems_Company
https://en.wikipedia.org/wiki/Kawasaki_KAT-1'
 WHERE code = 'KHI'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1896::smallint, NULL::smallint, 'Tokyo, Japon', 'Tokyo, Japan', 'Toujours en activité, groupe industriel dont une branche construit avions et hélicoptères militaires.', 'Still active, an industrial group with a division building military aircraft and helicopters.', 'Kawasaki est d''abord un chantier naval, ouvert à Tokyo en 1878 par Shōzō Kawasaki, déplacé près de Kobe et constitué en société en 1896. Un service d''aviation y est créé en 1918, puis une usine s''ouvre en 1922 à Kakamigahara, dans la préfecture de Gifu. Devenue en 1937 une société distincte, Kawasaki Aircraft, cette branche fournit surtout l''armée de terre japonaise, avec notamment le chasseur Hien.

La production d''avions est interdite après 1945. Kawasaki Aircraft renaît en 1954, l''année où vole l''avion d''entraînement Kawasaki KAT-1, et fabrique sous licence des appareils américains. De l''un d''eux, le Neptune de Lockheed, elle tire le Kawasaki P-2J de patrouille maritime, qui vole en 1966. En 1969, la société fusionne avec le chantier naval et le constructeur ferroviaire du groupe pour former Kawasaki Heavy Industries dans sa forme actuelle.

L''entreprise devient alors le spécialiste japonais du transport et de la patrouille. Le Kawasaki C-1, en 1970, est le premier avion de transport à réaction développé au Japon. Le Kawasaki T-4, en 1985, équipe les écoles de pilotage à 212 exemplaires. Le Kawasaki P-1, en 2007, et le Kawasaki C-2, en 2010, ont été conçus ensemble et partagent une partie de leurs composants, ce qui a réduit leur coût de développement.', 'Kawasaki began as a shipyard, opened in Tokyo in 1878 by Shōzō Kawasaki, moved to the Kobe area and incorporated in 1896. An aircraft department was set up in 1918, and a factory opened in 1922 at Kakamigahara, in Gifu Prefecture. This branch became a separate company, Kawasaki Aircraft, in 1937 and mainly supplied the Japanese army, notably with the Hien fighter.

Aircraft production was banned after 1945. Kawasaki Aircraft was revived in 1954, the year the Kawasaki KAT-1 trainer flew, and built American aircraft under licence. From one of them, Lockheed''s Neptune, it derived the Kawasaki P-2J maritime patrol aircraft, which flew in 1966. In 1969 the company merged with the group''s shipyard and its rolling stock builder to form Kawasaki Heavy Industries as it exists today.

It then became Japan''s specialist in transport and patrol aircraft. The Kawasaki C-1 of 1970 was the first jet transport developed in Japan. The Kawasaki T-4 of 1985 went to the flying schools, with 212 delivered. The Kawasaki P-1 of 2007 and the Kawasaki C-2 of 2010 were designed together and share some of their components, which reduced their development cost.', 'https://global.kawasaki.com/en/history/business/aero.html
https://global.kawasaki.com/en/corp/profile/division/aero/history.html
https://global.kawasaki.com/en/corp/history/02.html
https://en.wikipedia.org/wiki/Kawasaki_Heavy_Industries
https://en.wikipedia.org/wiki/Kawasaki_Aerospace_Systems_Company
https://en.wikipedia.org/wiki/Kawasaki_KAT-1');

UPDATE manufacturer SET founded = 1995::smallint,
       ended = NULL::smallint,
       place = 'Bethesda (Maryland), États-Unis',
       place_en = 'Bethesda, Maryland, United States',
       fate = 'Toujours en activité ; sa branche aéronautique produit notamment le F-35.',
       fate_en = 'Still in business; its aeronautics division builds the F-35, among other aircraft.',
       history = 'Lockheed Martin naît le 15 mars 1995, quand les actionnaires de Lockheed et de Martin Marietta approuvent leur fusion, annoncée l''été précédent et évaluée à 10 milliards de dollars. Le groupe réunit des avions, des missiles, des satellites et de l''électronique de défense. En 1998, il doit renoncer à absorber Northrop Grumman, l''État américain jugeant l''ensemble trop puissant.

Il hérite des usines de Lockheed, dont celle de Fort Worth, au Texas, venue de General Dynamics avec le F-16, et du bureau d''études Skunk Works. Le F-22 Raptor, issu du prototype YF-22 de Lockheed, fait son premier vol à Marietta en septembre 1997. Le démonstrateur X-35 vole en 2000 et l''emporte le 26 octobre 2001 sur le X-32 de Boeing. Il donne naissance au F-35 Lightning II, qui vole en décembre 2006 : trois versions, dont une à décollage court et atterrissage vertical, assemblées aux États-Unis, en Italie et au Japon. Plus de 1 400 exemplaires étaient construits fin 2026.

Le groupe achète en 2015 l''hélicoptériste Sikorsky. Les Skunk Works, installés à Palmdale, en Californie, poursuivent les avions expérimentaux : le X-59 QueSST, conçu avec la NASA pour voler en supersonique sans bang gênant au sol, a décollé pour la première fois le 28 octobre 2025.',
       history_en = 'Lockheed Martin was born on 15 March 1995, when the shareholders of Lockheed and Martin Marietta approved a merger announced the previous summer and valued at $10 billion. The group brought together aircraft, missiles, satellites and defence electronics. In 1998 it had to give up its planned merger with Northrop Grumman, which the US government considered would make it too powerful.

It inherited Lockheed''s plants, including Fort Worth, Texas, which had come from General Dynamics along with the F-16, and the Skunk Works design office. The F-22 Raptor, developed from Lockheed''s YF-22 prototype, first flew at Marietta in September 1997. The X-35 demonstrator flew in 2000 and beat Boeing''s X-32 on 26 October 2001. It led to the F-35 Lightning II, which flew in December 2006: three versions, one of them capable of short take-off and vertical landing, assembled in the United States, Italy and Japan. More than 1,400 had been built by late 2026.

The group bought the helicopter maker Sikorsky in 2015. The Skunk Works, now in Palmdale, California, still builds experimental aircraft: the X-59 QueSST, designed with NASA to fly supersonically without a disruptive boom on the ground, first took off on 28 October 2025.',
       sources = 'https://en.wikipedia.org/wiki/Lockheed_Martin
https://www.georgiaencyclopedia.org/articles/business-economy/lockheed-martin
https://en.wikipedia.org/wiki/Lockheed_Martin_F-35_Lightning_II
https://en.wikipedia.org/wiki/Lockheed_Corporation
https://en.wikipedia.org/wiki/Skunk_Works
https://en.wikipedia.org/wiki/History_of_Boeing
https://www.nasa.gov/centers-and-facilities/armstrong/nasas-x-59-completes-first-flight-prepares-for-more-flight-testing'
 WHERE code = 'LM'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1995::smallint, NULL::smallint, 'Bethesda (Maryland), États-Unis', 'Bethesda, Maryland, United States', 'Toujours en activité ; sa branche aéronautique produit notamment le F-35.', 'Still in business; its aeronautics division builds the F-35, among other aircraft.', 'Lockheed Martin naît le 15 mars 1995, quand les actionnaires de Lockheed et de Martin Marietta approuvent leur fusion, annoncée l''été précédent et évaluée à 10 milliards de dollars. Le groupe réunit des avions, des missiles, des satellites et de l''électronique de défense. En 1998, il doit renoncer à absorber Northrop Grumman, l''État américain jugeant l''ensemble trop puissant.

Il hérite des usines de Lockheed, dont celle de Fort Worth, au Texas, venue de General Dynamics avec le F-16, et du bureau d''études Skunk Works. Le F-22 Raptor, issu du prototype YF-22 de Lockheed, fait son premier vol à Marietta en septembre 1997. Le démonstrateur X-35 vole en 2000 et l''emporte le 26 octobre 2001 sur le X-32 de Boeing. Il donne naissance au F-35 Lightning II, qui vole en décembre 2006 : trois versions, dont une à décollage court et atterrissage vertical, assemblées aux États-Unis, en Italie et au Japon. Plus de 1 400 exemplaires étaient construits fin 2026.

Le groupe achète en 2015 l''hélicoptériste Sikorsky. Les Skunk Works, installés à Palmdale, en Californie, poursuivent les avions expérimentaux : le X-59 QueSST, conçu avec la NASA pour voler en supersonique sans bang gênant au sol, a décollé pour la première fois le 28 octobre 2025.', 'Lockheed Martin was born on 15 March 1995, when the shareholders of Lockheed and Martin Marietta approved a merger announced the previous summer and valued at $10 billion. The group brought together aircraft, missiles, satellites and defence electronics. In 1998 it had to give up its planned merger with Northrop Grumman, which the US government considered would make it too powerful.

It inherited Lockheed''s plants, including Fort Worth, Texas, which had come from General Dynamics along with the F-16, and the Skunk Works design office. The F-22 Raptor, developed from Lockheed''s YF-22 prototype, first flew at Marietta in September 1997. The X-35 demonstrator flew in 2000 and beat Boeing''s X-32 on 26 October 2001. It led to the F-35 Lightning II, which flew in December 2006: three versions, one of them capable of short take-off and vertical landing, assembled in the United States, Italy and Japan. More than 1,400 had been built by late 2026.

The group bought the helicopter maker Sikorsky in 2015. The Skunk Works, now in Palmdale, California, still builds experimental aircraft: the X-59 QueSST, designed with NASA to fly supersonically without a disruptive boom on the ground, first took off on 28 October 2025.', 'https://en.wikipedia.org/wiki/Lockheed_Martin
https://www.georgiaencyclopedia.org/articles/business-economy/lockheed-martin
https://en.wikipedia.org/wiki/Lockheed_Martin_F-35_Lightning_II
https://en.wikipedia.org/wiki/Lockheed_Corporation
https://en.wikipedia.org/wiki/Skunk_Works
https://en.wikipedia.org/wiki/History_of_Boeing
https://www.nasa.gov/centers-and-facilities/armstrong/nasas-x-59-completes-first-flight-prepares-for-more-flight-testing');

UPDATE manufacturer SET founded = 1926::smallint,
       ended = 1995::smallint,
       place = 'Burbank (Californie), États-Unis',
       place_en = 'Burbank, California, United States',
       fate = 'Fusionnée en mars 1995 avec Martin Marietta pour former Lockheed Martin.',
       fate_en = 'Merged with Martin Marietta in March 1995 to form Lockheed Martin.',
       history = 'Les frères Allan et Malcolm Loughead créent une première société d''aviation en 1912, puis la Loughead Aircraft Manufacturing Company en 1916, disparue au début des années 1920. Le nom Lockheed naît avec la Lockheed Aircraft Company, fondée en décembre 1926 à Hollywood et bientôt installée à Burbank. Vendue en 1929 à Detroit Aircraft, qui fait faillite, elle est rachetée en 1932 par un groupe d''investisseurs mené par les frères Gross.

En 1943, l''équipe de Kelly Johnson conçoit et construit en 143 jours le prototype du F-80 Shooting Star. Ce bureau d''études à part, connu sous le nom de Skunk Works, produit ensuite des appareils secrets : l''avion espion U-2 Dragon Lady, le SR-71 Blackbird, puis le F-117 Nighthawk, dont l''existence n''est révélée qu''en 1988. À Marietta, en Géorgie, Lockheed assemble des avions de transport, dont le C-130 Hercules, toujours produit aujourd''hui.

Les années 1970 sont difficiles. En 1971, le Congrès garantit un prêt de 250 millions de dollars pour sauver l''avion de ligne TriStar ; en 1976, l''entreprise reconnaît avoir versé environ 22 millions de dollars à des responsables étrangers. Devenue Lockheed Corporation en 1977, elle reprend en 1993 l''usine de General Dynamics à Fort Worth, où est produit le F-16, avant de s''unir à Martin Marietta en 1995.',
       history_en = 'Brothers Allan and Malcolm Loughead set up a first aviation company in 1912, then the Loughead Aircraft Manufacturing Company in 1916, which was gone by the early 1920s. The Lockheed name dates from the Lockheed Aircraft Company, founded in Hollywood in December 1926 and soon based in Burbank. Sold in 1929 to Detroit Aircraft, which went bankrupt, it was bought in 1932 by investors led by the Gross brothers.

In 1943 Kelly Johnson''s team designed and built the prototype of the F-80 Shooting Star in 143 days. This separate design office, known as the Skunk Works, went on to produce secret aircraft: the U-2 Dragon Lady spyplane, the SR-71 Blackbird and the F-117 Nighthawk, whose existence was only revealed in 1988. In Marietta, Georgia, Lockheed assembled transport aircraft, including the C-130 Hercules, which is still in production.

The 1970s were hard. In 1971 Congress guaranteed a $250 million loan to save the TriStar airliner, and in 1976 the company admitted paying about $22 million to foreign officials. Renamed Lockheed Corporation in 1977, it took over General Dynamics'' Fort Worth plant, home of the F-16, in 1993, before joining Martin Marietta in 1995.',
       sources = 'https://en.wikipedia.org/wiki/Lockheed_Corporation
https://centennialofflight.net/essay/Aerospace/lockheed-modern/Aero16.htm
https://en.wikipedia.org/wiki/Skunk_Works
https://www.georgiaencyclopedia.org/articles/business-economy/lockheed-martin
https://en.wikipedia.org/wiki/Lockheed_C-130_Hercules'
 WHERE code = 'LOC'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1926::smallint, 1995::smallint, 'Burbank (Californie), États-Unis', 'Burbank, California, United States', 'Fusionnée en mars 1995 avec Martin Marietta pour former Lockheed Martin.', 'Merged with Martin Marietta in March 1995 to form Lockheed Martin.', 'Les frères Allan et Malcolm Loughead créent une première société d''aviation en 1912, puis la Loughead Aircraft Manufacturing Company en 1916, disparue au début des années 1920. Le nom Lockheed naît avec la Lockheed Aircraft Company, fondée en décembre 1926 à Hollywood et bientôt installée à Burbank. Vendue en 1929 à Detroit Aircraft, qui fait faillite, elle est rachetée en 1932 par un groupe d''investisseurs mené par les frères Gross.

En 1943, l''équipe de Kelly Johnson conçoit et construit en 143 jours le prototype du F-80 Shooting Star. Ce bureau d''études à part, connu sous le nom de Skunk Works, produit ensuite des appareils secrets : l''avion espion U-2 Dragon Lady, le SR-71 Blackbird, puis le F-117 Nighthawk, dont l''existence n''est révélée qu''en 1988. À Marietta, en Géorgie, Lockheed assemble des avions de transport, dont le C-130 Hercules, toujours produit aujourd''hui.

Les années 1970 sont difficiles. En 1971, le Congrès garantit un prêt de 250 millions de dollars pour sauver l''avion de ligne TriStar ; en 1976, l''entreprise reconnaît avoir versé environ 22 millions de dollars à des responsables étrangers. Devenue Lockheed Corporation en 1977, elle reprend en 1993 l''usine de General Dynamics à Fort Worth, où est produit le F-16, avant de s''unir à Martin Marietta en 1995.', 'Brothers Allan and Malcolm Loughead set up a first aviation company in 1912, then the Loughead Aircraft Manufacturing Company in 1916, which was gone by the early 1920s. The Lockheed name dates from the Lockheed Aircraft Company, founded in Hollywood in December 1926 and soon based in Burbank. Sold in 1929 to Detroit Aircraft, which went bankrupt, it was bought in 1932 by investors led by the Gross brothers.

In 1943 Kelly Johnson''s team designed and built the prototype of the F-80 Shooting Star in 143 days. This separate design office, known as the Skunk Works, went on to produce secret aircraft: the U-2 Dragon Lady spyplane, the SR-71 Blackbird and the F-117 Nighthawk, whose existence was only revealed in 1988. In Marietta, Georgia, Lockheed assembled transport aircraft, including the C-130 Hercules, which is still in production.

The 1970s were hard. In 1971 Congress guaranteed a $250 million loan to save the TriStar airliner, and in 1976 the company admitted paying about $22 million to foreign officials. Renamed Lockheed Corporation in 1977, it took over General Dynamics'' Fort Worth plant, home of the F-16, in 1993, before joining Martin Marietta in 1995.', 'https://en.wikipedia.org/wiki/Lockheed_Corporation
https://centennialofflight.net/essay/Aerospace/lockheed-modern/Aero16.htm
https://en.wikipedia.org/wiki/Skunk_Works
https://www.georgiaencyclopedia.org/articles/business-economy/lockheed-martin
https://en.wikipedia.org/wiki/Lockheed_C-130_Hercules');

UPDATE manufacturer SET founded = 1913::smallint,
       ended = 2012::smallint,
       place = 'Venegono Superiore, Italie',
       place_en = 'Venegono Superiore, Italy',
       fate = 'Passée à Finmeccanica en 2003, fondue dans Alenia Aermacchi en 2012, aujourd''hui dans Leonardo.',
       fate_en = 'Taken over by Finmeccanica in 2003, merged into Alenia Aermacchi in 2012, now part of Leonardo.',
       history = 'Giulio Macchi, carrossier à Varese, en Lombardie, fonde la société Nieuport-Macchi au début des années 1910 pour construire sous licence des avions du français Nieuport. Elle dessine ses propres appareils à partir de 1916 et prend en 1924 le nom d''Aeronautica Macchi, plus tard abrégé en Aermacchi. Pendant la Seconde Guerre mondiale, elle fournit des chasseurs à l''aviation italienne.

Après 1945, elle fait de l''avion d''entraînement sa spécialité. L''Aermacchi MB-326, dessiné par l''équipe d''Ermanno Bazzocchi, vole en décembre 1957. Capable aussi d''attaque légère, il est construit à plus de 800 exemplaires et fabriqué sous licence en Afrique du Sud, au Brésil et en Australie. L''Aermacchi MB-339, qui en dérive, vole en 1976 ; c''est l''avion de la patrouille acrobatique italienne, les Frecce Tricolori.

Dans les années 1990, Aermacchi étudie un nouvel avion-école avec le russe Yakovlev. Les partenaires se séparent vers 2000 et chacun poursuit son projet. Côté italien, cela donne le M-346 Master, qui vole en juillet 2004 et que choisissent notamment Israël, la Pologne et Singapour. Entre-temps, en 2003, l''entreprise a rejoint le groupe Finmeccanica. Le 1er janvier 2012, elle fusionne avec Alenia Aeronautica pour former Alenia Aermacchi, dont les activités sont intégrées en 2016 au groupe, devenu Leonardo.',
       history_en = 'Giulio Macchi, a coachbuilder from Varese in Lombardy, founded Nieuport-Macchi in the early 1910s to build aircraft under licence from the French firm Nieuport. It produced its own designs from 1916 and in 1924 became Aeronautica Macchi, later shortened to Aermacchi. During the Second World War it supplied fighters to the Italian air force.

After 1945 it made training aircraft its speciality. The Aermacchi MB-326, designed by Ermanno Bazzocchi''s team, first flew in December 1957. Also capable of light attack, it was built in more than 800 examples, with licence production in South Africa, Brazil and Australia. The Aermacchi MB-339, derived from it, flew in 1976 and is the aircraft of the Italian aerobatic team, the Frecce Tricolori.

In the 1990s Aermacchi worked on a new trainer with the Russian company Yakovlev. The partners split around 2000 and each pursued its own project. The Italian result was the M-346 Master, which flew in July 2004 and was chosen by Israel, Poland and Singapore, among others. Meanwhile, in 2003, the company had joined the Finmeccanica group. On 1 January 2012 it merged with Alenia Aeronautica to form Alenia Aermacchi, whose activities were absorbed in 2016 into the group, by then called Leonardo.',
       sources = 'https://en.wikipedia.org/wiki/Aermacchi
https://en.wikipedia.org/wiki/Giulio_Macchi
https://en.wikipedia.org/wiki/Alenia_Aermacchi
https://it.wikipedia.org/wiki/Aermacchi
https://en.wikipedia.org/wiki/Aermacchi_MB-326
https://en.wikipedia.org/wiki/Aermacchi_MB-339
https://en.wikipedia.org/wiki/Alenia_Aermacchi_M-346_Master
https://www.varesenews.it/2024/07/15-luglio-2004-il-primo-volo-dellaermacchi-m-346/1990395/'
 WHERE code = 'MAC'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1913::smallint, 2012::smallint, 'Venegono Superiore, Italie', 'Venegono Superiore, Italy', 'Passée à Finmeccanica en 2003, fondue dans Alenia Aermacchi en 2012, aujourd''hui dans Leonardo.', 'Taken over by Finmeccanica in 2003, merged into Alenia Aermacchi in 2012, now part of Leonardo.', 'Giulio Macchi, carrossier à Varese, en Lombardie, fonde la société Nieuport-Macchi au début des années 1910 pour construire sous licence des avions du français Nieuport. Elle dessine ses propres appareils à partir de 1916 et prend en 1924 le nom d''Aeronautica Macchi, plus tard abrégé en Aermacchi. Pendant la Seconde Guerre mondiale, elle fournit des chasseurs à l''aviation italienne.

Après 1945, elle fait de l''avion d''entraînement sa spécialité. L''Aermacchi MB-326, dessiné par l''équipe d''Ermanno Bazzocchi, vole en décembre 1957. Capable aussi d''attaque légère, il est construit à plus de 800 exemplaires et fabriqué sous licence en Afrique du Sud, au Brésil et en Australie. L''Aermacchi MB-339, qui en dérive, vole en 1976 ; c''est l''avion de la patrouille acrobatique italienne, les Frecce Tricolori.

Dans les années 1990, Aermacchi étudie un nouvel avion-école avec le russe Yakovlev. Les partenaires se séparent vers 2000 et chacun poursuit son projet. Côté italien, cela donne le M-346 Master, qui vole en juillet 2004 et que choisissent notamment Israël, la Pologne et Singapour. Entre-temps, en 2003, l''entreprise a rejoint le groupe Finmeccanica. Le 1er janvier 2012, elle fusionne avec Alenia Aeronautica pour former Alenia Aermacchi, dont les activités sont intégrées en 2016 au groupe, devenu Leonardo.', 'Giulio Macchi, a coachbuilder from Varese in Lombardy, founded Nieuport-Macchi in the early 1910s to build aircraft under licence from the French firm Nieuport. It produced its own designs from 1916 and in 1924 became Aeronautica Macchi, later shortened to Aermacchi. During the Second World War it supplied fighters to the Italian air force.

After 1945 it made training aircraft its speciality. The Aermacchi MB-326, designed by Ermanno Bazzocchi''s team, first flew in December 1957. Also capable of light attack, it was built in more than 800 examples, with licence production in South Africa, Brazil and Australia. The Aermacchi MB-339, derived from it, flew in 1976 and is the aircraft of the Italian aerobatic team, the Frecce Tricolori.

In the 1990s Aermacchi worked on a new trainer with the Russian company Yakovlev. The partners split around 2000 and each pursued its own project. The Italian result was the M-346 Master, which flew in July 2004 and was chosen by Israel, Poland and Singapore, among others. Meanwhile, in 2003, the company had joined the Finmeccanica group. On 1 January 2012 it merged with Alenia Aeronautica to form Alenia Aermacchi, whose activities were absorbed in 2016 into the group, by then called Leonardo.', 'https://en.wikipedia.org/wiki/Aermacchi
https://en.wikipedia.org/wiki/Giulio_Macchi
https://en.wikipedia.org/wiki/Alenia_Aermacchi
https://it.wikipedia.org/wiki/Aermacchi
https://en.wikipedia.org/wiki/Aermacchi_MB-326
https://en.wikipedia.org/wiki/Aermacchi_MB-339
https://en.wikipedia.org/wiki/Alenia_Aermacchi_M-346_Master
https://www.varesenews.it/2024/07/15-luglio-2004-il-primo-volo-dellaermacchi-m-346/1990395/');

UPDATE manufacturer SET founded = 1912::smallint,
       ended = 1961::smallint,
       place = 'Middle River (Maryland), États-Unis',
       place_en = 'Middle River, Maryland, United States',
       fate = 'Fusionnée en 1961 avec American-Marietta pour former Martin Marietta, intégrée à Lockheed Martin en 1995.',
       fate_en = 'Merged with American-Marietta in 1961 to form Martin Marietta, which became part of Lockheed Martin in 1995.',
       history = 'Glenn L. Martin fonde sa première entreprise en Californie en août 1912. Une fusion avec la société Wright, en 1916, tourne court : il repart dès 1917 avec une seconde Glenn L. Martin Company, à Cleveland. En 1929, il s''installe à Middle River, près de Baltimore. Bombardiers et hydravions y font sa réputation, du B-10 au B-26 Marauder et au Martin PBM Mariner.

Après 1945, Martin reste fidèle à ces deux spécialités. Son hydravion de patrouille P5M Marlin, qui vole en 1948, assure en novembre 1967 le dernier vol d''un hydravion à coque de l''US Navy. Du côté des bombardiers, le Martin XB-51 à trois réacteurs reste à l''état de prototype. L''US Air Force lui commande en revanche, en 1951, la version américaine du Canberra britannique : 403 Martin B-57 Canberra sont construits, et certains combattent au Viêt Nam. Le Martin P6M SeaMaster, hydravion de bombardement à réaction, perd ses deux prototypes dans des accidents. La Marine annule le programme en août 1959.

L''entreprise cesse de produire des avions en 1960 et se consacre aux missiles et à l''espace, avec le Matador, le Titan et le Pershing. En octobre 1961, elle fusionne avec American-Marietta et devient Martin Marietta. C''est cette dernière qui construit le Martin Marietta X-24, planeur expérimental sans ailes de 1969, avant de s''unir à Lockheed en 1995.',
       history_en = 'Glenn L. Martin founded his first company in California in August 1912. A merger with the Wright Company in 1916 soon failed, and in 1917 he started again with a second Glenn L. Martin Company in Cleveland. In 1929 he moved to Middle River, near Baltimore. Bombers and flying boats made the firm''s name there, from the B-10 to the B-26 Marauder and the Martin PBM Mariner.

After 1945 Martin kept to these two specialities. Its P5M Marlin patrol flying boat, first flown in 1948, made the US Navy''s last flying boat flight in November 1967. Among the bombers, the three-jet Martin XB-51 never went beyond the prototype stage. In 1951, however, the US Air Force ordered from Martin the American version of the British Canberra. The company built 403 examples of the Martin B-57 Canberra, some of which fought in Vietnam. The Martin P6M SeaMaster, a jet-powered bomber flying boat, lost both its prototypes in accidents, and the Navy cancelled the programme in August 1959.

The company stopped building aircraft in 1960 and concentrated on missiles and space, with the Matador, Titan and Pershing. In October 1961 it merged with American-Marietta to become Martin Marietta. It was this successor that built the Martin Marietta X-24, a wingless experimental craft of 1969, before joining Lockheed in 1995.',
       sources = 'https://en.wikipedia.org/wiki/Glenn_L._Martin_Company
https://en.wikipedia.org/wiki/Martin_Marietta
https://en.wikipedia.org/wiki/Martin_P5M_Marlin
https://en.wikipedia.org/wiki/Martin_B-57_Canberra
https://en.wikipedia.org/wiki/Martin_P6M_SeaMaster
https://en.wikipedia.org/wiki/Martin_Marietta_X-24
https://snl.no/Martin_Marietta_Corporation
https://case.edu/ech/articles/g/glenn-l-martin-co'
 WHERE code = 'MAR'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1912::smallint, 1961::smallint, 'Middle River (Maryland), États-Unis', 'Middle River, Maryland, United States', 'Fusionnée en 1961 avec American-Marietta pour former Martin Marietta, intégrée à Lockheed Martin en 1995.', 'Merged with American-Marietta in 1961 to form Martin Marietta, which became part of Lockheed Martin in 1995.', 'Glenn L. Martin fonde sa première entreprise en Californie en août 1912. Une fusion avec la société Wright, en 1916, tourne court : il repart dès 1917 avec une seconde Glenn L. Martin Company, à Cleveland. En 1929, il s''installe à Middle River, près de Baltimore. Bombardiers et hydravions y font sa réputation, du B-10 au B-26 Marauder et au Martin PBM Mariner.

Après 1945, Martin reste fidèle à ces deux spécialités. Son hydravion de patrouille P5M Marlin, qui vole en 1948, assure en novembre 1967 le dernier vol d''un hydravion à coque de l''US Navy. Du côté des bombardiers, le Martin XB-51 à trois réacteurs reste à l''état de prototype. L''US Air Force lui commande en revanche, en 1951, la version américaine du Canberra britannique : 403 Martin B-57 Canberra sont construits, et certains combattent au Viêt Nam. Le Martin P6M SeaMaster, hydravion de bombardement à réaction, perd ses deux prototypes dans des accidents. La Marine annule le programme en août 1959.

L''entreprise cesse de produire des avions en 1960 et se consacre aux missiles et à l''espace, avec le Matador, le Titan et le Pershing. En octobre 1961, elle fusionne avec American-Marietta et devient Martin Marietta. C''est cette dernière qui construit le Martin Marietta X-24, planeur expérimental sans ailes de 1969, avant de s''unir à Lockheed en 1995.', 'Glenn L. Martin founded his first company in California in August 1912. A merger with the Wright Company in 1916 soon failed, and in 1917 he started again with a second Glenn L. Martin Company in Cleveland. In 1929 he moved to Middle River, near Baltimore. Bombers and flying boats made the firm''s name there, from the B-10 to the B-26 Marauder and the Martin PBM Mariner.

After 1945 Martin kept to these two specialities. Its P5M Marlin patrol flying boat, first flown in 1948, made the US Navy''s last flying boat flight in November 1967. Among the bombers, the three-jet Martin XB-51 never went beyond the prototype stage. In 1951, however, the US Air Force ordered from Martin the American version of the British Canberra. The company built 403 examples of the Martin B-57 Canberra, some of which fought in Vietnam. The Martin P6M SeaMaster, a jet-powered bomber flying boat, lost both its prototypes in accidents, and the Navy cancelled the programme in August 1959.

The company stopped building aircraft in 1960 and concentrated on missiles and space, with the Matador, Titan and Pershing. In October 1961 it merged with American-Marietta to become Martin Marietta. It was this successor that built the Martin Marietta X-24, a wingless experimental craft of 1969, before joining Lockheed in 1995.', 'https://en.wikipedia.org/wiki/Glenn_L._Martin_Company
https://en.wikipedia.org/wiki/Martin_Marietta
https://en.wikipedia.org/wiki/Martin_P5M_Marlin
https://en.wikipedia.org/wiki/Martin_B-57_Canberra
https://en.wikipedia.org/wiki/Martin_P6M_SeaMaster
https://en.wikipedia.org/wiki/Martin_Marietta_X-24
https://snl.no/Martin_Marietta_Corporation
https://case.edu/ech/articles/g/glenn-l-martin-co');

UPDATE manufacturer SET founded = 1939::smallint,
       ended = 1997::smallint,
       place = 'Saint-Louis (Missouri), États-Unis',
       place_en = 'St. Louis, Missouri, United States',
       fate = 'Absorbé par Boeing le 1er août 1997, dans un échange d''actions d''environ 13 milliards de dollars.',
       fate_en = 'Absorbed by Boeing on 1 August 1997 in a stock swap worth about 13 billion dollars.',
       history = 'James S. McDonnell fonde McDonnell Aircraft à Saint-Louis en 1939. L''entreprise se tourne vers le réacteur dès la guerre : son FH-1 Phantom, qui vole en janvier 1945, devient l''année suivante le premier avion purement à réaction à se poser sur un porte-avions américain. Viennent ensuite le F2H Banshee, le F-101 Voodoo et surtout le F-4 Phantom II. Entré en service dans la marine, puis adopté par les Marines et par l''armée de l''Air, ce dernier est construit à 5 195 exemplaires, production japonaise comprise.

Le 28 avril 1967, McDonnell fusionne avec Douglas, alors en difficulté financière. Les avions que Douglas a fait voler avant cette date relèvent de sa propre histoire. Le nouveau groupe garde son siège à Saint-Louis et produit à la fois des avions de ligne et des avions de combat : le F-15 Eagle vole en 1972, le F/A-18 Hornet est mis au point avec Northrop, l''AV-8B Harrier II avec British Aerospace.

L''effectif dépasse 132 000 personnes en 1990, puis la situation se dégrade. L''avion d''attaque furtif A-12, mené avec General Dynamics, est annulé en janvier 1991, les commandes militaires reculent après la guerre froide et les avions de ligne perdent de l''argent. Boeing annonce le rachat le 15 décembre 1996 et le conclut le 1er août 1997.',
       history_en = 'James S. McDonnell founded McDonnell Aircraft in St. Louis in 1939. The company turned to jet power during the war: its FH-1 Phantom, first flown in January 1945, became the following year the first purely jet-powered aircraft to land on an American carrier. The F2H Banshee and F-101 Voodoo followed, and above all the F-4 Phantom II. It entered service with the Navy, was then adopted by the Marine Corps and the Air Force, and reached 5,195 aircraft, including those built in Japan.

On 28 April 1967 McDonnell merged with Douglas, which was in financial trouble. Aircraft that Douglas had flown before that date belong to its own story. The new group kept its headquarters in St. Louis and built both airliners and combat aircraft: the F-15 Eagle flew in 1972, the F/A-18 Hornet was developed with Northrop and the AV-8B Harrier II with British Aerospace.

The workforce passed 132,000 in 1990, but the outlook then worsened. The A-12 stealth attack aircraft, a joint project with General Dynamics, was cancelled in January 1991, military orders fell after the Cold War and the airliners were losing money. Boeing announced its takeover on 15 December 1996 and completed it on 1 August 1997.',
       sources = 'https://en.wikipedia.org/wiki/McDonnell_Douglas
https://en.wikipedia.org/wiki/McDonnell_Aircraft_Corporation
https://centennialofflight.net/essay/Aerospace/McDac/Aero32.htm
https://www.airwaysmag.com/new-post/boeing-mcdonnell-douglas-finalize-merger
https://en.wikipedia.org/wiki/McDonnell_FH_Phantom
https://en.wikipedia.org/wiki/McDonnell_Douglas_F-4_Phantom_II'
 WHERE code = 'MDD'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1939::smallint, 1997::smallint, 'Saint-Louis (Missouri), États-Unis', 'St. Louis, Missouri, United States', 'Absorbé par Boeing le 1er août 1997, dans un échange d''actions d''environ 13 milliards de dollars.', 'Absorbed by Boeing on 1 August 1997 in a stock swap worth about 13 billion dollars.', 'James S. McDonnell fonde McDonnell Aircraft à Saint-Louis en 1939. L''entreprise se tourne vers le réacteur dès la guerre : son FH-1 Phantom, qui vole en janvier 1945, devient l''année suivante le premier avion purement à réaction à se poser sur un porte-avions américain. Viennent ensuite le F2H Banshee, le F-101 Voodoo et surtout le F-4 Phantom II. Entré en service dans la marine, puis adopté par les Marines et par l''armée de l''Air, ce dernier est construit à 5 195 exemplaires, production japonaise comprise.

Le 28 avril 1967, McDonnell fusionne avec Douglas, alors en difficulté financière. Les avions que Douglas a fait voler avant cette date relèvent de sa propre histoire. Le nouveau groupe garde son siège à Saint-Louis et produit à la fois des avions de ligne et des avions de combat : le F-15 Eagle vole en 1972, le F/A-18 Hornet est mis au point avec Northrop, l''AV-8B Harrier II avec British Aerospace.

L''effectif dépasse 132 000 personnes en 1990, puis la situation se dégrade. L''avion d''attaque furtif A-12, mené avec General Dynamics, est annulé en janvier 1991, les commandes militaires reculent après la guerre froide et les avions de ligne perdent de l''argent. Boeing annonce le rachat le 15 décembre 1996 et le conclut le 1er août 1997.', 'James S. McDonnell founded McDonnell Aircraft in St. Louis in 1939. The company turned to jet power during the war: its FH-1 Phantom, first flown in January 1945, became the following year the first purely jet-powered aircraft to land on an American carrier. The F2H Banshee and F-101 Voodoo followed, and above all the F-4 Phantom II. It entered service with the Navy, was then adopted by the Marine Corps and the Air Force, and reached 5,195 aircraft, including those built in Japan.

On 28 April 1967 McDonnell merged with Douglas, which was in financial trouble. Aircraft that Douglas had flown before that date belong to its own story. The new group kept its headquarters in St. Louis and built both airliners and combat aircraft: the F-15 Eagle flew in 1972, the F/A-18 Hornet was developed with Northrop and the AV-8B Harrier II with British Aerospace.

The workforce passed 132,000 in 1990, but the outlook then worsened. The A-12 stealth attack aircraft, a joint project with General Dynamics, was cancelled in January 1991, military orders fell after the Cold War and the airliners were losing money. Boeing announced its takeover on 15 December 1996 and completed it on 1 August 1997.', 'https://en.wikipedia.org/wiki/McDonnell_Douglas
https://en.wikipedia.org/wiki/McDonnell_Aircraft_Corporation
https://centennialofflight.net/essay/Aerospace/McDac/Aero32.htm
https://www.airwaysmag.com/new-post/boeing-mcdonnell-douglas-finalize-merger
https://en.wikipedia.org/wiki/McDonnell_FH_Phantom
https://en.wikipedia.org/wiki/McDonnell_Douglas_F-4_Phantom_II');

UPDATE manufacturer SET founded = 1884::smallint,
       ended = NULL::smallint,
       place = 'Tokyo, Japon',
       place_en = 'Tokyo, Japan',
       fate = 'Toujours en activité, premier groupe de défense japonais, engagé dans le programme de chasseur GCAP.',
       fate_en = 'Still active, Japan''s largest defence contractor and a partner in the GCAP fighter programme.',
       history = 'Le groupe fait remonter ses origines à 1884, quand Iwasaki Yatarō, fondateur de Mitsubishi, reprend le chantier naval de Nagasaki. L''aviation commence en 1920 avec une usine à Nagoya, et le nom Mitsubishi Heavy Industries apparaît en 1934. L''entreprise produit alors le chasseur embarqué A6M, connu sous le nom de Zero. Après la défaite, elle est divisée en trois sociétés en 1950 ; elles ne se réunissent qu''en 1964.

Le retour à l''aviation passe par la licence américaine. L''usine de Komaki, près de Nagoya, est construite en 1952, et la fabrication du F-86 commence en 1955. Suivent le Mitsubishi F-104J, le F-4EJ, puis le Mitsubishi F-15J. En parallèle, l''entreprise retrouve la capacité de concevoir : le Mitsubishi T-2, avion d''entraînement supersonique, vole en 1971, et sa version d''attaque, le Mitsubishi F-1, en 1975. C''est le premier avion de combat supersonique mis au point au Japon.

Le Mitsubishi F-2, qui vole en 1995, est développé avec les États-Unis à partir du F-16 ; le dernier est livré en 2011. Le démonstrateur furtif Mitsubishi X-2 Shinshin prend l''air en avril 2016. L''expérience acquise sert au programme GCAP, un chasseur que le Japon prépare avec le Royaume-Uni et l''Italie depuis décembre 2022.',
       history_en = 'The group traces its origins to 1884, when Iwasaki Yatarō, the founder of Mitsubishi, took over the Nagasaki shipyard. Aviation began in 1920 with a factory in Nagoya, and the name Mitsubishi Heavy Industries appeared in 1934. The company then built the A6M carrier fighter, known as the Zero. After Japan''s defeat it was split into three companies in 1950, and they were not reunited until 1964.

It returned to aviation through American licences. The Komaki plant, near Nagoya, was built in 1952 and production of the F-86 began in 1955. The Mitsubishi F-104J, the F-4EJ and then the Mitsubishi F-15J followed. Meanwhile the company regained the ability to design aircraft of its own: the Mitsubishi T-2 supersonic trainer flew in 1971, and its attack version, the Mitsubishi F-1, in 1975. The F-1 was the first supersonic combat aircraft developed in Japan.

The Mitsubishi F-2, first flown in 1995, was developed with the United States from the F-16, and the last one was delivered in 2011. The Mitsubishi X-2 Shinshin stealth demonstrator took to the air in April 2016. That experience feeds into GCAP, a fighter that Japan has been preparing with the United Kingdom and Italy since December 2022.',
       sources = 'https://en.wikipedia.org/wiki/Mitsubishi_Heavy_Industries
https://www.mhi.com/jp/company/location/nagoyaaerow/history
https://www.mhi.com/business/products-services/space-defense/defense-aircraft/f-2-fighter
https://snl.no/Mitsubishi_-_flyproduksjon
https://en.wikipedia.org/wiki/Mitsubishi_F-1
https://en.wikipedia.org/wiki/Mitsubishi_F-15J
https://en.wikipedia.org/wiki/Mitsubishi_X-2_Shinshin
https://en.wikipedia.org/wiki/Global_Combat_Air_Programme'
 WHERE code = 'MHI'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1884::smallint, NULL::smallint, 'Tokyo, Japon', 'Tokyo, Japan', 'Toujours en activité, premier groupe de défense japonais, engagé dans le programme de chasseur GCAP.', 'Still active, Japan''s largest defence contractor and a partner in the GCAP fighter programme.', 'Le groupe fait remonter ses origines à 1884, quand Iwasaki Yatarō, fondateur de Mitsubishi, reprend le chantier naval de Nagasaki. L''aviation commence en 1920 avec une usine à Nagoya, et le nom Mitsubishi Heavy Industries apparaît en 1934. L''entreprise produit alors le chasseur embarqué A6M, connu sous le nom de Zero. Après la défaite, elle est divisée en trois sociétés en 1950 ; elles ne se réunissent qu''en 1964.

Le retour à l''aviation passe par la licence américaine. L''usine de Komaki, près de Nagoya, est construite en 1952, et la fabrication du F-86 commence en 1955. Suivent le Mitsubishi F-104J, le F-4EJ, puis le Mitsubishi F-15J. En parallèle, l''entreprise retrouve la capacité de concevoir : le Mitsubishi T-2, avion d''entraînement supersonique, vole en 1971, et sa version d''attaque, le Mitsubishi F-1, en 1975. C''est le premier avion de combat supersonique mis au point au Japon.

Le Mitsubishi F-2, qui vole en 1995, est développé avec les États-Unis à partir du F-16 ; le dernier est livré en 2011. Le démonstrateur furtif Mitsubishi X-2 Shinshin prend l''air en avril 2016. L''expérience acquise sert au programme GCAP, un chasseur que le Japon prépare avec le Royaume-Uni et l''Italie depuis décembre 2022.', 'The group traces its origins to 1884, when Iwasaki Yatarō, the founder of Mitsubishi, took over the Nagasaki shipyard. Aviation began in 1920 with a factory in Nagoya, and the name Mitsubishi Heavy Industries appeared in 1934. The company then built the A6M carrier fighter, known as the Zero. After Japan''s defeat it was split into three companies in 1950, and they were not reunited until 1964.

It returned to aviation through American licences. The Komaki plant, near Nagoya, was built in 1952 and production of the F-86 began in 1955. The Mitsubishi F-104J, the F-4EJ and then the Mitsubishi F-15J followed. Meanwhile the company regained the ability to design aircraft of its own: the Mitsubishi T-2 supersonic trainer flew in 1971, and its attack version, the Mitsubishi F-1, in 1975. The F-1 was the first supersonic combat aircraft developed in Japan.

The Mitsubishi F-2, first flown in 1995, was developed with the United States from the F-16, and the last one was delivered in 2011. The Mitsubishi X-2 Shinshin stealth demonstrator took to the air in April 2016. That experience feeds into GCAP, a fighter that Japan has been preparing with the United Kingdom and Italy since December 2022.', 'https://en.wikipedia.org/wiki/Mitsubishi_Heavy_Industries
https://www.mhi.com/jp/company/location/nagoyaaerow/history
https://www.mhi.com/business/products-services/space-defense/defense-aircraft/f-2-fighter
https://snl.no/Mitsubishi_-_flyproduksjon
https://en.wikipedia.org/wiki/Mitsubishi_F-1
https://en.wikipedia.org/wiki/Mitsubishi_F-15J
https://en.wikipedia.org/wiki/Mitsubishi_X-2_Shinshin
https://en.wikipedia.org/wiki/Global_Combat_Air_Programme');

UPDATE manufacturer SET founded = 1939::smallint,
       ended = 2022::smallint,
       place = 'Moscou, Russie',
       place_en = 'Moscow, Russia',
       fate = 'Société absorbée en 2022 par le groupe public russe OAK ; la marque MiG est conservée.',
       fate_en = 'Company absorbed in 2022 by the Russian state-controlled group UAC; the MiG brand is retained.',
       history = 'Le 8 décembre 1939, un bureau d''études est créé au sein de l''usine d''aviation n° 1 de Moscou, avec des ingénieurs venus de l''équipe Polikarpov. Artem Mikoyan le dirige, Mikhaïl Gourevitch le seconde : leurs initiales donnent le nom MiG. Évacué en octobre 1941, il devient l''OKB-155, un bureau d''études expérimental d''État.

Après la guerre, il se consacre surtout aux chasseurs à réaction. Le MiG-15, dont les prototypes volent avec un moteur britannique Rolls-Royce Nene, affronte les avions des Nations unies en Corée dès novembre 1950. Le MiG-21 devient l''avion à réaction supersonique le plus produit de l''histoire, avec plus de 11 000 exemplaires, dont une partie construite en Inde et en Tchécoslovaquie. Suivent le MiG-23 à aile à géométrie variable, l''intercepteur MiG-25, son successeur le MiG-31, et le MiG-29, utilisé par plus de trente pays.

Gourevitch se retire en 1964 et Mikoyan meurt en 1970 ; Rostislav Beliakov prend la suite. En 1995, le bureau fusionne avec ses usines pour former MAPO-MiG, rebaptisé RSK MiG quelques années plus tard. L''entreprise rejoint en 2006 le groupe public OAK, qui réunit les avionneurs russes. Elle perd son existence juridique propre en 2022, en même temps que Sukhoi, mais ses avions gardent leur nom.',
       history_en = 'On 8 December 1939 a design department was set up inside Aviation Plant No. 1 in Moscow, staffed with engineers from the Polikarpov team. Artem Mikoyan led it with Mikhail Gurevich as his deputy, and their initials gave the name MiG. Evacuated in October 1941, it became OKB-155, a state experimental design bureau.

After the war it concentrated on jet fighters. The MiG-15, whose prototypes flew with a British Rolls-Royce Nene engine, met United Nations aircraft over Korea from November 1950. The MiG-21 became the most-produced supersonic jet in history, with more than 11,000 built, some of them in India and Czechoslovakia. It was followed by the swing-wing MiG-23, the MiG-25 interceptor, its successor the MiG-31, and the MiG-29, which more than thirty countries have flown.

Gurevich retired in 1964 and Mikoyan died in 1970; Rostislav Belyakov took over. In 1995 the bureau merged with its factories to form MAPO-MiG, renamed RSK MiG a few years later. In 2006 it joined United Aircraft Corporation (UAC), the state-controlled group that brought Russia''s aircraft makers together. It ceased to be a separate legal entity in 2022, at the same time as Sukhoi, but its aircraft keep their name.',
       sources = 'https://en.wikipedia.org/wiki/Mikoyan
https://www.encyclopedia.com/doc/1G2-2690200084.html
https://tass.com/defense/1459039
https://www.aerotime.aero/articles/31202-sukhoi-mig-merger-russia-uac/amp
https://en.wikipedia.org/wiki/Mikoyan-Gurevich_MiG-15
https://en.wikipedia.org/wiki/Mikoyan-Gurevich_MiG-21
https://en.wikipedia.org/wiki/Mikoyan_MiG-29
https://en.wikipedia.org/wiki/Mikoyan_MiG-31'
 WHERE code = 'MIG'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1939::smallint, 2022::smallint, 'Moscou, Russie', 'Moscow, Russia', 'Société absorbée en 2022 par le groupe public russe OAK ; la marque MiG est conservée.', 'Company absorbed in 2022 by the Russian state-controlled group UAC; the MiG brand is retained.', 'Le 8 décembre 1939, un bureau d''études est créé au sein de l''usine d''aviation n° 1 de Moscou, avec des ingénieurs venus de l''équipe Polikarpov. Artem Mikoyan le dirige, Mikhaïl Gourevitch le seconde : leurs initiales donnent le nom MiG. Évacué en octobre 1941, il devient l''OKB-155, un bureau d''études expérimental d''État.

Après la guerre, il se consacre surtout aux chasseurs à réaction. Le MiG-15, dont les prototypes volent avec un moteur britannique Rolls-Royce Nene, affronte les avions des Nations unies en Corée dès novembre 1950. Le MiG-21 devient l''avion à réaction supersonique le plus produit de l''histoire, avec plus de 11 000 exemplaires, dont une partie construite en Inde et en Tchécoslovaquie. Suivent le MiG-23 à aile à géométrie variable, l''intercepteur MiG-25, son successeur le MiG-31, et le MiG-29, utilisé par plus de trente pays.

Gourevitch se retire en 1964 et Mikoyan meurt en 1970 ; Rostislav Beliakov prend la suite. En 1995, le bureau fusionne avec ses usines pour former MAPO-MiG, rebaptisé RSK MiG quelques années plus tard. L''entreprise rejoint en 2006 le groupe public OAK, qui réunit les avionneurs russes. Elle perd son existence juridique propre en 2022, en même temps que Sukhoi, mais ses avions gardent leur nom.', 'On 8 December 1939 a design department was set up inside Aviation Plant No. 1 in Moscow, staffed with engineers from the Polikarpov team. Artem Mikoyan led it with Mikhail Gurevich as his deputy, and their initials gave the name MiG. Evacuated in October 1941, it became OKB-155, a state experimental design bureau.

After the war it concentrated on jet fighters. The MiG-15, whose prototypes flew with a British Rolls-Royce Nene engine, met United Nations aircraft over Korea from November 1950. The MiG-21 became the most-produced supersonic jet in history, with more than 11,000 built, some of them in India and Czechoslovakia. It was followed by the swing-wing MiG-23, the MiG-25 interceptor, its successor the MiG-31, and the MiG-29, which more than thirty countries have flown.

Gurevich retired in 1964 and Mikoyan died in 1970; Rostislav Belyakov took over. In 1995 the bureau merged with its factories to form MAPO-MiG, renamed RSK MiG a few years later. In 2006 it joined United Aircraft Corporation (UAC), the state-controlled group that brought Russia''s aircraft makers together. It ceased to be a separate legal entity in 2022, at the same time as Sukhoi, but its aircraft keep their name.', 'https://en.wikipedia.org/wiki/Mikoyan
https://www.encyclopedia.com/doc/1G2-2690200084.html
https://tass.com/defense/1459039
https://www.aerotime.aero/articles/31202-sukhoi-mig-merger-russia-uac/amp
https://en.wikipedia.org/wiki/Mikoyan-Gurevich_MiG-15
https://en.wikipedia.org/wiki/Mikoyan-Gurevich_MiG-21
https://en.wikipedia.org/wiki/Mikoyan_MiG-29
https://en.wikipedia.org/wiki/Mikoyan_MiG-31');

UPDATE manufacturer SET founded = 1928::smallint,
       ended = 1967::smallint,
       place = 'Los Angeles (Californie), États-Unis',
       place_en = 'Los Angeles, California, United States',
       fate = 'Fusionnée en 1967 avec Rockwell-Standard pour former North American Rockwell.',
       fate_en = 'Merged with Rockwell-Standard in 1967 to form North American Rockwell.',
       history = 'North American Aviation naît en décembre 1928 comme société financière : Clement Keys y rassemble des participations dans des compagnies aériennes et des avionneurs. General Motors en prend le contrôle en 1933. L''année suivante, la loi oblige à séparer transport et construction ; sous la direction de James Kindelberger, l''entreprise devient un avionneur, établi à Los Angeles. La guerre fait sa fortune, avec l''avion d''entraînement T-6 et le chasseur P-51 Mustang.

En 1946, l''effectif est tombé de 91 000 à 5 000 personnes. Le F-86 Sabre, à ailes en flèche, relance la maison : il vole le 1er octobre 1947 et dépasse 8 000 exemplaires. General Motors se retire en 1948. Le F-100 Super Sabre, en 1953, est le premier chasseur de l''US Air Force supersonique en vol horizontal. L''US Navy reçoit pour sa part l''avion d''attaque A-5 Vigilante.

North American explore aussi les très grandes vitesses. L''avion-fusée X-15 atteint Mach 6,7 en 1967 et le XB-70 Valkyrie vole en 1964. Chargée aussi du vaisseau Apollo, l''entreprise fusionne en 1967 avec l''équipementier automobile Rockwell-Standard. Le groupe devient Rockwell International en 1973, fait voler le bombardier B-1 l''année suivante, puis cède ses activités aérospatiales et de défense à Boeing en décembre 1996.',
       history_en = 'North American Aviation began in December 1928 as a holding company, in which Clement Keys gathered stakes in airlines and aircraft makers. General Motors took control in 1933. The following year the law forced air transport and manufacturing apart; under James Kindelberger the firm became an aircraft builder, established in Los Angeles. The war made its fortune, with the T-6 trainer and the P-51 Mustang fighter.

By 1946 the workforce had fallen from 91,000 to 5,000. The swept-wing F-86 Sabre revived the company: it flew on 1 October 1947, and more than 8,000 were built. General Motors pulled out in 1948. The F-100 Super Sabre of 1953 was the first US Air Force fighter able to fly supersonically in level flight. The US Navy, for its part, received the A-5 Vigilante attack aircraft.

North American also explored very high speeds. The X-15 rocket plane reached Mach 6.7 in 1967, and the XB-70 Valkyrie flew in 1964. Also responsible for the Apollo spacecraft, the company merged in 1967 with the automotive supplier Rockwell-Standard. The group became Rockwell International in 1973, flew the B-1 bomber the following year, then sold its aerospace and defence businesses to Boeing in December 1996.',
       sources = 'https://en.wikipedia.org/wiki/North_American_Aviation
https://centennialofflight.net/essay/Aerospace/NorthAmerican/Aero37.htm
https://www.boeing.com/features/2026/04/3-california-companies-that-helped-shape-boeing
https://en.wikipedia.org/wiki/North_American_F-100_Super_Sabre
https://en.wikipedia.org/wiki/North_American_X-15
https://en.wikipedia.org/wiki/Rockwell_International
https://en.wikipedia.org/wiki/Rockwell_B-1_Lancer'
 WHERE code = 'NAA'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1928::smallint, 1967::smallint, 'Los Angeles (Californie), États-Unis', 'Los Angeles, California, United States', 'Fusionnée en 1967 avec Rockwell-Standard pour former North American Rockwell.', 'Merged with Rockwell-Standard in 1967 to form North American Rockwell.', 'North American Aviation naît en décembre 1928 comme société financière : Clement Keys y rassemble des participations dans des compagnies aériennes et des avionneurs. General Motors en prend le contrôle en 1933. L''année suivante, la loi oblige à séparer transport et construction ; sous la direction de James Kindelberger, l''entreprise devient un avionneur, établi à Los Angeles. La guerre fait sa fortune, avec l''avion d''entraînement T-6 et le chasseur P-51 Mustang.

En 1946, l''effectif est tombé de 91 000 à 5 000 personnes. Le F-86 Sabre, à ailes en flèche, relance la maison : il vole le 1er octobre 1947 et dépasse 8 000 exemplaires. General Motors se retire en 1948. Le F-100 Super Sabre, en 1953, est le premier chasseur de l''US Air Force supersonique en vol horizontal. L''US Navy reçoit pour sa part l''avion d''attaque A-5 Vigilante.

North American explore aussi les très grandes vitesses. L''avion-fusée X-15 atteint Mach 6,7 en 1967 et le XB-70 Valkyrie vole en 1964. Chargée aussi du vaisseau Apollo, l''entreprise fusionne en 1967 avec l''équipementier automobile Rockwell-Standard. Le groupe devient Rockwell International en 1973, fait voler le bombardier B-1 l''année suivante, puis cède ses activités aérospatiales et de défense à Boeing en décembre 1996.', 'North American Aviation began in December 1928 as a holding company, in which Clement Keys gathered stakes in airlines and aircraft makers. General Motors took control in 1933. The following year the law forced air transport and manufacturing apart; under James Kindelberger the firm became an aircraft builder, established in Los Angeles. The war made its fortune, with the T-6 trainer and the P-51 Mustang fighter.

By 1946 the workforce had fallen from 91,000 to 5,000. The swept-wing F-86 Sabre revived the company: it flew on 1 October 1947, and more than 8,000 were built. General Motors pulled out in 1948. The F-100 Super Sabre of 1953 was the first US Air Force fighter able to fly supersonically in level flight. The US Navy, for its part, received the A-5 Vigilante attack aircraft.

North American also explored very high speeds. The X-15 rocket plane reached Mach 6.7 in 1967, and the XB-70 Valkyrie flew in 1964. Also responsible for the Apollo spacecraft, the company merged in 1967 with the automotive supplier Rockwell-Standard. The group became Rockwell International in 1973, flew the B-1 bomber the following year, then sold its aerospace and defence businesses to Boeing in December 1996.', 'https://en.wikipedia.org/wiki/North_American_Aviation
https://centennialofflight.net/essay/Aerospace/NorthAmerican/Aero37.htm
https://www.boeing.com/features/2026/04/3-california-companies-that-helped-shape-boeing
https://en.wikipedia.org/wiki/North_American_F-100_Super_Sabre
https://en.wikipedia.org/wiki/North_American_X-15
https://en.wikipedia.org/wiki/Rockwell_International
https://en.wikipedia.org/wiki/Rockwell_B-1_Lancer');

UPDATE manufacturer SET founded = 1939::smallint,
       ended = NULL::smallint,
       place = 'West Falls Church (Virginie), États-Unis',
       place_en = 'West Falls Church, Virginia, United States',
       fate = 'Devenue Northrop Grumman en 1994 par le rachat de Grumman, toujours en activité.',
       fate_en = 'Became Northrop Grumman in 1994 when it bought Grumman; still in business.',
       history = 'Jack Northrop a déjà lancé deux sociétés, absorbées par d''autres groupes, quand il fonde Northrop Aircraft en 1939 à Hawthorne, en Californie. Il y poursuit son idée d''aile volante, un avion sans fuselage ni queue. Les bombardiers YB-35 et YB-49 volent après la guerre, mais l''US Air Force abandonne le programme en 1950. Jack Northrop quitte l''entreprise fin 1952 ; elle devient Northrop Corporation à la fin de la décennie.

La maison vit alors du chasseur F-89 Scorpion, puis de deux appareils légers qui volent en 1959 : l''avion d''entraînement T-38 Talon, commandé à plus de 1 100 exemplaires, et le F-5 Freedom Fighter, utilisé par une trentaine de pays. Son YF-17 Cobra perd face au F-16, mais sert de base au F/A-18 de McDonnell Douglas. L''aile volante revient avec le B-2 Spirit, bombardier furtif commandé en 1981 et essayé en vol en 1989.

En avril 1994, Northrop achète Grumman et prend le nom de Northrop Grumman. Le rachat de Ryan, en 1999, lui apporte le drone RQ-4 Global Hawk, qui avait volé un an plus tôt. Le groupe construit aujourd''hui le B-21 Raider, dont le premier vol date du 10 novembre 2023.',
       history_en = 'Jack Northrop had already launched two companies, both absorbed by other groups, when he founded Northrop Aircraft in Hawthorne, California, in 1939. There he pursued his idea of the flying wing, an aircraft with neither fuselage nor tail. The YB-35 and YB-49 bombers flew after the war, but the US Air Force dropped the programme in 1950. Jack Northrop left at the end of 1952, and the firm became Northrop Corporation late in the decade.

The company then lived on the F-89 Scorpion fighter, followed by two light aircraft that flew in 1959: the T-38 Talon trainer, of which more than 1,100 were ordered, and the F-5 Freedom Fighter, flown by some thirty countries. Its YF-17 Cobra lost to the F-16 but became the basis of McDonnell Douglas''s F/A-18. The flying wing returned with the B-2 Spirit, a stealth bomber ordered in 1981 and first flown in 1989.

In April 1994 Northrop bought Grumman and took the name Northrop Grumman. The purchase of Ryan in 1999 brought in the RQ-4 Global Hawk drone, which had flown a year earlier. The group now builds the B-21 Raider, which first flew on 10 November 2023.',
       sources = 'https://en.wikipedia.org/wiki/Northrop_Corporation
https://centennialofflight.net/essay/Aerospace/Northrop_modern/Aero41.htm
https://www.encyclopedia.com/books/politics-and-business-magazines/northrop-corporation
https://en.wikipedia.org/wiki/Northrop_Grumman
https://en.wikipedia.org/wiki/Northrop_YB-49
https://en.wikipedia.org/wiki/McDonnell_Douglas_F/A-18_Hornet
https://en.wikipedia.org/wiki/Northrop_Grumman_RQ-4_Global_Hawk
https://en.wikipedia.org/wiki/Northrop_Grumman_B-21_Raider'
 WHERE code = 'NOR'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1939::smallint, NULL::smallint, 'West Falls Church (Virginie), États-Unis', 'West Falls Church, Virginia, United States', 'Devenue Northrop Grumman en 1994 par le rachat de Grumman, toujours en activité.', 'Became Northrop Grumman in 1994 when it bought Grumman; still in business.', 'Jack Northrop a déjà lancé deux sociétés, absorbées par d''autres groupes, quand il fonde Northrop Aircraft en 1939 à Hawthorne, en Californie. Il y poursuit son idée d''aile volante, un avion sans fuselage ni queue. Les bombardiers YB-35 et YB-49 volent après la guerre, mais l''US Air Force abandonne le programme en 1950. Jack Northrop quitte l''entreprise fin 1952 ; elle devient Northrop Corporation à la fin de la décennie.

La maison vit alors du chasseur F-89 Scorpion, puis de deux appareils légers qui volent en 1959 : l''avion d''entraînement T-38 Talon, commandé à plus de 1 100 exemplaires, et le F-5 Freedom Fighter, utilisé par une trentaine de pays. Son YF-17 Cobra perd face au F-16, mais sert de base au F/A-18 de McDonnell Douglas. L''aile volante revient avec le B-2 Spirit, bombardier furtif commandé en 1981 et essayé en vol en 1989.

En avril 1994, Northrop achète Grumman et prend le nom de Northrop Grumman. Le rachat de Ryan, en 1999, lui apporte le drone RQ-4 Global Hawk, qui avait volé un an plus tôt. Le groupe construit aujourd''hui le B-21 Raider, dont le premier vol date du 10 novembre 2023.', 'Jack Northrop had already launched two companies, both absorbed by other groups, when he founded Northrop Aircraft in Hawthorne, California, in 1939. There he pursued his idea of the flying wing, an aircraft with neither fuselage nor tail. The YB-35 and YB-49 bombers flew after the war, but the US Air Force dropped the programme in 1950. Jack Northrop left at the end of 1952, and the firm became Northrop Corporation late in the decade.

The company then lived on the F-89 Scorpion fighter, followed by two light aircraft that flew in 1959: the T-38 Talon trainer, of which more than 1,100 were ordered, and the F-5 Freedom Fighter, flown by some thirty countries. Its YF-17 Cobra lost to the F-16 but became the basis of McDonnell Douglas''s F/A-18. The flying wing returned with the B-2 Spirit, a stealth bomber ordered in 1981 and first flown in 1989.

In April 1994 Northrop bought Grumman and took the name Northrop Grumman. The purchase of Ryan in 1999 brought in the RQ-4 Global Hawk drone, which had flown a year earlier. The group now builds the B-21 Raider, which first flew on 10 November 2023.', 'https://en.wikipedia.org/wiki/Northrop_Corporation
https://centennialofflight.net/essay/Aerospace/Northrop_modern/Aero41.htm
https://www.encyclopedia.com/books/politics-and-business-magazines/northrop-corporation
https://en.wikipedia.org/wiki/Northrop_Grumman
https://en.wikipedia.org/wiki/Northrop_YB-49
https://en.wikipedia.org/wiki/McDonnell_Douglas_F/A-18_Hornet
https://en.wikipedia.org/wiki/Northrop_Grumman_RQ-4_Global_Hawk
https://en.wikipedia.org/wiki/Northrop_Grumman_B-21_Raider');

UPDATE manufacturer SET founded = 1939::smallint,
       ended = NULL::smallint,
       place = 'Stans, Suisse',
       place_en = 'Stans, Switzerland',
       fate = 'Toujours en activité à Stans ; vendue à des investisseurs suisses en décembre 2000, elle produit avions d''école et d''affaires.',
       fate_en = 'Still in business in Stans; sold to Swiss investors in December 2000, it builds training and business aircraft.',
       history = 'Pilatus est fondée le 16 décembre 1939 à Stans, en Suisse centrale, par l''industriel Emil Georg Bührle et le marchand d''armes autrichien Antoine Gazda, avec l''appui du groupe Elektrobank. Il s''agit alors de servir l''aviation militaire suisse, d''abord par des travaux de réparation et de modification. Bührle en prend seul le contrôle en 1942.

L''avion d''entraînement devient sa spécialité. Le Pilatus P-2 vole en avril 1945, suivi du Pilatus P-3, tous deux livrés à l''armée suisse. Le Pilatus PC-6 Porter, avion de transport capable de se poser sur des terrains très courts, ouvre en 1959 un second domaine. Dérivé du P-3, le Pilatus PC-7 à turbopropulseur se vend à plus de vingt forces aériennes, et le Pilatus PC-9 prolonge ce succès. Certains PC-7 sont armés par leurs utilisateurs : en 1978, la presse révèle leur emploi dans des missions de guerre, ce qui déclenche en Suisse l''« affaire Pilatus ».

En décembre 2000, le groupe Oerlikon-Bührle, devenu Unaxis, vend l''entreprise à des investisseurs suisses. Le Pilatus PC-21 vole en 2002 et équipe notamment la Suisse, la France, l''Espagne et l''Australie. L''US Air Force emploie de son côté le monomoteur PC-12 sous le nom d''U-28A. Pilatus construit aussi le jet d''affaires PC-24.',
       history_en = 'Pilatus was founded on 16 December 1939 in Stans, central Switzerland, by the industrialist Emil Georg Bührle and the Austrian arms dealer Antoine Gazda, with backing from the Elektrobank group. Its purpose was to serve Swiss military aviation, at first through repair and modification work. Bührle took sole control in 1942.

Training aircraft became its speciality. The Pilatus P-2 flew in April 1945 and was followed by the Pilatus P-3; both were delivered to the Swiss forces. In 1959 the Pilatus PC-6 Porter, a transport able to use very short airstrips, opened a second line of business. The turboprop Pilatus PC-7, derived from the P-3, went on to serve more than twenty air forces, and the Pilatus PC-9 built on that success. Some operators armed their PC-7s. In 1978 the press revealed their use on combat missions, which set off the "Pilatus affair" in Switzerland.

In December 2000 the Oerlikon-Bührle group, by then renamed Unaxis, sold the company to Swiss investors. The Pilatus PC-21 flew in 2002 and now serves in Switzerland, France, Spain and Australia, among others. The US Air Force, for its part, flies the single-engined PC-12 as the U-28A. Pilatus also builds the PC-24 business jet.',
       sources = 'https://en.wikipedia.org/wiki/Pilatus_Aircraft
https://hls-dhs-dss.ch/fr/articles/041935/2023-05-23/
https://pilatus-aircraft.com/en/pilatus/heritage
https://en.wikipedia.org/wiki/Pilatus_PC-7
https://en.wikipedia.org/wiki/Pilatus_PC-21'
 WHERE code = 'PIL'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1939::smallint, NULL::smallint, 'Stans, Suisse', 'Stans, Switzerland', 'Toujours en activité à Stans ; vendue à des investisseurs suisses en décembre 2000, elle produit avions d''école et d''affaires.', 'Still in business in Stans; sold to Swiss investors in December 2000, it builds training and business aircraft.', 'Pilatus est fondée le 16 décembre 1939 à Stans, en Suisse centrale, par l''industriel Emil Georg Bührle et le marchand d''armes autrichien Antoine Gazda, avec l''appui du groupe Elektrobank. Il s''agit alors de servir l''aviation militaire suisse, d''abord par des travaux de réparation et de modification. Bührle en prend seul le contrôle en 1942.

L''avion d''entraînement devient sa spécialité. Le Pilatus P-2 vole en avril 1945, suivi du Pilatus P-3, tous deux livrés à l''armée suisse. Le Pilatus PC-6 Porter, avion de transport capable de se poser sur des terrains très courts, ouvre en 1959 un second domaine. Dérivé du P-3, le Pilatus PC-7 à turbopropulseur se vend à plus de vingt forces aériennes, et le Pilatus PC-9 prolonge ce succès. Certains PC-7 sont armés par leurs utilisateurs : en 1978, la presse révèle leur emploi dans des missions de guerre, ce qui déclenche en Suisse l''« affaire Pilatus ».

En décembre 2000, le groupe Oerlikon-Bührle, devenu Unaxis, vend l''entreprise à des investisseurs suisses. Le Pilatus PC-21 vole en 2002 et équipe notamment la Suisse, la France, l''Espagne et l''Australie. L''US Air Force emploie de son côté le monomoteur PC-12 sous le nom d''U-28A. Pilatus construit aussi le jet d''affaires PC-24.', 'Pilatus was founded on 16 December 1939 in Stans, central Switzerland, by the industrialist Emil Georg Bührle and the Austrian arms dealer Antoine Gazda, with backing from the Elektrobank group. Its purpose was to serve Swiss military aviation, at first through repair and modification work. Bührle took sole control in 1942.

Training aircraft became its speciality. The Pilatus P-2 flew in April 1945 and was followed by the Pilatus P-3; both were delivered to the Swiss forces. In 1959 the Pilatus PC-6 Porter, a transport able to use very short airstrips, opened a second line of business. The turboprop Pilatus PC-7, derived from the P-3, went on to serve more than twenty air forces, and the Pilatus PC-9 built on that success. Some operators armed their PC-7s. In 1978 the press revealed their use on combat missions, which set off the "Pilatus affair" in Switzerland.

In December 2000 the Oerlikon-Bührle group, by then renamed Unaxis, sold the company to Swiss investors. The Pilatus PC-21 flew in 2002 and now serves in Switzerland, France, Spain and Australia, among others. The US Air Force, for its part, flies the single-engined PC-12 as the U-28A. Pilatus also builds the PC-24 business jet.', 'https://en.wikipedia.org/wiki/Pilatus_Aircraft
https://hls-dhs-dss.ch/fr/articles/041935/2023-05-23/
https://pilatus-aircraft.com/en/pilatus/heritage
https://en.wikipedia.org/wiki/Pilatus_PC-7
https://en.wikipedia.org/wiki/Pilatus_PC-21');

UPDATE manufacturer SET founded = 1938::smallint,
       ended = NULL::smallint,
       place = 'Mielec, Pologne',
       place_en = 'Mielec, Poland',
       fate = 'Toujours en activité : filiale de Sikorsky depuis 2007, elle appartient au groupe Lockheed Martin depuis 2015.',
       fate_en = 'Still in business: a Sikorsky subsidiary since 2007, it has belonged to the Lockheed Martin group since 2015.',
       history = 'L''usine de Mielec, dans le sud-est de la Pologne, naît en 1938 comme deuxième usine de cellules des Państwowe Zakłady Lotnicze (PZL), les ateliers aéronautiques d''État. Elle assemble des bombardiers PZL.37 Łoś à partir de mars 1939. Occupée dès septembre, elle travaille ensuite pour Heinkel, avant de revenir à la Pologne en juillet 1945.

Rebaptisée WSK en 1949, elle devient le plus grand constructeur d''avions du pays. Elle produit sous licence les chasseurs soviétiques MiG-15 et MiG-17, appelés Lim en Pologne, puis plus de 11 000 biplans An-2. Elle fournit aussi à l''armée polonaise ses avions d''école : le PZL TS-8 Bies à hélice, puis le PZL TS-11 Iskra, premier avion à réaction de conception polonaise, construit à plus de 420 exemplaires jusqu''en 1987 et exporté en Inde. Son successeur désigné, le PZL I-22 Iryda, n''a pas la même fortune : 17 appareils seulement sont construits, et l''armée y renonce après un accident mortel survenu en 1996.

Fragilisée par la chute des commandes de l''Est, l''usine est confiée en 1998 à une nouvelle société d''État. L''américain Sikorsky la rachète en 2007, puis passe lui-même chez Lockheed Martin en 2015. Mielec assemble aujourd''hui des hélicoptères S-70i Black Hawk, fabrique des éléments de F-16 et conserve le PZL M28 Skytruck, bimoteur de transport issu de l''An-28 soviétique.',
       history_en = 'The Mielec factory in south-eastern Poland was set up in 1938 as the second airframe plant of Państwowe Zakłady Lotnicze (PZL), the state aviation works. It began assembling PZL.37 Łoś bombers in March 1939. Occupied that September, it then worked for Heinkel before returning to Polish control in July 1945.

Renamed WSK in 1949, it became the country''s largest aircraft producer. It built the Soviet MiG-15 and MiG-17 fighters under licence as the Lim series, and later more than 11,000 An-2 biplanes. It also supplied the Polish forces with trainers: the propeller-driven PZL TS-8 Bies, then the PZL TS-11 Iskra, the first jet designed in Poland, of which more than 420 were built up to 1987, some of them for India. Its intended successor, the PZL I-22 Iryda, fared less well. Only 17 were completed, and the air force gave it up after a fatal accident in 1996.

Weakened by the fall in Eastern orders, the factory passed to a new state-owned company in 1998. Sikorsky of the United States bought it in 2007 and was itself acquired by Lockheed Martin in 2015. Mielec now assembles S-70i Black Hawk helicopters, makes F-16 components and still offers the PZL M28 Skytruck, a twin-engined transport developed from the Soviet An-28.',
       sources = 'https://en.wikipedia.org/wiki/PZL_Mielec
https://pzlmielec.pl/en/company/company-profile-and-history
https://pl.wikipedia.org/wiki/Polskie_Zak%C5%82ady_Lotnicze
https://en.wikipedia.org/wiki/PZL_I-22_Iryda
https://en.wikipedia.org/wiki/PZL_TS-11_Iskra
https://flightglobal.com/sikorsky-breathes-new-life-into-pzl-mielec/93841.article'
 WHERE code = 'PZL'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1938::smallint, NULL::smallint, 'Mielec, Pologne', 'Mielec, Poland', 'Toujours en activité : filiale de Sikorsky depuis 2007, elle appartient au groupe Lockheed Martin depuis 2015.', 'Still in business: a Sikorsky subsidiary since 2007, it has belonged to the Lockheed Martin group since 2015.', 'L''usine de Mielec, dans le sud-est de la Pologne, naît en 1938 comme deuxième usine de cellules des Państwowe Zakłady Lotnicze (PZL), les ateliers aéronautiques d''État. Elle assemble des bombardiers PZL.37 Łoś à partir de mars 1939. Occupée dès septembre, elle travaille ensuite pour Heinkel, avant de revenir à la Pologne en juillet 1945.

Rebaptisée WSK en 1949, elle devient le plus grand constructeur d''avions du pays. Elle produit sous licence les chasseurs soviétiques MiG-15 et MiG-17, appelés Lim en Pologne, puis plus de 11 000 biplans An-2. Elle fournit aussi à l''armée polonaise ses avions d''école : le PZL TS-8 Bies à hélice, puis le PZL TS-11 Iskra, premier avion à réaction de conception polonaise, construit à plus de 420 exemplaires jusqu''en 1987 et exporté en Inde. Son successeur désigné, le PZL I-22 Iryda, n''a pas la même fortune : 17 appareils seulement sont construits, et l''armée y renonce après un accident mortel survenu en 1996.

Fragilisée par la chute des commandes de l''Est, l''usine est confiée en 1998 à une nouvelle société d''État. L''américain Sikorsky la rachète en 2007, puis passe lui-même chez Lockheed Martin en 2015. Mielec assemble aujourd''hui des hélicoptères S-70i Black Hawk, fabrique des éléments de F-16 et conserve le PZL M28 Skytruck, bimoteur de transport issu de l''An-28 soviétique.', 'The Mielec factory in south-eastern Poland was set up in 1938 as the second airframe plant of Państwowe Zakłady Lotnicze (PZL), the state aviation works. It began assembling PZL.37 Łoś bombers in March 1939. Occupied that September, it then worked for Heinkel before returning to Polish control in July 1945.

Renamed WSK in 1949, it became the country''s largest aircraft producer. It built the Soviet MiG-15 and MiG-17 fighters under licence as the Lim series, and later more than 11,000 An-2 biplanes. It also supplied the Polish forces with trainers: the propeller-driven PZL TS-8 Bies, then the PZL TS-11 Iskra, the first jet designed in Poland, of which more than 420 were built up to 1987, some of them for India. Its intended successor, the PZL I-22 Iryda, fared less well. Only 17 were completed, and the air force gave it up after a fatal accident in 1996.

Weakened by the fall in Eastern orders, the factory passed to a new state-owned company in 1998. Sikorsky of the United States bought it in 2007 and was itself acquired by Lockheed Martin in 2015. Mielec now assembles S-70i Black Hawk helicopters, makes F-16 components and still offers the PZL M28 Skytruck, a twin-engined transport developed from the Soviet An-28.', 'https://en.wikipedia.org/wiki/PZL_Mielec
https://pzlmielec.pl/en/company/company-profile-and-history
https://pl.wikipedia.org/wiki/Polskie_Zak%C5%82ady_Lotnicze
https://en.wikipedia.org/wiki/PZL_I-22_Iryda
https://en.wikipedia.org/wiki/PZL_TS-11_Iskra
https://flightglobal.com/sikorsky-breathes-new-life-into-pzl-mielec/93841.article');

UPDATE manufacturer SET founded = 1931::smallint,
       ended = 1965::smallint,
       place = 'Farmingdale (New York), États-Unis',
       place_en = 'Farmingdale, New York, United States',
       fate = 'Rachetée par Fairchild en juillet 1965, elle devient une division de Fairchild Hiller.',
       fate_en = 'Bought by Fairchild in July 1965, it became a division of Fairchild Hiller.',
       history = 'Republic Aviation est l''héritière de Seversky Aircraft, fondée en 1931 par le pilote et ingénieur d''origine russe Alexander de Seversky. En 1939, le conseil d''administration l''écarte à cause des pertes accumulées et la société prend le nom de Republic. À Farmingdale, près de New York, l''ingénieur Alexander Kartveli y dessine le P-47 Thunderbolt, chasseur lourd construit à plus de 15 000 exemplaires pendant la Seconde Guerre mondiale.

Après 1945, l''avion de reconnaissance Republic XF-12 Rainbow est abandonné et l''hydravion civil Seabee se vend à perte. Le F-84 Thunderjet, qui vole en février 1946, redresse les comptes. Ce chasseur-bombardier sert en Corée et dans les armées de l''OTAN ; sa version F-84G est le premier chasseur ravitaillable en vol et peut emporter une arme nucléaire. Le F-84F Thunderstreak lui donne ensuite des ailes en flèche.

Le F-105 Thunderchief, qui vole en 1955, est la dernière création indépendante de la maison. Ce chasseur-bombardier supersonique mène une grande part des frappes contre le Nord-Vietnam : sur 833 exemplaires construits, 397 sont perdus pendant cette guerre. Faute de nouveau programme, Republic tente sans succès de se diversifier. Fairchild la rachète en juillet 1965 ; son nom survit un temps dans Fairchild Republic, constructeur de l''A-10 Thunderbolt II.',
       history_en = 'Republic Aviation was the heir of Seversky Aircraft, founded in 1931 by the Russian-born pilot and engineer Alexander de Seversky. In 1939 the board removed him because of mounting losses, and the company was renamed Republic. At Farmingdale, near New York, the engineer Alexander Kartveli designed the P-47 Thunderbolt, a heavy fighter of which more than 15,000 were built during the Second World War.

After 1945 the Republic XF-12 Rainbow reconnaissance aircraft was dropped and the civilian Seabee amphibian lost money. The F-84 Thunderjet, first flown in February 1946, put the company back on its feet. This fighter-bomber served in Korea and with NATO air forces; its F-84G version was the first fighter able to refuel in flight and could carry a nuclear weapon. The F-84F Thunderstreak then introduced swept wings.

The F-105 Thunderchief, first flown in 1955, was the company''s last independent design. This supersonic fighter-bomber carried out a large share of the strikes against North Vietnam: of 833 built, 397 were lost during that war. With no new programme to follow, Republic tried to diversify, without success. Fairchild bought it in July 1965; its name lived on for a time in Fairchild Republic, builder of the A-10 Thunderbolt II.',
       sources = 'https://en.wikipedia.org/wiki/Republic_Aviation
https://centennialofflight.net/essay/Aerospace/Republic/Aero43.htm
https://centennialofflight.net/essay/Aerospace/Fairchild/Aero25.htm
https://en.wikipedia.org/wiki/Fairchild_Republic_A-10_Thunderbolt_II'
 WHERE code = 'REP'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1931::smallint, 1965::smallint, 'Farmingdale (New York), États-Unis', 'Farmingdale, New York, United States', 'Rachetée par Fairchild en juillet 1965, elle devient une division de Fairchild Hiller.', 'Bought by Fairchild in July 1965, it became a division of Fairchild Hiller.', 'Republic Aviation est l''héritière de Seversky Aircraft, fondée en 1931 par le pilote et ingénieur d''origine russe Alexander de Seversky. En 1939, le conseil d''administration l''écarte à cause des pertes accumulées et la société prend le nom de Republic. À Farmingdale, près de New York, l''ingénieur Alexander Kartveli y dessine le P-47 Thunderbolt, chasseur lourd construit à plus de 15 000 exemplaires pendant la Seconde Guerre mondiale.

Après 1945, l''avion de reconnaissance Republic XF-12 Rainbow est abandonné et l''hydravion civil Seabee se vend à perte. Le F-84 Thunderjet, qui vole en février 1946, redresse les comptes. Ce chasseur-bombardier sert en Corée et dans les armées de l''OTAN ; sa version F-84G est le premier chasseur ravitaillable en vol et peut emporter une arme nucléaire. Le F-84F Thunderstreak lui donne ensuite des ailes en flèche.

Le F-105 Thunderchief, qui vole en 1955, est la dernière création indépendante de la maison. Ce chasseur-bombardier supersonique mène une grande part des frappes contre le Nord-Vietnam : sur 833 exemplaires construits, 397 sont perdus pendant cette guerre. Faute de nouveau programme, Republic tente sans succès de se diversifier. Fairchild la rachète en juillet 1965 ; son nom survit un temps dans Fairchild Republic, constructeur de l''A-10 Thunderbolt II.', 'Republic Aviation was the heir of Seversky Aircraft, founded in 1931 by the Russian-born pilot and engineer Alexander de Seversky. In 1939 the board removed him because of mounting losses, and the company was renamed Republic. At Farmingdale, near New York, the engineer Alexander Kartveli designed the P-47 Thunderbolt, a heavy fighter of which more than 15,000 were built during the Second World War.

After 1945 the Republic XF-12 Rainbow reconnaissance aircraft was dropped and the civilian Seabee amphibian lost money. The F-84 Thunderjet, first flown in February 1946, put the company back on its feet. This fighter-bomber served in Korea and with NATO air forces; its F-84G version was the first fighter able to refuel in flight and could carry a nuclear weapon. The F-84F Thunderstreak then introduced swept wings.

The F-105 Thunderchief, first flown in 1955, was the company''s last independent design. This supersonic fighter-bomber carried out a large share of the strikes against North Vietnam: of 833 built, 397 were lost during that war. With no new programme to follow, Republic tried to diversify, without success. Fairchild bought it in July 1965; its name lived on for a time in Fairchild Republic, builder of the A-10 Thunderbolt II.', 'https://en.wikipedia.org/wiki/Republic_Aviation
https://centennialofflight.net/essay/Aerospace/Republic/Aero43.htm
https://centennialofflight.net/essay/Aerospace/Fairchild/Aero25.htm
https://en.wikipedia.org/wiki/Fairchild_Republic_A-10_Thunderbolt_II');

UPDATE manufacturer SET founded = 1934::smallint,
       ended = 1999::smallint,
       place = 'San Diego (Californie), États-Unis',
       place_en = 'San Diego, California, United States',
       fate = 'Devenue Teledyne Ryan en 1969, puis rachetée en 1999 par Northrop Grumman, qui a repris ses drones.',
       fate_en = 'Became Teledyne Ryan in 1969 and was bought in 1999 by Northrop Grumman, which took over its drones.',
       history = 'T. Claude Ryan se lance dans l''aviation à San Diego en 1922. Il vend ses parts de cette première affaire en 1926, avant qu''elle ne construise le Spirit of St. Louis de Charles Lindbergh. La Ryan Aeronautical Company, fondée en 1934, est donc une autre entreprise. Elle débute avec des avions-écoles, dont le PT-22, commandé pendant la guerre.

Le Ryan FR Fireball, qui vole en 1944, associe un moteur à pistons et un réacteur ; c''est le premier avion de l''US Navy doté d''un réacteur, mais 66 seulement sont construits. Ryan explore ensuite le décollage vertical : le X-13 Vertijet, qui se pose sur la queue, puis le Ryan XV-5 Vertifan, étudié pour l''armée de Terre américaine.

Sa spécialité durable est toutefois l''avion sans pilote. Le Ryan Firebee, cible à réaction essayée en 1951, est produit à plus de 7 000 exemplaires. Une version de reconnaissance, le Model 147, accomplit 3 435 missions au-dessus de la Chine, du Nord-Viêt Nam et de la Corée du Nord entre 1964 et 1975. Teledyne achète l''entreprise à la fin des années 1960 et la rebaptise Teledyne Ryan. Elle conçoit encore le grand drone de surveillance Global Hawk, qui vole en février 1998. Northrop Grumman la rachète en juillet 1999, pour environ 140 millions de dollars, et poursuit ce programme.',
       history_en = 'T. Claude Ryan went into aviation in San Diego in 1922. He sold his share of that first business in 1926, before it built Charles Lindbergh''s Spirit of St. Louis. The Ryan Aeronautical Company, founded in 1934, was therefore a different firm. It started with trainers, including the PT-22, ordered in quantity during the war.

The Ryan FR Fireball, first flown in 1944, combined a piston engine with a jet. It was the US Navy''s first aircraft with a jet engine, but only 66 were built. Ryan then explored vertical take-off with experimental machines: the X-13 Vertijet, which landed on its tail, and later the Ryan XV-5 Vertifan, developed for the US Army.

Its lasting speciality, however, was the pilotless aircraft. More than 7,000 examples were built of the Ryan Firebee, a jet-powered target first tested in 1951. A reconnaissance version, the Model 147, flew 3,435 missions over China, North Vietnam and North Korea between 1964 and 1975. Teledyne bought the company at the end of the 1960s and renamed it Teledyne Ryan. It went on to design the large Global Hawk surveillance drone, which flew in February 1998. Northrop Grumman bought the business in July 1999 for about 140 million dollars and carried on with that programme.',
       sources = 'https://en.wikipedia.org/wiki/Ryan_Aeronautical
https://en.wikipedia.org/wiki/T._Claude_Ryan
https://sandiegoairandspace.org/collection/item/ryan-aeronautical-collection
https://en.wikipedia.org/wiki/Ryan_Firebee
https://en.wikipedia.org/wiki/Ryan_Model_147
https://en.wikipedia.org/wiki/Northrop_Grumman_RQ-4_Global_Hawk
https://flightglobal.com/northrop-grumman-scoops-up-ryan/26472.article
https://aviationweek.com/northrop-grumman-completes-acquisition-ryan-aeronautical'
 WHERE code = 'RYA'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1934::smallint, 1999::smallint, 'San Diego (Californie), États-Unis', 'San Diego, California, United States', 'Devenue Teledyne Ryan en 1969, puis rachetée en 1999 par Northrop Grumman, qui a repris ses drones.', 'Became Teledyne Ryan in 1969 and was bought in 1999 by Northrop Grumman, which took over its drones.', 'T. Claude Ryan se lance dans l''aviation à San Diego en 1922. Il vend ses parts de cette première affaire en 1926, avant qu''elle ne construise le Spirit of St. Louis de Charles Lindbergh. La Ryan Aeronautical Company, fondée en 1934, est donc une autre entreprise. Elle débute avec des avions-écoles, dont le PT-22, commandé pendant la guerre.

Le Ryan FR Fireball, qui vole en 1944, associe un moteur à pistons et un réacteur ; c''est le premier avion de l''US Navy doté d''un réacteur, mais 66 seulement sont construits. Ryan explore ensuite le décollage vertical : le X-13 Vertijet, qui se pose sur la queue, puis le Ryan XV-5 Vertifan, étudié pour l''armée de Terre américaine.

Sa spécialité durable est toutefois l''avion sans pilote. Le Ryan Firebee, cible à réaction essayée en 1951, est produit à plus de 7 000 exemplaires. Une version de reconnaissance, le Model 147, accomplit 3 435 missions au-dessus de la Chine, du Nord-Viêt Nam et de la Corée du Nord entre 1964 et 1975. Teledyne achète l''entreprise à la fin des années 1960 et la rebaptise Teledyne Ryan. Elle conçoit encore le grand drone de surveillance Global Hawk, qui vole en février 1998. Northrop Grumman la rachète en juillet 1999, pour environ 140 millions de dollars, et poursuit ce programme.', 'T. Claude Ryan went into aviation in San Diego in 1922. He sold his share of that first business in 1926, before it built Charles Lindbergh''s Spirit of St. Louis. The Ryan Aeronautical Company, founded in 1934, was therefore a different firm. It started with trainers, including the PT-22, ordered in quantity during the war.

The Ryan FR Fireball, first flown in 1944, combined a piston engine with a jet. It was the US Navy''s first aircraft with a jet engine, but only 66 were built. Ryan then explored vertical take-off with experimental machines: the X-13 Vertijet, which landed on its tail, and later the Ryan XV-5 Vertifan, developed for the US Army.

Its lasting speciality, however, was the pilotless aircraft. More than 7,000 examples were built of the Ryan Firebee, a jet-powered target first tested in 1951. A reconnaissance version, the Model 147, flew 3,435 missions over China, North Vietnam and North Korea between 1964 and 1975. Teledyne bought the company at the end of the 1960s and renamed it Teledyne Ryan. It went on to design the large Global Hawk surveillance drone, which flew in February 1998. Northrop Grumman bought the business in July 1999 for about 140 million dollars and carried on with that programme.', 'https://en.wikipedia.org/wiki/Ryan_Aeronautical
https://en.wikipedia.org/wiki/T._Claude_Ryan
https://sandiegoairandspace.org/collection/item/ryan-aeronautical-collection
https://en.wikipedia.org/wiki/Ryan_Firebee
https://en.wikipedia.org/wiki/Ryan_Model_147
https://en.wikipedia.org/wiki/Northrop_Grumman_RQ-4_Global_Hawk
https://flightglobal.com/northrop-grumman-scoops-up-ryan/26472.article
https://aviationweek.com/northrop-grumman-completes-acquisition-ryan-aeronautical');

UPDATE manufacturer SET founded = 1937::smallint,
       ended = NULL::smallint,
       place = 'Linköping, Suède',
       place_en = 'Linköping, Sweden',
       fate = 'Toujours en activité : groupe de défense coté, dont Investor AB (famille Wallenberg) est le premier actionnaire.',
       fate_en = 'Still in business: a listed defence group whose largest shareholder is Investor AB (Wallenberg family).',
       history = 'Svenska Aeroplan Aktiebolaget, abrégé en SAAB, est fondée en avril 1937 à Trollhättan pour concevoir et construire des avions de combat. La Suède vient de décider de renforcer son aviation et veut fabriquer elle-même ses armes autant que possible. En 1939, l''entreprise absorbe sa concurrente ASJA et installe son siège à Linköping, où se trouve toujours son activité aéronautique ; le siège du groupe est aujourd''hui à Stockholm.

Saab fournit dès lors à la Suède plusieurs générations d''avions de combat. Le Saab 29 Tunnan, qui vole en 1948, est le premier chasseur à aile en flèche produit en Europe occidentale après la guerre. Le Saab 35 Draken adopte une aile en double delta, d''abord essayée sur le petit Saab 210. Comme le Saab 37 Viggen après lui, il est conçu pour opérer depuis des routes aménagées. Le Saab JAS 39 Gripen, qui vole en 1988, est exporté notamment en Hongrie, en Afrique du Sud, en Thaïlande et au Brésil.

L''entreprise produit aussi des automobiles à partir de 1947 et s''unit au constructeur de camions Scania-Vabis à la fin des années 1960. L''automobile est séparée en 1990, Scania en 1995. Recentrée sur la défense, Saab achète le groupe Celsius en 1999-2000, puis les chantiers navals Kockums en 2014. Elle propose aussi l''avion de surveillance Saab GlobalEye.',
       history_en = 'Svenska Aeroplan Aktiebolaget, or SAAB, was founded in Trollhättan in April 1937 to design and build combat aircraft. Sweden had just decided to strengthen its air force and wanted to make its own weapons as far as possible. In 1939 the company absorbed its competitor ASJA and moved its head office to Linköping, which is still home to its aircraft business; the group''s headquarters are now in Stockholm.

From then on Saab supplied Sweden with several generations of combat aircraft. The Saab 29 Tunnan, first flown in 1948, was the first swept-wing fighter produced in Western Europe after the war. The Saab 35 Draken has a double delta wing, first tested on the small Saab 210. Like the later Saab 37 Viggen, it was designed to operate from specially prepared roads. The Saab JAS 39 Gripen, which flew in 1988, has been exported to countries including Hungary, South Africa, Thailand and Brazil.

The company also made cars from 1947 and joined forces with the truck maker Scania-Vabis in the late 1960s. The car business was separated in 1990 and Scania in 1995. Refocused on defence, Saab bought the Celsius group in 1999-2000 and the Kockums shipyards in 2014. It also offers the Saab GlobalEye surveillance aircraft.',
       sources = 'https://www.saab.com/about/history
https://en.wikipedia.org/wiki/Saab_AB
https://en.wikipedia.org/wiki/Saab_29_Tunnan
https://en.wikipedia.org/wiki/Saab_35_Draken
https://en.wikipedia.org/wiki/Saab_37_Viggen
https://en.wikipedia.org/wiki/Saab_JAS_39_Gripen
https://en.wikipedia.org/wiki/Saab_GlobalEye
https://en.wikipedia.org/wiki/Saab_Kockums'
 WHERE code = 'SAAB'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1937::smallint, NULL::smallint, 'Linköping, Suède', 'Linköping, Sweden', 'Toujours en activité : groupe de défense coté, dont Investor AB (famille Wallenberg) est le premier actionnaire.', 'Still in business: a listed defence group whose largest shareholder is Investor AB (Wallenberg family).', 'Svenska Aeroplan Aktiebolaget, abrégé en SAAB, est fondée en avril 1937 à Trollhättan pour concevoir et construire des avions de combat. La Suède vient de décider de renforcer son aviation et veut fabriquer elle-même ses armes autant que possible. En 1939, l''entreprise absorbe sa concurrente ASJA et installe son siège à Linköping, où se trouve toujours son activité aéronautique ; le siège du groupe est aujourd''hui à Stockholm.

Saab fournit dès lors à la Suède plusieurs générations d''avions de combat. Le Saab 29 Tunnan, qui vole en 1948, est le premier chasseur à aile en flèche produit en Europe occidentale après la guerre. Le Saab 35 Draken adopte une aile en double delta, d''abord essayée sur le petit Saab 210. Comme le Saab 37 Viggen après lui, il est conçu pour opérer depuis des routes aménagées. Le Saab JAS 39 Gripen, qui vole en 1988, est exporté notamment en Hongrie, en Afrique du Sud, en Thaïlande et au Brésil.

L''entreprise produit aussi des automobiles à partir de 1947 et s''unit au constructeur de camions Scania-Vabis à la fin des années 1960. L''automobile est séparée en 1990, Scania en 1995. Recentrée sur la défense, Saab achète le groupe Celsius en 1999-2000, puis les chantiers navals Kockums en 2014. Elle propose aussi l''avion de surveillance Saab GlobalEye.', 'Svenska Aeroplan Aktiebolaget, or SAAB, was founded in Trollhättan in April 1937 to design and build combat aircraft. Sweden had just decided to strengthen its air force and wanted to make its own weapons as far as possible. In 1939 the company absorbed its competitor ASJA and moved its head office to Linköping, which is still home to its aircraft business; the group''s headquarters are now in Stockholm.

From then on Saab supplied Sweden with several generations of combat aircraft. The Saab 29 Tunnan, first flown in 1948, was the first swept-wing fighter produced in Western Europe after the war. The Saab 35 Draken has a double delta wing, first tested on the small Saab 210. Like the later Saab 37 Viggen, it was designed to operate from specially prepared roads. The Saab JAS 39 Gripen, which flew in 1988, has been exported to countries including Hungary, South Africa, Thailand and Brazil.

The company also made cars from 1947 and joined forces with the truck maker Scania-Vabis in the late 1960s. The car business was separated in 1990 and Scania in 1995. Refocused on defence, Saab bought the Celsius group in 1999-2000 and the Kockums shipyards in 2014. It also offers the Saab GlobalEye surveillance aircraft.', 'https://www.saab.com/about/history
https://en.wikipedia.org/wiki/Saab_AB
https://en.wikipedia.org/wiki/Saab_29_Tunnan
https://en.wikipedia.org/wiki/Saab_35_Draken
https://en.wikipedia.org/wiki/Saab_37_Viggen
https://en.wikipedia.org/wiki/Saab_JAS_39_Gripen
https://en.wikipedia.org/wiki/Saab_GlobalEye
https://en.wikipedia.org/wiki/Saab_Kockums');

UPDATE manufacturer SET founded = 1951::smallint,
       ended = NULL::smallint,
       place = 'Shenyang, Chine',
       place_en = 'Shenyang, China',
       fate = 'Toujours en activité, filiale du groupe public AVIC, cotée à Shanghai depuis 2018.',
       fate_en = 'Still active, a subsidiary of the state group AVIC, listed in Shanghai since 2018.',
       history = 'Fondée en 1951 sous le nom d''usine 112, d''abord tenue secrète, l''entreprise de Shenyang est le plus ancien avionneur de la République populaire de Chine. Elle apprend son métier avec les Soviétiques : le Shenyang J-5, un MiG-17F construit sous licence, vole le 19 juillet 1956. Le Shenyang J-6, tiré du MiG-19, prend sa suite.

La rupture avec Moscou oblige ensuite les ingénieurs chinois à travailler seuls. Le Shenyang J-8, intercepteur biréacteur qui agrandit la formule du MiG-21, vole en juillet 1969. La Révolution culturelle désorganise le programme, et l''avion n''entre en service qu''en 1980. En 1996, un accord avec la Russie ouvre une nouvelle période : Shenyang assemble le Su-27 sous le nom de Shenyang J-11, puis en développe ses propres versions.

De cette lignée vient le Shenyang J-15, premier vol en 2009, avion embarqué mis au point à partir du J-11 et d''un prototype de Su-33 acheté à l''Ukraine. L''entreprise travaille aussi sur les avions furtifs : le démonstrateur FC-31, à l''origine du Shenyang J-35, vole en octobre 2012. Filiale du groupe public AVIC, elle entre à la Bourse de Shanghai en janvier 2018, après un regroupement avec une autre filiale déjà cotée, et AVIC la présente alors comme le premier constructeur d''avions militaires coté en Chine.',
       history_en = 'Founded in 1951 as Factory 112, at first a classified site, the Shenyang company is the oldest aircraft manufacturer in the People''s Republic of China. It learned its trade from the Soviets: the Shenyang J-5, a MiG-17F built under licence, flew on 19 July 1956. The Shenyang J-6, based on the MiG-19, followed.

The break with Moscow then left Chinese engineers to work alone. The Shenyang J-8, a twin-engined interceptor that scaled up the MiG-21 layout, flew in July 1969. The Cultural Revolution disrupted the programme, and the aircraft did not enter service until 1980. In 1996 an agreement with Russia opened a new period: Shenyang assembled the Su-27 as the Shenyang J-11, then developed versions of its own.

That line led to the Shenyang J-15, first flown in 2009, a carrier-based aircraft developed from the J-11 and from an Su-33 prototype bought from Ukraine. The company has also worked on stealth aircraft: the FC-31 demonstrator, from which the Shenyang J-35 derives, flew in October 2012. A subsidiary of the state group AVIC, it joined the Shanghai stock exchange in January 2018 after a merger with another AVIC company that was already listed. AVIC described it at the time as the first military aircraft maker to go public in China.',
       sources = 'https://en.wikipedia.org/wiki/Shenyang_Aircraft_Corporation
https://en.wikipedia.org/wiki/Shenyang_J-5
https://en.wikipedia.org/wiki/Shenyang_J-8
https://en.wikipedia.org/wiki/Shenyang_J-15
https://en.wikipedia.org/wiki/Shenyang_J-35
https://idsa.in/?p=92783
https://www.chinadaily.com.cn/a/201801/16/WS5a5d35c6a3102c394518f60c.html'
 WHERE code = 'SAC'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1951::smallint, NULL::smallint, 'Shenyang, Chine', 'Shenyang, China', 'Toujours en activité, filiale du groupe public AVIC, cotée à Shanghai depuis 2018.', 'Still active, a subsidiary of the state group AVIC, listed in Shanghai since 2018.', 'Fondée en 1951 sous le nom d''usine 112, d''abord tenue secrète, l''entreprise de Shenyang est le plus ancien avionneur de la République populaire de Chine. Elle apprend son métier avec les Soviétiques : le Shenyang J-5, un MiG-17F construit sous licence, vole le 19 juillet 1956. Le Shenyang J-6, tiré du MiG-19, prend sa suite.

La rupture avec Moscou oblige ensuite les ingénieurs chinois à travailler seuls. Le Shenyang J-8, intercepteur biréacteur qui agrandit la formule du MiG-21, vole en juillet 1969. La Révolution culturelle désorganise le programme, et l''avion n''entre en service qu''en 1980. En 1996, un accord avec la Russie ouvre une nouvelle période : Shenyang assemble le Su-27 sous le nom de Shenyang J-11, puis en développe ses propres versions.

De cette lignée vient le Shenyang J-15, premier vol en 2009, avion embarqué mis au point à partir du J-11 et d''un prototype de Su-33 acheté à l''Ukraine. L''entreprise travaille aussi sur les avions furtifs : le démonstrateur FC-31, à l''origine du Shenyang J-35, vole en octobre 2012. Filiale du groupe public AVIC, elle entre à la Bourse de Shanghai en janvier 2018, après un regroupement avec une autre filiale déjà cotée, et AVIC la présente alors comme le premier constructeur d''avions militaires coté en Chine.', 'Founded in 1951 as Factory 112, at first a classified site, the Shenyang company is the oldest aircraft manufacturer in the People''s Republic of China. It learned its trade from the Soviets: the Shenyang J-5, a MiG-17F built under licence, flew on 19 July 1956. The Shenyang J-6, based on the MiG-19, followed.

The break with Moscow then left Chinese engineers to work alone. The Shenyang J-8, a twin-engined interceptor that scaled up the MiG-21 layout, flew in July 1969. The Cultural Revolution disrupted the programme, and the aircraft did not enter service until 1980. In 1996 an agreement with Russia opened a new period: Shenyang assembled the Su-27 as the Shenyang J-11, then developed versions of its own.

That line led to the Shenyang J-15, first flown in 2009, a carrier-based aircraft developed from the J-11 and from an Su-33 prototype bought from Ukraine. The company has also worked on stealth aircraft: the FC-31 demonstrator, from which the Shenyang J-35 derives, flew in October 2012. A subsidiary of the state group AVIC, it joined the Shanghai stock exchange in January 2018 after a merger with another AVIC company that was already listed. AVIC described it at the time as the first military aircraft maker to go public in China.', 'https://en.wikipedia.org/wiki/Shenyang_Aircraft_Corporation
https://en.wikipedia.org/wiki/Shenyang_J-5
https://en.wikipedia.org/wiki/Shenyang_J-8
https://en.wikipedia.org/wiki/Shenyang_J-15
https://en.wikipedia.org/wiki/Shenyang_J-35
https://idsa.in/?p=92783
https://www.chinadaily.com.cn/a/201801/16/WS5a5d35c6a3102c394518f60c.html');

UPDATE manufacturer SET founded = 1908::smallint,
       ended = NULL::smallint,
       place = 'Belfast, Royaume-Uni',
       place_en = 'Belfast, United Kingdom',
       fate = 'Toujours en activité à Belfast, filiale de Boeing depuis décembre 2025, spécialisée dans les structures d''avions.',
       fate_en = 'Still active in Belfast as a Boeing subsidiary since December 2025, making aircraft structures.',
       history = 'Les frères Eustace et Oswald Short fabriquent des ballons avant de s''associer à leur frère Horace, en novembre 1908, pour construire des avions. Short Brothers, installée plus tard à Rochester, se spécialise dans les hydravions, jusqu''au Sunderland de la Seconde Guerre mondiale. Une société commune avec les chantiers navals Harland and Wolff ouvre une usine à Belfast en 1936. L''État nationalise l''entreprise en 1943 et regroupe ses activités à Belfast en 1948.

Dès lors, Shorts alterne recherche et avions de transport. Le Short SC.1, essayé en 1957, est le premier avion à réaction britannique à décollage vertical ; ses résultats profitent au futur Harrier. Le Short Belfast, gros cargo de 1964, n''est construit qu''à dix exemplaires, tous pour la Royal Air Force. Le Short SC.7 Skyvan, plus modeste, ouvre une lignée dont descend le Short C-23 Sherpa, acheté par l''armée de l''air puis par l''armée de terre des États-Unis. Le Shorts Tucano, adaptation d''un avion brésilien d''Embraer, succède au Jet Provost dans les écoles britanniques et y reste jusqu''en 2019.

Privatisée en 1989, l''entreprise est vendue au canadien Bombardier, puis à l''américain Spirit AeroSystems en 2020. Le partage de Spirit entre Boeing et Airbus, en décembre 2025, divise le site de Belfast : la part de Boeing garde le nom de Short Brothers et fabrique des éléments d''avions.',
       history_en = 'Brothers Eustace and Oswald Short made balloons before their brother Horace joined them in November 1908 to build aeroplanes. Short Brothers, later based at Rochester, specialised in seaplanes and flying boats, up to the Sunderland of the Second World War. A joint company with the shipbuilders Harland and Wolff brought a factory to Belfast in 1936. The government nationalised the firm in 1943, and operations were concentrated in Belfast in 1948.

From then on Shorts alternated between research and transport aircraft. The Short SC.1, first flown in 1957, was the first British vertical take-off jet aeroplane, and its results helped the future Harrier. Only ten examples of the Short Belfast, a heavy freighter of 1964, were built, all for the Royal Air Force. The smaller Short SC.7 Skyvan began a line that led to the Short C-23 Sherpa, bought by the US Air Force and then the US Army. The Shorts Tucano, adapted from a Brazilian Embraer design, followed the Jet Provost in British training schools and stayed until 2019.

Privatised in 1989, the company was sold to Canada''s Bombardier, then to the American firm Spirit AeroSystems in 2020. When Spirit was divided between Boeing and Airbus in December 2025, the Belfast site was split: Boeing''s share keeps the Short Brothers name and makes aircraft structures.',
       sources = 'https://en.wikipedia.org/wiki/Short_Brothers
https://www.boeing.co.uk/news-releases/2025/boeing-expands-uk-footprint-following-completion-of-spirit-aeros
https://www.flightglobal.com/aerospace/spirit-carve-up-complete-as-boeing-and-airbus-take-on-key-sites/165616.article
https://en.wikipedia.org/wiki/Short_SC.1
https://en.wikipedia.org/wiki/Short_Belfast
https://en.wikipedia.org/wiki/Short_C-23_Sherpa
https://en.wikipedia.org/wiki/Short_Tucano'
 WHERE code = 'SHO'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1908::smallint, NULL::smallint, 'Belfast, Royaume-Uni', 'Belfast, United Kingdom', 'Toujours en activité à Belfast, filiale de Boeing depuis décembre 2025, spécialisée dans les structures d''avions.', 'Still active in Belfast as a Boeing subsidiary since December 2025, making aircraft structures.', 'Les frères Eustace et Oswald Short fabriquent des ballons avant de s''associer à leur frère Horace, en novembre 1908, pour construire des avions. Short Brothers, installée plus tard à Rochester, se spécialise dans les hydravions, jusqu''au Sunderland de la Seconde Guerre mondiale. Une société commune avec les chantiers navals Harland and Wolff ouvre une usine à Belfast en 1936. L''État nationalise l''entreprise en 1943 et regroupe ses activités à Belfast en 1948.

Dès lors, Shorts alterne recherche et avions de transport. Le Short SC.1, essayé en 1957, est le premier avion à réaction britannique à décollage vertical ; ses résultats profitent au futur Harrier. Le Short Belfast, gros cargo de 1964, n''est construit qu''à dix exemplaires, tous pour la Royal Air Force. Le Short SC.7 Skyvan, plus modeste, ouvre une lignée dont descend le Short C-23 Sherpa, acheté par l''armée de l''air puis par l''armée de terre des États-Unis. Le Shorts Tucano, adaptation d''un avion brésilien d''Embraer, succède au Jet Provost dans les écoles britanniques et y reste jusqu''en 2019.

Privatisée en 1989, l''entreprise est vendue au canadien Bombardier, puis à l''américain Spirit AeroSystems en 2020. Le partage de Spirit entre Boeing et Airbus, en décembre 2025, divise le site de Belfast : la part de Boeing garde le nom de Short Brothers et fabrique des éléments d''avions.', 'Brothers Eustace and Oswald Short made balloons before their brother Horace joined them in November 1908 to build aeroplanes. Short Brothers, later based at Rochester, specialised in seaplanes and flying boats, up to the Sunderland of the Second World War. A joint company with the shipbuilders Harland and Wolff brought a factory to Belfast in 1936. The government nationalised the firm in 1943, and operations were concentrated in Belfast in 1948.

From then on Shorts alternated between research and transport aircraft. The Short SC.1, first flown in 1957, was the first British vertical take-off jet aeroplane, and its results helped the future Harrier. Only ten examples of the Short Belfast, a heavy freighter of 1964, were built, all for the Royal Air Force. The smaller Short SC.7 Skyvan began a line that led to the Short C-23 Sherpa, bought by the US Air Force and then the US Army. The Shorts Tucano, adapted from a Brazilian Embraer design, followed the Jet Provost in British training schools and stayed until 2019.

Privatised in 1989, the company was sold to Canada''s Bombardier, then to the American firm Spirit AeroSystems in 2020. When Spirit was divided between Boeing and Airbus in December 2025, the Belfast site was split: Boeing''s share keeps the Short Brothers name and makes aircraft structures.', 'https://en.wikipedia.org/wiki/Short_Brothers
https://www.boeing.co.uk/news-releases/2025/boeing-expands-uk-footprint-following-completion-of-spirit-aeros
https://www.flightglobal.com/aerospace/spirit-carve-up-complete-as-boeing-and-airbus-take-on-key-sites/165616.article
https://en.wikipedia.org/wiki/Short_SC.1
https://en.wikipedia.org/wiki/Short_Belfast
https://en.wikipedia.org/wiki/Short_C-23_Sherpa
https://en.wikipedia.org/wiki/Short_Tucano');

UPDATE manufacturer SET founded = 1936::smallint,
       ended = 1957::smallint,
       place = 'Courbevoie, France',
       place_en = 'Courbevoie, France',
       fate = 'Fusionnée avec la SNCASE le 1er mars 1957 pour former Sud-Aviation, intégrée à Aérospatiale en 1970.',
       fate_en = 'Merged with SNCASE on 1 March 1957 to form Sud Aviation, which became part of Aérospatiale in 1970.',
       history = 'La Société nationale des constructions aéronautiques du Sud-Ouest naît le 16 novembre 1936 de la nationalisation de l''industrie aéronautique française. Elle réunit des usines de Blériot, de Marcel Bloch, de Lioré et Olivier et de plusieurs sociétés de la région bordelaise. En 1941, elle absorbe la SNCAO, son homologue de l''Ouest, et regroupe ses bureaux d''études à Cannes.

Des études menées clandestinement pendant l''Occupation sous la direction de Lucien Servanty aboutissent au SNCASO SO.6000 Triton. Le 11 novembre 1946, il devient le premier avion à réaction de conception française à voler. La société construit aussi le bimoteur de transport Sud-Ouest Bretagne et explore des voies peu communes, comme le SNCASO Trident, intercepteur qui associe deux petits turboréacteurs à un moteur-fusée.

Son principal succès militaire est le Vautour II, biréacteur qui vole en 1952. Il est décliné en avion d''attaque, en bombardier et en chasseur tout temps. Sur 149 exemplaires construits, l''armée de l''air en reçoit 112 et Israël, seul client étranger, 31. La SNCASO disparaît le 1er mars 1957, quand elle fusionne avec la SNCASE pour former Sud-Aviation. Le Trident est abandonné l''année suivante, l''armée de l''air ayant choisi le Mirage III.',
       history_en = 'Société nationale des constructions aéronautiques du Sud-Ouest was created on 16 November 1936, when France nationalised its aircraft industry. It brought together factories from Blériot, Marcel Bloch, Lioré et Olivier and several firms in the Bordeaux area. In 1941 it absorbed SNCAO, its counterpart in western France, and gathered its design offices in Cannes.

Clandestine studies led by Lucien Servanty during the Occupation resulted in the SNCASO SO.6000 Triton. On 11 November 1946 it became the first French-designed jet aircraft to fly. The company also built the twin-engined Sud-Ouest Bretagne transport and explored unusual ideas such as the SNCASO Trident, an interceptor that combined two small turbojets with a rocket engine.

Its main military success was the Vautour II, a twin-jet that first flew in 1952. It was produced as an attack aircraft, a bomber and an all-weather fighter. Of the 149 built, 112 went to the French Air Force and 31 to Israel, the only foreign customer. SNCASO disappeared on 1 March 1957, when it merged with SNCASE to form Sud Aviation. The Trident was abandoned the following year, the air force having chosen the Mirage III.',
       sources = 'https://en.wikipedia.org/wiki/SNCASO
https://fr.wikipedia.org/wiki/Soci%C3%A9t%C3%A9_nationale_des_constructions_a%C3%A9ronautiques_du_Sud-Ouest
https://en.wikipedia.org/wiki/Sud-Ouest_Vautour
https://en.wikipedia.org/wiki/SNCASO_Trident
https://en.wikipedia.org/wiki/Sud-Ouest_Triton
https://en.wikipedia.org/wiki/Sud_Aviation'
 WHERE code = 'SNCASO'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1936::smallint, 1957::smallint, 'Courbevoie, France', 'Courbevoie, France', 'Fusionnée avec la SNCASE le 1er mars 1957 pour former Sud-Aviation, intégrée à Aérospatiale en 1970.', 'Merged with SNCASE on 1 March 1957 to form Sud Aviation, which became part of Aérospatiale in 1970.', 'La Société nationale des constructions aéronautiques du Sud-Ouest naît le 16 novembre 1936 de la nationalisation de l''industrie aéronautique française. Elle réunit des usines de Blériot, de Marcel Bloch, de Lioré et Olivier et de plusieurs sociétés de la région bordelaise. En 1941, elle absorbe la SNCAO, son homologue de l''Ouest, et regroupe ses bureaux d''études à Cannes.

Des études menées clandestinement pendant l''Occupation sous la direction de Lucien Servanty aboutissent au SNCASO SO.6000 Triton. Le 11 novembre 1946, il devient le premier avion à réaction de conception française à voler. La société construit aussi le bimoteur de transport Sud-Ouest Bretagne et explore des voies peu communes, comme le SNCASO Trident, intercepteur qui associe deux petits turboréacteurs à un moteur-fusée.

Son principal succès militaire est le Vautour II, biréacteur qui vole en 1952. Il est décliné en avion d''attaque, en bombardier et en chasseur tout temps. Sur 149 exemplaires construits, l''armée de l''air en reçoit 112 et Israël, seul client étranger, 31. La SNCASO disparaît le 1er mars 1957, quand elle fusionne avec la SNCASE pour former Sud-Aviation. Le Trident est abandonné l''année suivante, l''armée de l''air ayant choisi le Mirage III.', 'Société nationale des constructions aéronautiques du Sud-Ouest was created on 16 November 1936, when France nationalised its aircraft industry. It brought together factories from Blériot, Marcel Bloch, Lioré et Olivier and several firms in the Bordeaux area. In 1941 it absorbed SNCAO, its counterpart in western France, and gathered its design offices in Cannes.

Clandestine studies led by Lucien Servanty during the Occupation resulted in the SNCASO SO.6000 Triton. On 11 November 1946 it became the first French-designed jet aircraft to fly. The company also built the twin-engined Sud-Ouest Bretagne transport and explored unusual ideas such as the SNCASO Trident, an interceptor that combined two small turbojets with a rocket engine.

Its main military success was the Vautour II, a twin-jet that first flew in 1952. It was produced as an attack aircraft, a bomber and an all-weather fighter. Of the 149 built, 112 went to the French Air Force and 31 to Israel, the only foreign customer. SNCASO disappeared on 1 March 1957, when it merged with SNCASE to form Sud Aviation. The Trident was abandoned the following year, the air force having chosen the Mirage III.', 'https://en.wikipedia.org/wiki/SNCASO
https://fr.wikipedia.org/wiki/Soci%C3%A9t%C3%A9_nationale_des_constructions_a%C3%A9ronautiques_du_Sud-Ouest
https://en.wikipedia.org/wiki/Sud-Ouest_Vautour
https://en.wikipedia.org/wiki/SNCASO_Trident
https://en.wikipedia.org/wiki/Sud-Ouest_Triton
https://en.wikipedia.org/wiki/Sud_Aviation');

UPDATE manufacturer SET founded = 1950::smallint,
       ended = 1992::smallint,
       place = 'Mostar, Bosnie-Herzégovine',
       place_en = 'Mostar, Bosnia and Herzegovina',
       fate = 'Production arrêtée en 1992 par la guerre ; l''usine de Mostar a été dévastée et une partie de l''outillage emportée en Serbie.',
       fate_en = 'Production ended with the war in 1992; the Mostar plant was wrecked and some of its equipment taken to Serbia.',
       history = 'Soko, « faucon » en serbo-croate, naît à Mostar en 1950. À la fin des années 1940, la Yougoslavie veut éloigner une partie de son industrie de la Serbie et transfère en Herzégovine la section aéronautique d''Ikarus, installée jusque-là à Zemun, près de Belgrade. Le premier avion de la maison, le Soko 522, est d''ailleurs dû à une équipe d''ingénieurs d''Ikarus. Il vole en 1955 et sera produit à 110 exemplaires environ.

L''entreprise passe vite au réacteur. Conçu avec l''Institut technique de l''aéronautique, le Soko G-2 Galeb vole en 1961 et devient le premier avion à réaction yougoslave construit en grande série. Le Soko J-21 Jastreb en est la version d''attaque ; tous deux sont exportés en Libye et en Zambie. Un accord signé en 1971 avec la Roumanie donne naissance au Soko J-22 Orao, dont le jumeau roumain est l''IAR-93 Vultur. Le Soko G-4 Super Galeb suit en 1978. Soko construit aussi des hélicoptères Gazelle sous licence et emploie environ 8 000 personnes, sites secondaires compris.

Un chasseur supersonique, le Novi Avion, est en préparation quand la Yougoslavie se disloque. En 1992, l''usine se trouve en pleine zone de combat : la production cesse, les machines sont détruites, volées ou transportées chez Utva, à Pančevo. Elle ne reprendra pas la construction d''avions.',
       history_en = 'Soko, meaning "falcon", was formed in Mostar in 1950. In the late 1940s Yugoslavia wanted to move part of its industry out of Serbia, and it transferred to Herzegovina the aircraft section of Ikarus, until then based at Zemun near Belgrade. The firm''s first aeroplane, the Soko 522, was in fact the work of a team of Ikarus engineers. It flew in 1955 and about 110 were built.

The company soon turned to jets. Designed with the Aeronautical Technical Institute, the Soko G-2 Galeb flew in 1961 and became the first Yugoslav jet to be built in quantity. The Soko J-21 Jastreb was its attack version, and both were exported to Libya and Zambia. An agreement signed with Romania in 1971 led to the Soko J-22 Orao, whose Romanian twin is the IAR-93 Vultur. The Soko G-4 Super Galeb followed in 1978. Soko also built Gazelle helicopters under licence and employed about 8,000 people, counting its smaller plants.

A supersonic fighter, the Novi Avion, was in preparation when Yugoslavia broke apart. In 1992 the factory lay in the middle of the fighting: production stopped, and the machinery was destroyed, stolen or moved to Utva in Pančevo. It never built aircraft again.',
       sources = 'https://en.wikipedia.org/wiki/SOKO
https://reference-global.com/download/article/10.2478/tar-2025-0004.pdf
https://en.wikipedia.org/wiki/Soko_J-22_Orao'
 WHERE code = 'SOKO'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1950::smallint, 1992::smallint, 'Mostar, Bosnie-Herzégovine', 'Mostar, Bosnia and Herzegovina', 'Production arrêtée en 1992 par la guerre ; l''usine de Mostar a été dévastée et une partie de l''outillage emportée en Serbie.', 'Production ended with the war in 1992; the Mostar plant was wrecked and some of its equipment taken to Serbia.', 'Soko, « faucon » en serbo-croate, naît à Mostar en 1950. À la fin des années 1940, la Yougoslavie veut éloigner une partie de son industrie de la Serbie et transfère en Herzégovine la section aéronautique d''Ikarus, installée jusque-là à Zemun, près de Belgrade. Le premier avion de la maison, le Soko 522, est d''ailleurs dû à une équipe d''ingénieurs d''Ikarus. Il vole en 1955 et sera produit à 110 exemplaires environ.

L''entreprise passe vite au réacteur. Conçu avec l''Institut technique de l''aéronautique, le Soko G-2 Galeb vole en 1961 et devient le premier avion à réaction yougoslave construit en grande série. Le Soko J-21 Jastreb en est la version d''attaque ; tous deux sont exportés en Libye et en Zambie. Un accord signé en 1971 avec la Roumanie donne naissance au Soko J-22 Orao, dont le jumeau roumain est l''IAR-93 Vultur. Le Soko G-4 Super Galeb suit en 1978. Soko construit aussi des hélicoptères Gazelle sous licence et emploie environ 8 000 personnes, sites secondaires compris.

Un chasseur supersonique, le Novi Avion, est en préparation quand la Yougoslavie se disloque. En 1992, l''usine se trouve en pleine zone de combat : la production cesse, les machines sont détruites, volées ou transportées chez Utva, à Pančevo. Elle ne reprendra pas la construction d''avions.', 'Soko, meaning "falcon", was formed in Mostar in 1950. In the late 1940s Yugoslavia wanted to move part of its industry out of Serbia, and it transferred to Herzegovina the aircraft section of Ikarus, until then based at Zemun near Belgrade. The firm''s first aeroplane, the Soko 522, was in fact the work of a team of Ikarus engineers. It flew in 1955 and about 110 were built.

The company soon turned to jets. Designed with the Aeronautical Technical Institute, the Soko G-2 Galeb flew in 1961 and became the first Yugoslav jet to be built in quantity. The Soko J-21 Jastreb was its attack version, and both were exported to Libya and Zambia. An agreement signed with Romania in 1971 led to the Soko J-22 Orao, whose Romanian twin is the IAR-93 Vultur. The Soko G-4 Super Galeb followed in 1978. Soko also built Gazelle helicopters under licence and employed about 8,000 people, counting its smaller plants.

A supersonic fighter, the Novi Avion, was in preparation when Yugoslavia broke apart. In 1992 the factory lay in the middle of the fighting: production stopped, and the machinery was destroyed, stolen or moved to Utva in Pančevo. It never built aircraft again.', 'https://en.wikipedia.org/wiki/SOKO
https://reference-global.com/download/article/10.2478/tar-2025-0004.pdf
https://en.wikipedia.org/wiki/Soko_J-22_Orao');

UPDATE manufacturer SET founded = 1939::smallint,
       ended = 2022::smallint,
       place = 'Moscou, Russie',
       place_en = 'Moscow, Russia',
       fate = 'Société absorbée en 2022 par le groupe public russe OAK ; la marque Sukhoi est conservée.',
       fate_en = 'Company absorbed in 2022 by the Russian state-controlled group UAC; the Sukhoi brand is retained.',
       history = 'Pavel Sukhoi dirige une équipe de l''institut d''aérodynamique TsAGI lorsqu''une décision du gouvernement soviétique, le 29 juillet 1939, lui confie son propre bureau d''études. Il s''agit de lancer la production d''un bombardier léger, le futur Su-2. Tombé en disgrâce auprès de Staline, Sukhoi voit son bureau dissous en 1949 et retourne travailler chez Tupolev comme adjoint. Il ne retrouve une maison à son nom qu''en 1953, après la mort de Staline.

Ce second départ fonde sa place dans l''aviation militaire. Le bureau conçoit le Su-7, puis les intercepteurs à aile delta Su-9, Su-11 et Su-15, avant l''avion d''attaque Su-25. Pavel Sukhoi meurt en 1975. Deux ans plus tard vole le Su-27, chasseur lourd dont dérivent notamment le Su-30, le Su-33 embarqué, le Su-34 et le Su-35. La Chine en obtient la production sous licence en 1995.

Regroupée avec ses usines dans un ensemble industriel en 1996, l''entreprise rejoint OAK, le groupe public des avionneurs russes, en 2006. Le Su-57 vole en 2010. La société Sukhoi disparaît juridiquement en 2022 par fusion dans OAK, qui continue d''employer la marque.',
       history_en = 'Pavel Sukhoi was leading a team at the TsAGI aerodynamics institute when a Soviet government resolution of 29 July 1939 gave him a design bureau of his own. Its task was to put a light bomber, the future Su-2, into production. Sukhoi later fell out of favour with Stalin: his bureau was dissolved in 1949 and he went back to work for Tupolev as a deputy. Only in 1953, after Stalin''s death, was he allowed to re-establish it.

This second start secured his place in military aviation. The bureau designed the Su-7, then the delta-wing Su-9, Su-11 and Su-15 interceptors, and later the Su-25 attack aircraft. Pavel Sukhoi died in 1975. Two years later came the first flight of the Su-27, a heavy fighter from which the Su-30, the carrier-based Su-33, the Su-34 and the Su-35 were all derived. China obtained a production licence in 1995.

Grouped with its factories in an industrial combine in 1996, the company joined United Aircraft Corporation (UAC), the state-controlled group of Russian aircraft makers, in 2006. The Su-57 flew in 2010. Sukhoi ceased to exist as a legal entity in 2022, when it was merged into UAC, which still uses the brand.',
       sources = 'https://en.wikipedia.org/wiki/Sukhoi
https://www.fundinguniverse.com/company-histories/sukhoi-design-bureau-aviation-scientific-industrial-complex-history/
https://tass.com/defense/1459039
https://www.aerotime.aero/articles/31202-sukhoi-mig-merger-russia-uac/amp
https://en.wikipedia.org/wiki/Sukhoi_Su-27'
 WHERE code = 'SUK'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1939::smallint, 2022::smallint, 'Moscou, Russie', 'Moscow, Russia', 'Société absorbée en 2022 par le groupe public russe OAK ; la marque Sukhoi est conservée.', 'Company absorbed in 2022 by the Russian state-controlled group UAC; the Sukhoi brand is retained.', 'Pavel Sukhoi dirige une équipe de l''institut d''aérodynamique TsAGI lorsqu''une décision du gouvernement soviétique, le 29 juillet 1939, lui confie son propre bureau d''études. Il s''agit de lancer la production d''un bombardier léger, le futur Su-2. Tombé en disgrâce auprès de Staline, Sukhoi voit son bureau dissous en 1949 et retourne travailler chez Tupolev comme adjoint. Il ne retrouve une maison à son nom qu''en 1953, après la mort de Staline.

Ce second départ fonde sa place dans l''aviation militaire. Le bureau conçoit le Su-7, puis les intercepteurs à aile delta Su-9, Su-11 et Su-15, avant l''avion d''attaque Su-25. Pavel Sukhoi meurt en 1975. Deux ans plus tard vole le Su-27, chasseur lourd dont dérivent notamment le Su-30, le Su-33 embarqué, le Su-34 et le Su-35. La Chine en obtient la production sous licence en 1995.

Regroupée avec ses usines dans un ensemble industriel en 1996, l''entreprise rejoint OAK, le groupe public des avionneurs russes, en 2006. Le Su-57 vole en 2010. La société Sukhoi disparaît juridiquement en 2022 par fusion dans OAK, qui continue d''employer la marque.', 'Pavel Sukhoi was leading a team at the TsAGI aerodynamics institute when a Soviet government resolution of 29 July 1939 gave him a design bureau of his own. Its task was to put a light bomber, the future Su-2, into production. Sukhoi later fell out of favour with Stalin: his bureau was dissolved in 1949 and he went back to work for Tupolev as a deputy. Only in 1953, after Stalin''s death, was he allowed to re-establish it.

This second start secured his place in military aviation. The bureau designed the Su-7, then the delta-wing Su-9, Su-11 and Su-15 interceptors, and later the Su-25 attack aircraft. Pavel Sukhoi died in 1975. Two years later came the first flight of the Su-27, a heavy fighter from which the Su-30, the carrier-based Su-33, the Su-34 and the Su-35 were all derived. China obtained a production licence in 1995.

Grouped with its factories in an industrial combine in 1996, the company joined United Aircraft Corporation (UAC), the state-controlled group of Russian aircraft makers, in 2006. The Su-57 flew in 2010. Sukhoi ceased to exist as a legal entity in 2022, when it was merged into UAC, which still uses the brand.', 'https://en.wikipedia.org/wiki/Sukhoi
https://www.fundinguniverse.com/company-histories/sukhoi-design-bureau-aviation-scientific-industrial-complex-history/
https://tass.com/defense/1459039
https://www.aerotime.aero/articles/31202-sukhoi-mig-merger-russia-uac/amp
https://en.wikipedia.org/wiki/Sukhoi_Su-27');

UPDATE manufacturer SET founded = 1913::smallint,
       ended = 1960::smallint,
       place = 'Southampton, Royaume-Uni',
       place_en = 'Southampton, United Kingdom',
       fate = 'Marque de Vickers-Armstrongs, abandonnée quand celle-ci rejoint British Aircraft Corporation en 1960.',
       fate_en = 'A Vickers-Armstrongs brand, dropped when its parent joined the British Aircraft Corporation in 1960.',
       history = 'Noel Pemberton Billing lance en 1913 une fabrique d''hydravions à Woolston, un quartier de Southampton. Quand il cède ses parts en 1916, Hubert Scott-Paine et les autres dirigeants la rebaptisent Supermarine Aviation Works. Vickers la rachète en 1928 mais garde la marque. Sous la direction technique de R. J. Mitchell, elle gagne trois fois de suite la coupe Schneider, puis crée le Spitfire. Après les bombardements de 1940, les ingénieurs s''installent au manoir de Hursley, près de Winchester.

Après la guerre, Supermarine cherche sa place dans la chasse à réaction. Le Supermarine Attacker, essayé en juillet 1946, reprend l''aile d''un chasseur à hélice pour gagner du temps ; en août 1951, il devient le premier chasseur à réaction en service opérationnel dans l''aéronavale britannique, et le Pakistan l''achète aussi. Le Supermarine Swift bat le record du monde de vitesse en septembre 1953, mais des accidents le font retirer de la chasse au profit du Hunter. Seule sa version de reconnaissance trouve son emploi. Le Supermarine Scimitar, biréacteur embarqué qui vole en 1956, sert à l''attaque à basse altitude et peut emporter une bombe nucléaire. Les 76 avions de série sortent de l''usine de South Marston.

C''est le dernier avion de la marque. En 1960, Vickers-Armstrongs apporte ses activités aéronautiques à British Aircraft Corporation et le nom Supermarine est abandonné.',
       history_en = 'Noel Pemberton Billing started a seaplane works in 1913 at Woolston, a district of Southampton. When he sold his shares in 1916, Hubert Scott-Paine and the other directors renamed it Supermarine Aviation Works. Vickers bought it in 1928 but kept the brand. With R. J. Mitchell as its designer, it won the Schneider Trophy three times running and then created the Spitfire. After the bombing of 1940 the design team moved to Hursley House, near Winchester.

After the war Supermarine sought a place among jet fighter builders. The Supermarine Attacker, first flown in July 1946, reused the wing of a propeller-driven fighter to save time; in August 1951 it became the first jet fighter in operational service with the Fleet Air Arm, and Pakistan bought it too. The Supermarine Swift broke the world speed record in September 1953, but accidents led to its replacement as a fighter by the Hunter. Only its reconnaissance version found a useful role. The Supermarine Scimitar, a twin-engined carrier jet that flew in 1956, was used for low-level strike and could carry a nuclear bomb. The 76 production aircraft came from the South Marston factory.

It was the last aircraft to bear the name. In 1960 Vickers-Armstrongs brought its aircraft business into the British Aircraft Corporation, and the Supermarine name was dropped.',
       sources = 'https://en.wikipedia.org/wiki/Supermarine
https://www.gracesguide.co.uk/Supermarine_Aviation_Works
https://en.wikipedia.org/wiki/Supermarine_Attacker
https://en.wikipedia.org/wiki/Supermarine_Swift
https://en.wikipedia.org/wiki/Supermarine_Scimitar'
 WHERE code = 'SUP'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1913::smallint, 1960::smallint, 'Southampton, Royaume-Uni', 'Southampton, United Kingdom', 'Marque de Vickers-Armstrongs, abandonnée quand celle-ci rejoint British Aircraft Corporation en 1960.', 'A Vickers-Armstrongs brand, dropped when its parent joined the British Aircraft Corporation in 1960.', 'Noel Pemberton Billing lance en 1913 une fabrique d''hydravions à Woolston, un quartier de Southampton. Quand il cède ses parts en 1916, Hubert Scott-Paine et les autres dirigeants la rebaptisent Supermarine Aviation Works. Vickers la rachète en 1928 mais garde la marque. Sous la direction technique de R. J. Mitchell, elle gagne trois fois de suite la coupe Schneider, puis crée le Spitfire. Après les bombardements de 1940, les ingénieurs s''installent au manoir de Hursley, près de Winchester.

Après la guerre, Supermarine cherche sa place dans la chasse à réaction. Le Supermarine Attacker, essayé en juillet 1946, reprend l''aile d''un chasseur à hélice pour gagner du temps ; en août 1951, il devient le premier chasseur à réaction en service opérationnel dans l''aéronavale britannique, et le Pakistan l''achète aussi. Le Supermarine Swift bat le record du monde de vitesse en septembre 1953, mais des accidents le font retirer de la chasse au profit du Hunter. Seule sa version de reconnaissance trouve son emploi. Le Supermarine Scimitar, biréacteur embarqué qui vole en 1956, sert à l''attaque à basse altitude et peut emporter une bombe nucléaire. Les 76 avions de série sortent de l''usine de South Marston.

C''est le dernier avion de la marque. En 1960, Vickers-Armstrongs apporte ses activités aéronautiques à British Aircraft Corporation et le nom Supermarine est abandonné.', 'Noel Pemberton Billing started a seaplane works in 1913 at Woolston, a district of Southampton. When he sold his shares in 1916, Hubert Scott-Paine and the other directors renamed it Supermarine Aviation Works. Vickers bought it in 1928 but kept the brand. With R. J. Mitchell as its designer, it won the Schneider Trophy three times running and then created the Spitfire. After the bombing of 1940 the design team moved to Hursley House, near Winchester.

After the war Supermarine sought a place among jet fighter builders. The Supermarine Attacker, first flown in July 1946, reused the wing of a propeller-driven fighter to save time; in August 1951 it became the first jet fighter in operational service with the Fleet Air Arm, and Pakistan bought it too. The Supermarine Swift broke the world speed record in September 1953, but accidents led to its replacement as a fighter by the Hunter. Only its reconnaissance version found a useful role. The Supermarine Scimitar, a twin-engined carrier jet that flew in 1956, was used for low-level strike and could carry a nuclear bomb. The 76 production aircraft came from the South Marston factory.

It was the last aircraft to bear the name. In 1960 Vickers-Armstrongs brought its aircraft business into the British Aircraft Corporation, and the Supermarine name was dropped.', 'https://en.wikipedia.org/wiki/Supermarine
https://www.gracesguide.co.uk/Supermarine_Aviation_Works
https://en.wikipedia.org/wiki/Supermarine_Attacker
https://en.wikipedia.org/wiki/Supermarine_Swift
https://en.wikipedia.org/wiki/Supermarine_Scimitar');

UPDATE manufacturer SET founded = 1973::smallint,
       ended = NULL::smallint,
       place = 'Ankara (Kahramankazan), Turquie',
       place_en = 'Ankara (Kahramankazan), Turkey',
       fate = 'Toujours en activité, détenue par la Fondation des forces armées turques et l''agence publique des industries de défense.',
       fate_en = 'Still in business, owned by the Turkish Armed Forces Foundation and the state Defence Industry Agency.',
       history = 'L''entreprise d''État TUSAŞ est créée le 28 juin 1973 pour réduire la dépendance de la Turquie envers ses fournisseurs d''armement étrangers. Elle prend corps en 1984, lorsque Ankara choisit le chasseur F-16 : une société commune turco-américaine, TAI, est fondée pour 25 ans afin de le construire sur place. La production commence en 1987. En 2012, TAI a livré 308 de ces avions conçus par General Dynamics, la plupart à l''armée turque, les autres à l''Égypte.

En 2005, avant le terme prévu, les actionnaires turcs rachètent les parts étrangères, et TAI fusionne avec TUSAŞ. L''entreprise, qui se présente désormais sous le nom de Turkish Aerospace, entreprend alors de concevoir ses propres appareils. Le drone de reconnaissance TAI Anka vole en 2010, suivi en 2013 par l''avion d''entraînement à turbopropulseur TAI Hürkuş, puis en 2019 par le TAI Aksungur, drone bimoteur dérivé de l''Anka.

La décennie 2020 marque le passage au réacteur. Le TAI Hürjet, avion d''entraînement et d''attaque légère, vole en avril 2023 et l''Espagne en commande 30 fin 2025. Le TAI Kaan, chasseur destiné à remplacer les F-16 turcs, effectue son premier vol le 21 février 2024 ; ses premiers exemplaires utilisent un moteur américain F110, en attendant un moteur national.',
       history_en = 'The state company TUSAŞ was set up on 28 June 1973 to reduce Turkey''s dependence on foreign arms suppliers. It took shape in 1984, when Ankara chose the F-16 fighter and a Turkish-American joint venture, TAI, was formed for 25 years to build it locally. Production began in 1987. By 2012 TAI had delivered 308 of these General Dynamics-designed aircraft, most of them to the Turkish air force and the rest to Egypt.

In 2005, ahead of schedule, the Turkish shareholders bought out the foreign partners and TAI merged with TUSAŞ. The company, which now trades as Turkish Aerospace, then set about designing aircraft of its own. The TAI Anka reconnaissance drone flew in 2010. It was followed in 2013 by the TAI Hürkuş turboprop trainer and in 2019 by the TAI Aksungur, a twin-engined drone derived from the Anka.

The 2020s brought the move to jets. The TAI Hürjet, a trainer and light attack aircraft, flew in April 2023, and Spain ordered 30 at the end of 2025. The TAI Kaan, a fighter intended to replace Turkey''s F-16s, made its first flight on 21 February 2024. Early examples use an American F110 engine until a Turkish one is ready.',
       sources = 'https://en.wikipedia.org/wiki/Turkish_Aerospace_Industries
https://tusas.com/en/corporate/about-us
https://flightglobal.com/picture-tai-completes-turkish-f-16-deliveries/108248.article
https://en.wikipedia.org/wiki/TAI_H%C3%BCrjet
https://en.wikipedia.org/wiki/TAI_TF_Kaan'
 WHERE code = 'TAI'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1973::smallint, NULL::smallint, 'Ankara (Kahramankazan), Turquie', 'Ankara (Kahramankazan), Turkey', 'Toujours en activité, détenue par la Fondation des forces armées turques et l''agence publique des industries de défense.', 'Still in business, owned by the Turkish Armed Forces Foundation and the state Defence Industry Agency.', 'L''entreprise d''État TUSAŞ est créée le 28 juin 1973 pour réduire la dépendance de la Turquie envers ses fournisseurs d''armement étrangers. Elle prend corps en 1984, lorsque Ankara choisit le chasseur F-16 : une société commune turco-américaine, TAI, est fondée pour 25 ans afin de le construire sur place. La production commence en 1987. En 2012, TAI a livré 308 de ces avions conçus par General Dynamics, la plupart à l''armée turque, les autres à l''Égypte.

En 2005, avant le terme prévu, les actionnaires turcs rachètent les parts étrangères, et TAI fusionne avec TUSAŞ. L''entreprise, qui se présente désormais sous le nom de Turkish Aerospace, entreprend alors de concevoir ses propres appareils. Le drone de reconnaissance TAI Anka vole en 2010, suivi en 2013 par l''avion d''entraînement à turbopropulseur TAI Hürkuş, puis en 2019 par le TAI Aksungur, drone bimoteur dérivé de l''Anka.

La décennie 2020 marque le passage au réacteur. Le TAI Hürjet, avion d''entraînement et d''attaque légère, vole en avril 2023 et l''Espagne en commande 30 fin 2025. Le TAI Kaan, chasseur destiné à remplacer les F-16 turcs, effectue son premier vol le 21 février 2024 ; ses premiers exemplaires utilisent un moteur américain F110, en attendant un moteur national.', 'The state company TUSAŞ was set up on 28 June 1973 to reduce Turkey''s dependence on foreign arms suppliers. It took shape in 1984, when Ankara chose the F-16 fighter and a Turkish-American joint venture, TAI, was formed for 25 years to build it locally. Production began in 1987. By 2012 TAI had delivered 308 of these General Dynamics-designed aircraft, most of them to the Turkish air force and the rest to Egypt.

In 2005, ahead of schedule, the Turkish shareholders bought out the foreign partners and TAI merged with TUSAŞ. The company, which now trades as Turkish Aerospace, then set about designing aircraft of its own. The TAI Anka reconnaissance drone flew in 2010. It was followed in 2013 by the TAI Hürkuş turboprop trainer and in 2019 by the TAI Aksungur, a twin-engined drone derived from the Anka.

The 2020s brought the move to jets. The TAI Hürjet, a trainer and light attack aircraft, flew in April 2023, and Spain ordered 30 at the end of 2025. The TAI Kaan, a fighter intended to replace Turkey''s F-16s, made its first flight on 21 February 2024. Early examples use an American F110 engine until a Turkish one is ready.', 'https://en.wikipedia.org/wiki/Turkish_Aerospace_Industries
https://tusas.com/en/corporate/about-us
https://flightglobal.com/picture-tai-completes-turkish-f-16-deliveries/108248.article
https://en.wikipedia.org/wiki/TAI_H%C3%BCrjet
https://en.wikipedia.org/wiki/TAI_TF_Kaan');

UPDATE manufacturer SET founded = 1922::smallint,
       ended = NULL::smallint,
       place = 'Moscou, Russie',
       place_en = 'Moscow, Russia',
       fate = 'Toujours en activité au sein du groupe public russe OAK, avec l''usine de Kazan.',
       fate_en = 'Still active within the Russian state-controlled group UAC, with the Kazan factory.',
       history = 'La maison fait remonter sa naissance au 22 octobre 1922, quand Andreï Tupolev forme, au sein de l''institut d''aérodynamique TsAGI, une commission chargée de concevoir des avions entièrement métalliques. L''usine n° 156, à Moscou, se sépare de l''institut en 1936. Arrêté en octobre 1937 pendant les purges staliniennes, Tupolev continue de travailler en détention avec d''autres ingénieurs, jusqu''à sa libération en juillet 1941. Son équipe retrouve l''usine en 1943 et devient l''OKB-156.

L''après-guerre en fait un grand fournisseur de bombardiers de l''Union soviétique. Le Tupolev Tu-4, copie du B-29 américain ordonnée par Staline, vole en 1947. Viennent ensuite le Tu-16 à réaction et le Tu-95 à turbopropulseurs, tous deux essayés en 1952. Le second vole toujours dans l''armée russe et a donné un avion de lutte anti-sous-marine, le Tu-142. Les Tu-22 et Tu-22M passent au vol supersonique, de même que le Tu-160, en service depuis 1987.

Andreï Tupolev meurt en 1972 et son fils Alexeï lui succède. L''entreprise, qui a aussi construit de nombreux avions de ligne, entre en 2006 dans OAK, le groupe public des avionneurs russes. Elle modernise aujourd''hui le Tu-160, dont la production a repris à Kazan.',
       history_en = 'The firm traces its birth to 22 October 1922, when Andrei Tupolev formed a commission within the TsAGI aerodynamics institute to design all-metal aircraft. Plant No. 156 in Moscow separated from the institute in 1936. Arrested in October 1937 during Stalin''s purges, Tupolev went on working in detention alongside other engineers until his release in July 1941. His team returned to the plant in 1943 and became OKB-156.

After the war it became a major supplier of bombers to the Soviet Union. The Tupolev Tu-4, a copy of the American B-29 ordered by Stalin, flew in 1947. Next came the jet-powered Tu-16 and the turboprop Tu-95, both first flown in 1952. The latter still serves with the Russian forces and gave rise to an anti-submarine aircraft, the Tu-142. The Tu-22 and Tu-22M brought supersonic speed, as did the Tu-160, in service since 1987.

Andrei Tupolev died in 1972 and was succeeded by his son Alexei. The company, which also built many airliners, joined United Aircraft Corporation (UAC), the state-controlled group of Russian aircraft makers, in 2006. Today it is modernising the Tu-160, production of which has resumed in Kazan.',
       sources = 'https://en.wikipedia.org/wiki/Tupolev
https://centennialofflight.net/essay/Aerospace/Tupulov/Aero59.htm
https://en.wikipedia.org/wiki/Andrei_Tupolev
https://fr.wikipedia.org/wiki/Tupolev
https://en.wikipedia.org/wiki/Tupolev_Tu-16
https://en.wikipedia.org/wiki/Tupolev_Tu-95
https://en.wikipedia.org/wiki/Tupolev_Tu-160
https://www1.ru/news/2026/06/23/glava-tupoleva-bez-opyta-konstruktorskoi-raboty-mozet-polucit-novyi-status.html'
 WHERE code = 'TUP'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1922::smallint, NULL::smallint, 'Moscou, Russie', 'Moscow, Russia', 'Toujours en activité au sein du groupe public russe OAK, avec l''usine de Kazan.', 'Still active within the Russian state-controlled group UAC, with the Kazan factory.', 'La maison fait remonter sa naissance au 22 octobre 1922, quand Andreï Tupolev forme, au sein de l''institut d''aérodynamique TsAGI, une commission chargée de concevoir des avions entièrement métalliques. L''usine n° 156, à Moscou, se sépare de l''institut en 1936. Arrêté en octobre 1937 pendant les purges staliniennes, Tupolev continue de travailler en détention avec d''autres ingénieurs, jusqu''à sa libération en juillet 1941. Son équipe retrouve l''usine en 1943 et devient l''OKB-156.

L''après-guerre en fait un grand fournisseur de bombardiers de l''Union soviétique. Le Tupolev Tu-4, copie du B-29 américain ordonnée par Staline, vole en 1947. Viennent ensuite le Tu-16 à réaction et le Tu-95 à turbopropulseurs, tous deux essayés en 1952. Le second vole toujours dans l''armée russe et a donné un avion de lutte anti-sous-marine, le Tu-142. Les Tu-22 et Tu-22M passent au vol supersonique, de même que le Tu-160, en service depuis 1987.

Andreï Tupolev meurt en 1972 et son fils Alexeï lui succède. L''entreprise, qui a aussi construit de nombreux avions de ligne, entre en 2006 dans OAK, le groupe public des avionneurs russes. Elle modernise aujourd''hui le Tu-160, dont la production a repris à Kazan.', 'The firm traces its birth to 22 October 1922, when Andrei Tupolev formed a commission within the TsAGI aerodynamics institute to design all-metal aircraft. Plant No. 156 in Moscow separated from the institute in 1936. Arrested in October 1937 during Stalin''s purges, Tupolev went on working in detention alongside other engineers until his release in July 1941. His team returned to the plant in 1943 and became OKB-156.

After the war it became a major supplier of bombers to the Soviet Union. The Tupolev Tu-4, a copy of the American B-29 ordered by Stalin, flew in 1947. Next came the jet-powered Tu-16 and the turboprop Tu-95, both first flown in 1952. The latter still serves with the Russian forces and gave rise to an anti-submarine aircraft, the Tu-142. The Tu-22 and Tu-22M brought supersonic speed, as did the Tu-160, in service since 1987.

Andrei Tupolev died in 1972 and was succeeded by his son Alexei. The company, which also built many airliners, joined United Aircraft Corporation (UAC), the state-controlled group of Russian aircraft makers, in 2006. Today it is modernising the Tu-160, production of which has resumed in Kazan.', 'https://en.wikipedia.org/wiki/Tupolev
https://centennialofflight.net/essay/Aerospace/Tupulov/Aero59.htm
https://en.wikipedia.org/wiki/Andrei_Tupolev
https://fr.wikipedia.org/wiki/Tupolev
https://en.wikipedia.org/wiki/Tupolev_Tu-16
https://en.wikipedia.org/wiki/Tupolev_Tu-95
https://en.wikipedia.org/wiki/Tupolev_Tu-160
https://www1.ru/news/2026/06/23/glava-tupoleva-bez-opyta-konstruktorskoi-raboty-mozet-polucit-novyi-status.html');

UPDATE manufacturer SET founded = 1937::smallint,
       ended = NULL::smallint,
       place = 'Pančevo, Serbie',
       place_en = 'Pančevo, Serbia',
       fate = 'Toujours en activité à Pančevo, détenue à environ 96 % par le groupe public serbe Yugoimport-SDPR depuis 2017.',
       fate_en = 'Still in business in Pančevo, about 96 per cent owned by Serbia''s state arms group Yugoimport-SDPR since 2017.',
       history = 'Utva est fondée le 5 juin 1937 à Zemun, près de Belgrade, pour construire des planeurs. Elle aborde les avions légers en 1939 et s''installe l''année suivante à Pančevo, qu''elle n''a plus quittée. Elle y assemble alors des biplans d''école Bücker Jungmann.

Après la guerre, elle devient l''un des principaux fournisseurs d''avions d''école de l''armée yougoslave. Elle produit l''Utva 213 Vihor, issu d''un projet d''Ikarus et construit à 196 exemplaires, puis l''UTVA Aero 3, qui vole en 1956. L''UTVA-66, monomoteur de liaison à décollage court, suit dix ans plus tard. L''UTVA 75, biplace sorti en 1976, forme les pilotes militaires et ceux des aéro-clubs ; 136 exemplaires en sont livrés. L''usine fabrique aussi des éléments des Orao et Super Galeb assemblés par Soko à Mostar.

En 1999, les bombardements de l''OTAN endommagent gravement les ateliers et détruisent les prototypes du nouvel avion d''entraînement Lasta. Le programme repart en 2006 : l''UTVA Lasta 95 vole en 2009, et 37 appareils sont construits, dont 20 pour l''Irak. Le groupe public d''armement Yugoimport-SDPR prend le contrôle de l''entreprise en 2017. Utva s''est depuis tournée vers les appareils sans pilote, avec le drone armé UTVA Pegaz et la munition rôdeuse UTVA Gavran 145, engin qui patrouille avant de plonger sur sa cible.',
       history_en = 'Utva was founded on 5 June 1937 at Zemun, near Belgrade, to build gliders. It moved into light aircraft in 1939 and the following year settled in Pančevo, where it has remained. There it assembled Bücker Jungmann training biplanes.

After the war it became one of the Yugoslav air force''s main suppliers of trainers. It produced the Utva 213 Vihor, an Ikarus design of which 196 were built, then the UTVA Aero 3, first flown in 1956. The UTVA-66, a short-take-off liaison aircraft, came ten years later. The UTVA 75, a two-seater that appeared in 1976, trained both military and flying-club pilots, and 136 were delivered. The factory also made components for the Orao and Super Galeb jets assembled by Soko in Mostar.

In 1999 NATO bombing badly damaged the works and destroyed the prototypes of the new Lasta trainer. The programme was restarted in 2006. The UTVA Lasta 95 flew in 2009, and 37 were built, 20 of them for Iraq. The state arms group Yugoimport-SDPR took control of the company in 2017. Utva has since turned to unmanned aircraft, with the UTVA Pegaz armed drone and the UTVA Gavran 145 loitering munition, a weapon that circles before diving on its target.',
       sources = 'https://en.wikipedia.org/wiki/Utva_Aviation_Industry
https://all-aero.com/2025/04/28/utva
https://en.wikipedia.org/wiki/Aircraft_industry_of_Serbia
https://en.wikipedia.org/wiki/Ikarus_213
https://en.wikipedia.org/wiki/Utva_Lasta
https://en.wikipedia.org/wiki/Utva_66
https://en.wikipedia.org/wiki/Utva_75
https://n1info.rs/biznis/a413985-Novi-Utvin-skolski-avion-Sova/
https://en.wikipedia.org/wiki/Pegaz'
 WHERE code = 'UTVA'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1937::smallint, NULL::smallint, 'Pančevo, Serbie', 'Pančevo, Serbia', 'Toujours en activité à Pančevo, détenue à environ 96 % par le groupe public serbe Yugoimport-SDPR depuis 2017.', 'Still in business in Pančevo, about 96 per cent owned by Serbia''s state arms group Yugoimport-SDPR since 2017.', 'Utva est fondée le 5 juin 1937 à Zemun, près de Belgrade, pour construire des planeurs. Elle aborde les avions légers en 1939 et s''installe l''année suivante à Pančevo, qu''elle n''a plus quittée. Elle y assemble alors des biplans d''école Bücker Jungmann.

Après la guerre, elle devient l''un des principaux fournisseurs d''avions d''école de l''armée yougoslave. Elle produit l''Utva 213 Vihor, issu d''un projet d''Ikarus et construit à 196 exemplaires, puis l''UTVA Aero 3, qui vole en 1956. L''UTVA-66, monomoteur de liaison à décollage court, suit dix ans plus tard. L''UTVA 75, biplace sorti en 1976, forme les pilotes militaires et ceux des aéro-clubs ; 136 exemplaires en sont livrés. L''usine fabrique aussi des éléments des Orao et Super Galeb assemblés par Soko à Mostar.

En 1999, les bombardements de l''OTAN endommagent gravement les ateliers et détruisent les prototypes du nouvel avion d''entraînement Lasta. Le programme repart en 2006 : l''UTVA Lasta 95 vole en 2009, et 37 appareils sont construits, dont 20 pour l''Irak. Le groupe public d''armement Yugoimport-SDPR prend le contrôle de l''entreprise en 2017. Utva s''est depuis tournée vers les appareils sans pilote, avec le drone armé UTVA Pegaz et la munition rôdeuse UTVA Gavran 145, engin qui patrouille avant de plonger sur sa cible.', 'Utva was founded on 5 June 1937 at Zemun, near Belgrade, to build gliders. It moved into light aircraft in 1939 and the following year settled in Pančevo, where it has remained. There it assembled Bücker Jungmann training biplanes.

After the war it became one of the Yugoslav air force''s main suppliers of trainers. It produced the Utva 213 Vihor, an Ikarus design of which 196 were built, then the UTVA Aero 3, first flown in 1956. The UTVA-66, a short-take-off liaison aircraft, came ten years later. The UTVA 75, a two-seater that appeared in 1976, trained both military and flying-club pilots, and 136 were delivered. The factory also made components for the Orao and Super Galeb jets assembled by Soko in Mostar.

In 1999 NATO bombing badly damaged the works and destroyed the prototypes of the new Lasta trainer. The programme was restarted in 2006. The UTVA Lasta 95 flew in 2009, and 37 were built, 20 of them for Iraq. The state arms group Yugoimport-SDPR took control of the company in 2017. Utva has since turned to unmanned aircraft, with the UTVA Pegaz armed drone and the UTVA Gavran 145 loitering munition, a weapon that circles before diving on its target.', 'https://en.wikipedia.org/wiki/Utva_Aviation_Industry
https://all-aero.com/2025/04/28/utva
https://en.wikipedia.org/wiki/Aircraft_industry_of_Serbia
https://en.wikipedia.org/wiki/Ikarus_213
https://en.wikipedia.org/wiki/Utva_Lasta
https://en.wikipedia.org/wiki/Utva_66
https://en.wikipedia.org/wiki/Utva_75
https://n1info.rs/biznis/a413985-Novi-Utvin-skolski-avion-Sova/
https://en.wikipedia.org/wiki/Pegaz');

UPDATE manufacturer SET founded = 1917::smallint,
       ended = 2010::smallint,
       place = 'Dallas (Texas), États-Unis',
       place_en = 'Dallas, Texas, United States',
       fate = 'Racheté en juin 2010 par Triumph Group, qui en fait une division de structures d''avions.',
       fate_en = 'Bought in June 2010 by Triumph Group, which turned it into an aircraft structures division.',
       history = 'Chance Vought et Birdseye Lewis fondent leur société à New York en juin 1917. Devenue Chance Vought en 1922, elle se spécialise dans l''avion de marine et rejoint le groupe United Aircraft. Son F4U Corsair, qui vole en 1940, est construit jusqu''en 1952. En 1948 et 1949, à la demande de la marine, qui veut éloigner ses fournisseurs des côtes, l''entreprise quitte le Connecticut pour Dallas, au Texas.

Ses débuts dans le réacteur sont difficiles : le F6U Pirate reste sans suite et le F7U Cutlass, sans empennage horizontal, quitte le service à la fin des années 1950. Le F-8 Crusader rétablit sa position. Supersonique dès son premier vol, en mars 1955, il est le dernier chasseur américain dont le canon est l''arme principale. La marine française en commande 42, les F-8E (FN) Crusader, et les garde jusqu''en décembre 1999.

Redevenue indépendante en 1954, Vought est absorbée en 1961 par le groupe qui prend le nom de Ling-Temco-Vought, ou LTV. L''avion d''attaque A-7 Corsair II, qui vole en 1965, est le dernier appareil qu''elle conçoit et produit. Elle fabrique ensuite des éléments de structure pour d''autres constructeurs. LTV la vend en 1992 à Northrop et au fonds Carlyle ; Triumph Group la rachète en juin 2010.',
       history_en = 'Chance Vought and Birdseye Lewis founded their company in New York in June 1917. Renamed Chance Vought in 1922, it specialised in naval aircraft and joined the United Aircraft group. Its F4U Corsair, first flown in 1940, stayed in production until 1952. In 1948 and 1949, at the request of the Navy, which wanted its suppliers away from the coasts, the company left Connecticut for Dallas, Texas.

Its first jets struggled: the F6U Pirate led nowhere and the F7U Cutlass, which had no horizontal tail, left service in the late 1950s. The F-8 Crusader restored its standing. Supersonic on its maiden flight in March 1955, it was the last American fighter designed with guns as its main weapon. The French Navy ordered 42, known as the F-8E (FN) Crusader, and kept them until December 1999.

Independent again in 1954, Vought was taken over in 1961 by the group that became Ling-Temco-Vought, or LTV. The A-7 Corsair II attack aircraft, first flown in 1965, was the last aircraft it designed and produced. It then made structural parts for other manufacturers. LTV sold it to Northrop and the Carlyle investment fund in 1992, and Triumph Group bought it in June 2010.',
       sources = 'https://en.wikipedia.org/wiki/Vought
https://centennialofflight.net/essay/Aerospace/Vought/Aero23.htm
https://www.fundinguniverse.com/company-histories/vought-aircraft-industries-inc-history/
https://en.wikipedia.org/wiki/Vought_F-8_Crusader
https://en.wikipedia.org/wiki/Vought_F7U_Cutlass
https://www.airframer.com/news/release/8962'
 WHERE code = 'VOU'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1917::smallint, 2010::smallint, 'Dallas (Texas), États-Unis', 'Dallas, Texas, United States', 'Racheté en juin 2010 par Triumph Group, qui en fait une division de structures d''avions.', 'Bought in June 2010 by Triumph Group, which turned it into an aircraft structures division.', 'Chance Vought et Birdseye Lewis fondent leur société à New York en juin 1917. Devenue Chance Vought en 1922, elle se spécialise dans l''avion de marine et rejoint le groupe United Aircraft. Son F4U Corsair, qui vole en 1940, est construit jusqu''en 1952. En 1948 et 1949, à la demande de la marine, qui veut éloigner ses fournisseurs des côtes, l''entreprise quitte le Connecticut pour Dallas, au Texas.

Ses débuts dans le réacteur sont difficiles : le F6U Pirate reste sans suite et le F7U Cutlass, sans empennage horizontal, quitte le service à la fin des années 1950. Le F-8 Crusader rétablit sa position. Supersonique dès son premier vol, en mars 1955, il est le dernier chasseur américain dont le canon est l''arme principale. La marine française en commande 42, les F-8E (FN) Crusader, et les garde jusqu''en décembre 1999.

Redevenue indépendante en 1954, Vought est absorbée en 1961 par le groupe qui prend le nom de Ling-Temco-Vought, ou LTV. L''avion d''attaque A-7 Corsair II, qui vole en 1965, est le dernier appareil qu''elle conçoit et produit. Elle fabrique ensuite des éléments de structure pour d''autres constructeurs. LTV la vend en 1992 à Northrop et au fonds Carlyle ; Triumph Group la rachète en juin 2010.', 'Chance Vought and Birdseye Lewis founded their company in New York in June 1917. Renamed Chance Vought in 1922, it specialised in naval aircraft and joined the United Aircraft group. Its F4U Corsair, first flown in 1940, stayed in production until 1952. In 1948 and 1949, at the request of the Navy, which wanted its suppliers away from the coasts, the company left Connecticut for Dallas, Texas.

Its first jets struggled: the F6U Pirate led nowhere and the F7U Cutlass, which had no horizontal tail, left service in the late 1950s. The F-8 Crusader restored its standing. Supersonic on its maiden flight in March 1955, it was the last American fighter designed with guns as its main weapon. The French Navy ordered 42, known as the F-8E (FN) Crusader, and kept them until December 1999.

Independent again in 1954, Vought was taken over in 1961 by the group that became Ling-Temco-Vought, or LTV. The A-7 Corsair II attack aircraft, first flown in 1965, was the last aircraft it designed and produced. It then made structural parts for other manufacturers. LTV sold it to Northrop and the Carlyle investment fund in 1992, and Triumph Group bought it in June 2010.', 'https://en.wikipedia.org/wiki/Vought
https://centennialofflight.net/essay/Aerospace/Vought/Aero23.htm
https://www.fundinguniverse.com/company-histories/vought-aircraft-industries-inc-history/
https://en.wikipedia.org/wiki/Vought_F-8_Crusader
https://en.wikipedia.org/wiki/Vought_F7U_Cutlass
https://www.airframer.com/news/release/8962');

UPDATE manufacturer SET founded = 1958::smallint,
       ended = NULL::smallint,
       place = 'Xi''an (Yanliang), Chine',
       place_en = 'Xi''an (Yanliang), China',
       fate = 'Toujours en activité, filiale depuis 2020 de la société cotée AVIC Xi''an Aircraft Industry Group.',
       fate_en = 'Still active, since 2020 a subsidiary of the listed AVIC Xi''an Aircraft Industry Group.',
       history = 'L''usine de Xi''an, installée dans le district de Yanliang, date de 1958. Elle est vite liée à un projet précis : produire en Chine le bombardier soviétique Tu-16, dont la licence a été accordée en 1957. Le premier exemplaire, monté à partir de pièces soviétiques, sort pourtant de l''usine de Harbin et vole en septembre 1959. La production est regroupée à Xi''an en 1961, mais la Révolution culturelle la retarde fortement. Le premier Xian H-6 entièrement fabriqué en Chine ne vole que le 24 décembre 1968.

L''entreprise se spécialise ainsi dans les avions de grande taille. Le Xian Y-7, version de l''Antonov An-24, vole en décembre 1970, mais le premier appareil de série attend 1984. Avec le Xian JH-7, chasseur-bombardier destiné d''abord à l''aviation navale et mis en vol en décembre 1988, elle mène à bien un programme de conception chinoise.

Le Xian Y-20 Kunpeng, quadriréacteur de transport lourd, prend l''air en janvier 2013 ; c''est le plus grand avion militaire construit en Chine. Le H-6 reste produit dans des versions très modernisées, porteuses de missiles de croisière. L''entreprise fournit aussi des pièces à Boeing. Depuis 2020, elle appartient à une société cotée du groupe public AVIC.',
       history_en = 'The Xi''an plant, in the Yanliang district, dates from 1958. It was soon tied to one project: building in China the Soviet Tu-16 bomber, licensed in 1957. The first example, assembled from Soviet parts, nevertheless came from the Harbin factory and flew in September 1959. Production was concentrated at Xi''an in 1961, but the Cultural Revolution delayed it badly. The first Xian H-6 made entirely in China did not fly until 24 December 1968.

The company thus came to specialise in large aircraft. The Xian Y-7, a version of the Antonov An-24, flew in December 1970, though the first production machine had to wait until 1984. With the Xian JH-7, a fighter-bomber intended first for naval aviation and flown in December 1988, it completed a programme of Chinese design.

The Xian Y-20 Kunpeng, a heavy four-jet transport, took off for the first time in January 2013 and is the largest military aircraft built in China. The H-6 is still produced in heavily modernised versions that carry cruise missiles. The company also supplies parts to Boeing. Since 2020 it has belonged to a listed company of the state group AVIC.',
       sources = 'https://en.wikipedia.org/wiki/Xi''an_Aircraft_Industrial_Corporation
https://en.wikipedia.org/wiki/Xi''an_H-6
https://en.wikipedia.org/wiki/Xi''an_Y-7
https://en.wikipedia.org/wiki/Xi''an_JH-7
https://en.wikipedia.org/wiki/Xi''an_Y-20
https://en.wikipedia.org/wiki/AVIC_Xi''an_Aircraft_Industry_Group
https://all-aero.com/2025/05/07/xian
https://twz.com/31667/a-whopping-20-y-20-airlifters-seen-at-chinese-aircraft-plant-and-test-base'
 WHERE code = 'XAC'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1958::smallint, NULL::smallint, 'Xi''an (Yanliang), Chine', 'Xi''an (Yanliang), China', 'Toujours en activité, filiale depuis 2020 de la société cotée AVIC Xi''an Aircraft Industry Group.', 'Still active, since 2020 a subsidiary of the listed AVIC Xi''an Aircraft Industry Group.', 'L''usine de Xi''an, installée dans le district de Yanliang, date de 1958. Elle est vite liée à un projet précis : produire en Chine le bombardier soviétique Tu-16, dont la licence a été accordée en 1957. Le premier exemplaire, monté à partir de pièces soviétiques, sort pourtant de l''usine de Harbin et vole en septembre 1959. La production est regroupée à Xi''an en 1961, mais la Révolution culturelle la retarde fortement. Le premier Xian H-6 entièrement fabriqué en Chine ne vole que le 24 décembre 1968.

L''entreprise se spécialise ainsi dans les avions de grande taille. Le Xian Y-7, version de l''Antonov An-24, vole en décembre 1970, mais le premier appareil de série attend 1984. Avec le Xian JH-7, chasseur-bombardier destiné d''abord à l''aviation navale et mis en vol en décembre 1988, elle mène à bien un programme de conception chinoise.

Le Xian Y-20 Kunpeng, quadriréacteur de transport lourd, prend l''air en janvier 2013 ; c''est le plus grand avion militaire construit en Chine. Le H-6 reste produit dans des versions très modernisées, porteuses de missiles de croisière. L''entreprise fournit aussi des pièces à Boeing. Depuis 2020, elle appartient à une société cotée du groupe public AVIC.', 'The Xi''an plant, in the Yanliang district, dates from 1958. It was soon tied to one project: building in China the Soviet Tu-16 bomber, licensed in 1957. The first example, assembled from Soviet parts, nevertheless came from the Harbin factory and flew in September 1959. Production was concentrated at Xi''an in 1961, but the Cultural Revolution delayed it badly. The first Xian H-6 made entirely in China did not fly until 24 December 1968.

The company thus came to specialise in large aircraft. The Xian Y-7, a version of the Antonov An-24, flew in December 1970, though the first production machine had to wait until 1984. With the Xian JH-7, a fighter-bomber intended first for naval aviation and flown in December 1988, it completed a programme of Chinese design.

The Xian Y-20 Kunpeng, a heavy four-jet transport, took off for the first time in January 2013 and is the largest military aircraft built in China. The H-6 is still produced in heavily modernised versions that carry cruise missiles. The company also supplies parts to Boeing. Since 2020 it has belonged to a listed company of the state group AVIC.', 'https://en.wikipedia.org/wiki/Xi''an_Aircraft_Industrial_Corporation
https://en.wikipedia.org/wiki/Xi''an_H-6
https://en.wikipedia.org/wiki/Xi''an_Y-7
https://en.wikipedia.org/wiki/Xi''an_JH-7
https://en.wikipedia.org/wiki/Xi''an_Y-20
https://en.wikipedia.org/wiki/AVIC_Xi''an_Aircraft_Industry_Group
https://all-aero.com/2025/05/07/xian
https://twz.com/31667/a-whopping-20-y-20-airlifters-seen-at-chinese-aircraft-plant-and-test-base');

UPDATE manufacturer SET founded = 1934::smallint,
       ended = NULL::smallint,
       place = 'Moscou, Russie',
       place_en = 'Moscow, Russia',
       fate = 'Bureau intégré à Irkut en 2004 ; Irkut, filiale du groupe OAK, a pris le nom de Yakovlev en 2023.',
       fate_en = 'Bureau taken over by Irkut in 2004; Irkut, a subsidiary of the UAC group, adopted the Yakovlev name in 2023.',
       history = 'Alexandre Yakovlev fait voler son premier avion léger, l''AIR-1, le 12 mai 1927. Son équipe devient en janvier 1934 un bureau d''études, plus tard désigné OKB-115. Pendant la Seconde Guerre mondiale, elle fournit à l''armée de l''air une grande partie de ses chasseurs à hélice, dont le Yak-1, le Yak-3 et le Yak-9.

Le Yak-15, tiré du Yak-3 et doté d''un réacteur d''origine allemande, vole le 24 avril 1946, le même jour que le MiG-9. Yakovlev se distingue ensuite par le décollage vertical. Après le Yak-36, le Yak-38 entre en service en 1976 sur les porte-aéronefs de la classe Kiev ; il reste le seul avion d''attaque à décollage vertical opérationnel de l''aviation navale soviétique. Son successeur supersonique, le Yak-141, est abandonné faute d''argent. L''autre spécialité de la maison est l''avion-école, du Yak-18 au Yak-130. Ce dernier est étudié à partir de 1993 avec l''italien Aermacchi, qui en tire son propre M-346 après la rupture de 2000.

En 2004, Yakovlev passe sous le contrôle d''Irkut, la société de l''usine d''Irkoutsk, qui entre deux ans plus tard dans le groupe public OAK. En août 2023, Irkut prend à son tour le nom de Yakovlev. L''entreprise produit des avions militaires et prépare l''avion de ligne MC-21.',
       history_en = 'Alexander Yakovlev''s first light aircraft, the AIR-1, flew on 12 May 1927. In January 1934 his team became a design bureau, later known as OKB-115. During the Second World War it supplied a large share of the air force''s piston-engined fighters, among them the Yak-1, Yak-3 and Yak-9.

The Yak-15, adapted from the Yak-3 and fitted with a jet engine of German origin, flew on 24 April 1946, the same day as the MiG-9. Yakovlev then made its mark in vertical take-off. After the Yak-36, the Yak-38 entered service in 1976 aboard the Kiev-class carriers and remained the only operational vertical take-off strike aircraft of Soviet naval aviation. Its supersonic successor, the Yak-141, was abandoned for lack of money. The firm''s other speciality is the trainer, from the Yak-18 to the Yak-130. The latter was developed from 1993 with Italy''s Aermacchi, which turned it into its own M-346 after the partners split in 2000.

In 2004 Yakovlev came under the control of Irkut, the company behind the Irkutsk factory, which joined the state-controlled group UAC two years later. In August 2023 Irkut itself took the Yakovlev name. It builds military aircraft and is preparing the MC-21 airliner.',
       sources = 'https://en.wikipedia.org/wiki/Yakovlev
https://vintageaviationnews.com/aviation-history/forgotten-factories-the-companies-behind-aviations-icons/yakovlev-design-bureau.html
https://www.vedomosti.ru/business/news/2023/07/26/987076-korporatsiya-irkut-smenit-nazvanie
https://en.wikipedia.org/wiki/Irkut_(company)
https://en.wikipedia.org/wiki/Yakovlev_Yak-15
https://en.wikipedia.org/wiki/Yakovlev_Yak-38
https://en.wikipedia.org/wiki/Yakovlev_Yak-141
https://en.wikipedia.org/wiki/Yakovlev_Yak-130'
 WHERE code = 'YAK'
   AND (founded, ended, place, place_en, fate, fate_en, history, history_en, sources)
       IS DISTINCT FROM (1934::smallint, NULL::smallint, 'Moscou, Russie', 'Moscow, Russia', 'Bureau intégré à Irkut en 2004 ; Irkut, filiale du groupe OAK, a pris le nom de Yakovlev en 2023.', 'Bureau taken over by Irkut in 2004; Irkut, a subsidiary of the UAC group, adopted the Yakovlev name in 2023.', 'Alexandre Yakovlev fait voler son premier avion léger, l''AIR-1, le 12 mai 1927. Son équipe devient en janvier 1934 un bureau d''études, plus tard désigné OKB-115. Pendant la Seconde Guerre mondiale, elle fournit à l''armée de l''air une grande partie de ses chasseurs à hélice, dont le Yak-1, le Yak-3 et le Yak-9.

Le Yak-15, tiré du Yak-3 et doté d''un réacteur d''origine allemande, vole le 24 avril 1946, le même jour que le MiG-9. Yakovlev se distingue ensuite par le décollage vertical. Après le Yak-36, le Yak-38 entre en service en 1976 sur les porte-aéronefs de la classe Kiev ; il reste le seul avion d''attaque à décollage vertical opérationnel de l''aviation navale soviétique. Son successeur supersonique, le Yak-141, est abandonné faute d''argent. L''autre spécialité de la maison est l''avion-école, du Yak-18 au Yak-130. Ce dernier est étudié à partir de 1993 avec l''italien Aermacchi, qui en tire son propre M-346 après la rupture de 2000.

En 2004, Yakovlev passe sous le contrôle d''Irkut, la société de l''usine d''Irkoutsk, qui entre deux ans plus tard dans le groupe public OAK. En août 2023, Irkut prend à son tour le nom de Yakovlev. L''entreprise produit des avions militaires et prépare l''avion de ligne MC-21.', 'Alexander Yakovlev''s first light aircraft, the AIR-1, flew on 12 May 1927. In January 1934 his team became a design bureau, later known as OKB-115. During the Second World War it supplied a large share of the air force''s piston-engined fighters, among them the Yak-1, Yak-3 and Yak-9.

The Yak-15, adapted from the Yak-3 and fitted with a jet engine of German origin, flew on 24 April 1946, the same day as the MiG-9. Yakovlev then made its mark in vertical take-off. After the Yak-36, the Yak-38 entered service in 1976 aboard the Kiev-class carriers and remained the only operational vertical take-off strike aircraft of Soviet naval aviation. Its supersonic successor, the Yak-141, was abandoned for lack of money. The firm''s other speciality is the trainer, from the Yak-18 to the Yak-130. The latter was developed from 1993 with Italy''s Aermacchi, which turned it into its own M-346 after the partners split in 2000.

In 2004 Yakovlev came under the control of Irkut, the company behind the Irkutsk factory, which joined the state-controlled group UAC two years later. In August 2023 Irkut itself took the Yakovlev name. It builds military aircraft and is preparing the MC-21 airliner.', 'https://en.wikipedia.org/wiki/Yakovlev
https://vintageaviationnews.com/aviation-history/forgotten-factories-the-companies-behind-aviations-icons/yakovlev-design-bureau.html
https://www.vedomosti.ru/business/news/2023/07/26/987076-korporatsiya-irkut-smenit-nazvanie
https://en.wikipedia.org/wiki/Irkut_(company)
https://en.wikipedia.org/wiki/Yakovlev_Yak-15
https://en.wikipedia.org/wiki/Yakovlev_Yak-38
https://en.wikipedia.org/wiki/Yakovlev_Yak-141
https://en.wikipedia.org/wiki/Yakovlev_Yak-130');

UPDATE manufacturer SET founded = NULL, ended = NULL, place = NULL, place_en = NULL, fate = NULL, fate_en = NULL, history = NULL, history_en = NULL, sources = NULL
 WHERE history IS NOT NULL AND code NOT IN ('ADS', 'AERO', 'ANT', 'AV', 'AVR', 'BAE', 'BAY', 'BEE', 'BEL', 'BER', 'BOE', 'BRG', 'CAC', 'CASA', 'CDR', 'CES', 'CVR', 'DAS', 'DH', 'DHC', 'DOR', 'DOU', 'EMB', 'FAI', 'FIAT', 'FMA', 'FRC', 'FUJ', 'GA', 'GD', 'GRU', 'HAL', 'HS', 'HUN', 'IAI', 'IAR', 'ILY', 'KHI', 'LM', 'LOC', 'MAC', 'MAR', 'MDD', 'MHI', 'MIG', 'NAA', 'NOR', 'PIL', 'PZL', 'REP', 'RYA', 'SAAB', 'SAC', 'SHO', 'SNCASO', 'SOKO', 'SUK', 'SUP', 'TAI', 'TUP', 'UTVA', 'VOU', 'XAC', 'YAK');

COMMIT;

-- zz_backfill_relations.sql
--
-- Relations entre appareils : prédécesseur / successeur / rival, et rattachement
-- aux conflits ajoutés dans db.sql.
--
-- Pourquoi un fichier séparé, et pourquoi ce nom : les fiches de db_backup/ sont
-- chargées dans l'ordre alphabétique. Une référence croisée posée depuis la fiche
-- d'un appareil ne peut donc résoudre que les appareils déjà insérés — un
-- successeur, par définition plus récent, est le plus souvent chargé APRÈS.
-- Le préfixe « zz » garantit que ce fichier passe en dernier, une fois les 554
-- fiches présentes. Il est de ce fait la source unique de vérité pour ces trois
-- colonnes : ne pas les réintroduire dans les fiches individuelles.
--
-- Rejouable sans effet de bord : les INSERT ignorent les doublons, et chaque
-- UPDATE porte une garde IS DISTINCT FROM sur les colonnes qu'il écrit. Sans
-- elle, le déclencheur de updated_at daterait du jour toutes les fiches à chaque
-- rejeu, et le lastmod du sitemap mentirait.
--
-- Conventions :
--   predecessor / successor = appareil directement remplacé / remplaçant DANS LE
--     SERVICE DE L'OPÉRATEUR, restreint au catalogue. NULL = pas d'équivalent en
--     base (et non « inconnu »).
--   rival = design contemporain opposé ou concurrent direct.
--   L'asymétrie est normale : le Rafale remplace sept types, mais un seul peut
--   figurer dans son predecessor_id.

BEGIN;

-- ── Filiations et rivalités ────────────────────────────────────────────────

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'A-7 Corsair II'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Martin AM Mauler')
WHERE name = 'A-1 Skyraider'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'A-7 Corsair II'), (SELECT id FROM airplanes WHERE name = 'Martin AM Mauler'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'A-7 Corsair II'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-35 Lightning II'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Su-25')
WHERE name = 'A-10 Thunderbolt II'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'A-7 Corsair II'),
       (SELECT id FROM airplanes WHERE name = 'F-35 Lightning II'),
       (SELECT id FROM airplanes WHERE name = 'Su-25'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Martin B-57 Canberra'),
  rival_id       = NULL
WHERE name = 'A-26 Invader'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL,
       (SELECT id FROM airplanes WHERE name = 'Martin B-57 Canberra'),
       NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'North American AJ Savage'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'A-5 Vigilante'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Tu-16')
WHERE name = 'A-3 Skywarrior'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'North American AJ Savage'), (SELECT id FROM airplanes WHERE name = 'A-5 Vigilante'), (SELECT id FROM airplanes WHERE name = 'Tu-16'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'A-7 Corsair II'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-21')
WHERE name = 'A-4 Skyhawk'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'A-7 Corsair II'),
       (SELECT id FROM airplanes WHERE name = 'MiG-21'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'A-3 Skywarrior'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'A-5 Vigilante'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'A-3 Skywarrior'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F/A-18E Super Hornet'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Su-24')
WHERE name = 'A-6 Intruder'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL,
       (SELECT id FROM airplanes WHERE name = 'F/A-18E Super Hornet'),
       (SELECT id FROM airplanes WHERE name = 'Su-24'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'A-4 Skyhawk'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F/A-18 Hornet'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Su-17')
WHERE name = 'A-7 Corsair II'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'A-4 Skyhawk'),
       (SELECT id FROM airplanes WHERE name = 'F/A-18 Hornet'),
       (SELECT id FROM airplanes WHERE name = 'Su-17'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'AC-47 Spooky'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'AC-130 Spectre'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'AC-47 Spooky'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Fairchild AC-119'),
  rival_id       = NULL
WHERE name = 'AC-47 Spooky'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Fairchild AC-119'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Aero L-39 Albatros'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Aero L-39NG Skyfox'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Aero L-39 Albatros'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'AIDC F-CK-1 Ching-kuo'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'BAE Hawk')
WHERE name = 'AIDC AT-3 Tzu Chung'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL,
       (SELECT id FROM airplanes WHERE name = 'AIDC F-CK-1 Ching-kuo'),
       (SELECT id FROM airplanes WHERE name = 'BAE Hawk'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'AIDC AT-3 Tzu Chung'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Chengdu J-10')
WHERE name = 'AIDC F-CK-1 Ching-kuo'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'AIDC AT-3 Tzu Chung'),
       NULL, (SELECT id FROM airplanes WHERE name = 'Chengdu J-10'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'AIDC AT-3 Tzu Chung'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'KAI T-50 Golden Eagle')
WHERE name = 'AIDC T-5 Brave Eagle'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'AIDC AT-3 Tzu Chung'),
       NULL,
       (SELECT id FROM airplanes WHERE name = 'KAI T-50 Golden Eagle'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'CASA/IPTN CN-235'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Alenia C-27J Spartan')
WHERE name = 'Airbus C295'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'CASA/IPTN CN-235'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Alenia C-27J Spartan'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Embraer EMB-326 Xavante'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'),
  rival_id       = NULL
WHERE name = 'AMX A-1 Brésilien'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Embraer EMB-326 Xavante'),
       (SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Fiat G.91'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-35 Lightning II Italien'),
  rival_id       = NULL
WHERE name = 'AMX International AMX'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Fiat G.91'),
       (SELECT id FROM airplanes WHERE name = 'F-35 Lightning II Italien'),
       NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'DHC-2 Beaver')
WHERE name = 'Antonov An-2'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'DHC-2 Beaver'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Myasishchev VM-T Atlant'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Antonov An-225 Mriya'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Myasishchev VM-T Atlant'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Hawker Siddeley Harrier'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-35 Lightning II'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Yak-38')
WHERE name = 'AV-8B Harrier II'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Hawker Siddeley Harrier'),
       (SELECT id FROM airplanes WHERE name = 'F-35 Lightning II'),
       (SELECT id FROM airplanes WHERE name = 'Yak-38'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Alenia C-27J Spartan'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Antonov An-12')
WHERE name = 'Aeritalia G.222'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL,
       (SELECT id FROM airplanes WHERE name = 'Alenia C-27J Spartan'),
       (SELECT id FROM airplanes WHERE name = 'Antonov An-12'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Aermacchi MB-339'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Fouga CM.170 Magister')
WHERE name = 'Aermacchi MB-326'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Aermacchi MB-339'),
       (SELECT id FROM airplanes WHERE name = 'Fouga CM.170 Magister'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Aermacchi MB-326'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'M-346 Master'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Alpha Jet Allemand')
WHERE name = 'Aermacchi MB-339'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Aermacchi MB-326'),
       (SELECT id FROM airplanes WHERE name = 'M-346 Master'),
       (SELECT id FROM airplanes WHERE name = 'Alpha Jet Allemand'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Aero L-39 Albatros'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Aero L-159 ALCA'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Aero L-39 Albatros'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Aero L-39 Albatros'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'PZL TS-11 Iskra')
WHERE name = 'Aero L-29 Delfín'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Aero L-39 Albatros'),
       (SELECT id FROM airplanes WHERE name = 'PZL TS-11 Iskra'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Aero L-29 Delfín'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Aero L-39NG Skyfox'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'BAE Hawk')
WHERE name = 'Aero L-39 Albatros'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Aero L-29 Delfín'),
       (SELECT id FROM airplanes WHERE name = 'Aero L-39NG Skyfox'),
       (SELECT id FROM airplanes WHERE name = 'BAE Hawk'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Vickers VC10'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'KC-46 Pegasus')
WHERE name = 'Airbus A330 MRTT'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Vickers VC10'), NULL,
       (SELECT id FROM airplanes WHERE name = 'KC-46 Pegasus'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Transall C-160'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'C-130 Hercules')
WHERE name = 'Airbus A400M Atlas'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Transall C-160'), NULL,
       (SELECT id FROM airplanes WHERE name = 'C-130 Hercules'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'C-130 Hercules')
WHERE name = 'Alenia C-27J Spartan'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'C-130 Hercules'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Fiat G.91'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Aermacchi MB-339')
WHERE name = 'Alpha Jet Allemand'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Fiat G.91'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Aermacchi MB-339'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-76'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'C-130 Hercules')
WHERE name = 'Antonov An-12'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-76'),
       (SELECT id FROM airplanes WHERE name = 'C-130 Hercules'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Antonov An-22 Antei'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'C-17 Globemaster III')
WHERE name = 'Antonov An-124 Ruslan'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Antonov An-22 Antei'),
       NULL,
       (SELECT id FROM airplanes WHERE name = 'C-17 Globemaster III'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Antonov An-124 Ruslan'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'C-5 Galaxy')
WHERE name = 'Antonov An-22 Antei'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL,
       (SELECT id FROM airplanes WHERE name = 'Antonov An-124 Ruslan'),
       (SELECT id FROM airplanes WHERE name = 'C-5 Galaxy'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Antonov An-24'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Antonov An-32'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Nord Noratlas')
WHERE name = 'Antonov An-26'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Antonov An-24'), (SELECT id FROM airplanes WHERE name = 'Antonov An-32'), (SELECT id FROM airplanes WHERE name = 'Nord Noratlas'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Antonov An-26'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'CASA/IPTN CN-235')
WHERE name = 'Antonov An-32'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Antonov An-26'), NULL,
       (SELECT id FROM airplanes WHERE name = 'CASA/IPTN CN-235'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Alenia C-27J Spartan')
WHERE name = 'Antonov An-72'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL,
       (SELECT id FROM airplanes WHERE name = 'Alenia C-27J Spartan'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Mirage III'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'IAI Kfir')
WHERE name = 'Atlas Cheetah'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Mirage III'),
       (SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'),
       (SELECT id FROM airplanes WHERE name = 'IAI Kfir'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Atlas Cheetah'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Aermacchi MB-326')
WHERE name = 'Atlas Impala'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Atlas Cheetah'),
       (SELECT id FROM airplanes WHERE name = 'Aermacchi MB-326'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Avro Canada CF-105 Arrow'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Gloster Javelin')
WHERE name = 'Avro Canada CF-100 Canuck'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL,
       (SELECT id FROM airplanes WHERE name = 'Avro Canada CF-105 Arrow'),
       (SELECT id FROM airplanes WHERE name = 'Gloster Javelin'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Avro Canada CF-100 Canuck'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-106 Delta Dart')
WHERE name = 'Avro Canada CF-105 Arrow'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Avro Canada CF-100 Canuck'),
       NULL, (SELECT id FROM airplanes WHERE name = 'F-106 Delta Dart'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Hawker Siddeley Nimrod'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Canadair CP-107 Argus')
WHERE name = 'Avro Shackleton'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL,
       (SELECT id FROM airplanes WHERE name = 'Hawker Siddeley Nimrod'),
       (SELECT id FROM airplanes WHERE name = 'Canadair CP-107 Argus'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Panavia Tornado'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Mirage IV')
WHERE name = 'Avro Vulcan'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Panavia Tornado'),
       (SELECT id FROM airplanes WHERE name = 'Mirage IV'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'B-52 Stratofortress'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Tu-160')
WHERE name = 'B-1 Lancer'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'B-52 Stratofortress'),
       NULL, (SELECT id FROM airplanes WHERE name = 'Tu-160'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'B-52 Stratofortress'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'B-21 Raider'),
  rival_id       = NULL
WHERE name = 'B-2 Spirit'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'B-52 Stratofortress'),
       (SELECT id FROM airplanes WHERE name = 'B-21 Raider'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'B-2 Spirit'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'B-21 Raider'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'B-2 Spirit'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'B-50 Superfortress'),
  rival_id       = NULL
WHERE name = 'B-29 Superfortress'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'B-50 Superfortress'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'B-52 Stratofortress'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Tupolev Tu-4')
WHERE name = 'B-36 Peacemaker'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL,
       (SELECT id FROM airplanes WHERE name = 'B-52 Stratofortress'),
       (SELECT id FROM airplanes WHERE name = 'Tupolev Tu-4'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'B-29 Superfortress'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'B-52 Stratofortress'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Tu-16')
WHERE name = 'B-47 Stratojet'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'B-29 Superfortress'),
       (SELECT id FROM airplanes WHERE name = 'B-52 Stratofortress'),
       (SELECT id FROM airplanes WHERE name = 'Tu-16'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'B-47 Stratojet'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'B-1 Lancer'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Tu-95')
WHERE name = 'B-52 Stratofortress'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'B-47 Stratojet'),
       (SELECT id FROM airplanes WHERE name = 'B-1 Lancer'),
       (SELECT id FROM airplanes WHERE name = 'Tu-95'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-111 Aardvark'),
  rival_id       = NULL
WHERE name = 'B-58 Hustler'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'F-111 Aardvark'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'A-26 Invader'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'EF-111 Raven'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Yak-28')
WHERE name = 'B-66 Destroyer'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'A-26 Invader'), (SELECT id FROM airplanes WHERE name = 'EF-111 Raven'), (SELECT id FROM airplanes WHERE name = 'Yak-28'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Panavia Tornado'),
  rival_id       = NULL
WHERE name = 'BAC TSR-2'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Panavia Tornado'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Aermacchi MB-339')
WHERE name = 'BAE Hawk'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Aermacchi MB-339'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Hawker Siddeley Harrier'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-35B Lightning II Anglais'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Yak-38')
WHERE name = 'BAE Sea Harrier'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Hawker Siddeley Harrier'),
       (SELECT id FROM airplanes WHERE name = 'F-35B Lightning II Anglais'),
       (SELECT id FROM airplanes WHERE name = 'Yak-38'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Bayraktar TB2'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MQ-9 Reaper')
WHERE name = 'Bayraktar Akıncı'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Bayraktar TB2'), NULL,
       (SELECT id FROM airplanes WHERE name = 'MQ-9 Reaper'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MQ-28 Ghost Bat')
WHERE name = 'Bayraktar Kızılelma'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'MQ-28 Ghost Bat'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Bayraktar Akıncı'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MQ-9 Reaper')
WHERE name = 'Bayraktar TB2'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Bayraktar Akıncı'),
       (SELECT id FROM airplanes WHERE name = 'MQ-9 Reaper'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Bayraktar TB2'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Bayraktar TB3'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Bayraktar TB2'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'X-3 Stiletto'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'D-558-2 Skyrocket')
WHERE name = 'Bell X-1'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'X-3 Stiletto'),
       (SELECT id FROM airplanes WHERE name = 'D-558-2 Skyrocket'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Short SC.1')
WHERE name = 'Bell X-14'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Short SC.1'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'V-22 Osprey'),
  rival_id       = NULL
WHERE name = 'Bell XV-15'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'V-22 Osprey'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Tupolev Tu-126'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Beriev A-100'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'E-3 Sentry')
WHERE name = 'Beriev A-50'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Tupolev Tu-126'), (SELECT id FROM airplanes WHERE name = 'Beriev A-100'), (SELECT id FROM airplanes WHERE name = 'E-3 Sentry'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Beriev Be-6'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'P-2 Neptune')
WHERE name = 'Beriev Be-12 Chaïka'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Beriev Be-6'), NULL, (SELECT id FROM airplanes WHERE name = 'P-2 Neptune'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Beriev Be-12 Chaïka'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'ShinMaywa US-2')
WHERE name = 'Beriev Be-200'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Beriev Be-12 Chaïka'),
       NULL, (SELECT id FROM airplanes WHERE name = 'ShinMaywa US-2'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Supermarine Scimitar'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Panavia Tornado'),
  rival_id       = NULL
WHERE name = 'Blackburn Buccaneer'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Supermarine Scimitar'),
       (SELECT id FROM airplanes WHERE name = 'Panavia Tornado'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'E-3 Sentry'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Saab GlobalEye')
WHERE name = 'Boeing E-7 Wedgetail'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'E-3 Sentry'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Saab GlobalEye'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'T-38 Talon'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'M-346 Master')
WHERE name = 'Boeing T-7 Red Hawk'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'T-38 Talon'), NULL,
       (SELECT id FROM airplanes WHERE name = 'M-346 Master'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Lockheed Martin X-35')
WHERE name = 'Boeing X-32'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Lockheed Martin X-35'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Boeing Phantom Ray'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'X-47B')
WHERE name = 'Boeing X-45'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Boeing Phantom Ray'), (SELECT id FROM airplanes WHERE name = 'X-47B'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Breguet 960 Vultur'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Breguet Atlantique'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Fairey Gannet')
WHERE name = 'Breguet Alizé'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Breguet 960 Vultur'), (SELECT id FROM airplanes WHERE name = 'Breguet Atlantique'), (SELECT id FROM airplanes WHERE name = 'Fairey Gannet'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-38')
WHERE name = 'Breguet Atlantique'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-38'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'GAF Nomad')
WHERE name = 'Britten-Norman Defender'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'GAF Nomad'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Fairchild C-82 Packet'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'C-130 Hercules'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Nord Noratlas')
WHERE name = 'C-119 Flying Boxcar'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Fairchild C-82 Packet'), (SELECT id FROM airplanes WHERE name = 'C-130 Hercules'), (SELECT id FROM airplanes WHERE name = 'Nord Noratlas'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'C-130 Hercules'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'DHC-4 Caribou')
WHERE name = 'C-123 Provider'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'C-130 Hercules'),
       (SELECT id FROM airplanes WHERE name = 'DHC-4 Caribou'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'C-119 Flying Boxcar'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Airbus A400M Atlas'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Antonov An-12')
WHERE name = 'C-130 Hercules'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'C-119 Flying Boxcar'),
       (SELECT id FROM airplanes WHERE name = 'Airbus A400M Atlas'),
       (SELECT id FROM airplanes WHERE name = 'Antonov An-12'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Douglas C-124 Globemaster II'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'C-17 Globemaster III'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-76')
WHERE name = 'C-141 Starlifter'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Douglas C-124 Globemaster II'), (SELECT id FROM airplanes WHERE name = 'C-17 Globemaster III'), (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-76'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'C-141 Starlifter'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Antonov An-124 Ruslan')
WHERE name = 'C-17 Globemaster III'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'C-141 Starlifter'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Antonov An-124 Ruslan'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Grumman C-1 Trader'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'V-22 Osprey'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Alenia C-27J Spartan')
WHERE name = 'C-2 Greyhound'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Grumman C-1 Trader'), (SELECT id FROM airplanes WHERE name = 'V-22 Osprey'), (SELECT id FROM airplanes WHERE name = 'Alenia C-27J Spartan'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Douglas C-133 Cargomaster'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Antonov An-124 Ruslan')
WHERE name = 'C-5 Galaxy'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Douglas C-133 Cargomaster'), NULL, (SELECT id FROM airplanes WHERE name = 'Antonov An-124 Ruslan'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-86 Sabre'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-17')
WHERE name = 'CAC CA-27 Sabre'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-86 Sabre'), NULL,
       (SELECT id FROM airplanes WHERE name = 'MiG-17'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'LTV XC-142')
WHERE name = 'Canadair CL-84 Dynavert'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'LTV XC-142'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'P-2 Neptune'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Lockheed CP-140 Aurora'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Avro Shackleton')
WHERE name = 'Canadair CP-107 Argus'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'P-2 Neptune'), (SELECT id FROM airplanes WHERE name = 'Lockheed CP-140 Aurora'), (SELECT id FROM airplanes WHERE name = 'Avro Shackleton'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Hispano HA-200 Saeta'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Aermacchi MB-339')
WHERE name = 'CASA C-101 Aviojet'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Hispano HA-200 Saeta'),
       NULL, (SELECT id FROM airplanes WHERE name = 'Aermacchi MB-339'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'CASA/IPTN CN-235'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Dornier Do 28 Skyservant')
WHERE name = 'CASA C-212 Aviocar'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'CASA/IPTN CN-235'),
       (SELECT id FROM airplanes WHERE name = 'Dornier Do 28 Skyservant'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Airbus C295'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Alenia C-27J Spartan')
WHERE name = 'CASA/IPTN CN-235'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Airbus C295'),
       (SELECT id FROM airplanes WHERE name = 'Alenia C-27J Spartan'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'T-33 Shooting Star'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Pilatus PC-21'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'T-37 Tweet')
WHERE name = 'Canadair CT-114 Tutor'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'T-33 Shooting Star'),
       (SELECT id FROM airplanes WHERE name = 'Pilatus PC-21'),
       (SELECT id FROM airplanes WHERE name = 'T-37 Tweet'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'CASC CH-4 Rainbow'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Wing Loong II')
WHERE name = 'CASC CH-5 Rainbow'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'CASC CH-4 Rainbow'), NULL, (SELECT id FROM airplanes WHERE name = 'Wing Loong II'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Chengdu J-7'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'HAL Tejas Mk1')
WHERE name = 'Chengdu FC-1/JF-17'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Chengdu J-7'), NULL,
       (SELECT id FROM airplanes WHERE name = 'HAL Tejas Mk1'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Chengdu J-7'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'HAL Tejas Mk2')
WHERE name = 'Chengdu J-10'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Chengdu J-7'), NULL,
       (SELECT id FROM airplanes WHERE name = 'HAL Tejas Mk2'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Chengdu J-10'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-22 Raptor')
WHERE name = 'Chengdu J-20'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Chengdu J-10'), NULL,
       (SELECT id FROM airplanes WHERE name = 'F-22 Raptor'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Shenyang J-6'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Chengdu J-10'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-21 Bison')
WHERE name = 'Chengdu J-7'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Shenyang J-6'),
       (SELECT id FROM airplanes WHERE name = 'Chengdu J-10'),
       (SELECT id FROM airplanes WHERE name = 'MiG-21 Bison'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'D-558-1 Skystreak'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'X-15'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'X-3 Stiletto')
WHERE name = 'D-558-2 Skyrocket'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'D-558-1 Skystreak'), (SELECT id FROM airplanes WHERE name = 'X-15'), (SELECT id FROM airplanes WHERE name = 'X-3 Stiletto'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Auster AOP.9'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Antonov An-2')
WHERE name = 'DHC-2 Beaver'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Auster AOP.9'), NULL, (SELECT id FROM airplanes WHERE name = 'Antonov An-2'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Short C-23 Sherpa'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'C-123 Provider')
WHERE name = 'DHC-4 Caribou'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Short C-23 Sherpa'), (SELECT id FROM airplanes WHERE name = 'C-123 Provider'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'DHC-4 Caribou'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Airbus C295'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Antonov An-12')
WHERE name = 'DHC-5 Buffalo'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'DHC-4 Caribou'),
       (SELECT id FROM airplanes WHERE name = 'Airbus C295'),
       (SELECT id FROM airplanes WHERE name = 'Antonov An-12'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Nord Noratlas'),
  rival_id       = NULL
WHERE name = 'Dassault MD 315 Flamant'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Nord Noratlas'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Dornier 228'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'CASA C-212 Aviocar')
WHERE name = 'Dornier Do 28 Skyservant'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Dornier 228'), (SELECT id FROM airplanes WHERE name = 'CASA C-212 Aviocar'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Yak-38')
WHERE name = 'Dornier Do 31'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Yak-38'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'A-1 Skyraider'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'E-2 Hawkeye'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Fairey Gannet AEW.3')
WHERE name = 'E-1 Tracer'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'A-1 Skyraider'), (SELECT id FROM airplanes WHERE name = 'E-2 Hawkeye'), (SELECT id FROM airplanes WHERE name = 'Fairey Gannet AEW.3'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'E-1 Tracer'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Shaanxi KJ-500')
WHERE name = 'E-2 Hawkeye'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'E-1 Tracer'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Shaanxi KJ-500'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'EC-121 Warning Star'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Boeing E-7 Wedgetail'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Beriev A-50')
WHERE name = 'E-3 Sentry'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'EC-121 Warning Star'),
       (SELECT id FROM airplanes WHERE name = 'Boeing E-7 Wedgetail'),
       (SELECT id FROM airplanes WHERE name = 'Beriev A-50'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'EA-6B Prowler'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Su-24')
WHERE name = 'EA-18G Growler'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'EA-6B Prowler'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Su-24'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'A-6 Intruder'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F/A-18E Super Hornet'),
  rival_id       = NULL
WHERE name = 'EA-6B Prowler'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'A-6 Intruder'),
       (SELECT id FROM airplanes WHERE name = 'F/A-18E Super Hornet'),
       NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'E-3 Sentry'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Tupolev Tu-126')
WHERE name = 'EC-121 Warning Star'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'E-3 Sentry'), (SELECT id FROM airplanes WHERE name = 'Tupolev Tu-126'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Elbit Hermes 900'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'IAI Heron')
WHERE name = 'Elbit Hermes 450'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Elbit Hermes 900'),
       (SELECT id FROM airplanes WHERE name = 'IAI Heron'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Valmet L-70 Vinka')
WHERE name = 'ENAER T-35 Pillán'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Valmet L-70 Vinka'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'VFW VAK 191B'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Mirage III V')
WHERE name = 'EWR VJ 101'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'VFW VAK 191B'),
       (SELECT id FROM airplanes WHERE name = 'Mirage III V'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Elbit Hermes 450'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MQ-1 Predator')
WHERE name = 'Elbit Hermes 900'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Elbit Hermes 450'), NULL,
       (SELECT id FROM airplanes WHERE name = 'MQ-1 Predator'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Saab GlobalEye')
WHERE name = 'Embraer E-99'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Saab GlobalEye'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Embraer EMB-312 Tucano'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'GAF Nomad')
WHERE name = 'Embraer EMB-110 Bandeirante'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL,
       (SELECT id FROM airplanes WHERE name = 'Embraer EMB-312 Tucano'),
       (SELECT id FROM airplanes WHERE name = 'GAF Nomad'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Neiva T-25 Universal'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Embraer EMB-314 Super Tucano'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Pilatus PC-9')
WHERE name = 'Embraer EMB-312 Tucano'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Neiva T-25 Universal'), (SELECT id FROM airplanes WHERE name = 'Embraer EMB-314 Super Tucano'), (SELECT id FROM airplanes WHERE name = 'Pilatus PC-9'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Embraer EMB-312 Tucano'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Embraer EMB-314 Super Tucano'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Embraer EMB-312 Tucano'),
       NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Aermacchi MB-326'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'AMX A-1 Brésilien'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Alpha Jet Allemand')
WHERE name = 'Embraer EMB-326 Xavante'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Aermacchi MB-326'),
       (SELECT id FROM airplanes WHERE name = 'AMX A-1 Brésilien'),
       (SELECT id FROM airplanes WHERE name = 'Alpha Jet Allemand'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'C-130 Hercules')
WHERE name = 'Embraer KC-390 Millennium'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'C-130 Hercules'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Panavia Tornado'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Il-28')
WHERE name = 'English Electric Canberra'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Panavia Tornado'),
       (SELECT id FROM airplanes WHERE name = 'Il-28'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Gloster Javelin'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Panavia Tornado'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Su-15')
WHERE name = 'English Electric Lightning'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Gloster Javelin'),
       (SELECT id FROM airplanes WHERE name = 'Panavia Tornado'),
       (SELECT id FROM airplanes WHERE name = 'Su-15'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-4 Phantom II Allemand'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Rafale')
WHERE name = 'Eurofighter Typhoon Allemand'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-4 Phantom II Allemand'),
       NULL, (SELECT id FROM airplanes WHERE name = 'Rafale'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Panavia Tornado'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Rafale')
WHERE name = 'Eurofighter Typhoon Anglais'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Panavia Tornado'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Rafale'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-104S Starfighter Italien'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Rafale')
WHERE name = 'Eurofighter Typhoon Italien'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-104S Starfighter Italien'),
       NULL, (SELECT id FROM airplanes WHERE name = 'Rafale'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-86 Sabre'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-105 Thunderchief'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-19')
WHERE name = 'F-100 Super Sabre'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-86 Sabre'),
       (SELECT id FROM airplanes WHERE name = 'F-105 Thunderchief'),
       (SELECT id FROM airplanes WHERE name = 'MiG-19'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-4 Phantom II'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-19')
WHERE name = 'F-101 Voodoo'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'F-4 Phantom II'),
       (SELECT id FROM airplanes WHERE name = 'MiG-19'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-89 Scorpion'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-106 Delta Dart'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-19')
WHERE name = 'F-102 Delta Dagger'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-89 Scorpion'),
       (SELECT id FROM airplanes WHERE name = 'F-106 Delta Dart'),
       (SELECT id FROM airplanes WHERE name = 'MiG-19'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-4 Phantom II'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-21')
WHERE name = 'F-104 Starfighter'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'F-4 Phantom II'),
       (SELECT id FROM airplanes WHERE name = 'MiG-21'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-104 Starfighter'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-4 Phantom II Allemand'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-21 Allemand')
WHERE name = 'F-104 Starfighter Allemand'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-104 Starfighter'),
       (SELECT id FROM airplanes WHERE name = 'F-4 Phantom II Allemand'),
       (SELECT id FROM airplanes WHERE name = 'MiG-21 Allemand'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-104 Starfighter'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Italien'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-21')
WHERE name = 'F-104S Starfighter Italien'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-104 Starfighter'),
       (SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Italien'),
       (SELECT id FROM airplanes WHERE name = 'MiG-21'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-100 Super Sabre'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-111 Aardvark'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-21')
WHERE name = 'F-105 Thunderchief'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-100 Super Sabre'),
       (SELECT id FROM airplanes WHERE name = 'F-111 Aardvark'),
       (SELECT id FROM airplanes WHERE name = 'MiG-21'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-102 Delta Dagger'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Su-15')
WHERE name = 'F-106 Delta Dart'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-102 Delta Dagger'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Su-15'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-15E Strike Eagle'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Su-24')
WHERE name = 'F-111 Aardvark'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'F-15E Strike Eagle'),
       (SELECT id FROM airplanes WHERE name = 'Su-24'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-22 Raptor'),
  rival_id       = NULL
WHERE name = 'F-117 Nighthawk'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'F-22 Raptor'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-4 Phantom II'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F/A-18E Super Hornet'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-31')
WHERE name = 'F-14 Tomcat'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-4 Phantom II'),
       (SELECT id FROM airplanes WHERE name = 'F/A-18E Super Hornet'),
       (SELECT id FROM airplanes WHERE name = 'MiG-31'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-4 Phantom II'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-15E Strike Eagle'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-25')
WHERE name = 'F-15 Eagle'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-4 Phantom II'),
       (SELECT id FROM airplanes WHERE name = 'F-15E Strike Eagle'),
       (SELECT id FROM airplanes WHERE name = 'MiG-25'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-111 Aardvark'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-15EX Eagle II'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Su-34')
WHERE name = 'F-15E Strike Eagle'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-111 Aardvark'),
       (SELECT id FROM airplanes WHERE name = 'F-15EX Eagle II'),
       (SELECT id FROM airplanes WHERE name = 'Su-34'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-15E Strike Eagle'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Su-35')
WHERE name = 'F-15EX Eagle II'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-15E Strike Eagle'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Su-35'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-4E Kurnass'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'F-15I Ra''am'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-4E Kurnass'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-4 Phantom II'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-35 Lightning II'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-29')
WHERE name = 'F-16 Fighting Falcon'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-4 Phantom II'),
       (SELECT id FROM airplanes WHERE name = 'F-35 Lightning II'),
       (SELECT id FROM airplanes WHERE name = 'MiG-29'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-4E Kurnass'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'F-16I Sufa'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-4E Kurnass'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-16 Fighting Falcon'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-15E Strike Eagle')
WHERE name = 'F-16XL'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-16 Fighting Falcon'),
       NULL, (SELECT id FROM airplanes WHERE name = 'F-15E Strike Eagle'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-5 Freedom Fighter'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-16 Fighting Falcon')
WHERE name = 'F-20 Tigershark'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-5 Freedom Fighter'),
       NULL,
       (SELECT id FROM airplanes WHERE name = 'F-16 Fighting Falcon'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Su-57')
WHERE name = 'F-22 Raptor'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Su-57'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-16 Fighting Falcon'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Chengdu J-20')
WHERE name = 'F-35 Lightning II'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-16 Fighting Falcon'),
       NULL, (SELECT id FROM airplanes WHERE name = 'Chengdu J-20'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'AMX International AMX'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Su-57')
WHERE name = 'F-35 Lightning II Italien'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'AMX International AMX'),
       NULL, (SELECT id FROM airplanes WHERE name = 'Su-57'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'BAE Sea Harrier'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'F-35B Lightning II Anglais'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'BAE Sea Harrier'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-16I Sufa'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'F-35I Adir'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-16I Sufa'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F3H Demon'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-14 Tomcat'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-21')
WHERE name = 'F-4 Phantom II'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F3H Demon'),
       (SELECT id FROM airplanes WHERE name = 'F-14 Tomcat'),
       (SELECT id FROM airplanes WHERE name = 'MiG-21'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-104 Starfighter Allemand'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Allemand'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-23 Allemand')
WHERE name = 'F-4 Phantom II Allemand'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-104 Starfighter Allemand'),
       (SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Allemand'),
       (SELECT id FROM airplanes WHERE name = 'MiG-23 Allemand'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Mirage IIICJ Shahak'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-15I Ra''am'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-21')
WHERE name = 'F-4E Kurnass'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Mirage IIICJ Shahak'),
       (SELECT id FROM airplanes WHERE name = 'F-15I Ra''am'),
       (SELECT id FROM airplanes WHERE name = 'MiG-21'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Mitsubishi F-104J'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Mitsubishi F-15J'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-21')
WHERE name = 'F-4EJ Kai'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-104J'),
       (SELECT id FROM airplanes WHERE name = 'Mitsubishi F-15J'),
       (SELECT id FROM airplanes WHERE name = 'MiG-21'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-16 Fighting Falcon'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-21')
WHERE name = 'F-5 Freedom Fighter'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL,
       (SELECT id FROM airplanes WHERE name = 'F-16 Fighting Falcon'),
       (SELECT id FROM airplanes WHERE name = 'MiG-21'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'),
  rival_id       = NULL
WHERE name = 'F-5EM Tiger II'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F7U Cutlass'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-4 Phantom II'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-17')
WHERE name = 'F-8 Crusader'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F7U Cutlass'),
       (SELECT id FROM airplanes WHERE name = 'F-4 Phantom II'),
       (SELECT id FROM airplanes WHERE name = 'MiG-17'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-86 Sabre'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-15')
WHERE name = 'F-80 Shooting Star'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'F-86 Sabre'),
       (SELECT id FROM airplanes WHERE name = 'MiG-15'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-94 Starfire'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Yak-23')
WHERE name = 'F-82 Twin Mustang'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'F-94 Starfire'),
       (SELECT id FROM airplanes WHERE name = 'Yak-23'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-84 Thunderjet'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-105 Thunderchief'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-15')
WHERE name = 'F-84F Thunderstreak'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-84 Thunderjet'), (SELECT id FROM airplanes WHERE name = 'F-105 Thunderchief'), (SELECT id FROM airplanes WHERE name = 'MiG-15'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-80 Shooting Star'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-100 Super Sabre'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-17')
WHERE name = 'F-86 Sabre'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-80 Shooting Star'),
       (SELECT id FROM airplanes WHERE name = 'F-100 Super Sabre'),
       (SELECT id FROM airplanes WHERE name = 'MiG-17'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-94 Starfire'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-102 Delta Dagger'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Yak-25')
WHERE name = 'F-89 Scorpion'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-94 Starfire'),
       (SELECT id FROM airplanes WHERE name = 'F-102 Delta Dagger'),
       (SELECT id FROM airplanes WHERE name = 'Yak-25'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-8 Crusader'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Rafale'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-21')
WHERE name = 'F-8E (FN) Crusader'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-8 Crusader'),
       (SELECT id FROM airplanes WHERE name = 'Rafale'), (SELECT id FROM airplanes WHERE name = 'MiG-21'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'T-33 Shooting Star'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-89 Scorpion'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Yak-25')
WHERE name = 'F-94 Starfire'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'T-33 Shooting Star'),
       (SELECT id FROM airplanes WHERE name = 'F-89 Scorpion'),
       (SELECT id FROM airplanes WHERE name = 'Yak-25'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-4 Phantom II'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F/A-18E Super Hornet'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-29')
WHERE name = 'F/A-18 Hornet'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-4 Phantom II'),
       (SELECT id FROM airplanes WHERE name = 'F/A-18E Super Hornet'),
       (SELECT id FROM airplanes WHERE name = 'MiG-29'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-14 Tomcat'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Su-35')
WHERE name = 'F/A-18E Super Hornet'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-14 Tomcat'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Su-35'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F9F Cougar'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-8 Crusader')
WHERE name = 'F11F Tiger'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F9F Cougar'), NULL,
       (SELECT id FROM airplanes WHERE name = 'F-8 Crusader'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'FH-1 Phantom'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F3H Demon'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F9F Panther')
WHERE name = 'F2H Banshee'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'FH-1 Phantom'),
       (SELECT id FROM airplanes WHERE name = 'F3H Demon'),
       (SELECT id FROM airplanes WHERE name = 'F9F Panther'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-15')
WHERE name = 'F3D Skyknight'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'MiG-15'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F2H Banshee'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-4 Phantom II'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F4D Skyray')
WHERE name = 'F3H Demon'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F2H Banshee'),
       (SELECT id FROM airplanes WHERE name = 'F-4 Phantom II'),
       (SELECT id FROM airplanes WHERE name = 'F4D Skyray'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-19')
WHERE name = 'F4D Skyray'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'MiG-19'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Étendard IV'),
  rival_id       = NULL
WHERE name = 'F4U Corsair'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Étendard IV'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-8 Crusader'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-17')
WHERE name = 'F7U Cutlass'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'F-8 Crusader'),
       (SELECT id FROM airplanes WHERE name = 'MiG-17'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F9F Panther'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Hawker Sea Fury')
WHERE name = 'F8F Bearcat'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'F9F Panther'),
       (SELECT id FROM airplanes WHERE name = 'Hawker Sea Fury'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F9F Panther'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F11F Tiger'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-15')
WHERE name = 'F9F Cougar'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F9F Panther'),
       (SELECT id FROM airplanes WHERE name = 'F11F Tiger'),
       (SELECT id FROM airplanes WHERE name = 'MiG-15'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F8F Bearcat'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F9F Cougar'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-15')
WHERE name = 'F9F Panther'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F8F Bearcat'),
       (SELECT id FROM airplanes WHERE name = 'F9F Cougar'),
       (SELECT id FROM airplanes WHERE name = 'MiG-15'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Hawker Hunter'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Fiat G.91')
WHERE name = 'FFA P-16'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Hawker Hunter'),
       (SELECT id FROM airplanes WHERE name = 'Fiat G.91'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F2H Banshee'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'de Havilland Vampire')
WHERE name = 'FH-1 Phantom'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'F2H Banshee'),
       (SELECT id FROM airplanes WHERE name = 'de Havilland Vampire'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'OV-10 Bronco')
WHERE name = 'FMA IA 58 Pucará'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'OV-10 Bronco'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Alpha Jet Allemand')
WHERE name = 'FMA IA 63 Pampa'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Alpha Jet Allemand'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Fairey Delta 1'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-100 Super Sabre')
WHERE name = 'Fairey Delta 2'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Fairey Delta 1'), NULL, (SELECT id FROM airplanes WHERE name = 'F-100 Super Sabre'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Fairey Gannet'),
  rival_id       = NULL
WHERE name = 'Fairey Firefly'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Fairey Gannet'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Fairey Firefly'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'S-2 Tracker')
WHERE name = 'Fairey Gannet'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Fairey Firefly'), NULL,
       (SELECT id FROM airplanes WHERE name = 'S-2 Tracker'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'AMX International AMX'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Breguet Taon')
WHERE name = 'Fiat G.91'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'AMX International AMX'), (SELECT id FROM airplanes WHERE name = 'Breguet Taon'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'CASA C-212 Aviocar')
WHERE name = 'Fokker F27 Maritime'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'CASA C-212 Aviocar'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'T-33 Shooting Star'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Jet Provost')
WHERE name = 'Fokker S.14 Machtrainer'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'T-33 Shooting Star'),
       (SELECT id FROM airplanes WHERE name = 'Jet Provost'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'HAL Ajeet'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-86 Sabre')
WHERE name = 'Folland Gnat'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'HAL Ajeet'),
       (SELECT id FROM airplanes WHERE name = 'F-86 Sabre'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Alpha Jet Allemand'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Aermacchi MB-326')
WHERE name = 'Fouga CM.170 Magister'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Alpha Jet Allemand'),
       (SELECT id FROM airplanes WHERE name = 'Aermacchi MB-326'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Fuji T-3'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Pilatus PC-7')
WHERE name = 'Fuji T-7'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Fuji T-3'), NULL, (SELECT id FROM airplanes WHERE name = 'Pilatus PC-7'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Beechcraft MQM-107 Streaker'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Ryan Firebee')
WHERE name = 'GAF Jindivik'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Beechcraft MQM-107 Streaker'), (SELECT id FROM airplanes WHERE name = 'Ryan Firebee'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'CASA/IPTN CN-235')
WHERE name = 'GAF Nomad'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'CASA/IPTN CN-235'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'General Atomics XQ-67A'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Anduril YFQ-44A Fury')
WHERE name = 'General Atomics YFQ-42A Dark Merlin'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'General Atomics XQ-67A'), NULL, (SELECT id FROM airplanes WHERE name = 'Anduril YFQ-44A Fury'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'English Electric Lightning'),
  rival_id       = NULL
WHERE name = 'Gloster Javelin'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL,
       (SELECT id FROM airplanes WHERE name = 'English Electric Lightning'),
       NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Hawker Hunter'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-15')
WHERE name = 'Gloster Meteor'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Hawker Hunter'),
       (SELECT id FROM airplanes WHERE name = 'MiG-15'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Chengdu J-7'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Hongdu L-15'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Aero L-39 Albatros')
WHERE name = 'Guizhou JL-9'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Chengdu J-7'),
       (SELECT id FROM airplanes WHERE name = 'Hongdu L-15'),
       (SELECT id FROM airplanes WHERE name = 'Aero L-39 Albatros'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Chengdu J-20')
WHERE name = 'HAL AMCA'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Chengdu J-20'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Folland Gnat'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'HAL Ajeet'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Folland Gnat'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Jaguar IS'),
  rival_id       = NULL
WHERE name = 'HAL HF-24 Marut'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Jaguar IS'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'HAL HJT-16 Kiran'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'KAI KT-1 Woongbi')
WHERE name = 'HAL HJT-36 Sitara'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'HAL HJT-16 Kiran'), NULL, (SELECT id FROM airplanes WHERE name = 'KAI KT-1 Woongbi'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'MiG-21 Bison'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'HAL Tejas Mk1A'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Chengdu FC-1/JF-17')
WHERE name = 'HAL Tejas Mk1'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'MiG-21 Bison'),
       (SELECT id FROM airplanes WHERE name = 'HAL Tejas Mk1A'),
       (SELECT id FROM airplanes WHERE name = 'Chengdu FC-1/JF-17'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'HAL Tejas Mk1'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'HAL Tejas Mk2'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Chengdu FC-1/JF-17')
WHERE name = 'HAL Tejas Mk1A'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'HAL Tejas Mk1'),
       (SELECT id FROM airplanes WHERE name = 'HAL Tejas Mk2'),
       (SELECT id FROM airplanes WHERE name = 'Chengdu FC-1/JF-17'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'HAL Tejas Mk1A'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Chengdu J-10')
WHERE name = 'HAL Tejas Mk2'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'HAL Tejas Mk1A'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Chengdu J-10'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Hawker Sea Hawk'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F8F Bearcat')
WHERE name = 'Hawker Sea Fury'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Hawker Sea Hawk'),
       (SELECT id FROM airplanes WHERE name = 'F8F Bearcat'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'HESA Azarakhsh'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'HESA Saeqeh'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'HESA Azarakhsh'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'EA-6B Prowler')
WHERE name = 'HFB 320 Hansa Jet'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'EA-6B Prowler'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Tu-16')
WHERE name = 'Handley Page Victor'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Tu-16'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Gloster Meteor'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Hawker Siddeley Harrier'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-19')
WHERE name = 'Hawker Hunter'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Gloster Meteor'),
       (SELECT id FROM airplanes WHERE name = 'Hawker Siddeley Harrier'),
       (SELECT id FROM airplanes WHERE name = 'MiG-19'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Hawker Siddeley Harrier'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Yak-38')
WHERE name = 'Hawker P.1127 Kestrel'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL,
       (SELECT id FROM airplanes WHERE name = 'Hawker Siddeley Harrier'),
       (SELECT id FROM airplanes WHERE name = 'Yak-38'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Supermarine Attacker'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Supermarine Scimitar'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-15')
WHERE name = 'Hawker Sea Hawk'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Supermarine Attacker'),
       (SELECT id FROM airplanes WHERE name = 'Supermarine Scimitar'),
       (SELECT id FROM airplanes WHERE name = 'MiG-15'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Hawker Hunter'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'BAE Sea Harrier'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Yak-38')
WHERE name = 'Hawker Siddeley Harrier'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Hawker Hunter'),
       (SELECT id FROM airplanes WHERE name = 'BAE Sea Harrier'),
       (SELECT id FROM airplanes WHERE name = 'Yak-38'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Avro Shackleton'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Tu-142')
WHERE name = 'Hawker Siddeley Nimrod'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Avro Shackleton'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Tu-142'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-21')
WHERE name = 'Helwan HA-300'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'MiG-21'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'CASA C-101 Aviojet'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Fouga CM.170 Magister')
WHERE name = 'Hispano HA-200 Saeta'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'CASA C-101 Aviojet'),
       (SELECT id FROM airplanes WHERE name = 'Fouga CM.170 Magister'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Sukhoi S-70 Okhotnik')
WHERE name = 'Hongdu GJ-11 Sharp Sword'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL,
       (SELECT id FROM airplanes WHERE name = 'Sukhoi S-70 Okhotnik'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Aermacchi MB-339')
WHERE name = 'Hongdu JL-8'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Aermacchi MB-339'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Aero L-39 Albatros')
WHERE name = 'Hongdu K-8 Karakorum'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Aero L-39 Albatros'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Guizhou JL-9'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Yak-130')
WHERE name = 'Hongdu L-15'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Guizhou JL-9'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Yak-130'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Martin PBM Mariner'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Beriev Be-12 Chaïka')
WHERE name = 'HU-16 Albatross'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Martin PBM Mariner'), NULL, (SELECT id FROM airplanes WHERE name = 'Beriev Be-12 Chaïka'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'IAe 27 Pulqui I'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-86 Sabre')
WHERE name = 'IAe 33 Pulqui II'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'IAe 27 Pulqui I'), NULL, (SELECT id FROM airplanes WHERE name = 'F-86 Sabre'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'CASA C-212 Aviocar')
WHERE name = 'IAI Arava'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'CASA C-212 Aviocar'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'IAI Harpy'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Bayraktar TB2')
WHERE name = 'IAI Harop'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'IAI Harpy'), NULL, (SELECT id FROM airplanes WHERE name = 'Bayraktar TB2'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'IAI Eitan'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MQ-9 Reaper')
WHERE name = 'IAI Heron'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'IAI Eitan'), (SELECT id FROM airplanes WHERE name = 'MQ-9 Reaper'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'IAI Nesher'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'IAI Lavi'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-23')
WHERE name = 'IAI Kfir'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'IAI Nesher'),
       (SELECT id FROM airplanes WHERE name = 'IAI Lavi'), (SELECT id FROM airplanes WHERE name = 'MiG-23'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'IAI Kfir'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-16 Fighting Falcon')
WHERE name = 'IAI Lavi'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'IAI Kfir'), NULL,
       (SELECT id FROM airplanes WHERE name = 'F-16 Fighting Falcon'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Mirage 5'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'IAI Kfir'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-21')
WHERE name = 'IAI Nesher'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Mirage 5'),
       (SELECT id FROM airplanes WHERE name = 'IAI Kfir'), (SELECT id FROM airplanes WHERE name = 'MiG-21'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Soko G-4 Super Galeb')
WHERE name = 'IAR-99 Șoim'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL,
       (SELECT id FROM airplanes WHERE name = 'Soko G-4 Super Galeb'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Yak-28'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'B-45 Tornado')
WHERE name = 'Il-28'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Yak-28'), (SELECT id FROM airplanes WHERE name = 'B-45 Tornado'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Let L-410 Turbolet')
WHERE name = 'Iliouchine Il-114'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Let L-410 Turbolet'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Boeing RC-135')
WHERE name = 'Iliouchine Il-20'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Boeing RC-135'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Breguet Atlantique')
WHERE name = 'Iliouchine Il-38'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Breguet Atlantique'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Antonov An-12'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'C-17 Globemaster III')
WHERE name = 'Iliouchine Il-76'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Antonov An-12'), NULL,
       (SELECT id FROM airplanes WHERE name = 'C-17 Globemaster III'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'KC-135 Stratotanker')
WHERE name = 'Iliouchine Il-78 Midas'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL,
       (SELECT id FROM airplanes WHERE name = 'KC-135 Stratotanker'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Rafale'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Su-17')
WHERE name = 'Jaguar'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Rafale'),
       (SELECT id FROM airplanes WHERE name = 'Su-17'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'HAL HF-24 Marut'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Jaguar IS'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'HAL HF-24 Marut'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Percival Provost'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'BAE Hawk'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'T-37 Tweet')
WHERE name = 'Jet Provost'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Percival Provost'), (SELECT id FROM airplanes WHERE name = 'BAE Hawk'), (SELECT id FROM airplanes WHERE name = 'T-37 Tweet'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'KAI T-50 Golden Eagle'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'KAI KF-21 Boramae'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Chengdu FC-1/JF-17')
WHERE name = 'KAI FA-50'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'KAI T-50 Golden Eagle'),
       (SELECT id FROM airplanes WHERE name = 'KAI KF-21 Boramae'),
       (SELECT id FROM airplanes WHERE name = 'Chengdu FC-1/JF-17'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen')
WHERE name = 'KAI KF-21 Boramae'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'KAI T-50 Golden Eagle'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Pilatus PC-9')
WHERE name = 'KAI KT-1 Woongbi'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL,
       (SELECT id FROM airplanes WHERE name = 'KAI T-50 Golden Eagle'),
       (SELECT id FROM airplanes WHERE name = 'Pilatus PC-9'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'M-346 Master')
WHERE name = 'KAI T-50 Golden Eagle'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'M-346 Master'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'KC-135 Stratotanker'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'KC-46 Pegasus'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Vickers VC10')
WHERE name = 'KC-10 Extender'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'KC-135 Stratotanker'),
       (SELECT id FROM airplanes WHERE name = 'KC-46 Pegasus'),
       (SELECT id FROM airplanes WHERE name = 'Vickers VC10'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'KC-97 Stratofreighter'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'KC-10 Extender'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-76')
WHERE name = 'KC-135 Stratotanker'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'KC-97 Stratofreighter'),
       (SELECT id FROM airplanes WHERE name = 'KC-10 Extender'),
       (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-76'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'KC-10 Extender'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Airbus A330 MRTT')
WHERE name = 'KC-46 Pegasus'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'KC-10 Extender'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Airbus A330 MRTT'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'KB-29 Superfortress'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'KC-135 Stratotanker'),
  rival_id       = NULL
WHERE name = 'KC-97 Stratofreighter'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'KB-29 Superfortress'), (SELECT id FROM airplanes WHERE name = 'KC-135 Stratotanker'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Kawasaki C-2'),
  rival_id       = NULL
WHERE name = 'Kawasaki C-1'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Kawasaki C-2'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Kawasaki C-1'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Embraer KC-390 Millennium')
WHERE name = 'Kawasaki C-2'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Kawasaki C-1'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Embraer KC-390 Millennium'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'P-8 Poseidon')
WHERE name = 'Kawasaki P-1'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'P-8 Poseidon'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Fuji T-1'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'BAE Hawk')
WHERE name = 'Kawasaki T-4'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Fuji T-1'), NULL, (SELECT id FROM airplanes WHERE name = 'BAE Hawk'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'E-3 Sentry')
WHERE name = 'KJ-2000'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'E-3 Sentry'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Leduc 021'),
  rival_id       = NULL
WHERE name = 'Leduc 010'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Leduc 021'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Lockheed Martin X-59 QueSST'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Dornier Do 31')
WHERE name = 'LTV XC-142'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Dornier Do 31'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-15')
WHERE name = 'La-15'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'MiG-15'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Antonov An-2'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'PZL M28 Skytruck')
WHERE name = 'Let L-410 Turbolet'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Antonov An-2'), NULL,
       (SELECT id FROM airplanes WHERE name = 'PZL M28 Skytruck'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'U-2 Dragon Lady'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'SR-71 Blackbird'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-25')
WHERE name = 'Lockheed A-12'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'U-2 Dragon Lady'),
       (SELECT id FROM airplanes WHERE name = 'SR-71 Blackbird'),
       (SELECT id FROM airplanes WHERE name = 'MiG-25'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Ryan Firebee'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Tu-143 Reys')
WHERE name = 'Lockheed D-21'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Ryan Firebee'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Tu-143 Reys'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'XFY Pogo')
WHERE name = 'Lockheed XFV'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'XFY Pogo'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Aermacchi MB-339'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'BAE Hawk')
WHERE name = 'M-346 Master'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Aermacchi MB-339'), NULL,
       (SELECT id FROM airplanes WHERE name = 'BAE Hawk'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'A-26 Invader'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Il-28')
WHERE name = 'Martin B-57 Canberra'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'A-26 Invader'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Il-28'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'MQ-9 Reaper'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'IAI Heron')
WHERE name = 'MQ-1 Predator'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'MQ-9 Reaper'),
       (SELECT id FROM airplanes WHERE name = 'IAI Heron'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'RQ-5 Hunter'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'MQ-1C Gray Eagle'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'RQ-5 Hunter'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'X-47B'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'MQ-25 Stingray'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'X-47B'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Su-57'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'YF-22')
WHERE name = 'MiG 1.44'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Su-57'),
       (SELECT id FROM airplanes WHERE name = 'YF-22'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'MiG-9'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'MiG-17'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-86 Sabre')
WHERE name = 'MiG-15'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'MiG-9'), (SELECT id FROM airplanes WHERE name = 'MiG-17'),
       (SELECT id FROM airplanes WHERE name = 'F-86 Sabre'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'MiG-15'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'MiG-19'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-86 Sabre')
WHERE name = 'MiG-17'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'MiG-15'), (SELECT id FROM airplanes WHERE name = 'MiG-19'),
       (SELECT id FROM airplanes WHERE name = 'F-86 Sabre'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'MiG-17'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'MiG-21'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-4 Phantom II')
WHERE name = 'MiG-19'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'MiG-17'), (SELECT id FROM airplanes WHERE name = 'MiG-21'),
       (SELECT id FROM airplanes WHERE name = 'F-4 Phantom II'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'MiG-19'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'MiG-23'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-4 Phantom II')
WHERE name = 'MiG-21'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'MiG-19'), (SELECT id FROM airplanes WHERE name = 'MiG-23'),
       (SELECT id FROM airplanes WHERE name = 'F-4 Phantom II'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'MiG-23 Allemand'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-104 Starfighter Allemand')
WHERE name = 'MiG-21 Allemand'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'MiG-23 Allemand'),
       (SELECT id FROM airplanes WHERE name = 'F-104 Starfighter Allemand'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'HAL Tejas Mk1'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Chengdu J-7')
WHERE name = 'MiG-21 Bison'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'HAL Tejas Mk1'),
       (SELECT id FROM airplanes WHERE name = 'Chengdu J-7'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'MiG-21'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'MiG-29'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-4 Phantom II')
WHERE name = 'MiG-23'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'MiG-21'), (SELECT id FROM airplanes WHERE name = 'MiG-29'),
       (SELECT id FROM airplanes WHERE name = 'F-4 Phantom II'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'MiG-21 Allemand'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'MiG-29 Allemand'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-4 Phantom II Allemand')
WHERE name = 'MiG-23 Allemand'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'MiG-21 Allemand'),
       (SELECT id FROM airplanes WHERE name = 'MiG-29 Allemand'),
       (SELECT id FROM airplanes WHERE name = 'F-4 Phantom II Allemand'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'MiG-31'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'SR-71 Blackbird')
WHERE name = 'MiG-25'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'MiG-31'),
       (SELECT id FROM airplanes WHERE name = 'SR-71 Blackbird'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'MiG-23'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Jaguar')
WHERE name = 'MiG-27'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'MiG-23'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Jaguar'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'MiG-23'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'MiG-35'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-16 Fighting Falcon')
WHERE name = 'MiG-29'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'MiG-23'), (SELECT id FROM airplanes WHERE name = 'MiG-35'),
       (SELECT id FROM airplanes WHERE name = 'F-16 Fighting Falcon'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'MiG-23 Allemand'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Allemand'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-16 Fighting Falcon')
WHERE name = 'MiG-29 Allemand'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'MiG-23 Allemand'),
       (SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Allemand'),
       (SELECT id FROM airplanes WHERE name = 'F-16 Fighting Falcon'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'MiG-25'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-14 Tomcat')
WHERE name = 'MiG-31'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'MiG-25'), NULL,
       (SELECT id FROM airplanes WHERE name = 'F-14 Tomcat'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'MiG-29'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Rafale')
WHERE name = 'MiG-35'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'MiG-29'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Rafale'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'MiG-15'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Yak-17')
WHERE name = 'MiG-9'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'MiG-15'),
       (SELECT id FROM airplanes WHERE name = 'Yak-17'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Mirage F1'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Rafale'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-16 Fighting Falcon')
WHERE name = 'Mirage 2000'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Mirage F1'),
       (SELECT id FROM airplanes WHERE name = 'Rafale'),
       (SELECT id FROM airplanes WHERE name = 'F-16 Fighting Falcon'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-16 Fighting Falcon')
WHERE name = 'Mirage 2000H Vajra'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL,
       (SELECT id FROM airplanes WHERE name = 'F-16 Fighting Falcon'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Mirage 2000'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Rafale'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-15 Eagle')
WHERE name = 'Mirage 4000'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Mirage 2000'),
       (SELECT id FROM airplanes WHERE name = 'Rafale'),
       (SELECT id FROM airplanes WHERE name = 'F-15 Eagle'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Mirage III'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-21')
WHERE name = 'Mirage 5'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Mirage III'), NULL,
       (SELECT id FROM airplanes WHERE name = 'MiG-21'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Mirage III'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Mirage 2000'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-23')
WHERE name = 'Mirage F1'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Mirage III'),
       (SELECT id FROM airplanes WHERE name = 'Mirage 2000'),
       (SELECT id FROM airplanes WHERE name = 'MiG-23'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Mirage 2000'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-23')
WHERE name = 'Mirage G8'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Mirage 2000'),
       (SELECT id FROM airplanes WHERE name = 'MiG-23'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Super Mystère B2'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Mirage F1'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-21')
WHERE name = 'Mirage III'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Super Mystère B2'),
       (SELECT id FROM airplanes WHERE name = 'Mirage F1'),
       (SELECT id FROM airplanes WHERE name = 'MiG-21'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Mirage F1'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'EWR VJ 101')
WHERE name = 'Mirage III V'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Mirage F1'),
       (SELECT id FROM airplanes WHERE name = 'EWR VJ 101'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'IAI Nesher'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-21')
WHERE name = 'Mirage IIICJ Shahak'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'IAI Nesher'),
       (SELECT id FROM airplanes WHERE name = 'MiG-21'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Avro Vulcan')
WHERE name = 'Mirage IV'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Avro Vulcan'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Mitsubishi T-2'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Mitsubishi F-2'),
  rival_id       = NULL
WHERE name = 'Mitsubishi F-1'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Mitsubishi T-2'),
       (SELECT id FROM airplanes WHERE name = 'Mitsubishi F-2'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-104 Starfighter'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-4EJ Kai'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-21')
WHERE name = 'Mitsubishi F-104J'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-104 Starfighter'),
       (SELECT id FROM airplanes WHERE name = 'F-4EJ Kai'),
       (SELECT id FROM airplanes WHERE name = 'MiG-21'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-4EJ Kai'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Mitsubishi F-15J'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-4EJ Kai'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Mitsubishi F-1'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Mitsubishi F-2'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Mitsubishi F-1'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Mitsubishi F-1'),
  rival_id       = NULL
WHERE name = 'Mitsubishi T-2'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Mitsubishi F-1'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Chengdu J-20')
WHERE name = 'Mitsubishi X-2 Shinshin'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Chengdu J-20'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'XQ-58 Valkyrie')
WHERE name = 'MQ-28 Ghost Bat'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'XQ-58 Valkyrie'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'RQ-4 Global Hawk'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'MQ-4C Triton'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'RQ-4 Global Hawk'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Myasishchev M-50'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'B-47 Stratojet')
WHERE name = 'Myasishchev M-4'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Myasishchev M-50'),
       (SELECT id FROM airplanes WHERE name = 'B-47 Stratojet'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Myasishchev M-4'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'B-58 Hustler')
WHERE name = 'Myasishchev M-50'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Myasishchev M-4'), NULL,
       (SELECT id FROM airplanes WHERE name = 'B-58 Hustler'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'U-2 Dragon Lady')
WHERE name = 'Myasishchev M-55'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'U-2 Dragon Lady'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Ouragan'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Super Mystère B2'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-17')
WHERE name = 'Mystère IV'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Ouragan'),
       (SELECT id FROM airplanes WHERE name = 'Super Mystère B2'),
       (SELECT id FROM airplanes WHERE name = 'MiG-17'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Yak-18'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Guizhou JL-9'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'PZL TS-11 Iskra')
WHERE name = 'Nanchang CJ-6'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Yak-18'), (SELECT id FROM airplanes WHERE name = 'Guizhou JL-9'), (SELECT id FROM airplanes WHERE name = 'PZL TS-11 Iskra'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Shenyang J-6'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Xian JH-7'),
  rival_id       = NULL
WHERE name = 'Nanchang Q-5'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Shenyang J-6'), (SELECT id FROM airplanes WHERE name = 'Xian JH-7'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'SNCASO Trident')
WHERE name = 'Nord 1500 Griffon'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'SNCASO Trident'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Transall C-160'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'C-119 Flying Boxcar')
WHERE name = 'Nord Noratlas'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Transall C-160'),
       (SELECT id FROM airplanes WHERE name = 'C-119 Flying Boxcar'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Northrop Tacit Blue'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Northrop YB-35'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'B-36 Peacemaker')
WHERE name = 'Northrop YB-49'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Northrop YB-35'), NULL, (SELECT id FROM airplanes WHERE name = 'B-36 Peacemaker'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'OV-10 Bronco')
WHERE name = 'OV-1 Mohawk'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'OV-10 Bronco'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Cessna O-2 Skymaster'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'OV-1 Mohawk')
WHERE name = 'OV-10 Bronco'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Cessna O-2 Skymaster'), NULL, (SELECT id FROM airplanes WHERE name = 'OV-1 Mohawk'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Mystère IV'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-15')
WHERE name = 'Ouragan'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Mystère IV'),
       (SELECT id FROM airplanes WHERE name = 'MiG-15'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'P-3 Orion'),
  rival_id       = NULL
WHERE name = 'P-2 Neptune'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'P-3 Orion'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'P-2 Neptune'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'P-8 Poseidon'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Tu-142')
WHERE name = 'P-3 Orion'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'P-2 Neptune'),
       (SELECT id FROM airplanes WHERE name = 'P-8 Poseidon'),
       (SELECT id FROM airplanes WHERE name = 'Tu-142'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'P-3 Orion'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Kawasaki P-1')
WHERE name = 'P-8 Poseidon'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'P-3 Orion'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Kawasaki P-1'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Saab MFI-17 Supporter'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Pilatus PC-7')
WHERE name = 'PAC Super Mushshak'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Saab MFI-17 Supporter'), NULL, (SELECT id FROM airplanes WHERE name = 'Pilatus PC-7'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Pilatus PC-9'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'T-6 Texan II')
WHERE name = 'Pilatus PC-21'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Pilatus PC-9'), NULL,
       (SELECT id FROM airplanes WHERE name = 'T-6 Texan II'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Let L-410 Turbolet')
WHERE name = 'PZL M28 Skytruck'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Let L-410 Turbolet'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'PZL TS-8 Bies'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Aero L-29 Delfín')
WHERE name = 'PZL TS-11 Iskra'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'PZL TS-8 Bies'), NULL, (SELECT id FROM airplanes WHERE name = 'Aero L-29 Delfín'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'PZL TS-11 Iskra'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Pilatus PC-7')
WHERE name = 'PZL-130 Orlik'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'PZL TS-11 Iskra'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Pilatus PC-7'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Blackburn Buccaneer'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Anglais'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Su-24')
WHERE name = 'Panavia Tornado'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Blackburn Buccaneer'),
       (SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Anglais'),
       (SELECT id FROM airplanes WHERE name = 'Su-24'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-104 Starfighter Allemand'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Allemand'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Su-24')
WHERE name = 'Panavia Tornado Allemand'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-104 Starfighter Allemand'),
       (SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Allemand'),
       (SELECT id FROM airplanes WHERE name = 'Su-24'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-104S Starfighter Italien'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Italien'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Su-24')
WHERE name = 'Panavia Tornado Italien'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-104S Starfighter Italien'),
       (SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Italien'),
       (SELECT id FROM airplanes WHERE name = 'Su-24'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Pilatus P-3'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Pilatus PC-9'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'PZL-130 Orlik')
WHERE name = 'Pilatus PC-7'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Pilatus P-3'), (SELECT id FROM airplanes WHERE name = 'Pilatus PC-9'), (SELECT id FROM airplanes WHERE name = 'PZL-130 Orlik'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Pilatus PC-21'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Embraer EMB-312 Tucano')
WHERE name = 'Pilatus PC-9'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Pilatus PC-21'),
       (SELECT id FROM airplanes WHERE name = 'Embraer EMB-312 Tucano'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'U-2 Dragon Lady'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Guizhou WZ-7')
WHERE name = 'RQ-4 Global Hawk'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'U-2 Dragon Lady'), NULL, (SELECT id FROM airplanes WHERE name = 'Guizhou WZ-7'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Mirage 2000'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Allemand')
WHERE name = 'Rafale'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Mirage 2000'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Allemand'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Mirage 2000'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Allemand')
WHERE name = 'Rafale EH'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Mirage 2000'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Allemand'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Yak-38')
WHERE name = 'Rockwell XFV-12'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Yak-38'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Lockheed D-21'),
  rival_id       = NULL
WHERE name = 'Ryan Firebee'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Lockheed D-21'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'AF Guardian'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'S-3 Viking'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Breguet Alizé')
WHERE name = 'S-2 Tracker'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'AF Guardian'), (SELECT id FROM airplanes WHERE name = 'S-3 Viking'), (SELECT id FROM airplanes WHERE name = 'Breguet Alizé'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'S-2 Tracker'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'S-3 Viking'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'S-2 Tracker'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Saab 29 Tunnan'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'de Havilland Vampire')
WHERE name = 'Saab 21R'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Saab 29 Tunnan'),
       (SELECT id FROM airplanes WHERE name = 'de Havilland Vampire'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Saab GlobalEye'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Embraer E-99')
WHERE name = 'Saab 340 AEW&C'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Saab GlobalEye'),
       (SELECT id FROM airplanes WHERE name = 'Embraer E-99'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Piaggio P.148'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Pilatus PC-7')
WHERE name = 'SF.260'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Piaggio P.148'), NULL, (SELECT id FROM airplanes WHERE name = 'Pilatus PC-7'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'E-2 Hawkeye')
WHERE name = 'Shaanxi KJ-500'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'E-2 Hawkeye'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Shaanxi Y-8'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'C-130 Hercules')
WHERE name = 'Shaanxi Y-9'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Shaanxi Y-8'), NULL,
       (SELECT id FROM airplanes WHERE name = 'C-130 Hercules'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Mirage III')
WHERE name = 'SNCASO Trident'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Mirage III'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Alpha Jet Allemand'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Scottish Aviation Bulldog')
WHERE name = 'SOCATA TB-30 Epsilon'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Alpha Jet Allemand'),
       (SELECT id FROM airplanes WHERE name = 'Scottish Aviation Bulldog'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'U-2 Dragon Lady'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-25')
WHERE name = 'SR-71 Blackbird'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'U-2 Dragon Lady'), NULL,
       (SELECT id FROM airplanes WHERE name = 'MiG-25'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Alpha Jet Allemand')
WHERE name = 'Saab 105'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Alpha Jet Allemand'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Saab 21R'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Saab 32 Lansen'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-15')
WHERE name = 'Saab 29 Tunnan'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Saab 21R'),
       (SELECT id FROM airplanes WHERE name = 'Saab 32 Lansen'),
       (SELECT id FROM airplanes WHERE name = 'MiG-15'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Saab 29 Tunnan'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Saab 35 Draken'),
  rival_id       = NULL
WHERE name = 'Saab 32 Lansen'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Saab 29 Tunnan'),
       (SELECT id FROM airplanes WHERE name = 'Saab 35 Draken'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Saab 32 Lansen'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Saab 37 Viggen'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-21')
WHERE name = 'Saab 35 Draken'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Saab 32 Lansen'),
       (SELECT id FROM airplanes WHERE name = 'Saab 37 Viggen'),
       (SELECT id FROM airplanes WHERE name = 'MiG-21'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Saab 35 Draken'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-23')
WHERE name = 'Saab 37 Viggen'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Saab 35 Draken'),
       (SELECT id FROM airplanes WHERE name = 'Saab JAS 39 Gripen'),
       (SELECT id FROM airplanes WHERE name = 'MiG-23'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Saab 340 AEW&C'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'IAI G550 CAEW')
WHERE name = 'Saab GlobalEye'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Saab 340 AEW&C'), NULL, (SELECT id FROM airplanes WHERE name = 'IAI G550 CAEW'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Saab 37 Viggen'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-16 Fighting Falcon')
WHERE name = 'Saab JAS 39 Gripen'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Saab 37 Viggen'), NULL,
       (SELECT id FROM airplanes WHERE name = 'F-16 Fighting Falcon'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-21')
WHERE name = 'Saunders-Roe SR.53'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'MiG-21'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'DHC-1 Chipmunk'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Grob G 115'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'SOCATA TB-30 Epsilon')
WHERE name = 'Scottish Aviation Bulldog'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'DHC-1 Chipmunk'), (SELECT id FROM airplanes WHERE name = 'Grob G 115'), (SELECT id FROM airplanes WHERE name = 'SOCATA TB-30 Epsilon'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'de Havilland Sea Venom'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'BAE Sea Harrier'),
  rival_id       = NULL
WHERE name = 'Sea Vixen'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'de Havilland Sea Venom'), (SELECT id FROM airplanes WHERE name = 'BAE Sea Harrier'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Antonov An-12'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Shaanxi Y-9'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'C-130 Hercules')
WHERE name = 'Shaanxi Y-8'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Antonov An-12'),
       (SELECT id FROM airplanes WHERE name = 'Shaanxi Y-9'),
       (SELECT id FROM airplanes WHERE name = 'C-130 Hercules'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Shenyang J-8'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Shenyang J-16'),
  rival_id       = NULL
WHERE name = 'Shenyang J-11'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Shenyang J-8'),
       (SELECT id FROM airplanes WHERE name = 'Shenyang J-16'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Su-33'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Shenyang J-15'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Su-33'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Shenyang J-11'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-15E Strike Eagle')
WHERE name = 'Shenyang J-16'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Shenyang J-11'), NULL,
       (SELECT id FROM airplanes WHERE name = 'F-15E Strike Eagle'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-35 Lightning II')
WHERE name = 'Shenyang J-35'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'F-35 Lightning II'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'MiG-17'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Shenyang J-6'),
  rival_id       = NULL
WHERE name = 'Shenyang J-5'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'MiG-17'),
       (SELECT id FROM airplanes WHERE name = 'Shenyang J-6'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Shenyang J-5'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Chengdu J-7'),
  rival_id       = NULL
WHERE name = 'Shenyang J-6'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Shenyang J-5'),
       (SELECT id FROM airplanes WHERE name = 'Chengdu J-7'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Shenyang J-11'),
  rival_id       = NULL
WHERE name = 'Shenyang J-8'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Shenyang J-11'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'ShinMaywa PS-1'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'ShinMaywa US-2'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Beriev Be-12 Chaïka')
WHERE name = 'ShinMaywa US-1A'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'ShinMaywa PS-1'), (SELECT id FROM airplanes WHERE name = 'ShinMaywa US-2'), (SELECT id FROM airplanes WHERE name = 'Beriev Be-12 Chaïka'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'ShinMaywa US-1A'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Beriev Be-12 Chaïka')
WHERE name = 'ShinMaywa US-2'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'ShinMaywa US-1A'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Beriev Be-12 Chaïka'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Hawker P.1127 Kestrel'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Bell X-14')
WHERE name = 'Short SC.1'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL,
       (SELECT id FROM airplanes WHERE name = 'Hawker P.1127 Kestrel'),
       (SELECT id FROM airplanes WHERE name = 'Bell X-14'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Jet Provost'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'T-6 Texan II'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Pilatus PC-9')
WHERE name = 'Shorts Tucano'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Jet Provost'),
       (SELECT id FROM airplanes WHERE name = 'T-6 Texan II'),
       (SELECT id FROM airplanes WHERE name = 'Pilatus PC-9'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Soko G-4 Super Galeb'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'PZL TS-11 Iskra')
WHERE name = 'Soko G-2 Galeb'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL,
       (SELECT id FROM airplanes WHERE name = 'Soko G-4 Super Galeb'),
       (SELECT id FROM airplanes WHERE name = 'PZL TS-11 Iskra'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Aero L-39 Albatros')
WHERE name = 'Soko G-4 Super Galeb'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Aero L-39 Albatros'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'AMX International AMX')
WHERE name = 'Soko J-22 Orao'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL,
       (SELECT id FROM airplanes WHERE name = 'AMX International AMX'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Su-9'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Su-15'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-102 Delta Dagger')
WHERE name = 'Su-11'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Su-9'), (SELECT id FROM airplanes WHERE name = 'Su-15'),
       (SELECT id FROM airplanes WHERE name = 'F-102 Delta Dagger'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Su-11'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'MiG-31'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'English Electric Lightning')
WHERE name = 'Su-15'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Su-11'), (SELECT id FROM airplanes WHERE name = 'MiG-31'),
       (SELECT id FROM airplanes WHERE name = 'English Electric Lightning'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Su-7'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Su-25'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Jaguar')
WHERE name = 'Su-17'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Su-7'), (SELECT id FROM airplanes WHERE name = 'Su-25'),
       (SELECT id FROM airplanes WHERE name = 'Jaguar'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Su-34'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-111 Aardvark')
WHERE name = 'Su-24'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Su-34'),
       (SELECT id FROM airplanes WHERE name = 'F-111 Aardvark'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'A-10 Thunderbolt II')
WHERE name = 'Su-25'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL,
       (SELECT id FROM airplanes WHERE name = 'A-10 Thunderbolt II'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Su-30'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-15E Strike Eagle')
WHERE name = 'Su-27'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Su-30'),
       (SELECT id FROM airplanes WHERE name = 'F-15E Strike Eagle'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Su-27'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Su-35'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-15E Strike Eagle')
WHERE name = 'Su-30'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Su-27'), (SELECT id FROM airplanes WHERE name = 'Su-35'),
       (SELECT id FROM airplanes WHERE name = 'F-15E Strike Eagle'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Su-30'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Chengdu FC-1/JF-17')
WHERE name = 'Su-30MKI'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Su-30'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Chengdu FC-1/JF-17'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Su-27'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'MiG-29K'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-14 Tomcat')
WHERE name = 'Su-33'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Su-27'), (SELECT id FROM airplanes WHERE name = 'MiG-29K'), (SELECT id FROM airplanes WHERE name = 'F-14 Tomcat'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Su-24'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-15E Strike Eagle')
WHERE name = 'Su-34'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Su-24'), NULL,
       (SELECT id FROM airplanes WHERE name = 'F-15E Strike Eagle'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Su-27'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Su-57'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-15E Strike Eagle')
WHERE name = 'Su-35'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Su-27'), (SELECT id FROM airplanes WHERE name = 'Su-57'),
       (SELECT id FROM airplanes WHERE name = 'F-15E Strike Eagle'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Su-35'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-22 Raptor')
WHERE name = 'Su-57'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Su-35'), NULL,
       (SELECT id FROM airplanes WHERE name = 'F-22 Raptor'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Su-17'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-100 Super Sabre')
WHERE name = 'Su-7'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Su-17'),
       (SELECT id FROM airplanes WHERE name = 'F-100 Super Sabre'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Su-11'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-102 Delta Dagger')
WHERE name = 'Su-9'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Su-11'),
       (SELECT id FROM airplanes WHERE name = 'F-102 Delta Dagger'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Hongdu GJ-11 Sharp Sword')
WHERE name = 'Sukhoi S-70 Okhotnik'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL,
       (SELECT id FROM airplanes WHERE name = 'Hongdu GJ-11 Sharp Sword'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'XB-70 Valkyrie')
WHERE name = 'Sukhoi T-4'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'XB-70 Valkyrie'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Mystère IV'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Mirage III'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-19')
WHERE name = 'Super Mystère B2'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Mystère IV'),
       (SELECT id FROM airplanes WHERE name = 'Mirage III'),
       (SELECT id FROM airplanes WHERE name = 'MiG-19'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Étendard IV'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Rafale'),
  rival_id       = NULL
WHERE name = 'Super Étendard'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Étendard IV'),
       (SELECT id FROM airplanes WHERE name = 'Rafale'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Hawker Sea Hawk'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-15')
WHERE name = 'Supermarine Attacker'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Hawker Sea Hawk'),
       (SELECT id FROM airplanes WHERE name = 'MiG-15'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Supermarine Type 525'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Blackburn Buccaneer'),
  rival_id       = NULL
WHERE name = 'Supermarine Scimitar'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Supermarine Type 525'), (SELECT id FROM airplanes WHERE name = 'Blackburn Buccaneer'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Hawker Hunter')
WHERE name = 'Supermarine Swift'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Hawker Hunter'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'T-34 Mentor'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'T-37 Tweet'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Fouga CM.170 Magister')
WHERE name = 'T-28 Trojan'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'T-34 Mentor'),
       (SELECT id FROM airplanes WHERE name = 'T-37 Tweet'),
       (SELECT id FROM airplanes WHERE name = 'Fouga CM.170 Magister'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-80 Shooting Star'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'T-38 Talon'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Fouga CM.170 Magister')
WHERE name = 'T-33 Shooting Star'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-80 Shooting Star'),
       (SELECT id FROM airplanes WHERE name = 'T-38 Talon'),
       (SELECT id FROM airplanes WHERE name = 'Fouga CM.170 Magister'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'T-28 Trojan'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'SF.260')
WHERE name = 'T-34 Mentor'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'T-28 Trojan'),
       (SELECT id FROM airplanes WHERE name = 'SF.260'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'T-28 Trojan'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'A-37 Dragonfly'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Jet Provost')
WHERE name = 'T-37 Tweet'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'T-28 Trojan'),
       (SELECT id FROM airplanes WHERE name = 'A-37 Dragonfly'),
       (SELECT id FROM airplanes WHERE name = 'Jet Provost'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'T-33 Shooting Star'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Boeing T-7 Red Hawk'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'BAE Hawk')
WHERE name = 'T-38 Talon'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'T-33 Shooting Star'),
       (SELECT id FROM airplanes WHERE name = 'Boeing T-7 Red Hawk'),
       (SELECT id FROM airplanes WHERE name = 'BAE Hawk'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'T-37 Tweet'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Pilatus PC-9')
WHERE name = 'T-6 Texan II'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'T-37 Tweet'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Pilatus PC-9'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'IAI Heron'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Bayraktar TB2')
WHERE name = 'TAI Anka'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'IAI Heron'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Bayraktar TB2'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'T-38 Talon'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'M-346 Master')
WHERE name = 'TAI Hürjet'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'T-38 Talon'), NULL,
       (SELECT id FROM airplanes WHERE name = 'M-346 Master'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'TAI Kaan'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Pilatus PC-9')
WHERE name = 'TAI Hürkuş'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'TAI Kaan'),
       (SELECT id FROM airplanes WHERE name = 'Pilatus PC-9'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'KAI KF-21 Boramae')
WHERE name = 'TAI Kaan'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'KAI KF-21 Boramae'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Nord Noratlas'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Airbus A400M Atlas'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'C-130 Hercules')
WHERE name = 'Transall C-160'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Nord Noratlas'),
       (SELECT id FROM airplanes WHERE name = 'Airbus A400M Atlas'),
       (SELECT id FROM airplanes WHERE name = 'C-130 Hercules'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'MiG-31'),
  rival_id       = NULL
WHERE name = 'Tu-128'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'MiG-31'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Tu-143 Reys'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Lockheed D-21')
WHERE name = 'Tu-141 Strizh'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Tu-143 Reys'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Lockheed D-21'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Tu-95'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'P-3 Orion')
WHERE name = 'Tu-142'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Tu-95'), NULL,
       (SELECT id FROM airplanes WHERE name = 'P-3 Orion'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Tu-141 Strizh'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Ryan Firebee')
WHERE name = 'Tu-143 Reys'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Tu-141 Strizh'),
       (SELECT id FROM airplanes WHERE name = 'Ryan Firebee'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Tupolev Tu-4'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Tu-22M'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'B-52 Stratofortress')
WHERE name = 'Tu-16'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Tupolev Tu-4'),
       (SELECT id FROM airplanes WHERE name = 'Tu-22M'),
       (SELECT id FROM airplanes WHERE name = 'B-52 Stratofortress'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Tu-95'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'B-1 Lancer')
WHERE name = 'Tu-160'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Tu-95'), NULL,
       (SELECT id FROM airplanes WHERE name = 'B-1 Lancer'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Tu-22M'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'B-58 Hustler')
WHERE name = 'Tu-22'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Tu-22M'),
       (SELECT id FROM airplanes WHERE name = 'B-58 Hustler'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Tu-22'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Tu-160'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-111 Aardvark')
WHERE name = 'Tu-22M'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Tu-22'), (SELECT id FROM airplanes WHERE name = 'Tu-160'),
       (SELECT id FROM airplanes WHERE name = 'F-111 Aardvark'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Tu-160'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'B-52 Stratofortress')
WHERE name = 'Tu-95'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Tu-160'),
       (SELECT id FROM airplanes WHERE name = 'B-52 Stratofortress'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Tu-16'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'B-50 Superfortress')
WHERE name = 'Tupolev Tu-4'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Tu-16'), (SELECT id FROM airplanes WHERE name = 'B-50 Superfortress'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'SR-71 Blackbird'),
  rival_id       = NULL
WHERE name = 'U-2 Dragon Lady'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'SR-71 Blackbird'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'C-2 Greyhound'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'V-22 Osprey'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'C-2 Greyhound'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'EWR VJ 101'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Hawker P.1127 Kestrel')
WHERE name = 'VFW VAK 191B'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'EWR VJ 101'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Hawker P.1127 Kestrel'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'ENAER T-35 Pillán')
WHERE name = 'Valmet L-70 Vinka'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'ENAER T-35 Pillán'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Mirage IV'),
  rival_id       = NULL
WHERE name = 'Vautour II'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Mirage IV'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Airbus A330 MRTT'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'KC-135 Stratotanker')
WHERE name = 'Vickers VC10'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Airbus A330 MRTT'),
       (SELECT id FROM airplanes WHERE name = 'KC-135 Stratotanker'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Avro Lincoln'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Myasishchev M-4')
WHERE name = 'Vickers Valiant'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Avro Lincoln'), NULL, (SELECT id FROM airplanes WHERE name = 'Myasishchev M-4'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'CAIG Wing Loong'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MQ-9 Reaper')
WHERE name = 'Wing Loong II'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'CAIG Wing Loong'), NULL, (SELECT id FROM airplanes WHERE name = 'MQ-9 Reaper'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'XFY Pogo')
WHERE name = 'X-13 Vertijet'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'XFY Pogo'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'D-558-2 Skyrocket'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'X-15'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'D-558-2 Skyrocket'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'X-31')
WHERE name = 'X-29'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'X-31'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-104 Starfighter'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'D-558-2 Skyrocket')
WHERE name = 'X-3 Stiletto'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'F-104 Starfighter'),
       (SELECT id FROM airplanes WHERE name = 'D-558-2 Skyrocket'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-22 Raptor'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'X-29')
WHERE name = 'X-31'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'F-22 Raptor'),
       (SELECT id FROM airplanes WHERE name = 'X-29'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Northrop Grumman X-47A Pegasus'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'MQ-25 Stingray'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'nEUROn')
WHERE name = 'X-47B'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Northrop Grumman X-47A Pegasus'), (SELECT id FROM airplanes WHERE name = 'MQ-25 Stingray'), (SELECT id FROM airplanes WHERE name = 'nEUROn'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'B-58 Hustler'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Sukhoi T-4')
WHERE name = 'XB-70 Valkyrie'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'B-58 Hustler'), NULL,
       (SELECT id FROM airplanes WHERE name = 'Sukhoi T-4'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Lockheed XFV')
WHERE name = 'XFY Pogo'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Lockheed XFV'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'nEUROn')
WHERE name = 'XQ-58 Valkyrie'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'nEUROn'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Tu-16'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Xian H-6'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Tu-16'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'C-17 Globemaster III')
WHERE name = 'Xian Y-20 Kunpeng'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL,
       (SELECT id FROM airplanes WHERE name = 'C-17 Globemaster III'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Yak-15'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'MiG-15'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-9')
WHERE name = 'Yak-17'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Yak-15'), (SELECT id FROM airplanes WHERE name = 'MiG-15'), (SELECT id FROM airplanes WHERE name = 'MiG-9'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F/A-18 Hornet'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-16 Fighting Falcon')
WHERE name = 'YF-17 Cobra'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'F/A-18 Hornet'),
       (SELECT id FROM airplanes WHERE name = 'F-16 Fighting Falcon'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-22 Raptor'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'YF-23 Black Widow II')
WHERE name = 'YF-22'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'F-22 Raptor'),
       (SELECT id FROM airplanes WHERE name = 'YF-23 Black Widow II'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-22 Raptor')
WHERE name = 'YF-23 Black Widow II'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'F-22 Raptor'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'M-346 Master')
WHERE name = 'Yak-130'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'M-346 Master'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Yak-38'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'BAE Sea Harrier')
WHERE name = 'Yak-141'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Yak-38'), NULL,
       (SELECT id FROM airplanes WHERE name = 'BAE Sea Harrier'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Yak-17'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Yak-25'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'La-15')
WHERE name = 'Yak-23'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Yak-17'), (SELECT id FROM airplanes WHERE name = 'Yak-25'),
       (SELECT id FROM airplanes WHERE name = 'La-15'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Yak-23'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Yak-28'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Gloster Javelin')
WHERE name = 'Yak-25'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Yak-23'), (SELECT id FROM airplanes WHERE name = 'Yak-28'),
       (SELECT id FROM airplanes WHERE name = 'Gloster Javelin'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Yak-25'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Su-24'),
  rival_id       = NULL
WHERE name = 'Yak-28'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Yak-25'), (SELECT id FROM airplanes WHERE name = 'Su-24'),
       NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Yak-38'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Hawker P.1127 Kestrel')
WHERE name = 'Yak-36'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Yak-38'),
       (SELECT id FROM airplanes WHERE name = 'Hawker P.1127 Kestrel'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Yak-141'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'BAE Sea Harrier')
WHERE name = 'Yak-38'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Yak-141'),
       (SELECT id FROM airplanes WHERE name = 'BAE Sea Harrier'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'de Havilland Venom'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-15')
WHERE name = 'de Havilland Vampire'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'de Havilland Venom'),
       (SELECT id FROM airplanes WHERE name = 'MiG-15'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'de Havilland Vampire'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Sea Vixen'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-15')
WHERE name = 'de Havilland Venom'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'de Havilland Vampire'),
       (SELECT id FROM airplanes WHERE name = 'Sea Vixen'),
       (SELECT id FROM airplanes WHERE name = 'MiG-15'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F4U Corsair'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Super Étendard'),
  rival_id       = NULL
WHERE name = 'Étendard IV'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F4U Corsair'),
       (SELECT id FROM airplanes WHERE name = 'Super Étendard'), NULL);

-- >>> Lots 29 à 53 : nouvelles fiches (généré par .lots/tools/zz.py)

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'AAI Aerosonde'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'S-2 Tracker'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Fairey Gannet')
WHERE name = 'AF Guardian'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'S-2 Tracker'), (SELECT id FROM airplanes WHERE name = 'Fairey Gannet'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'AIDC T-CH-1 Chung Hsing'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'AISA I-115'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'ShinMaywa US-2')
WHERE name = 'AVIC AG600'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'ShinMaywa US-2'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MQ-20 Avenger')
WHERE name = 'AVIC Cloud Shadow'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'MQ-20 Avenger'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'AVIC WZ-8'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Aerfer Ariete'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Fiat G.91')
WHERE name = 'Aerfer Sagittario 2'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Fiat G.91'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Fiat G.91'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'AMX International AMX'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-5 Freedom Fighter')
WHERE name = 'Aeritalia G.91Y'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Fiat G.91'), (SELECT id FROM airplanes WHERE name = 'AMX International AMX'), (SELECT id FROM airplanes WHERE name = 'F-5 Freedom Fighter'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'SIAI-Marchetti SM.1019')
WHERE name = 'Aermacchi AM.3 Bosbok'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'SIAI-Marchetti SM.1019'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Aermacchi MB-339'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Aermacchi M-345'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Aermacchi MB-339'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Dornier Do 27')
WHERE name = 'Aero L-60 Brigadýr'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Dornier Do 27'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'AeroVironment Helios'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'AeroVironment RQ-14 Dragon Eye'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Elbit Skylark')
WHERE name = 'AeroVironment RQ-11 Raven'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'AeroVironment RQ-14 Dragon Eye'), NULL, (SELECT id FROM airplanes WHERE name = 'Elbit Skylark'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'AeroVironment RQ-11 Raven'),
  rival_id       = NULL
WHERE name = 'AeroVironment RQ-14 Dragon Eye'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'AeroVironment RQ-11 Raven'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'AeroVironment RQ-20 Puma'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'ZALA Lancet')
WHERE name = 'AeroVironment Switchblade'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'ZALA Lancet'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'RQ-7 Shadow')
WHERE name = 'AeroVironment T-20'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'RQ-7 Shadow'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Radioplane MQM-57 Falconer')
WHERE name = 'Aerojet SD-2 Overseer'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Radioplane MQM-57 Falconer'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Orlan-10')
WHERE name = 'Aeronautics Orbiter'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Orlan-10'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Fokker S.11 Instructor'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Aerotec T-23 Uirapuru'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Fokker S.11 Instructor'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Airbus A330 MRTT'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Boeing KC-767')
WHERE name = 'Airbus A310 MRTT'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Airbus A330 MRTT'), (SELECT id FROM airplanes WHERE name = 'Boeing KC-767'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Alenia Sky-X'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Alenia Sky-Y'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'RQ-7 Shadow'),
  rival_id       = NULL
WHERE name = 'Alliant RQ-6 Outrider'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'RQ-7 Shadow'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Fletcher FD-25 Defender')
WHERE name = 'American Electric Piranha'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Fletcher FD-25 Defender'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'General Atomics YFQ-42A Dark Merlin')
WHERE name = 'Anduril YFQ-44A Fury'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'General Atomics YFQ-42A Dark Merlin'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Antonov An-14'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Antonov An-32'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Embraer KC-390 Millennium')
WHERE name = 'Antonov An-178'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Antonov An-32'), NULL, (SELECT id FROM airplanes WHERE name = 'Embraer KC-390 Millennium'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Antonov An-196 Liutyi'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-14'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Antonov An-26'),
  rival_id       = NULL
WHERE name = 'Antonov An-24'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Iliouchine Il-14'), (SELECT id FROM airplanes WHERE name = 'Antonov An-26'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Antonov An-24'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Antonov An-30'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Antonov An-24'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Antonov An-12'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Airbus A400M Atlas')
WHERE name = 'Antonov An-70'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Antonov An-12'), NULL, (SELECT id FROM airplanes WHERE name = 'Airbus A400M Atlas'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'E-2 Hawkeye')
WHERE name = 'Antonov An-71'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'E-2 Hawkeye'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'C-123 Provider')
WHERE name = 'Antonov An-8'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'C-123 Provider'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Northrop YB-49')
WHERE name = 'Armstrong Whitworth A.W.52'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Northrop YB-49'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Handley Page Hastings'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'C-130 Hercules'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Antonov An-12')
WHERE name = 'Armstrong Whitworth AW.660 Argosy'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Handley Page Hastings'), (SELECT id FROM airplanes WHERE name = 'C-130 Hercules'), (SELECT id FROM airplanes WHERE name = 'Antonov An-12'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Arsenal VG 70'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Atlas Kudu'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Auster AOP.9'),
  rival_id       = NULL
WHERE name = 'Auster AOP.6'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Auster AOP.9'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Auster AOP.6'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'DHC-2 Beaver'),
  rival_id       = NULL
WHERE name = 'Auster AOP.9'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Auster AOP.6'), (SELECT id FROM airplanes WHERE name = 'DHC-2 Beaver'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Avia S-199'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Avro Vulcan'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Boulton Paul P.111')
WHERE name = 'Avro 707'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Avro Vulcan'), (SELECT id FROM airplanes WHERE name = 'Boulton Paul P.111'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Avro Ashton'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Boulton Paul Balliol')
WHERE name = 'Avro Athena'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Boulton Paul Balliol'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Avro Canada VZ-9 Avrocar'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Vickers Valiant'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Tupolev Tu-4')
WHERE name = 'Avro Lincoln'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Vickers Valiant'), (SELECT id FROM airplanes WHERE name = 'Tupolev Tu-4'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Handley Page Hastings'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Douglas C-54 Skymaster')
WHERE name = 'Avro York'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Handley Page Hastings'), (SELECT id FROM airplanes WHERE name = 'Douglas C-54 Skymaster'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'B-47 Stratojet'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Il-28')
WHERE name = 'B-45 Tornado'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'B-47 Stratojet'), (SELECT id FROM airplanes WHERE name = 'Il-28'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'B-29 Superfortress'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'B-47 Stratojet'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Tupolev Tu-4')
WHERE name = 'B-50 Superfortress'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'B-29 Superfortress'), (SELECT id FROM airplanes WHERE name = 'B-47 Stratojet'), (SELECT id FROM airplanes WHERE name = 'Tupolev Tu-4'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Jet Provost'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Aermacchi MB-339'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'A-37 Dragonfly')
WHERE name = 'BAC Strikemaster'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Jet Provost'), (SELECT id FROM airplanes WHERE name = 'Aermacchi MB-339'), (SELECT id FROM airplanes WHERE name = 'A-37 Dragonfly'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'BAE Systems Demon'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Hawker Siddeley Nimrod'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'P-8 Poseidon'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Kawasaki P-1')
WHERE name = 'BAE Systems Nimrod MRA4'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Hawker Siddeley Nimrod'), (SELECT id FROM airplanes WHERE name = 'P-8 Poseidon'), (SELECT id FROM airplanes WHERE name = 'Kawasaki P-1'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Canadair CL-89'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Thales Watchkeeper WK450'),
  rival_id       = NULL
WHERE name = 'BAE Systems Phoenix'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Canadair CL-89'), (SELECT id FROM airplanes WHERE name = 'Thales Watchkeeper WK450'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'BAE Systems Silver Fox'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Bartini-Beriev VVA-14'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Bayraktar Mini'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Beechcraft U-21 Ute'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Embraer EMB 121 Xingu')
WHERE name = 'Beechcraft C-12 Huron'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Beechcraft U-21 Ute'), NULL, (SELECT id FROM airplanes WHERE name = 'Embraer EMB 121 Xingu'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'DHC-1 Chipmunk'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Slingsby T67 Firefly'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Cessna T-41 Mescalero')
WHERE name = 'Beechcraft CT-134 Musketeer'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'DHC-1 Chipmunk'), (SELECT id FROM airplanes WHERE name = 'Slingsby T67 Firefly'), (SELECT id FROM airplanes WHERE name = 'Cessna T-41 Mescalero'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'MQ-9 Reaper'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Pilatus U-28A Draco')
WHERE name = 'Beechcraft MC-12W Liberty'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'MQ-9 Reaper'), (SELECT id FROM airplanes WHERE name = 'Pilatus U-28A Draco'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Kratos BQM-167 Skeeter'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Northrop BQM-74 Chukar')
WHERE name = 'Beechcraft MQM-107 Streaker'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Kratos BQM-167 Skeeter'), (SELECT id FROM airplanes WHERE name = 'Northrop BQM-74 Chukar'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'EC-121 Warning Star'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Beechcraft QU-22 Pave Eagle'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'EC-121 Warning Star'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'S-2 Tracker'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Embraer EMB 121 Xingu')
WHERE name = 'Beechcraft T-44 Pegasus'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'S-2 Tracker'), NULL, (SELECT id FROM airplanes WHERE name = 'Embraer EMB 121 Xingu'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Beechcraft C-12 Huron'),
  rival_id       = NULL
WHERE name = 'Beechcraft U-21 Ute'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Beechcraft C-12 Huron'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Bell Eagle Eye'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Bell LLRV'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Bell V-280 Valor'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Bell X-1'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'X-15'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'D-558-2 Skyrocket')
WHERE name = 'Bell X-2'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Bell X-1'), (SELECT id FROM airplanes WHERE name = 'X-15'), (SELECT id FROM airplanes WHERE name = 'D-558-2 Skyrocket'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Bell X-5'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-80 Shooting Star')
WHERE name = 'Bell XP-83'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'F-80 Shooting Star'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Bell XV-15'),
  rival_id       = NULL
WHERE name = 'Bell XV-3'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Bell XV-15'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Beriev A-50'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Boeing E-7 Wedgetail')
WHERE name = 'Beriev A-100'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Beriev A-50'), NULL, (SELECT id FROM airplanes WHERE name = 'Boeing E-7 Wedgetail'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Beriev Be-12 Chaïka'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Beriev Be-200'),
  rival_id       = NULL
WHERE name = 'Beriev A-40 Albatros'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Beriev Be-12 Chaïka'), (SELECT id FROM airplanes WHERE name = 'Beriev Be-200'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Boeing YAL-1')
WHERE name = 'Beriev A-60'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Boeing YAL-1'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Beriev Be-12 Chaïka'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'P5M Marlin')
WHERE name = 'Beriev Be-6'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Beriev Be-12 Chaïka'), (SELECT id FROM airplanes WHERE name = 'P5M Marlin'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'C-119 Flying Boxcar')
WHERE name = 'Blackburn Beverley'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'C-119 Flying Boxcar'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Boeing X-45'),
  rival_id       = NULL
WHERE name = 'Boeing Bird of Prey'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Boeing X-45'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Boeing VC-137'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Boeing C-32'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Boeing VC-137'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'McDonnell Douglas C-9'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Boeing C-40 Clipper'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'McDonnell Douglas C-9'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Boeing CQM-121 Pave Tiger'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Boeing EC-135'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-80')
WHERE name = 'Boeing E-4'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Boeing EC-135'), NULL, (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-80'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Boeing EC-135'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Tu-142')
WHERE name = 'Boeing E-6 Mercury'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Boeing EC-135'), NULL, (SELECT id FROM airplanes WHERE name = 'Tu-142'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Beriev A-50')
WHERE name = 'Boeing E-767'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Beriev A-50'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Boeing E-6 Mercury'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-80')
WHERE name = 'Boeing EC-135'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Boeing E-6 Mercury'), (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-80'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'RQ-7 Shadow'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Boeing Insitu RQ-21 Blackjack'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'RQ-7 Shadow'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Orlan-10')
WHERE name = 'Boeing Insitu ScanEagle'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Orlan-10'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'KC-46 Pegasus'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Airbus A330 MRTT')
WHERE name = 'Boeing KC-767'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'KC-46 Pegasus'), (SELECT id FROM airplanes WHERE name = 'Airbus A330 MRTT'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Boeing L-15 Scout'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Boeing X-45'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'X-47B')
WHERE name = 'Boeing Phantom Ray'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Boeing X-45'), NULL, (SELECT id FROM airplanes WHERE name = 'X-47B'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'B-47 Stratojet'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-20')
WHERE name = 'Boeing RC-135'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'B-47 Stratojet'), NULL, (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-20'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Convair C-131 Samaritan'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Raytheon T-1 Jayhawk'),
  rival_id       = NULL
WHERE name = 'Boeing T-43'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Convair C-131 Samaritan'), (SELECT id FROM airplanes WHERE name = 'Raytheon T-1 Jayhawk'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Boeing VC-25'),
  rival_id       = NULL
WHERE name = 'Boeing VC-137'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Boeing VC-25'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Boeing VC-137'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-96-300PU')
WHERE name = 'Boeing VC-25'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Boeing VC-137'), NULL, (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-96-300PU'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'B-50 Superfortress'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Boeing WC-135'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'B-50 Superfortress'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Boeing X-48'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Boeing X-51 Waverider'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Beriev A-60')
WHERE name = 'Boeing YAL-1'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Beriev A-60'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'McDonnell Douglas YC-15')
WHERE name = 'Boeing YC-14'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'McDonnell Douglas YC-15'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Teledyne Ryan YQM-98 Compass Cope')
WHERE name = 'Boeing YQM-94 Compass Cope'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Teledyne Ryan YQM-98 Compass Cope'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Bombardier E-11A'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'de Havilland Vampire'),
  rival_id       = NULL
WHERE name = 'Boulton Paul Balliol'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'de Havilland Vampire'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Avro 707')
WHERE name = 'Boulton Paul P.111'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Avro 707'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Breda-Pittoni BP.471'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Breda-Zappata BZ.308'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'DHC-5 Buffalo')
WHERE name = 'Breguet 941'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'DHC-5 Buffalo'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Breguet Alizé'),
  rival_id       = NULL
WHERE name = 'Breguet 960 Vultur'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Breguet Alizé'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Transall C-160'),
  rival_id       = NULL
WHERE name = 'Breguet Deux-Ponts'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Transall C-160'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Fiat G.91')
WHERE name = 'Breguet Taon'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Fiat G.91'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Bristol 188'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Vickers VC10'),
  rival_id       = NULL
WHERE name = 'Bristol Britannia'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Vickers VC10'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Hawker Siddeley Andover'),
  rival_id       = NULL
WHERE name = 'Bristol Freighter'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Hawker Siddeley Andover'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Anglais'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Rafale A')
WHERE name = 'British Aerospace EAP'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Eurofighter Typhoon Anglais'), (SELECT id FROM airplanes WHERE name = 'Rafale A'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'CAC CA-15'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Aermacchi MB-326'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Percival Provost')
WHERE name = 'CAC Winjeel'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Aermacchi MB-326'), (SELECT id FROM airplanes WHERE name = 'Percival Provost'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Wing Loong II'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MQ-1 Predator')
WHERE name = 'CAIG Wing Loong'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Wing Loong II'), (SELECT id FROM airplanes WHERE name = 'MQ-1 Predator'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'CASA C-207 Azor'),
  rival_id       = NULL
WHERE name = 'CASA 2.111'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'CASA C-207 Azor'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'CASA 2.111'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'CASA C-207 Azor'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'CASA 2.111'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'CASC CH-5 Rainbow'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MQ-9 Reaper')
WHERE name = 'CASC CH-4 Rainbow'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'CASC CH-5 Rainbow'), (SELECT id FROM airplanes WHERE name = 'MQ-9 Reaper'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'CBT BQM-1BR'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Embraer EMB-314 Super Tucano')
WHERE name = 'Calidus B-250'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Embraer EMB-314 Super Tucano'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Canadair CC-106 Yukon'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Canadair CC-109 Cosmopolitan'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Canadair CL-215'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Radioplane MQM-57 Falconer'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'BAE Systems Phoenix'),
  rival_id       = NULL
WHERE name = 'Canadair CL-89'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Radioplane MQM-57 Falconer'), (SELECT id FROM airplanes WHERE name = 'BAE Systems Phoenix'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'de Havilland Vampire'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-104 Starfighter'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Folland Gnat')
WHERE name = 'Canadair Sabre'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'de Havilland Vampire'), (SELECT id FROM airplanes WHERE name = 'F-104 Starfighter'), (SELECT id FROM airplanes WHERE name = 'Folland Gnat'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Fiat G.80')
WHERE name = 'Caproni Trento F.5'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Fiat G.80'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Caproni Vizzola Ventura'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Piper PA-48 Enforcer'),
  rival_id       = NULL
WHERE name = 'Cavalier Mustang'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Piper PA-48 Enforcer'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'L3Harris OA-1K Skyraider II')
WHERE name = 'Cessna AC-208 Combat Caravan'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'L3Harris OA-1K Skyraider II'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Cessna O-2 Skymaster'),
  rival_id       = NULL
WHERE name = 'Cessna O-1 Bird Dog'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Cessna O-2 Skymaster'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Cessna O-1 Bird Dog'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'OV-10 Bronco'),
  rival_id       = NULL
WHERE name = 'Cessna O-2 Skymaster'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Cessna O-1 Bird Dog'), (SELECT id FROM airplanes WHERE name = 'OV-10 Bronco'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Slingsby T67 Firefly'),
  rival_id       = NULL
WHERE name = 'Cessna T-41 Mescalero'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Slingsby T67 Firefly'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Chase XC-123A'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Columbia XJL'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'McDonnell Douglas C-9'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-12')
WHERE name = 'Convair C-131 Samaritan'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'McDonnell Douglas C-9'), (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-12'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'OV-10 Bronco')
WHERE name = 'Convair Model 48 Charger'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'OV-10 Bronco'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Martin JRM Mars'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Convair R3Y Tradewind'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Martin JRM Mars'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'B-45 Tornado')
WHERE name = 'Convair XB-46'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'B-45 Tornado'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Lockheed R6V Constitution')
WHERE name = 'Convair XC-99'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Lockheed R6V Constitution'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-102 Delta Dagger'),
  rival_id       = NULL
WHERE name = 'Convair XF-92'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'F-102 Delta Dagger'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-82 Twin Mustang')
WHERE name = 'Convair XP-81'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'F-82 Twin Mustang'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'B-36 Peacemaker'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'B-52 Stratofortress')
WHERE name = 'Convair YB-60'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'B-36 Peacemaker'), NULL, (SELECT id FROM airplanes WHERE name = 'B-52 Stratofortress'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Martin AM Mauler')
WHERE name = 'Curtiss XBT2C'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Martin AM Mauler'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Curtiss XBTC'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Ryan FR Fireball')
WHERE name = 'Curtiss XF15C'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Ryan FR Fireball'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'D-558-2 Skyrocket'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Bell X-1')
WHERE name = 'D-558-1 Skystreak'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'D-558-2 Skyrocket'), (SELECT id FROM airplanes WHERE name = 'Bell X-1'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Scottish Aviation Bulldog'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Yak-18')
WHERE name = 'DHC-1 Chipmunk'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Scottish Aviation Bulldog'), (SELECT id FROM airplanes WHERE name = 'Yak-18'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'DHC-6 Twin Otter'),
  rival_id       = NULL
WHERE name = 'DHC-3 Otter'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'DHC-6 Twin Otter'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'DHC-3 Otter'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Short C-23 Sherpa'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'CASA C-212 Aviocar')
WHERE name = 'DHC-6 Twin Otter'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'DHC-3 Otter'), (SELECT id FROM airplanes WHERE name = 'Short C-23 Sherpa'), (SELECT id FROM airplanes WHERE name = 'CASA C-212 Aviocar'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Northrop BQM-74 Chukar'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'DRDO Lakshya'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Northrop BQM-74 Chukar'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'DRDO TAPAS-BH-201'),
  rival_id       = NULL
WHERE name = 'DRDO Rustom-1'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'DRDO TAPAS-BH-201'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'DRDO Rustom-1'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'IAI Heron')
WHERE name = 'DRDO TAPAS-BH-201'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'DRDO Rustom-1'), NULL, (SELECT id FROM airplanes WHERE name = 'IAI Heron'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'DRS RQ-15 Neptune'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Dassault HU-25 Guardian'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Denel Dynamics Skua'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Doak VZ-4'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Dornier Do 28 Skyservant'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'CASA C-212 Aviocar')
WHERE name = 'Dornier 228'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Dornier Do 28 Skyservant'), NULL, (SELECT id FROM airplanes WHERE name = 'CASA C-212 Aviocar'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Dornier Aerodyne'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Dornier C-146A Wolfhound'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Max Holste Broussard')
WHERE name = 'Dornier Do 27'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Max Holste Broussard'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Vertol VZ-2')
WHERE name = 'Dornier Do 29'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Vertol VZ-2'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Westland Wyvern')
WHERE name = 'Douglas A2D Skyshark'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Westland Wyvern'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Douglas C-54 Skymaster'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Lockheed C-121 Constellation')
WHERE name = 'Douglas C-118 Liftmaster'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Douglas C-54 Skymaster'), NULL, (SELECT id FROM airplanes WHERE name = 'Lockheed C-121 Constellation'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Douglas C-54 Skymaster'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'C-141 Starlifter'),
  rival_id       = NULL
WHERE name = 'Douglas C-124 Globemaster II'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Douglas C-54 Skymaster'), (SELECT id FROM airplanes WHERE name = 'C-141 Starlifter'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Douglas C-124 Globemaster II'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'C-5 Galaxy'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Short Belfast')
WHERE name = 'Douglas C-133 Cargomaster'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Douglas C-124 Globemaster II'), (SELECT id FROM airplanes WHERE name = 'C-5 Galaxy'), (SELECT id FROM airplanes WHERE name = 'Short Belfast'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Douglas C-124 Globemaster II'),
  rival_id       = NULL
WHERE name = 'Douglas C-54 Skymaster'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Douglas C-124 Globemaster II'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Douglas C-124 Globemaster II'),
  rival_id       = NULL
WHERE name = 'Douglas C-74 Globemaster'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Douglas C-124 Globemaster II'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'B-45 Tornado')
WHERE name = 'Douglas XB-43 Jetmaster'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'B-45 Tornado'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Douglas XTB2D Skypirate'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Dynetics X-61 Gremlins'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Dzyne ULTRA'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'E-8 Joint STARS'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'EC-130H Compass Call'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'EA-37B Compass Call'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'EC-130H Compass Call'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'nEUROn')
WHERE name = 'EADS Barracuda'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'nEUROn'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'RQ-5 Hunter'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'MQ-9 Reaper'),
  rival_id       = NULL
WHERE name = 'EADS Harfang'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'RQ-5 Hunter'), (SELECT id FROM airplanes WHERE name = 'MQ-9 Reaper'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'EA-37B Compass Call'),
  rival_id       = NULL
WHERE name = 'EC-130H Compass Call'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'EA-37B Compass Call'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'B-66 Destroyer'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Su-24')
WHERE name = 'EF-111 Raven'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'B-66 Destroyer'), NULL, (SELECT id FROM airplanes WHERE name = 'Su-24'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F7U Cutlass')
WHERE name = 'EFW N-20 Aiguillon'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'F7U Cutlass'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'AeroVironment RQ-11 Raven')
WHERE name = 'EMT Aladin'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'AeroVironment RQ-11 Raven'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'EMT Luna X-2000'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Edo OSE'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'AeroVironment RQ-11 Raven')
WHERE name = 'Elbit Skylark'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'AeroVironment RQ-11 Raven'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Embraer EMB 111 Bandeirulha'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Dassault MD 315 Flamant'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Beechcraft T-44 Pegasus')
WHERE name = 'Embraer EMB 121 Xingu'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Dassault MD 315 Flamant'), NULL, (SELECT id FROM airplanes WHERE name = 'Beechcraft T-44 Pegasus'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'F+W C-3605'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-14 Tomcat'),
  rival_id       = NULL
WHERE name = 'F-111B'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'F-14 Tomcat'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-84F Thunderstreak'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-15')
WHERE name = 'F-84 Thunderjet'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'F-84F Thunderstreak'), (SELECT id FROM airplanes WHERE name = 'MiG-15'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Yak-25')
WHERE name = 'F-86D Sabre'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Yak-25'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F11F Tiger'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-104 Starfighter')
WHERE name = 'F11F-1F Super Tiger'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F11F Tiger'), NULL, (SELECT id FROM airplanes WHERE name = 'F-104 Starfighter'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F4D Skyray'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-8 Crusader')
WHERE name = 'F5D Skylancer'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F4D Skyray'), NULL, (SELECT id FROM airplanes WHERE name = 'F-8 Crusader'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'FH-1 Phantom')
WHERE name = 'F6U Pirate'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'FH-1 Phantom'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'de Havilland Hornet')
WHERE name = 'F7F Tigercat'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'de Havilland Hornet'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'FAdeA IA-100 Malvina'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'North American FJ-1 Fury'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'FJ-4 Fury'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F9F Cougar')
WHERE name = 'FJ-2/-3 Fury'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'North American FJ-1 Fury'), (SELECT id FROM airplanes WHERE name = 'FJ-4 Fury'), (SELECT id FROM airplanes WHERE name = 'F9F Cougar'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'FJ-2/-3 Fury'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Supermarine Scimitar')
WHERE name = 'FJ-4 Fury'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'FJ-2/-3 Fury'), NULL, (SELECT id FROM airplanes WHERE name = 'Supermarine Scimitar'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'IA 35 Huanquero'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Embraer EMB-110 Bandeirante')
WHERE name = 'FMA IA 50 Guaraní II'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'IA 35 Huanquero'), NULL, (SELECT id FROM airplanes WHERE name = 'Embraer EMB-110 Bandeirante'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'FT-100 Horus'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'AC-47 Spooky'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'AC-130 Spectre'),
  rival_id       = NULL
WHERE name = 'Fairchild AC-119'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'AC-47 Spooky'), (SELECT id FROM airplanes WHERE name = 'AC-130 Spectre'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'C-119 Flying Boxcar'),
  rival_id       = NULL
WHERE name = 'Fairchild C-82 Packet'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'C-119 Flying Boxcar'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Gulfstream Peregrine 600')
WHERE name = 'Fairchild T-46'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Gulfstream Peregrine 600'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'T-34 Mentor')
WHERE name = 'Fairchild XNQ'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'T-34 Mentor'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Fairey Delta 2'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Boulton Paul P.111')
WHERE name = 'Fairey Delta 1'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Fairey Delta 2'), (SELECT id FROM airplanes WHERE name = 'Boulton Paul P.111'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'A-1 Skyraider'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'E-1 Tracer')
WHERE name = 'Fairey Gannet AEW.3'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'A-1 Skyraider'), NULL, (SELECT id FROM airplanes WHERE name = 'E-1 Tracer'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Fairey Rotodyne'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Fiat G.46'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Percival Provost')
WHERE name = 'Fiat G.49'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Percival Provost'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Fiat G.59'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'T-33 Shooting Star')
WHERE name = 'Fiat G.80'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'T-33 Shooting Star'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Fire Point FP-1'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'American Electric Piranha')
WHERE name = 'Fletcher FD-25 Defender'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'American Electric Piranha'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Aerotec T-23 Uirapuru'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'DHC-1 Chipmunk')
WHERE name = 'Fokker S.11 Instructor'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Aerotec T-23 Uirapuru'), (SELECT id FROM airplanes WHERE name = 'DHC-1 Chipmunk'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Fokker S.13'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Lockheed T2V SeaStar')
WHERE name = 'Fouga CM.175 Zéphyr'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Lockheed T2V SeaStar'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'T-34 Mentor'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Fuji LM-1 Nikko'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'T-34 Mentor'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Kawasaki T-4'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'T-33 Shooting Star')
WHERE name = 'Fuji T-1'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Kawasaki T-4'), (SELECT id FROM airplanes WHERE name = 'T-33 Shooting Star'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Fuji T-7'),
  rival_id       = NULL
WHERE name = 'Fuji T-3'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Fuji T-7'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Fuji T-5'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Fuji TACOM'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'General Atomics Altus'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'General Atomics YFQ-42A Dark Merlin'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'XQ-58 Valkyrie')
WHERE name = 'General Atomics XQ-67A'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'General Atomics YFQ-42A Dark Merlin'), (SELECT id FROM airplanes WHERE name = 'XQ-58 Valkyrie'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Martin RB-57D Canberra'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'General Dynamics RB-57F Canberra'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Martin RB-57D Canberra'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Goodyear Inflatoplane'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Scottish Aviation Bulldog'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Slingsby T67 Firefly')
WHERE name = 'Grob G 115'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Scottish Aviation Bulldog'), NULL, (SELECT id FROM airplanes WHERE name = 'Slingsby T67 Firefly'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'SOCATA TB-30 Epsilon'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Grob G 120'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'SOCATA TB-30 Epsilon'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Grob G 520'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'C-2 Greyhound'),
  rival_id       = NULL
WHERE name = 'Grumman C-1 Trader'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'C-2 Greyhound'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Grumman XF10F Jaguar'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'RQ-4 Global Hawk')
WHERE name = 'Guizhou WZ-7'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'RQ-4 Global Hawk'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Lockheed C-140 JetStar'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Gulfstream C-20'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Lockheed C-140 JetStar'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Boeing VC-137'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Gulfstream C-37A'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Boeing VC-137'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Fairchild T-46')
WHERE name = 'Gulfstream Peregrine 600'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Fairchild T-46'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'BAE Hawk'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Jet Provost')
WHERE name = 'HAL HJT-16 Kiran'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'BAE Hawk'), (SELECT id FROM airplanes WHERE name = 'Jet Provost'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Pilatus PC-7'),
  rival_id       = NULL
WHERE name = 'HAL HPT-32 Deepak'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Pilatus PC-7'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'DHC-1 Chipmunk')
WHERE name = 'HAL HT-2'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'DHC-1 Chipmunk'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'HESA Ababil'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-5 Freedom Fighter'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'HESA Saeqeh'),
  rival_id       = NULL
WHERE name = 'HESA Azarakhsh'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-5 Freedom Fighter'), (SELECT id FROM airplanes WHERE name = 'HESA Saeqeh'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'HESA Saeqeh'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'HESA Kowsar'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'HESA Saeqeh'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Handley Page HP.115'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Avro York'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'C-130 Hercules'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Douglas C-54 Skymaster')
WHERE name = 'Handley Page Hastings'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Avro York'), (SELECT id FROM airplanes WHERE name = 'C-130 Hercules'), (SELECT id FROM airplanes WHERE name = 'Douglas C-54 Skymaster'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Harbin BZK-005'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Beriev Be-6'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'ShinMaywa US-1A')
WHERE name = 'Harbin SH-5'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Beriev Be-6'), NULL, (SELECT id FROM airplanes WHERE name = 'ShinMaywa US-1A'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'CASA C-212 Aviocar')
WHERE name = 'Harbin Y-12'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'CASA C-212 Aviocar'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Hawker Sea Hawk'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Hawker Hunter'),
  rival_id       = NULL
WHERE name = 'Hawker P.1052'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Hawker Sea Hawk'), (SELECT id FROM airplanes WHERE name = 'Hawker Hunter'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Blackburn Beverley'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Hawker Siddeley Andover'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Blackburn Beverley'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'DHC-2 Beaver')
WHERE name = 'Helio U-10 Courier'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'DHC-2 Beaver'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Hispano HA-1112 Buchón'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Hughes H-4 Hercules'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Republic XF-12 Rainbow')
WHERE name = 'Hughes XF-11'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Republic XF-12 Rainbow'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Hunting H.126'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'I.Ae. 24 Calquin'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'I.Ae. 30 Ñancú'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'FMA IA 50 Guaraní II'),
  rival_id       = NULL
WHERE name = 'IA 35 Huanquero'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'FMA IA 50 Guaraní II'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'IAI Heron'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MQ-9 Reaper')
WHERE name = 'IAI Eitan'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'IAI Heron'), NULL, (SELECT id FROM airplanes WHERE name = 'MQ-9 Reaper'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'IAI Phalcon'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Saab GlobalEye')
WHERE name = 'IAI G550 CAEW'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'IAI Phalcon'), NULL, (SELECT id FROM airplanes WHERE name = 'Saab GlobalEye'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'IAI Green Dragon'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'IAI Harop'),
  rival_id       = NULL
WHERE name = 'IAI Harpy'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'IAI Harop'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'IAI I-View'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'IAI Panther'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'E-2 Hawkeye'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'IAI G550 CAEW'),
  rival_id       = NULL
WHERE name = 'IAI Phalcon'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'E-2 Hawkeye'), (SELECT id FROM airplanes WHERE name = 'IAI G550 CAEW'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'IAI Searcher'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Tadiran Mastiff')
WHERE name = 'IAI Scout'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'IAI Searcher'), (SELECT id FROM airplanes WHERE name = 'Tadiran Mastiff'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'IAI Scout'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'IAI Heron'),
  rival_id       = NULL
WHERE name = 'IAI Searcher'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'IAI Scout'), (SELECT id FROM airplanes WHERE name = 'IAI Heron'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'IAR-813'),
  rival_id       = NULL
WHERE name = 'IAR-811'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'IAR-813'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'IAR-811'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'IAR-813'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'IAR-811'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'IAR-814'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Yak-52'),
  rival_id       = NULL
WHERE name = 'IAR-823'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Yak-52'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'MiG-17'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Soko J-22 Orao')
WHERE name = 'IAR-93 Vultur'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'MiG-17'), NULL, (SELECT id FROM airplanes WHERE name = 'Soko J-22 Orao'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'IAe 33 Pulqui II'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-80 Shooting Star')
WHERE name = 'IAe 27 Pulqui I'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'IAe 33 Pulqui II'), (SELECT id FROM airplanes WHERE name = 'F-80 Shooting Star'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'IAe Elang Hitam'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Ikarus 451'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Ikarus S-49'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Su-25')
WHERE name = 'Iliouchine Il-102'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Su-25'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Iliouchine Il-112'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-14'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Convair C-131 Samaritan')
WHERE name = 'Iliouchine Il-12'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-14'), (SELECT id FROM airplanes WHERE name = 'Convair C-131 Samaritan'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-12'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Antonov An-24'),
  rival_id       = NULL
WHERE name = 'Iliouchine Il-14'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Iliouchine Il-12'), (SELECT id FROM airplanes WHERE name = 'Antonov An-24'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Iliouchine Il-22'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Boeing E-4')
WHERE name = 'Iliouchine Il-80'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Boeing E-4'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Boeing VC-25')
WHERE name = 'Iliouchine Il-96-300PU'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Boeing VC-25'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Yak-152')
WHERE name = 'KB SAT SR-10'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Yak-152'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'KC-97 Stratofreighter'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Tupolev Tu-4')
WHERE name = 'KB-29 Superfortress'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'KC-97 Stratofreighter'), (SELECT id FROM airplanes WHERE name = 'Tupolev Tu-4'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Martin AM Mauler')
WHERE name = 'Kaiser-Fleetwings XBTK'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Martin AM Mauler'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Vertol VZ-2')
WHERE name = 'Kaman K-16B'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Vertol VZ-2'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'T-34 Mentor')
WHERE name = 'Kawasaki KAT-1'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'T-34 Mentor'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'P-2 Neptune'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'P-3 Orion'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Breguet Atlantique')
WHERE name = 'Kawasaki P-2J'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'P-2 Neptune'), (SELECT id FROM airplanes WHERE name = 'P-3 Orion'), (SELECT id FROM airplanes WHERE name = 'Breguet Atlantique'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Beechcraft MQM-107 Streaker'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Kratos BQM-167 Skeeter'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Beechcraft MQM-107 Streaker'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MQ-9 Reaper')
WHERE name = 'Kronshtadt Orion'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'MQ-9 Reaper'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'L-23 Seminole'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Embraer EMB-314 Super Tucano')
WHERE name = 'L3Harris OA-1K Skyraider II'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Embraer EMB-314 Super Tucano'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'LIPNUR Sikumbang'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Beechcraft QU-22 Pave Eagle')
WHERE name = 'LTV XQM-93'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Beechcraft QU-22 Pave Eagle'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'PZL TS-8 Bies'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Yak-18')
WHERE name = 'LWD Junak'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'PZL TS-8 Bies'), (SELECT id FROM airplanes WHERE name = 'Yak-18'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Yak-12')
WHERE name = 'LWD Żuraw'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Yak-12'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'La-9'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'MiG-15'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-82 Twin Mustang')
WHERE name = 'La-11'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'La-9'), (SELECT id FROM airplanes WHERE name = 'MiG-15'), (SELECT id FROM airplanes WHERE name = 'F-82 Twin Mustang'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'La-250'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'La-11'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F8F Bearcat')
WHERE name = 'La-9'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'La-11'), (SELECT id FROM airplanes WHERE name = 'F8F Bearcat'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Lazarov Laz-7'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'North American T-39 Sabreliner'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Learjet C-21'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'North American T-39 Sabreliner'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Leduc 010'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Leduc 022'),
  rival_id       = NULL
WHERE name = 'Leduc 021'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Leduc 010'), (SELECT id FROM airplanes WHERE name = 'Leduc 022'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Leduc 021'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Nord 1500 Griffon')
WHERE name = 'Leduc 022'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Leduc 021'), NULL, (SELECT id FROM airplanes WHERE name = 'Nord 1500 Griffon'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Lipán M3'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Douglas C-118 Liftmaster')
WHERE name = 'Lockheed C-121 Constellation'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Douglas C-118 Liftmaster'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Gulfstream C-20'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'North American T-39 Sabreliner')
WHERE name = 'Lockheed C-140 JetStar'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Gulfstream C-20'), (SELECT id FROM airplanes WHERE name = 'North American T-39 Sabreliner'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Canadair CP-107 Argus'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'P-8 Poseidon'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-38')
WHERE name = 'Lockheed CP-140 Aurora'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Canadair CP-107 Argus'), (SELECT id FROM airplanes WHERE name = 'P-8 Poseidon'), (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-38'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'EC-121 Warning Star'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'MQ-4C Triton'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-20')
WHERE name = 'Lockheed EP-3'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'EC-121 Warning Star'), (SELECT id FROM airplanes WHERE name = 'MQ-4C Triton'), (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-20'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-117 Nighthawk'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Northrop Tacit Blue')
WHERE name = 'Lockheed Have Blue'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'F-117 Nighthawk'), (SELECT id FROM airplanes WHERE name = 'Northrop Tacit Blue'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Lockheed C-121 Constellation'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Lockheed L-1249 Super Constellation'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Lockheed C-121 Constellation'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'C-130 Hercules'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Lockheed LC-130'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'C-130 Hercules'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Lockheed MQM-105 Aquila'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'AeroVironment RQ-11 Raven'),
  rival_id       = NULL
WHERE name = 'Lockheed Martin Desert Hawk'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'AeroVironment RQ-11 Raven'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'RQ-4 Global Hawk')
WHERE name = 'Lockheed Martin RQ-3 DarkStar'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'RQ-4 Global Hawk'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Lockheed Martin Stalker'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-35 Lightning II'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Boeing X-32')
WHERE name = 'Lockheed Martin X-35'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'F-35 Lightning II'), (SELECT id FROM airplanes WHERE name = 'Boeing X-32'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Lockheed Martin X-55'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Lockheed Martin X-56'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Convair XC-99')
WHERE name = 'Lockheed R6V Constitution'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Convair XC-99'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'T-33 Shooting Star'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'T-2 Buckeye'),
  rival_id       = NULL
WHERE name = 'Lockheed T2V SeaStar'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'T-33 Shooting Star'), (SELECT id FROM airplanes WHERE name = 'T-2 Buckeye'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Handley Page Victor'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Airbus A330 MRTT'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'KC-10 Extender')
WHERE name = 'Lockheed TriStar (RAF)'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Handley Page Victor'), (SELECT id FROM airplanes WHERE name = 'Airbus A330 MRTT'), (SELECT id FROM airplanes WHERE name = 'KC-10 Extender'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Lockheed WC-130'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Lockheed X-7'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'North American YF-93')
WHERE name = 'Lockheed XF-90'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'North American YF-93'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Lockheed A-12'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-25')
WHERE name = 'Lockheed YF-12'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Lockheed A-12'), NULL, (SELECT id FROM airplanes WHERE name = 'MiG-25'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Lockheed YO-3 Quiet Star'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'MBLE Épervier'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'MC-130 Combat Talon'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'MQ-9 Reaper'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Sukhoi S-70 Okhotnik')
WHERE name = 'MQ-20 Avenger'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'MQ-9 Reaper'), NULL, (SELECT id FROM airplanes WHERE name = 'Sukhoi S-70 Okhotnik'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Fiat G.49')
WHERE name = 'Macchi M.B.323'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Fiat G.49'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Malmö MFI-10 Vipan'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'A-1 Skyraider'),
  rival_id       = NULL
WHERE name = 'Martin AM Mauler'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'A-1 Skyraider'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Convair R3Y Tradewind'),
  rival_id       = NULL
WHERE name = 'Martin JRM Mars'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Convair R3Y Tradewind'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Northrop HL-10')
WHERE name = 'Martin Marietta X-24'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Northrop HL-10'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'A-3 Skywarrior'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'P-2 Neptune')
WHERE name = 'Martin P4M Mercator'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'A-3 Skywarrior'), (SELECT id FROM airplanes WHERE name = 'P-2 Neptune'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Martin P6M SeaMaster'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'P5M Marlin'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Beriev Be-6')
WHERE name = 'Martin PBM Mariner'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'P5M Marlin'), (SELECT id FROM airplanes WHERE name = 'Beriev Be-6'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Martin B-57 Canberra'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'U-2 Dragon Lady'),
  rival_id       = NULL
WHERE name = 'Martin RB-57D Canberra'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Martin B-57 Canberra'), (SELECT id FROM airplanes WHERE name = 'U-2 Dragon Lady'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'B-47 Stratojet')
WHERE name = 'Martin XB-48'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'B-47 Stratojet'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'English Electric Canberra')
WHERE name = 'Martin XB-51'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'English Electric Canberra'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'DHC-2 Beaver')
WHERE name = 'Max Holste Broussard'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'DHC-2 Beaver'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Boeing C-40 Clipper'),
  rival_id       = NULL
WHERE name = 'McDonnell Douglas C-9'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Boeing C-40 Clipper'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'McDonnell Douglas X-36'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'C-17 Globemaster III'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Boeing YC-14')
WHERE name = 'McDonnell Douglas YC-15'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'C-17 Globemaster III'), (SELECT id FROM airplanes WHERE name = 'Boeing YC-14'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'McDonnell XF-85 Goblin'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'F-101 Voodoo'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Lockheed XF-90')
WHERE name = 'McDonnell XF-88 Voodoo'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'F-101 Voodoo'), (SELECT id FROM airplanes WHERE name = 'Lockheed XF-90'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Su-5')
WHERE name = 'MiG I-250'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Su-5'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Martin Marietta X-24')
WHERE name = 'MiG-105'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Martin Marietta X-24'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'MiG-29'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Su-33')
WHERE name = 'MiG-29K'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'MiG-29'), NULL, (SELECT id FROM airplanes WHERE name = 'Su-33'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Microjet 200'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Aero L-39 Albatros'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Yak-130')
WHERE name = 'Mikoyan MiG-AT'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Aero L-39 Albatros'), NULL, (SELECT id FROM airplanes WHERE name = 'Yak-130'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Jet Provost')
WHERE name = 'Miles Student'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Jet Provost'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Mirage III'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Mirage F1'),
  rival_id       = NULL
WHERE name = 'Mirage F2'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Mirage III'), (SELECT id FROM airplanes WHERE name = 'Mirage F1'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Mitsubishi LR-1'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'T-28 Trojan'),
  rival_id       = NULL
WHERE name = 'Morane-Saulnier MS.733 Alcyon'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'T-28 Trojan'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Morane-Saulnier MS.760 Paris'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Fouga CM.170 Magister')
WHERE name = 'Morane-Saulnier MS.755 Fleuret'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Morane-Saulnier MS.760 Paris'), (SELECT id FROM airplanes WHERE name = 'Fouga CM.170 Magister'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Morane-Saulnier MS.755 Fleuret'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Fouga CM.170 Magister')
WHERE name = 'Morane-Saulnier MS.760 Paris'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Morane-Saulnier MS.755 Fleuret'), NULL, (SELECT id FROM airplanes WHERE name = 'Fouga CM.170 Magister'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Antonov An-225 Mriya'),
  rival_id       = NULL
WHERE name = 'Myasishchev VM-T Atlant'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Antonov An-225 Mriya'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Ouragan'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Mystère IV'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-15')
WHERE name = 'Mystère II'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Ouragan'), (SELECT id FROM airplanes WHERE name = 'Mystère IV'), (SELECT id FROM airplanes WHERE name = 'MiG-15'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'NAMC YS-11'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'NASA AD-1'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Northrop M2-F2'),
  rival_id       = NULL
WHERE name = 'NASA M2-F1'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Northrop M2-F2'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'NASC TigerShark XP'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'NCSIST Chien Hsiang'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Nanchang J-12'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Neiva Regente'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Embraer EMB-312 Tucano'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'SF.260')
WHERE name = 'Neiva T-25 Universal'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Embraer EMB-312 Tucano'), (SELECT id FROM airplanes WHERE name = 'SF.260'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Embraer EMB 121 Xingu'),
  rival_id       = NULL
WHERE name = 'Nord 262'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Embraer EMB 121 Xingu'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'DHC-1 Chipmunk')
WHERE name = 'Nord 3202'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'DHC-1 Chipmunk'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Cessna O-1 Bird Dog'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Nord 3400'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Cessna O-1 Bird Dog'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Nord Aviation N 500 Cadet'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'P-2 Neptune'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'A-3 Skywarrior'),
  rival_id       = NULL
WHERE name = 'North American AJ Savage'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'P-2 Neptune'), (SELECT id FROM airplanes WHERE name = 'A-3 Skywarrior'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-100 Super Sabre'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-105 Thunderchief')
WHERE name = 'North American F-107'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-100 Super Sabre'), NULL, (SELECT id FROM airplanes WHERE name = 'F-105 Thunderchief'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'FJ-2/-3 Fury'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F6U Pirate')
WHERE name = 'North American FJ-1 Fury'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'FJ-2/-3 Fury'), (SELECT id FROM airplanes WHERE name = 'F6U Pirate'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Learjet C-21'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Lockheed C-140 JetStar')
WHERE name = 'North American T-39 Sabreliner'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Learjet C-21'), (SELECT id FROM airplanes WHERE name = 'Lockheed C-140 JetStar'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'North American X-10'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'A-3 Skywarrior')
WHERE name = 'North American XA2J Super Savage'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'A-3 Skywarrior'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'T-28 Trojan'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Fairchild XNQ')
WHERE name = 'North American XSN2J'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'T-28 Trojan'), (SELECT id FROM airplanes WHERE name = 'Fairchild XNQ'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-86 Sabre'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'McDonnell XF-88 Voodoo')
WHERE name = 'North American YF-93'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-86 Sabre'), NULL, (SELECT id FROM airplanes WHERE name = 'McDonnell XF-88 Voodoo'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Beechcraft MQM-107 Streaker')
WHERE name = 'Northrop BQM-74 Chukar'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Beechcraft MQM-107 Streaker'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F7F Tigercat')
WHERE name = 'Northrop F-15 Reporter'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'F7F Tigercat'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Northrop Grumman Bat'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Northrop Grumman Firebird'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'X-47B'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Boeing X-45')
WHERE name = 'Northrop Grumman X-47A Pegasus'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'X-47B'), (SELECT id FROM airplanes WHERE name = 'Boeing X-45'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Northrop Grumman XRQ-73 SHEPARD'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'General Atomics YFQ-42A Dark Merlin')
WHERE name = 'Northrop Grumman YFQ-48 Talon Blue'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'General Atomics YFQ-42A Dark Merlin'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Martin Marietta X-24')
WHERE name = 'Northrop HL-10'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Martin Marietta X-24'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'NASA M2-F1'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Northrop HL-10')
WHERE name = 'Northrop M2-F2'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'NASA M2-F1'), NULL, (SELECT id FROM airplanes WHERE name = 'Northrop HL-10'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Northrop X-21'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'de Havilland DH 108')
WHERE name = 'Northrop X-4 Bantam'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'de Havilland DH 108'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Northrop XP-79'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'A-10 Thunderbolt II')
WHERE name = 'Northrop YA-9'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'A-10 Thunderbolt II'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Northrop YB-49'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'B-36 Peacemaker')
WHERE name = 'Northrop YB-35'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Northrop YB-49'), (SELECT id FROM airplanes WHERE name = 'B-36 Peacemaker'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Northrop YC-125 Raider'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'OKB-1 140'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'OKB-1 150'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Boeing Insitu ScanEagle')
WHERE name = 'Orlan-10'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Boeing Insitu ScanEagle'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Martin PBM Mariner'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'P-3 Orion'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Beriev Be-6')
WHERE name = 'P5M Marlin'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Martin PBM Mariner'), (SELECT id FROM airplanes WHERE name = 'P-3 Orion'), (SELECT id FROM airplanes WHERE name = 'Beriev Be-6'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'CAC Winjeel'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'SF.260')
WHERE name = 'PAC CT/4 Airtrainer'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'CAC Winjeel'), NULL, (SELECT id FROM airplanes WHERE name = 'SF.260'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'PZL TS-11 Iskra'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Aero L-39 Albatros')
WHERE name = 'PZL I-22 Iryda'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'PZL TS-11 Iskra'), NULL, (SELECT id FROM airplanes WHERE name = 'Aero L-39 Albatros'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'SOCATA TB-30 Epsilon')
WHERE name = 'PZL M26 Iskierka'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'SOCATA TB-30 Epsilon'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Yak-11'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'PZL TS-11 Iskra'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'T-34 Mentor')
WHERE name = 'PZL TS-8 Bies'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Yak-11'), (SELECT id FROM airplanes WHERE name = 'PZL TS-11 Iskra'), (SELECT id FROM airplanes WHERE name = 'T-34 Mentor'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Aero L-60 Brigadýr')
WHERE name = 'PZL-104 Wilga'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Aero L-60 Brigadýr'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Embraer EMB-314 Super Tucano')
WHERE name = 'Paramount Mwari'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Embraer EMB-314 Super Tucano'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Payen Pa.49'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Pazmany PL-1'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Hawker Siddeley Andover'),
  rival_id       = NULL
WHERE name = 'Percival Pembroke'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Hawker Siddeley Andover'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Percival Provost'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'DHC-1 Chipmunk')
WHERE name = 'Percival Prentice'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Percival Provost'), (SELECT id FROM airplanes WHERE name = 'DHC-1 Chipmunk'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Percival Prentice'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Jet Provost'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'T-34 Mentor')
WHERE name = 'Percival Provost'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Percival Prentice'), (SELECT id FROM airplanes WHERE name = 'Jet Provost'), (SELECT id FROM airplanes WHERE name = 'T-34 Mentor'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'SF.260'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'T-34 Mentor')
WHERE name = 'Piaggio P.148'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'SF.260'), (SELECT id FROM airplanes WHERE name = 'T-34 Mentor'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Piaggio P.149'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Macchi M.B.323')
WHERE name = 'Piaggio P.150'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Macchi M.B.323'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Piaggio P.166'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Piaggio PD.808'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Pilatus P-3'),
  rival_id       = NULL
WHERE name = 'Pilatus P-2'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Pilatus P-3'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Pilatus P-2'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Pilatus PC-7'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'T-34 Mentor')
WHERE name = 'Pilatus P-3'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Pilatus P-2'), (SELECT id FROM airplanes WHERE name = 'Pilatus PC-7'), (SELECT id FROM airplanes WHERE name = 'T-34 Mentor'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Antonov An-2')
WHERE name = 'Pilatus PC-6 Porter'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Antonov An-2'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Beechcraft MC-12W Liberty')
WHERE name = 'Pilatus U-28A Draco'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Beechcraft MC-12W Liberty'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Cavalier Mustang'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'A-37 Dragonfly')
WHERE name = 'Piper PA-48 Enforcer'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Cavalier Mustang'), NULL, (SELECT id FROM airplanes WHERE name = 'A-37 Dragonfly'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Potez 75'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Praga E-55'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Promavia Jet Squalus'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Punisher'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Pilatus PC-7')
WHERE name = 'RFB Fantrainer'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Pilatus PC-7'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'RQ-7 Shadow'),
  rival_id       = NULL
WHERE name = 'RQ-2 Pioneer'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'RQ-7 Shadow'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'RQ-2 Pioneer'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'MQ-1C Gray Eagle'),
  rival_id       = NULL
WHERE name = 'RQ-5 Hunter'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'RQ-2 Pioneer'), (SELECT id FROM airplanes WHERE name = 'MQ-1C Gray Eagle'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'RQ-2 Pioneer'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Boeing Insitu RQ-21 Blackjack'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Safran Patroller')
WHERE name = 'RQ-7 Shadow'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'RQ-2 Pioneer'), (SELECT id FROM airplanes WHERE name = 'Boeing Insitu RQ-21 Blackjack'), (SELECT id FROM airplanes WHERE name = 'Safran Patroller'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'RTAF-2'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'RTAF-5'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Elbit Hermes 900'),
  rival_id       = NULL
WHERE name = 'RUAG Ranger'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Elbit Hermes 900'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Canadair CL-89'),
  rival_id       = NULL
WHERE name = 'Radioplane MQM-57 Falconer'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Canadair CL-89'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Rafale'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'British Aerospace EAP')
WHERE name = 'Rafale A'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Rafale'), (SELECT id FROM airplanes WHERE name = 'British Aerospace EAP'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'E-8 Joint STARS')
WHERE name = 'Raytheon Sentinel R1'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'E-8 Joint STARS'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Boeing T-43'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Raytheon T-1 Jayhawk'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Boeing T-43'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Hughes XF-11')
WHERE name = 'Republic XF-12 Rainbow'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Hughes XF-11'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-84F Thunderstreak'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Douglas A2D Skyshark')
WHERE name = 'Republic XF-84H Thunderscreech'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-84F Thunderstreak'), NULL, (SELECT id FROM airplanes WHERE name = 'Douglas A2D Skyshark'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Republic XF-91 Thunderceptor'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Rheinmetall KZO'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Rockwell HiMAT'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Short SC.1'),
  rival_id       = NULL
WHERE name = 'Rolls-Royce Thrust Measuring Rig'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Short SC.1'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Teledyne Ryan YQM-98 Compass Cope'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Lockheed D-21')
WHERE name = 'Ryan AQM-91 Firefly'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Teledyne Ryan YQM-98 Compass Cope'), (SELECT id FROM airplanes WHERE name = 'Lockheed D-21'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Ryan XF2R Dark Shark'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Curtiss XF15C')
WHERE name = 'Ryan FR Fireball'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Ryan XF2R Dark Shark'), (SELECT id FROM airplanes WHERE name = 'Curtiss XF15C'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Ryan VZ-3 Vertiplane'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Ryan FR Fireball'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Convair XP-81')
WHERE name = 'Ryan XF2R Dark Shark'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Ryan FR Fireball'), NULL, (SELECT id FROM airplanes WHERE name = 'Convair XP-81'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Ryan XV-5 Vertifan'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Ryan XV-8 Fleep'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'SAI KZ X'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'SCAN 20'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Pilatus PC-21'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'CASA C-101 Aviojet')
WHERE name = 'SIAI-Marchetti S.211'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Pilatus PC-21'), (SELECT id FROM airplanes WHERE name = 'CASA C-101 Aviojet'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Cessna O-1 Bird Dog'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Aermacchi AM.3 Bosbok')
WHERE name = 'SIAI-Marchetti SM.1019'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Cessna O-1 Bird Dog'), NULL, (SELECT id FROM airplanes WHERE name = 'Aermacchi AM.3 Bosbok'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'SIAI-Marchetti SM.102'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'SNCAC NC.1070'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'SNCASO Deltaviex'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'SNCASO SO.6000 Triton'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Saab 35 Draken'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Boulton Paul P.111')
WHERE name = 'Saab 210'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Saab 35 Draken'), (SELECT id FROM airplanes WHERE name = 'Boulton Paul P.111'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Scottish Aviation Bulldog'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'DHC-1 Chipmunk')
WHERE name = 'Saab 91 Safir'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Scottish Aviation Bulldog'), (SELECT id FROM airplanes WHERE name = 'DHC-1 Chipmunk'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Scottish Aviation Bulldog')
WHERE name = 'Saab MFI-17 Supporter'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Scottish Aviation Bulldog'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Sagem Sperwer'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Thales Watchkeeper WK450')
WHERE name = 'Safran Patroller'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Sagem Sperwer'), NULL, (SELECT id FROM airplanes WHERE name = 'Thales Watchkeeper WK450'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Sagem Sperwer'),
  rival_id       = NULL
WHERE name = 'Sagem Crécerelle'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Sagem Sperwer'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Sagem Crécerelle'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Safran Patroller'),
  rival_id       = NULL
WHERE name = 'Sagem Sperwer'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Sagem Crécerelle'), (SELECT id FROM airplanes WHERE name = 'Safran Patroller'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F2Y Sea Dart')
WHERE name = 'Saunders-Roe SR.A/1'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'F2Y Sea Dart'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Scaled Composites ARES'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Scaled Composites Proteus'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Helio U-10 Courier')
WHERE name = 'Scottish Aviation Pioneer'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Helio U-10 Courier'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Scottish Aviation Twin Pioneer'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Selex ES Falco'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Boeing E-7 Wedgetail')
WHERE name = 'Shaanxi KJ-200'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Boeing E-7 Wedgetail'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Shenyang JJ-1'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'RQ-7 Shadow')
WHERE name = 'Shield AI V-BAT'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'RQ-7 Shadow'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'ShinMaywa US-1A'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Beriev Be-12 Chaïka')
WHERE name = 'ShinMaywa PS-1'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'ShinMaywa US-1A'), (SELECT id FROM airplanes WHERE name = 'Beriev Be-12 Chaïka'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Douglas C-133 Cargomaster')
WHERE name = 'Short Belfast'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Douglas C-133 Cargomaster'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'DHC-4 Caribou'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'CASA C-212 Aviocar')
WHERE name = 'Short C-23 Sherpa'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'DHC-4 Caribou'), NULL, (SELECT id FROM airplanes WHERE name = 'CASA C-212 Aviocar'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'English Electric Lightning'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Saab 210')
WHERE name = 'Short SB.5'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'English Electric Lightning'), (SELECT id FROM airplanes WHERE name = 'Saab 210'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'CASA C-212 Aviocar'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'DHC-6 Twin Otter')
WHERE name = 'Short SC.7 Skyvan'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'CASA C-212 Aviocar'), (SELECT id FROM airplanes WHERE name = 'DHC-6 Twin Otter'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Fairey Gannet')
WHERE name = 'Short Seamew'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Fairey Gannet'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Short Sturgeon'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Cessna T-41 Mescalero'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Grob G 120'),
  rival_id       = NULL
WHERE name = 'Slingsby T67 Firefly'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Cessna T-41 Mescalero'), (SELECT id FROM airplanes WHERE name = 'Grob G 120'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Sojka III'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Utva 213 Vihor'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Yak-11')
WHERE name = 'Soko 522'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Utva 213 Vihor'), NULL, (SELECT id FROM airplanes WHERE name = 'Yak-11'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Soko J-20 Kraguj'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'A-37 Dragonfly')
WHERE name = 'Soko J-21 Jastreb'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'A-37 Dragonfly'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'SpektreWorks LUCAS'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Cessna O-1 Bird Dog')
WHERE name = 'Stinson L-13'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Cessna O-1 Bird Dog'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Su-37'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'X-29')
WHERE name = 'Su-47'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'X-29'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG I-250')
WHERE name = 'Su-5'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'MiG I-250'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Su-80'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Vickers Valetta')
WHERE name = 'Sud-Ouest Bretagne'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Vickers Valetta'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Hawker Sea Fury')
WHERE name = 'Supermarine Seafang'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Hawker Sea Fury'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Supermarine Seagull'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Supermarine Scimitar'),
  rival_id       = NULL
WHERE name = 'Supermarine Type 525'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Supermarine Scimitar'), NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'T-28 Trojan'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'T-45 Goshawk'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'T-37 Tweet')
WHERE name = 'T-2 Buckeye'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'T-28 Trojan'), (SELECT id FROM airplanes WHERE name = 'T-45 Goshawk'), (SELECT id FROM airplanes WHERE name = 'T-37 Tweet'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'T-2 Buckeye'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Alpha Jet Allemand')
WHERE name = 'T-45 Goshawk'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'T-2 Buckeye'), NULL, (SELECT id FROM airplanes WHERE name = 'Alpha Jet Allemand'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Bayraktar Akıncı')
WHERE name = 'TAI Aksungur'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Bayraktar Akıncı'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'TAI Gözcü'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'IAI Searcher'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'IAI Scout')
WHERE name = 'Tadiran Mastiff'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'IAI Searcher'), (SELECT id FROM airplanes WHERE name = 'IAI Scout'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Ryan AQM-91 Firefly'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Boeing YQM-94 Compass Cope')
WHERE name = 'Teledyne Ryan YQM-98 Compass Cope'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Ryan AQM-91 Firefly'), NULL, (SELECT id FROM airplanes WHERE name = 'Boeing YQM-94 Compass Cope'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'T-34 Mentor')
WHERE name = 'Temco T-35 Buckaroo'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'T-34 Mentor'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'T-37 Tweet')
WHERE name = 'Temco TT Pinto'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'T-37 Tweet'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Wing Loong II')
WHERE name = 'Tengden TB-001'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Wing Loong II'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Embraer EMB-314 Super Tucano')
WHERE name = 'Textron AirLand Scorpion'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Embraer EMB-314 Super Tucano'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'BAE Systems Phoenix'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Safran Patroller')
WHERE name = 'Thales Watchkeeper WK450'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'BAE Systems Phoenix'), NULL, (SELECT id FROM airplanes WHERE name = 'Safran Patroller'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Il-28')
WHERE name = 'Tu-14'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Il-28'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Tupolev Tu-12'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Beriev A-50'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'EC-121 Warning Star')
WHERE name = 'Tupolev Tu-126'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Beriev A-50'), (SELECT id FROM airplanes WHERE name = 'EC-121 Warning Star'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Tupolev Tu-134UBL'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-20'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Boeing RC-135')
WHERE name = 'Tupolev Tu-214R'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Iliouchine Il-20'), NULL, (SELECT id FROM airplanes WHERE name = 'Boeing RC-135'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'UTVA Aero 3'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'UTVA Lasta 95'),
  rival_id       = NULL
WHERE name = 'UTVA 75'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'UTVA Aero 3'), (SELECT id FROM airplanes WHERE name = 'UTVA Lasta 95'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'UTVA 75'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'DHC-1 Chipmunk')
WHERE name = 'UTVA Aero 3'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'UTVA 75'), (SELECT id FROM airplanes WHERE name = 'DHC-1 Chipmunk'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'UTVA Gavran 145'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'UTVA 75'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'SOCATA TB-30 Epsilon')
WHERE name = 'UTVA Lasta 95'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'UTVA 75'), NULL, (SELECT id FROM airplanes WHERE name = 'SOCATA TB-30 Epsilon'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'UTVA Pegaz'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Aermacchi AM.3 Bosbok')
WHERE name = 'UTVA-66'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Aermacchi AM.3 Bosbok'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Ukrspecsystems PD-2'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Orlan-10')
WHERE name = 'Ukrspecsystems Shark'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Orlan-10'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Soko 522'),
  rival_id       = NULL
WHERE name = 'Utva 213 Vihor'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Soko 522'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'VL Pyörremyrsky'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'VZLU TOM-8'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'SF.260')
WHERE name = 'Valmet L-90 Redigo'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'SF.260'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'VL Pyörremyrsky'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Yak-11')
WHERE name = 'Valmet Vihuri'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'VL Pyörremyrsky'), NULL, (SELECT id FROM airplanes WHERE name = 'Yak-11'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Vertol VZ-2'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Bayraktar TB2')
WHERE name = 'Vestel Karayel'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Bayraktar TB2'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-12')
WHERE name = 'Vickers Valetta'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Iliouchine Il-12'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Vickers Valetta'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Vickers Varsity'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Vickers Valetta'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'F-8 Crusader'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F-4 Phantom II')
WHERE name = 'Vought XF8U-3 Crusader III'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'F-8 Crusader'), NULL, (SELECT id FROM airplanes WHERE name = 'F-4 Phantom II'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'WB Electronics Warmate'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'XV-11 Marvel'),
  rival_id       = NULL
WHERE name = 'XAZ-1 Marvelette'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'XV-11 Marvel'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'XMobots Apoena'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'XAZ-1 Marvelette'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'XV-11 Marvel'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'XAZ-1 Marvelette'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Nanchang Q-5'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Xian JH-7'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Nanchang Q-5'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Antonov An-24'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Xian Y-7'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Antonov An-24'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'PZL TS-8 Bies'),
  rival_id       = NULL
WHERE name = 'Yak-11'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'PZL TS-8 Bies'), NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Cessna O-1 Bird Dog')
WHERE name = 'Yak-12'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Cessna O-1 Bird Dog'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Yak-17'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'MiG-9')
WHERE name = 'Yak-15'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Yak-17'), (SELECT id FROM airplanes WHERE name = 'MiG-9'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Yak-52'),
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Yak-152'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Yak-52'), NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Yak-52'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'DHC-1 Chipmunk')
WHERE name = 'Yak-18'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Yak-52'), (SELECT id FROM airplanes WHERE name = 'DHC-1 Chipmunk'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Aero L-29 Delfín')
WHERE name = 'Yak-30'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Aero L-29 Delfín'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Yak-32'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Yak-18'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Yak-152'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Nanchang CJ-6')
WHERE name = 'Yak-52'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Yak-18'), (SELECT id FROM airplanes WHERE name = 'Yak-152'), (SELECT id FROM airplanes WHERE name = 'Nanchang CJ-6'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Yakovlev Pchela'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Yak-25'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Yak-28'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Su-9')
WHERE name = 'Yakovlev Yak-27'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Yak-25'), (SELECT id FROM airplanes WHERE name = 'Yak-28'), (SELECT id FROM airplanes WHERE name = 'Su-9'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'Yakovlev Yak-40'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'MiG-25'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Avro Canada CF-105 Arrow')
WHERE name = 'Ye-152'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'MiG-25'), (SELECT id FROM airplanes WHERE name = 'Avro Canada CF-105 Arrow'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'ZALA 421-08'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'ZALA Kub-BLA'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'AeroVironment Switchblade')
WHERE name = 'ZALA Lancet'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'AeroVironment Switchblade'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'Zlín Z 26 Trenér'),
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Yak-52')
WHERE name = 'Zlín Z 142'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'Zlín Z 26 Trenér'), NULL, (SELECT id FROM airplanes WHERE name = 'Yak-52'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Zlín Z 142'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Yak-18')
WHERE name = 'Zlín Z 26 Trenér'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'Zlín Z 142'), (SELECT id FROM airplanes WHERE name = 'Yak-18'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'de Havilland Comet'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Northrop X-4 Bantam')
WHERE name = 'de Havilland DH 108'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Northrop X-4 Bantam'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = NULL
WHERE name = 'de Havilland Devon'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, NULL);

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = (SELECT id FROM airplanes WHERE name = 'de Havilland Sea Venom'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F7F Tigercat')
WHERE name = 'de Havilland Hornet'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, (SELECT id FROM airplanes WHERE name = 'de Havilland Sea Venom'), (SELECT id FROM airplanes WHERE name = 'F7F Tigercat'));

UPDATE airplanes SET
  predecessor_id = (SELECT id FROM airplanes WHERE name = 'de Havilland Hornet'),
  successor_id   = (SELECT id FROM airplanes WHERE name = 'Sea Vixen'),
  rival_id       = (SELECT id FROM airplanes WHERE name = 'F3D Skyknight')
WHERE name = 'de Havilland Sea Venom'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      ((SELECT id FROM airplanes WHERE name = 'de Havilland Hornet'), (SELECT id FROM airplanes WHERE name = 'Sea Vixen'), (SELECT id FROM airplanes WHERE name = 'F3D Skyknight'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'Saunders-Roe SR.A/1')
WHERE name = 'F2Y Sea Dart'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'Saunders-Roe SR.A/1'));

UPDATE airplanes SET
  predecessor_id = NULL,
  successor_id   = NULL,
  rival_id       = (SELECT id FROM airplanes WHERE name = 'EADS Barracuda')
WHERE name = 'nEUROn'
  AND (predecessor_id, successor_id, rival_id)
      IS DISTINCT FROM
      (NULL, NULL, (SELECT id FROM airplanes WHERE name = 'EADS Barracuda'));
-- <<< Lots 29 à 53

-- ── Rattachement aux conflits ──────────────────────────────────────────────

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Intervention en Libye' AND a.name IN (
  'Rafale',
  'Mirage 2000',
  'Super Étendard',
  'Panavia Tornado',
  'Panavia Tornado Italien',
  'Eurofighter Typhoon Anglais',
  'Eurofighter Typhoon Italien',
  'F-16 Fighting Falcon',
  'B-2 Spirit'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Conflit indo-pakistanais de 2019' AND a.name IN (
  'Chengdu FC-1/JF-17',
  'MiG-21 Bison',
  'Su-30MKI',
  'Mirage 2000H Vajra',
  'F-16 Fighting Falcon'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Invasion russe de l''Ukraine' AND a.name IN (
  'Mirage 2000',
  'F-16 Fighting Falcon',
  'Su-24',
  'Su-25',
  'Su-27',
  'Su-30',
  'Su-34',
  'Su-35',
  'Su-57',
  'MiG-29',
  'MiG-31',
  'Tu-22M',
  'Tu-95',
  'Tu-160'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre civile syrienne' AND a.name IN (
  'F-35B Lightning II Anglais'
)
ON CONFLICT DO NOTHING;

-- Conflits ajoutés au référentiel (déclarés dans db.sql) : chaque appareil
-- n'y figure que si sa propre fiche en raconte l'engagement.

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre d''Indochine' AND a.name IN (
  'F8F Bearcat',
  'A-26 Invader',
  'C-119 Flying Boxcar',
  'F4U Corsair'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Insurrection malaise' AND a.name IN (
  'de Havilland Venom',
  'CAC CA-27 Sabre',
  'English Electric Canberra',
  'de Havilland Vampire'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Crise de Suez' AND a.name IN (
  'Westland Wyvern',
  'Hawker Sea Hawk',
  'Vickers Valiant',
  'de Havilland Venom',
  'F-84F Thunderstreak',
  'F4U Corsair',
  'Nord Noratlas',
  'Mystère IV',
  'Ouragan',
  'English Electric Canberra',
  'MiG-15'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Crise congolaise' AND a.name IN (
  'Saab 29 Tunnan',
  'T-28 Trojan',
  'A-26 Invader',
  'Fouga CM.170 Magister',
  'English Electric Canberra'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre coloniale portugaise' AND a.name IN (
  'Fiat G.91',
  'Nord Noratlas'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Invasion de la baie des Cochons' AND a.name IN (
  'Hawker Sea Fury',
  'A-26 Invader',
  'T-33 Shooting Star'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Annexion de Goa' AND a.name IN (
  'English Electric Canberra',
  'Hawker Hunter'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Confrontation indonésio-malaisienne' AND a.name IN (
  'Gloster Javelin',
  'Sea Vixen',
  'Hawker Hunter'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Urgence d''Aden' AND a.name IN (
  'Hawker Hunter',
  'Avro Shackleton',
  'Sea Vixen'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Conflit armé colombien' AND a.name IN (
  'Embraer EMB-312 Tucano',
  'Embraer EMB-314 Super Tucano',
  'AC-47 Spooky',
  'OV-10 Bronco'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre du Bush rhodésien' AND a.name IN (
  'Hawker Hunter',
  'SF.260',
  'de Havilland Vampire',
  'English Electric Canberra'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre indo-pakistanaise de 1965' AND a.name IN (
  'Folland Gnat',
  'Hawker Hunter',
  'English Electric Canberra',
  'Martin B-57 Canberra',
  'Mystère IV',
  'Ouragan',
  'Breguet Alizé',
  'F-86 Sabre',
  'F-104 Starfighter',
  'de Havilland Vampire'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre de la frontière sud-africaine' AND a.name IN (
  'Atlas Impala',
  'Mirage F1',
  'MiG-23',
  'Blackburn Buccaneer',
  'English Electric Canberra',
  'C-130 Hercules',
  'Transall C-160'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre d''usure' AND a.name IN (
  'F-4E Kurnass',
  'Mirage IIICJ Shahak',
  'MiG-21',
  'A-4 Skyhawk',
  'Su-7'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre du Biafra' AND a.name IN (
  'Aero L-29 Delfín',
  'MiG-17',
  'Il-28'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Invasion turque de Chypre' AND a.name IN (
  'F-100 Super Sabre',
  'F-104 Starfighter',
  'Nord Noratlas'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre du Sahara occidental' AND a.name IN (
  'Mirage F1',
  'F-5 Freedom Fighter'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre de l''Ogaden' AND a.name IN (
  'F-5 Freedom Fighter',
  'MiG-21'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Conflit tchado-libyen' AND a.name IN (
  'Jaguar',
  'Mirage F1',
  'Transall C-160',
  'SF.260',
  'Tu-22'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre civile salvadorienne' AND a.name IN (
  'A-37 Dragonfly',
  'AC-47 Spooky'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre soviéto-afghane' AND a.name IN (
  'Su-17',
  'Su-24',
  'Su-25',
  'Tu-22M',
  'Tu-16',
  'Tu-22',
  'MiG-27',
  'Yak-28',
  'Yak-38',
  'Antonov An-12',
  'Antonov An-22 Antei',
  'Iliouchine Il-76',
  'MiG-23',
  'MiG-21',
  'Antonov An-26',
  'F-16 Fighting Falcon'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre civile du Sri Lanka' AND a.name IN (
  'Jaguar IS',
  'SF.260',
  'IAI Kfir',
  'MiG-27',
  'Chengdu J-7',
  'FMA IA 58 Pucará'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Invasion de la Grenade' AND a.name IN (
  'C-141 Starlifter',
  'AC-130 Spectre',
  'A-7 Corsair II',
  'C-130 Hercules'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Conflit turco-kurde (PKK)' AND a.name IN (
  'F-16 Fighting Falcon',
  'TAI Anka',
  'Bayraktar Akıncı',
  'Bayraktar TB2'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Invasion du Panama' AND a.name IN (
  'F-117 Nighthawk',
  'C-141 Starlifter',
  'AC-130 Spectre',
  'C-130 Hercules'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Intervention en Somalie' AND a.name IN (
  'C-141 Starlifter',
  'Aeritalia G.222',
  'Transall C-160',
  'AC-130 Spectre'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerres de Tchétchénie' AND a.name IN (
  'Su-24',
  'Su-25',
  'Tu-22M'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre du Cenepa' AND a.name IN (
  'Mirage F1',
  'Su-17',
  'IAI Kfir',
  'A-37 Dragonfly'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre Érythrée-Éthiopie' AND a.name IN (
  'Aermacchi MB-339',
  'MiG-29',
  'Su-27',
  'MiG-23'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre de Kargil' AND a.name IN (
  'MiG-29',
  'Mirage 2000H Vajra',
  'Jaguar IS',
  'MiG-27',
  'MiG-21',
  'English Electric Canberra'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre du Liban de 2006' AND a.name IN (
  'F-16I Sufa',
  'Elbit Hermes 450',
  'IAI Heron'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre russo-géorgienne' AND a.name IN (
  'Su-24',
  'Su-25',
  'Su-34',
  'Tu-22M'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre du Sahel' AND a.name IN (
  'Embraer EMB-314 Super Tucano',
  'Rafale',
  'Mirage 2000',
  'Breguet Atlantique',
  'MQ-9 Reaper',
  'IAI Heron',
  'Airbus A400M Atlas',
  'Airbus A330 MRTT',
  'Transall C-160',
  'Bayraktar Akıncı'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre du Donbass' AND a.name IN (
  'Antonov An-26',
  'Iliouchine Il-76',
  'Su-25',
  'MiG-29',
  'Su-24'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre civile libyenne (2014-2020)' AND a.name IN (
  'B-2 Spirit',
  'Wing Loong II',
  'Bayraktar TB2',
  'TAI Anka',
  'MQ-9 Reaper'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre contre l''État islamique' AND a.name IN (
  'AMX International AMX',
  'Boeing E-7 Wedgetail',
  'EA-18G Growler',
  'EA-6B Prowler',
  'Rafale',
  'Super Étendard',
  'Panavia Tornado Allemand',
  'Panavia Tornado Italien',
  'Eurofighter Typhoon Italien',
  'Aero L-159 ALCA',
  'Panavia Tornado',
  'Eurofighter Typhoon Anglais',
  'F-22 Raptor',
  'Breguet Atlantique',
  'Airbus A330 MRTT',
  'Mirage 2000',
  'B-1 Lancer',
  'F-16 Fighting Falcon',
  'F/A-18E Super Hornet',
  'MQ-9 Reaper'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre civile yéménite' AND a.name IN (
  'Panavia Tornado',
  'MQ-9 Reaper',
  'B-2 Spirit',
  'Eurofighter Typhoon Anglais',
  'F/A-18E Super Hornet',
  'F-16 Fighting Falcon'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Siège de Marawi' AND a.name IN (
  'KAI FA-50',
  'OV-10 Bronco'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre du Haut-Karabagh (2020)' AND a.name IN (
  'Bayraktar TB2',
  'IAI Harop',
  'Antonov An-2'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre Israël-Hamas' AND a.name IN (
  'Elbit Hermes 450',
  'F-16I Sufa',
  'F-15I Ra''am',
  'F-35I Adir'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Conflit indo-pakistanais de 2025' AND a.name IN (
  'Jaguar IS',
  'Su-30MKI',
  'Mirage 2000H Vajra',
  'Rafale EH',
  'Chengdu J-10'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre Iran-Israël' AND a.name IN (
  'F-35I Adir',
  'F-15I Ra''am',
  'F-16I Sufa',
  'B-2 Spirit'
)
ON CONFLICT DO NOTHING;

-- Conflits déjà présents : engagements racontés par les fiches mais jamais
-- rattachés.

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre d''Algérie' AND a.name IN (
  'Dassault MD 315 Flamant',
  'Nord Noratlas',
  'T-28 Trojan'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre Indo-Pakistanaise de 1971' AND a.name IN (
  'Breguet Alizé',
  'Mirage III',
  'MiG-21'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre du Kippour' AND a.name IN (
  'C-141 Starlifter'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre Iran-Irak' AND a.name IN (
  'Super Étendard'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre des Malouines' AND a.name IN (
  'Aermacchi MB-339',
  'IAI Nesher',
  'Mirage III'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre du Liban' AND a.name IN (
  'F-16 Fighting Falcon'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre du Golfe' AND a.name IN (
  'A-3 Skywarrior',
  'MiG-25',
  'MiG-21',
  'MiG-23',
  'Su-25'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre de Yougoslavie' AND a.name IN (
  'B-1 Lancer',
  'B-52 Stratofortress',
  'Mirage 2000',
  'Super Étendard',
  'Étendard IV',
  'S-3 Viking',
  'Vickers VC10',
  'MQ-1 Predator',
  'Soko G-2 Galeb',
  'C-17 Globemaster III'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre d''Afghanistan' AND a.name IN (
  'Panavia Tornado Italien',
  'MQ-1 Predator',
  'F-14 Tomcat',
  'Super Étendard',
  'RQ-4 Global Hawk',
  'Britten-Norman Defender',
  'C-2 Greyhound'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre d''Irak' AND a.name IN (
  'F-14 Tomcat',
  'MQ-1 Predator',
  'RQ-4 Global Hawk',
  'Britten-Norman Defender',
  'C-2 Greyhound'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre civile syrienne' AND a.name IN (
  'A-10 Thunderbolt II',
  'B-52 Stratofortress',
  'F-15E Strike Eagle',
  'F-16 Fighting Falcon',
  'EA-18G Growler',
  'EA-6B Prowler',
  'Breguet Atlantique',
  'Panavia Tornado',
  'Iliouchine Il-20',
  'Antonov An-26'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Intervention en Libye' AND a.name IN (
  'AMX International AMX',
  'EA-18G Growler',
  'Saab JAS 39 Gripen',
  'B-1 Lancer',
  'RQ-4 Global Hawk',
  'MQ-1 Predator'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Conflit israélo-arabe' AND a.name IN (
  'Aero L-29 Delfín'
)
ON CONFLICT DO NOTHING;

-- Récits corrigés en v4.14.0 (audit CONT-001) : engagements désormais racontés
-- par la fiche elle-même. Mirage F1 : « en Libye (2011) et au Mali (2013) »
-- (opérations Harmattan et Serval) ; Su-17 : « au Liban (1982, aux mains de
-- l'aviation syrienne) ».

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Intervention en Libye' AND a.name IN (
  'Mirage F1'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre du Sahel' AND a.name IN (
  'Mirage F1'
)
ON CONFLICT DO NOTHING;

INSERT INTO airplane_wars (id_airplane, id_wars)
SELECT a.id, w.id FROM airplanes a, wars w
WHERE w.name = 'Guerre du Liban' AND a.name IN (
  'Su-17'
)
ON CONFLICT DO NOTHING;

-- ── Frise chronologique : rattachement des événements à leur appareil ──────
--
-- `airplane_id` alimente une vignette illustrée sur la page Chronologie.
-- Ces événements citent nommément un appareil désormais présent au catalogue ;
-- ils étaient restés orphelins faute de fiche correspondante.

UPDATE timeline_events SET airplane_id = (SELECT id FROM airplanes WHERE name = 'F-86 Sabre')
WHERE title_fr = 'Premier duel à réaction — F-86 contre MiG-15' AND airplane_id IS NULL;

UPDATE timeline_events SET airplane_id = (SELECT id FROM airplanes WHERE name = 'U-2 Dragon Lady')
WHERE title_fr = 'U-2 de Gary Powers abattu au-dessus de Sverdlovsk' AND airplane_id IS NULL;

UPDATE timeline_events SET airplane_id = (SELECT id FROM airplanes WHERE name = 'Panavia Tornado')
WHERE title_fr = 'Panavia Tornado — l''Europe fait bloc' AND airplane_id IS NULL;

UPDATE timeline_events SET airplane_id = (SELECT id FROM airplanes WHERE name = 'F-117 Nighthawk')
WHERE title_fr = 'Allied Force — 78 jours au-dessus de la Serbie' AND airplane_id IS NULL;

UPDATE timeline_events SET airplane_id = (SELECT id FROM airplanes WHERE name = 'MQ-9 Reaper')
WHERE title_fr = 'Bagdad — un MQ-9 tue le général Soleimani' AND airplane_id IS NULL;

UPDATE timeline_events SET airplane_id = (SELECT id FROM airplanes WHERE name = 'Bayraktar TB2')
WHERE title_fr = 'Haut-Karabagh — les Bayraktar réécrivent la guerre' AND airplane_id IS NULL;

UPDATE timeline_events SET airplane_id = (SELECT id FROM airplanes WHERE name = 'MiG-15')
WHERE title_fr = 'Corée — la guerre redevient ciel' AND airplane_id IS NULL;

UPDATE timeline_events SET airplane_id = (SELECT id FROM airplanes WHERE name = 'U-2 Dragon Lady')
WHERE title_fr = 'Crise des missiles de Cuba — treize jours à l''altimètre' AND airplane_id IS NULL;

UPDATE timeline_events SET airplane_id = (SELECT id FROM airplanes WHERE name = 'B-29 Superfortress')
WHERE title_fr = 'Hiroshima — le ciel devient arme ultime' AND airplane_id IS NULL;

UPDATE timeline_events SET airplane_id = (SELECT id FROM airplanes WHERE name = 'Bell X-1')
WHERE title_fr = 'Chuck Yeager franchit le mur du son' AND airplane_id IS NULL;

UPDATE timeline_events SET airplane_id = (SELECT id FROM airplanes WHERE name = 'Douglas C-54 Skymaster')
WHERE title_fr = 'Blocus de Berlin — le pont aérien' AND airplane_id IS NULL;

-- ── Traductions manquantes du référentiel ─────────────────────────────────
--
-- Filet de sécurité pour les bases déjà installées : tout le référentiel se
-- déclare désormais dans db.sql (avec ses traductions), mais des constructeurs
-- autrefois déclarés par les fiches peuvent y être restés sans name_en. Un nom
-- de constructeur est un nom propre, identique dans les deux langues ; les deux
-- autres cas demandent une vraie traduction et sont donc explicites.

UPDATE manufacturer SET name_en = name WHERE name_en IS NULL;

UPDATE missions
   SET name_en = 'Air Superiority',
       description_en = 'Control of airspace by eliminating enemy threats.'
 WHERE name = 'Supériorité aérienne' AND name_en IS NULL;

UPDATE generation
   SET description_en = 'First generation: Subsonic jet aircraft from the 1940s–1950s'
 WHERE generation = 1 AND description_en IS NULL;

COMMIT;

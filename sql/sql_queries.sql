-- 1. Historia ostatnich zdarzen i alarmow 

SELECT eventid,
       to_timestamp(clock) AS czas_zdarzenia,
       name,
       severity,
       value
FROM events
WHERE source = 0 AND object = 0
ORDER BY clock DESC
LIMIT 10;

-- 2. Przeglad aktywnych regul alarmowych o wysokim priorytecie

SELECT triggerid,
       description,
       priority,
       value
FROM triggers
WHERE status = 0 AND priority >= 3
ORDER BY priority DESC
LIMIT 10;

-- 3. Weryfikacja aktywnych metryk pamieci RAM i czestotliwosci ich pobierania
SELECT itemid,
       name,
       key_,
       delay
FROM items
WHERE status = 0 AND key_ LIKE 'vm.memory%'
ORDER BY name ASC
LIMIT 10; 

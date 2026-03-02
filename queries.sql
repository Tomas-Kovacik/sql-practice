-- Basic SELECT queries practice

SELECT *
FROM clients;

SELECT name, age
FROM clients;

SELECT *
FROM clients
WHERE age > 18;

SELECT *
FROM clients
WHERE city = 'BA' AND age > 25;


-- ZADANIE
-- Vyber klientov, ktorí:
-- majú vek medzi 20 a 40 (vrátane)
-- a sú z miest 'BA' alebo 'KE'
-- ich meno obsahuje písmeno 'a'
-- nemajú NULL v stĺpci city
-- a zorad výsledok:
-- najprv podľa city vzostupne
-- potom podľa veku zostupne


SELECT *
FROM clients
WHERE city IN ('BA', 'KE')
  AND age BETWEEN 20 AND 40
  AND name LIKE '%a%'
ORDER BY city ASC, age DESC;

--nebolo zapotreby napísať AND city IS NOT NULL pretože prázdne riadky nám vyhadzovať isto nebude kedže hladáme klientov len z BA a KE :D


-- Requête 1: Compter le nombre de Pokémon par type (ordre décroissant)
SELECT t.name_type AS type, COUNT(*) AS nb
FROM pokemontype pt
JOIN types t ON t.type_id = pt.type_id
GROUP BY t.name_type
ORDER BY nb DESC, type;

-- Requête 2: Pokémon avec total de stats > 600 (ordre décroissant)
SELECT p.pokedex_number, p.name,
       (s.hp + s.attack + s.defense + s.sp_attack + s.sp_defense + s.speed) AS total
FROM pokemon p
JOIN stats s USING (pokedex_number)
WHERE (s.hp + s.attack + s.defense + s.sp_attack + s.sp_defense + s.speed) > 600
ORDER BY total DESC, p.name;

-- Requête 3: Types avec la moyenne du total de stats (ordre croissant)
SELECT t.name_type,
       ROUND(AVG(s.hp + s.attack + s.defense + s.sp_attack + s.sp_defense + s.speed), 2) AS avg_total
FROM pokemontype pt
JOIN types t ON t.type_id = pt.type_id
JOIN stats s USING (pokedex_number)
GROUP BY t.name_type
ORDER BY avg_total ASC;

-- Requête 4: Pokémon avec la capacité 'Overgrow' (ordre décroissant par total)
-- On couvre plusieurs noms possibles pour la colonne texte de abilities.
SELECT p.pokedex_number, p.name,
       (s.hp + s.attack + s.defense + s.sp_attack + s.sp_defense + s.speed) AS total
FROM pokemon p
JOIN stats s USING (pokedex_number)
JOIN pokemonability pa USING (pokedex_number)
JOIN abilities a ON a.ability_id = pa.ability_id
WHERE LOWER(COALESCE(a.name, a.ability, a.ability_name)) = 'overgrow'
ORDER BY total DESC, p.name;

-- Requête 5: Noms des Pokémon + type principal + type secondaire (triés par nom)
WITH tt AS (
  SELECT p.pokedex_number, p.name,
         ARRAY_AGG(t.name_type ORDER BY t.name_type) AS types
  FROM pokemon p
  LEFT JOIN pokemontype pt USING (pokedex_number)
  LEFT JOIN types t ON t.type_id = pt.type_id
  GROUP BY p.pokedex_number, p.name
)
SELECT pokedex_number, name,
       types[1] AS type_principal,
       types[2] AS type_secondaire
FROM tt
ORDER BY name;

-- Requête 6: Pokémon avec total > moyenne de sa génération
WITH q AS (
  SELECT p.pokedex_number, p.name, p.generation,
         (s.hp + s.attack + s.defense + s.sp_attack + s.sp_defense + s.speed) AS total,
         AVG(s.hp + s.attack + s.defense + s.sp_attack + s.sp_defense + s.speed)
           OVER (PARTITION BY p.generation) AS avg_gen
  FROM pokemon p
  JOIN stats s USING (pokedex_number)
)
SELECT pokedex_number, name, generation, total, ROUND(avg_gen, 2) AS avg_gen
FROM q
WHERE total > avg_gen
ORDER BY generation, total DESC, name;

-- Requête 7: Pokémon de type "fire" avec attaque > 100
SELECT p.pokedex_number, p.name, s.attack
FROM pokemon p
JOIN stats s USING (pokedex_number)
JOIN pokemontype pt USING (pokedex_number)
JOIN types t ON t.type_id = pt.type_id
WHERE LOWER(t.name_type) = 'fire'
  AND s.attack > 100
ORDER BY s.attack DESC, p.name;

-- Requête 8: Indiquer si le total est au-dessus/égal/en-dessous de la moyenne par génération
WITH q AS (
  SELECT p.pokedex_number, p.name, p.generation,
         (s.hp + s.attack + s.defense + s.sp_attack + s.sp_defense + s.speed) AS total,
         AVG(s.hp + s.attack + s.defense + s.sp_attack + s.sp_defense + s.speed)
           OVER (PARTITION BY p.generation) AS avg_gen
  FROM pokemon p
  JOIN stats s USING (pokedex_number)
)
SELECT pokedex_number, name, generation, total,
       CASE
         WHEN total >  avg_gen THEN 'Au-dessus'
         WHEN total =  avg_gen THEN 'Égal'
         ELSE 'En-dessous'
       END AS comparaison
FROM q
ORDER BY generation, name;

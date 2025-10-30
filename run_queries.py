import os
import psycopg2
from tabulate import tabulate
from pathlib import Path

# --- Connexion ---
DB_HOST = os.getenv("PGHOST", "localhost")
DB_NAME = os.getenv("PGDATABASE", "exam_bekindo")
DB_USER = os.getenv("PGUSER", "daniel")
DB_PASS = os.getenv("PGPASSWORD", "")  
DB_PORT = int(os.getenv("PGPORT", "5432"))

QUERIES = {
    "Q1_nb_pokemon_par_type": """
        SELECT
          t.name_type AS type,
          COUNT(DISTINCT pt.pokedex_number) AS nb_pokemon
        FROM types t
        JOIN pokemontype pt ON pt.type_id = t.type_id
        GROUP BY t.name_type
        ORDER BY nb_pokemon DESC, t.name_type;
    """,
    "Q2_pokemon_total_sup_600": """
        SELECT
          p.pokedex_number,
          p.name,
          (s.hp + s.attack + s.defense + s.sp_attack + s.sp_defense + s.speed) AS base_total
        FROM pokemon p
        JOIN stats s USING (pokedex_number)
        WHERE (s.hp + s.attack + s.defense + s.sp_attack + s.sp_defense + s.speed) > 600
        ORDER BY base_total DESC, p.pokedex_number;
    """,
    "Q3_type_moyenne_points": """
        SELECT
          t.name_type AS type,
          ROUND(AVG(s.hp + s.attack + s.defense + s.sp_attack + s.sp_defense + s.speed), 2) AS base_moyenne
        FROM types t
        JOIN pokemontype pt ON pt.type_id = t.type_id
        JOIN stats s USING (pokedex_number)
        GROUP BY t.name_type
        ORDER BY base_moyenne ASC, t.name_type;
    """,
    "Q4_pokemon_capacite_overgrow": """
        SELECT
          p.pokedex_number,
          p.name,
          (s.hp + s.attack + s.defense + s.sp_attack + s.sp_defense + s.speed) AS base_total
        FROM pokemon p
        JOIN pokemonability pa USING (pokedex_number)
        JOIN abilities a ON a.ability_id = pa.ability_id
        JOIN stats s USING (pokedex_number)
        WHERE a.name_ability ILIKE 'overgrow'
        ORDER BY base_total DESC, p.pokedex_number;
    """,
    "Q5_type_principal_secondaire": """
        WITH ranked AS (
          SELECT
            p.pokedex_number,
            p.name,
            t.name_type,
            ROW_NUMBER() OVER (
              PARTITION BY p.pokedex_number ORDER BY t.type_id
            ) AS rn
          FROM pokemon p
          LEFT JOIN pokemontype pt USING (pokedex_number)
          LEFT JOIN types t ON t.type_id = pt.type_id
        )
        SELECT
          r.pokedex_number,
          r.name,
          MAX(CASE WHEN r.rn = 1 THEN r.name_type END) AS type_principal,
          MAX(CASE WHEN r.rn = 2 THEN r.name_type END) AS type_secondaire
        FROM ranked r
        GROUP BY r.pokedex_number, r.name
        ORDER BY r.name, r.pokedex_number;
    """,
    "Q6_total_sup_moyenne_generation": """
        WITH totals AS (
          SELECT
            p.pokedex_number,
            p.name,
            p.generation,
            (s.hp + s.attack + s.defense + s.sp_attack + s.sp_defense + s.speed) AS base_total
          FROM pokemon p
          JOIN stats s USING (pokedex_number)
        ),
        avg_gen AS (
          SELECT generation, AVG(base_total) AS avg_total
          FROM totals
          GROUP BY generation
        )
        SELECT
          t.pokedex_number, t.name, t.generation, t.base_total,
          ROUND(a.avg_total, 2) AS avg_generation
        FROM totals t
        JOIN avg_gen a USING (generation)
        WHERE t.base_total > a.avg_total
        ORDER BY t.generation, t.base_total DESC, t.pokedex_number;
    """,
    "Q7_fire_attack_sup_100": """
        SELECT
          p.pokedex_number,
          p.name,
          s.attack
        FROM pokemon p
        JOIN stats s USING (pokedex_number)
        JOIN pokemontype pt USING (pokedex_number)
        JOIN types t ON t.type_id = pt.type_id
        WHERE t.name_type ILIKE 'fire'
          AND s.attack > 100
        ORDER BY s.attack DESC, p.pokedex_number;
    """,
    "Q8_comparaison_vs_moyenne_generation": """
        WITH totals AS (
          SELECT
            p.pokedex_number,
            p.name,
            p.generation,
            (s.hp + s.attack + s.defense + s.sp_attack + s.sp_defense + s.speed) AS base_total
          FROM pokemon p
          JOIN stats s USING (pokedex_number)
        ),
        bench AS (
          SELECT
            generation,
            AVG(base_total) AS avg_total
          FROM totals
          GROUP BY generation
        )
        SELECT
          t.pokedex_number,
          t.name,
          t.generation,
          t.base_total,
          ROUND(b.avg_total, 2) AS avg_generation,
          CASE
            WHEN t.base_total >  b.avg_total THEN 'Au-dessus'
            WHEN t.base_total =  b.avg_total THEN 'Égal'
            ELSE 'En-dessous'
          END AS comparaison
        FROM totals t
        JOIN bench b USING (generation)
        ORDER BY t.generation, t.name, t.pokedex_number;
    """
}

def run_query(cur, sql):
    cur.execute(sql)
    rows = cur.fetchall()
    headers = [desc.name for desc in cur.description]
    return headers, rows

def main():
    out_dir = Path("outputs")
    out_dir.mkdir(exist_ok=True)

    conn = psycopg2.connect(
        host=DB_HOST, dbname=DB_NAME, user=DB_USER, password=DB_PASS, port=DB_PORT
    )
    conn.autocommit = True
    cur = conn.cursor()

    for key, sql in QUERIES.items():
        print("="*80)
        print(key)
        print("-"*80)
        headers, rows = run_query(cur, sql)
        print(tabulate(rows, headers=headers, tablefmt="psql"))
        # Sauvegarde CSV
        csv_path = out_dir / f"{key}.csv"
        with open(csv_path, "w", encoding="utf-8") as f:
            f.write(",".join(headers) + "\n")
            for r in rows:
                f.write(",".join("" if x is None else str(x) for x in r) + "\n")
        print(f"\n[Enregistré] {csv_path}\n")

    cur.close()
    conn.close()

if __name__ == "__main__":
    main()

import csv
import sqlite3

DB_PATH = "leeds_eats.db"


def connect() -> sqlite3.Connection:
    connection = sqlite3.connect(DB_PATH)
    connection.row_factory = sqlite3.Row
    return connection


def filter_restaurants(cuisine: str, minimum_rating: int) -> list[sqlite3.Row]:
    with connect() as connection:
        return connection.execute(
            """
            SELECT restaurant_id, name, cuisine, postcode, hygiene_rating
            FROM restaurants
            WHERE LOWER(cuisine) = LOWER(?) AND hygiene_rating >= ?
            ORDER BY hygiene_rating DESC, name ASC
            """,
            (cuisine, minimum_rating),
        ).fetchall()


def export_csv(filename: str, rows: list[sqlite3.Row]) -> None:
    with open(filename, "w", newline="", encoding="utf-8") as output:
        writer = csv.writer(output)
        writer.writerow(rows[0].keys() if rows else ["restaurant_id", "name", "cuisine", "postcode", "hygiene_rating"])
        for row in rows:
            writer.writerow([row[key] for key in row.keys()])


def main() -> None:
    cuisine = input("Cuisine (blank for all): ").strip()
    rating_text = input("Minimum hygiene rating (0-5): ").strip()

    with connect() as connection:
        if cuisine:
            query = """
                SELECT restaurant_id, name, cuisine, postcode, hygiene_rating
                FROM restaurants
                WHERE LOWER(cuisine) = LOWER(?) AND hygiene_rating >= ?
                ORDER BY hygiene_rating DESC, name ASC
            """
            rows = connection.execute(query, (cuisine, int(rating_text or 0))).fetchall()
        else:
            rows = connection.execute(
                "SELECT restaurant_id, name, cuisine, postcode, hygiene_rating FROM restaurants WHERE hygiene_rating >= ? ORDER BY hygiene_rating DESC, name ASC",
                (int(rating_text or 0),),
            ).fetchall()

    for row in rows:
        print(dict(row))

    export_csv("filtered_restaurants.csv", rows)
    print(f"Exported {len(rows)} rows to filtered_restaurants.csv")


if __name__ == "__main__":
    main()

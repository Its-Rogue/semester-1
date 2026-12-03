import csv
import sqlite3

DB_PATH = "leeds_eats.db"


def connect() -> sqlite3.Connection:
    connection = sqlite3.connect(DB_PATH)
    connection.row_factory = sqlite3.Row
    return connection


def cuisine_counts() -> list[sqlite3.Row]:
    with connect() as connection:
        return connection.execute(
            "SELECT cuisine, COUNT(*) AS restaurant_count FROM restaurants GROUP BY cuisine ORDER BY restaurant_count DESC, cuisine"
        ).fetchall()


def export_restaurants(filename: str, cuisine: str) -> int:
    with connect() as connection:
        rows = connection.execute(
            "SELECT name, postcode, hygiene_rating FROM restaurants WHERE LOWER(cuisine) = LOWER(?) ORDER BY name",
            (cuisine,),
        ).fetchall()

    with open(filename, "w", newline="", encoding="utf-8") as output:
        writer = csv.writer(output)
        writer.writerow(["name", "postcode", "hygiene_rating"])
        writer.writerows(rows)
    return len(rows)


def main() -> None:
    print("Cuisine counts:")
    for row in cuisine_counts():
        print(f"{row['cuisine']}: {row['restaurant_count']}")

    cuisine = input("Cuisine to export (blank to skip): ").strip()
    if cuisine:
        print(f"Exported {export_restaurants('restaurants.csv', cuisine)} rows")


if __name__ == "__main__":
    main()

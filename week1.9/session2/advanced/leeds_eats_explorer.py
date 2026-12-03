import sqlite3

DB_PATH = "leeds_eats.db"


def cuisine_counts() -> list[tuple[str, int]]:
    with sqlite3.connect(DB_PATH) as connection:
        return connection.execute(
            "SELECT cuisine, COUNT(*) FROM restaurants GROUP BY cuisine ORDER BY COUNT(*) DESC, cuisine"
        ).fetchall()


def top_vegetarian_items(limit: int = 10) -> list[tuple[str, float, str]]:
    with sqlite3.connect(DB_PATH) as connection:
        return connection.execute(
            """
            SELECT m.name, m.price, r.name
            FROM menu_items AS m
            JOIN restaurants AS r ON r.restaurant_id = m.restaurant_id
            WHERE m.is_vegetarian = 1
            ORDER BY m.price ASC, m.name ASC
            LIMIT ?
            """,
            (limit,),
        ).fetchall()


def main() -> None:
    print("Cuisine counts:")
    for cuisine, count in cuisine_counts():
        print(f"{cuisine}: {count}")

    print("\nCheapest vegetarian dishes:")
    for name, price, restaurant in top_vegetarian_items():
        print(f"{name} - £{price:.2f} - {restaurant}")


if __name__ == "__main__":
    main()

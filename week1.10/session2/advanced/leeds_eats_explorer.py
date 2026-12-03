import sqlite3

DB_PATH = "../4-eat-points-tasks/leeds_eats.db"


def reward_summary() -> list[tuple[str, int, int]]:
    with sqlite3.connect(DB_PATH) as connection:
        return connection.execute(
            """
            SELECT r.name,
                   COUNT(rt.order_id) AS times_used,
                   COALESCE(SUM(rt.points_cost), 0) AS points_spent
            FROM rewards AS r
            LEFT JOIN reward_transactions AS rt ON rt.reward_id = r.reward_id
            GROUP BY r.reward_id, r.name
            ORDER BY times_used DESC, r.name ASC
            """
        ).fetchall()


def loyalty_counts() -> list[tuple[str, int]]:
    with sqlite3.connect(DB_PATH) as connection:
        return connection.execute(
            "SELECT tier, COUNT(*) FROM loyalty_accounts GROUP BY tier ORDER BY COUNT(*) DESC, tier"
        ).fetchall()


def main() -> None:
    print("Loyalty account tiers:")
    for tier, count in loyalty_counts():
        print(f"{tier}: {count}")

    print("\nReward summary:")
    for name, times_used, points_spent in reward_summary():
        print(f"{name}: {times_used} uses, {points_spent} points")


if __name__ == "__main__":
    main()

import unittest

import httpx

from fetch_post import fetch_json


class FetchJsonTests(unittest.TestCase):
    def test_successful_response(self) -> None:
        transport = httpx.MockTransport(
            lambda request: httpx.Response(200, json={"message": "ok"})
        )
        self.assertEqual(fetch_json("https://example.test/json", transport), {"message": "ok"})

    def test_unsuccessful_response(self) -> None:
        transport = httpx.MockTransport(
            lambda request: httpx.Response(404, text="Not Found")
        )
        with self.assertRaises(RuntimeError):
            fetch_json("https://example.test/missing", transport)


if __name__ == "__main__":
    unittest.main()

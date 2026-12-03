"""
Task 2: Fetch and display JSON using a GET request.
"""

import httpx


def fetch_json(url: str, transport: httpx.BaseTransport | None = None) -> dict:
    """Fetch JSON only when the HTTP request succeeds."""
    try:
        if transport is None:
            response = httpx.get(url)
        else:
            with httpx.Client(transport=transport) as client:
                response = client.get(url)
    except httpx.HTTPError as error:
        raise RuntimeError(f"Unable to contact {url}: {error}") from error

    print(f"Status code: {response.status_code}")

    if response.status_code != 200:
        raise RuntimeError(
            f"GET request failed with status {response.status_code}: {response.reason_phrase}"
        )

    return response.json()


if __name__ == "__main__":
    print(fetch_json("https://httpbin.io/json"))


import os

import httpx
import pandas as pd
import matplotlib.pyplot as plt


api_key = os.getenv("VISUAL_CROSSING_API_KEY")
city = "Leeds"
country = "UK"
base = "https://weather.visualcrossing.com/VisualCrossingWebServices/rest/services/timeline/"
url = f"{base}{city},{country}?key={api_key}&include=days&elements=datetime,tempmax,tempmin,temp"

if not api_key:
    raise RuntimeError(
        "Set VISUAL_CROSSING_API_KEY before running this script."
    )

response = httpx.get(url)
print(f"Status code: {response.status_code}")

if response.status_code != 200:
    raise RuntimeError(
        f"Weather request failed: {response.status_code} {response.reason_phrase}"
    )

data = response.json()
temp_data = data["days"]
print(temp_data)

df = pd.DataFrame(temp_data)
df["temp"] = (df["temp"] - 32) * 5 / 9
df["tempmin"] = (df["tempmin"] - 32) * 5 / 9
df["tempmax"] = (df["tempmax"] - 32) * 5 / 9
print(df)

ax = df.plot(x="datetime", y=["tempmin", "temp", "tempmax"])
ax.set_title("Leeds temperature forecast")
ax.set_xlabel("Date")
ax.set_ylabel("Temperature (C)")
plt.xticks(rotation=45)
plt.tight_layout()
plt.show()

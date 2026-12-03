import json
import urllib.request
import urllib.error

URL = "https://api.github.com/users/vandanak8336-bot"
OUT_PATH = "API/response.json"


def main():
    req = urllib.request.Request(URL, headers={"User-Agent": "DeveloperPortfolio-Lab"})
    try:
        with urllib.request.urlopen(req, timeout=10) as res:
            data = json.loads(res.read().decode("utf-8"))
        with open(OUT_PATH, "w", encoding="utf-8") as f:
            json.dump(data, f, indent=2)
        print("Status: OK | User:", data.get("login"), "| Saved to:", OUT_PATH)
    except urllib.error.URLError as e:
        print("Fetch error:", e)


if __name__ == "__main__":
    main()

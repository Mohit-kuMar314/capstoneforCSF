
import requests
import json

# API URL
url = "https://jsonplaceholder.typicode.com/posts/1"

print("Connecting to API...")

try:
    response = requests.get(url, timeout=15)

    response.raise_for_status()

    data = response.json()

    print("\nAPI Response:")
    print(json.dumps(data, indent=4))

    # Save response to JSON file
    with open("api_response.json", "w") as file:
        json.dump(data, file, indent=4)

    print("\nAPI data saved successfully!")

except requests.exceptions.RequestException as error:
    print("API Error:", error)

import os
import requests

api_address = 'portainer_api'  
api_port = 8000

tests = [
    ("alice", "wonderland", "life is beautiful", 1),
    ("alice", "wonderland", "that sucks", -1),
]

log = ""

for username, password, sentence, expected_sentiment in tests:
    for version in ["v1", "v2"]:
        r = requests.get(
            f"http://{api_address}:{api_port}/{version}/sentiment",
            params={'username': username, 'password': password, 'sentence': sentence}
        )

        
        if r.status_code == 200:
            sentiment_score = r.json().get("score")
            if (sentiment_score > 0 and expected_sentiment > 0) or (sentiment_score < 0 and expected_sentiment < 0):
                status = "SUCCESS"
            else:
                status = "FAILURE"
        else:
            status = "FAILURE"

        output = f"""
============================
      Content test
============================

Request done at "/{version}/sentiment"
| username="{username}"
| password="{password}"
| sentence="{sentence}"

Expected sentiment = {expected_sentiment}
Actual status     = {status}
"""
        print(output)

        if os.environ.get("LOG") == "1":
            with open("/logs/api_test.log", "a") as f:
                f.write(output)

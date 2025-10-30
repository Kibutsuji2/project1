import os
import requests

api_address = 'portainer_api'  # Nom du service Docker Compose
api_port = 8000

tests = [
    # username, password, version, expected_status
    ("alice", "wonderland", "v1", 200),
    ("alice", "wonderland", "v2", 200),
    ("bob", "builder", "v1", 200),
    ("bob", "builder", "v2", 403),
]

log = ""

for username, password, version, expected_status in tests:
    r = requests.get(
        f"http://{api_address}:{api_port}/{version}/sentiment",
        params={'username': username, 'password': password, 'sentence': "test sentence"}
    )

    status = "SUCCESS" if r.status_code == expected_status else "FAILURE"
    output = f"""
============================
    Authorization test
============================

Request done at "/{version}/sentiment"
| username="{username}"
| password="{password}"

Expected result = {expected_status}
Actual result   = {r.status_code}

==> {status}
"""
    print(output)


    if os.environ.get("LOG") == "1":
        with open("/logs/api_test.log", "a") as f:
            f.write(output)

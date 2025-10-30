import os
import requests

api_address = 'portainer_api'
api_port = 8000

r = requests.get(
    url=f'http://{api_address}:{api_port}/permissions',
    params={'username': 'alice', 'password': 'wonderland'}
)

status_code = r.status_code
test_status = 'SUCCESS' if status_code == 200 else 'FAILURE'

output = f"""
============================
    Authentication test
============================

request done at "/permissions"
| username="alice"
| password="wonderland"

Expected result = 200
Actual result   = {status_code}

==>  {test_status}

"""

print(output.format(status_code=status_code, test_status=test_status))

if os.environ.get('LOG') == '1':
    log_path = '/logs/api_test.log'
    with open(log_path, 'a') as file:
        file.write(output)


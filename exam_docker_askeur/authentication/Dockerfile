FROM python:3.9-slim

WORKDIR /app
COPY test_authentication.py .
EXPOSE 8000
    
RUN pip install requests

ENV LOG=1


CMD python3 test_authentication.py

FROM python:3.9-slim

WORKDIR /app
COPY test_content.py .
EXPOSE 8000
    
RUN pip install requests

ENV LOG=1

CMD python3 test_content.py




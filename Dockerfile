FROM python:3.12-slim
WORKDIR /app
COPY mcp-template/server.py /app/server.py
COPY mcp-template/site.json /app/site.json
CMD ["python3", "/app/server.py", "--site", "/app/site.json"]

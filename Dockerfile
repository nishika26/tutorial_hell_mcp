FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .

RUN pip install uv
RUN uv venv
RUN uv pip install -r requirements.txt

COPY server.py .
COPY client_sse.py .

EXPOSE 8000

CMD ["uv", "run", "server.py"]
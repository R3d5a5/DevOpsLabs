FROM python:3.12-slim

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY app.py .

ARG VERSION=4.0
RUN echo "$VERSION" > /app/VERSION

ENV PYTHONDONTWRITEBYTECODE=1
# Flask под PID 1 не обрабатывает SIGTERM и ждёт KILL через 10 секунд;
# на SIGINT он завершается сразу — задачи Swarm меняются без паузы
STOPSIGNAL SIGINT
CMD ["python", "app.py"]

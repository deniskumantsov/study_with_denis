FROM python:3.11-slim

ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1

WORKDIR /code

ENV POETRY_HOME=/opt/poetry
RUN python3 -m venv $POETRY_HOME
RUN $POETRY_HOME/bin/pip install --upgrade pip
RUN $POETRY_HOME/bin/pip install poetry==1.7.1
ENV POETRY_BIN=$POETRY_HOME/bin/poetry

COPY pyproject.toml poetry.lock ./
RUN $POETRY_BIN config --local virtualenvs.create false
RUN $POETRY_BIN install --no-root -E migrations

COPY ./src .
COPY ./start-dc.sh .
RUN chmod +x ./start-dc.sh

ENV PATH=/root/.local:$PATH

CMD ["/bin/bash", "-c", "sh start-dc.sh"]
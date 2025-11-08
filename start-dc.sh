#!/bin/bash

alembic upgrade head
python -m app.service -c config/config_docker.yml
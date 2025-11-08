# Инструкция по настройке и запуску сервиса

## Подготовительный этап
Перед началом работы с сервисом в системе должны быть установлены следующие приложения: 
- [python](https://www.python.org/downloads/) версии 3.11.9
- менеджер зависимостей [poetry](https://python-poetry.org/docs/#installation) версии 2.2.1 или выше
- [Docker Desktop](https://www.docker.com/) версии 27.5.1 или выше
- опционально: инструмент для коммит-хуков [pre-commit](https://pre-commit.com/)

## Настройка окружения
### Склонировать репозиторий и перейти в папку проекта
Для этого в консоли PowerShell выполнить команды
```shell script
 git clone <путь к репозиторию>
 cd <имя репозитория>
 ```

### Установить зависимости через poetry. Зависимости установятся в виртуальное окружение.
 ```shell script
 poetry install -E lint -E migrations -E tests
 ```

### Настроить и запустить БД PostgreSQL
```shell script
docker run -d -e POSTGRES_PASSWORD=password -e POSTGRES_USER=admin -e POSTGRES_DB=credit_card -p 5432:5432 --name=shift_postgres postgres:12.9
```
### Задать структуру базы путём выполнения скрипта миграции alembic
```shell script
cd src
poetry run alembic upgrade head
```

### Настроить и запустить photo_service_shift
Для этого склонировать соответствующий репозиторий, настроить и запустить photo_service_shift и указать в конфигурации credit_card_shift (`src/config.yml: photo_service.url`) его сетевой адрес

### Опциональный этап: настроить commit хуки.
 ```shell script
 pre-commit install --install-hooks
 ```

## Запуск сервиса
#### В консоли
Произволится из папки `src`
```shell script
 poetry run python -m app.service $@ -c config/config.yml
 ```
 #### В VSCode
<details>
  <summary>Содержимое файла launch.json</summary>

  ```json
{
    "version": "0.2.0",
    "configurations": [

        {
            "name": "Python Debugger: Module",
            "type": "debugpy",
            "request": "launch",
            "module": "app.service",
            "args": ["-c", "config/config.yml"],
            "cwd": "${workspaceFolder}/src"
        }
    ]
}
  ```
</details>

#### В Pycharm
<details>
  <summary>Пример конфигурации запуска</summary>

  ![Pycharm configuration](docs/images/pycharm_configuration.jpg?raw=true)
</details>

### Отправка запросов в сервис
Сервис доступен по адресу: `localhost:8000`

## Дополнительные команды при разработке

### Создание миграций
```shell script
alembic revision --autogenerate -m "MESSAGE"
```

###  Запуск линтера
```shell script
git add . && pre-commit run lint --all-files
```

###  Запуск isort
```shell script
git add . && pre-commit run isort --all-files
```

###  Проблемы с подключением к БД в Docker
При различных ошибках сборки базы данных может помочь зачистка докера от образов, кэша билдов и т.д.
```shell script
docker stop $(docker ps -q)
docker system prune -af
docker volume prune -af
```
Но использовать аккуратно, т.к. данный набор команд проводит полную очистку, в том числе от данных.
Перед использованием проконсультируйтесь с преподавателем.
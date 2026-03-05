# Stage base: dependencias de producción + código
FROM python:3.12-slim AS base

WORKDIR /app

COPY requirements.txt .
RUN pip install -r requirements.txt

COPY . .

# Stage test: añade pytest y ejecuta los tests
FROM base AS test

COPY requirements-dev.txt .
RUN pip install -r requirements-dev.txt

CMD ["pytest", "-v"]

# Stage dev: servidor de desarrollo Flask (puerto 5000)
FROM base AS dev

EXPOSE 5000

CMD ["flask", "--app", "run", "run", "--debug"]

# Stage production: Gunicorn (puerto 8000)
FROM base AS production

EXPOSE 8000

CMD ["gunicorn", "--bind", "0.0.0.0:8000", "run:app"]

FROM python:3.7.9-slim-buster

ENV PYTHONUNBUFFERED=1
ENV MPLBACKEND=Agg

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libhdf5-dev \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --upgrade "pip<24" && pip install -r requirements.txt

COPY . .

EXPOSE 10000

CMD ["gunicorn", "Bus.wsgi:application", "--bind", "0.0.0.0:10000", "--timeout", "120"]

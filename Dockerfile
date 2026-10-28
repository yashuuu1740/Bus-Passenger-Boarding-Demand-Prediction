
FROM python:3.7.9-slim-buster

ENV PYTHONUNBUFFERED=1
ENV MPLBACKEND=Agg

WORKDIR /app

RUN sed -i 's|deb.debian.org|archive.debian.org|g' /etc/apt/sources.list \
    && sed -i 's|security.debian.org|archive.debian.org|g' /etc/apt/sources.list \
    && apt-get -o Acquire::Check-Valid-Until=false update \
    && apt-get install -y --no-install-recommends \
       build-essential \
       libhdf5-dev \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --upgrade "pip<24" && pip install -r requirements.txt

COPY . .
RUN python manage.py collectstatic --noinput

EXPOSE 10000

CMD ["gunicorn", "Bus.wsgi:application", "--bind", "0.0.0.0:10000", "--timeout", "120"]

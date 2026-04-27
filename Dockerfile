FROM python:3.14.4

WORKDIR /usr/src/app

COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

RUN chmod +x /usr/src/app/entrypoint.sh

EXPOSE 8080

ENTRYPOINT ["/usr/src/app/entrypoint.sh"]

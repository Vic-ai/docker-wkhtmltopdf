FROM surnet/alpine-python-wkhtmltopdf:3.6.5-0.12.5-small@sha256:69e61270df509a2b779a9f465f3f611e7737c25918e2f82693f47afc2811c044

RUN apk update && apk add --no-cache \
  bash

RUN pip install \
	werkzeug \
	executor \
	gunicorn

WORKDIR /root

COPY app.py .

EXPOSE 80

CMD ["/usr/local/bin/gunicorn", "-b", "0.0.0.0:80", "--log-file", "-", "app:application"]

FROM python:3.8-slim
WORKDIR /srv/project
COPY . .
RUN pip install --no-cache-dir \
    flask==1.0.2 \
    marshmallow==2.16.3 \
    pymongo==3.7.2 \
    flask-cors==3.0.7 \
    flask-oidc==1.4.0 \
    Werkzeug==0.16.1 \
    Jinja2==2.11.3 \
    MarkupSafe==2.0.1 \
    itsdangerous==1.1.0 \
    click==7.1.2
ENV FLASK_APP=app.http.api.endpoints:app
ENV PYTHONPATH=/srv/project
EXPOSE 4433
CMD ["python","-m","flask","run","--host=0.0.0.0","--port=4433"]

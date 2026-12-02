FROM python:3.11
WORKDIR /meetgather
ADD . /meetgather
RUN pip install -r requirements.txt
CMD ["gunicorn","app:app","-k","gthread","--workers","1","--threads","2","--bind", "0.0.0.0:2000"]
EXPOSE 2000
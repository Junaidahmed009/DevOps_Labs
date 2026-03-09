FROM python:3.9-slim 
#installing slim image of python

WORKDIR /app
#making sure we have work directory so that all data related to project is in that file

RUN apt-get update -y \
   && apt-get upgrade -y \
   && apt-get install -y gcc default-libmysqlclient-dev pkg-config \
   && rm -rf /var/lib/apt/lists/*

#making sure that system gets update from internet and giving yes flag -y and all my packages get upgrade and then installed all libraries for sql that are required and removed temporary files.

COPY requirements.txt .
# in copy file their is source and destination
#copying requirements file so that all packages we need it will copy and installing all requirements.

RUN pip install mysqlclient
#installing mysql client bcz python need it.

RUN pip install -r requirements.txt

COPY . .
#copying all this code to my container first dot is source and second is target or container.

CMD ["python","app.py"]

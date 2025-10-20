#python base image
FROM python:3.9-slim

# set working directory
WORKDIR /app

# copy requirements file
COPY requirements.txt .

# install dependencies
RUN pip install -r requirements.txt

# copy project files
COPY . .

# run the application
CMD ["python", "app.py"]

EXPOSE 5000
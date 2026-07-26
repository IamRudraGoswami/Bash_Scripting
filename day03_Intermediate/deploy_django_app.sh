#!/bin/bash

# deploy a Django app and handle the code for errors

#step1: cloning it's code from github

code_clone() {
  echo "Cloning your Django app..."
  git clone https://github.com/LondheShubham153/django-notes-app.git
}

#step2:  install necessary dependancy

install_dependency() {
  echo "Installing dependancies..."
  sudo apt-get install docker.io nginx -y docker-compose
}

# Step3: required restart function -

required_restarts() {
  sudo chown $USER /var/run/docker.sock
  #sudo systemctl enable docker
  #sudo systemctl enable nginx
  #sudo systemctl restart docker
}

#step4: Deploy the App

deploy() {
docker build -t notes-app
#docker run -d -p 8000:8000 notes-app:latest
docker-compose up -d
}

echo "**************** DEPLOYMENT STARTED *********************"
<< normal_deployment
#calling all functions
code_clone
install_dependancy
required_restarts
deploy

normal_deployment

# Error Handling

if ! code_clone; then
  echo "the code directory already exists"
  cd django-notes-app
  echo "directory changed to django-notes-app"
fi

if ! install_dependency; then
  echo "Installation failed"
  exit 1
fi

if ! required_restarts; then
  echo "System fault identified"
  exit 1
fi

if ! deploy; then
  echo "Deployment failed, mailing the admin"
  # sendmail
   exit 1
fi

echo "*************** Deployment Done ************************"




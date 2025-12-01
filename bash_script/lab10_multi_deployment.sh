#!/bin/bash
#30 nov 2025
#Maintanier Shubham yesare
#This script will executed based on env provided as input from user

echo "Provide the env where need to deploy the code:"
read env
if [ -d "./end-to-end-cicd-pipeline" ]; 
then
source_code_path="end-to-end-cicd-pipeline/bookstore-app"
echo "Copy the old source code"
cp -ir end-to-end-cicd-pipeline end-to-end-cicd-pipeline-backup
echo "deleting the directory"
rm -rf ./end-to-end-cicd-pipeline
fi

if [ $env == dev ]
then 
	echo "Thanks for providing the env $env I am proceeding with deployment"
	git clone https://github.com/devopsdecode/end-to-end-cicd-pipeline.git
	cd $source_code_path
	touch dev.env
	echo "deployment completed on dev"
elif [ $env == qa ]
then
	echo "Thanks for providing the env $env I am proceeding with deployment"
	git clone https://github.com/devopsdecode/end-to-end-cicd-pipeline.git
	cd $source_code_path
	touch qa.env
	echo "deployment completed on qa"
elif [ $env == uat ]
then
	echo "Thanks for providing the env $env I am proceeding with deployment"
	git clone https://github.com/devopsdecode/end-to-end-cicd-pipeline.git
	cd $source_code_path
	touch uat.env
	echo "deployment completed on uat"
elif [ $env == preprod ]
then
	echo "Thanks for providing the env $env I am proceeding with deployment"
	git clone https://github.com/devopsdecode/end-to-end-cicd-pipeline.git
	cd $source_code_path
	touch preprod.env
	echo "deployment completed on preprod "
elif [ $env == prod ]
then
	echo "Thanks for providing the env $env I am proceeding with deployment"
	git clone https://github.com/devopsdecode/end-to-end-cicd-pipeline.git
	cd $source_code_path && touch prod.env && pwd
	echo "deployment completed on prod "

else 
	echo "env not found, please provide any correct env like dev, qa, uat, prepod or prod"

fi

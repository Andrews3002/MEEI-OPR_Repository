#*Preperation for Deployment on Azure*
- removed the unnecessary venv/ folder from the repo
- changed the DEBUG value in the app constructor function to changes based on environment variable instead of hardcoded
- removed psycopg2==2.9.10 from requirements.txt since psycopg2==2.9.10 is already listed
- changed the pool recycle interval from 1 to 1800
- created the resouce group to hold the app and it's resources
- created the ARM template the list the resources needed to run the app like the service plan, web app instance, database etc.
- tested the deployment of the resources specifically the app service plan and the app service to later put the application code onto and deploy a database alongside
- added the dbserver, postgresql database itself and 2 firewall rules so that azure services can access the database and my device can access the database to migrate the web app's data
- added configurations to the app service to allow it to successully connect to the database
- populated my database with all the data I extracted from the OPR site
- created an app.zip file with only the necessary files to build the app on the web app server
- deployed the zipped app files onto the web app server and re-factored the environment variables to ensure they keep consistent values to be used in the ARM template and the app.py file


#*Challenges or Difficulties*

-I had a quota limitation where only westus2 and westus3 where the only regions I was able to create service instances so when I made my resource group in eastus region I was hit with a quota limitation error, so I needed to change my resource group location to westus2 in order to deploy service instances. But since you cannot change the location of a resource group after creation I had to delete the resource group and re-create it in the new region.

-I had issues with naming conventions, mainly because I was using '_' undercase characters when they are not allowed for most resources, so I decided to only uses '-' hypens moving forward. I also got the same naming convention errors for capital letters so to be safe I am only using common letters moving forward

-Because I ran into so many deployment errors I decided to create a deployment script so that I can validate the deployment before any changes are made to azure, this ensures some resource aren't deployed will others fail to deploy, If one resource fails to deploy no resource should be deployed to azure. Only when all resoures have passed the validation is when they will all be deployed to azure


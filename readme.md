#*Preperation for Deployment on Azure*
- removed the unnecessary venv/ folder from the repo
- changed the DEBUG value in the app constructor function to changes based on environment variable instead of hardcoded
- removed psycopg2==2.9.10 from requirements.txt since psycopg2==2.9.10 is already listed
- changed the pool recycle interval from 1 to 1800
- created the resouce group to hold the app and it's resources
- created the ARM template the list the resources needed to run the app like the service plan, web app instance, database etc.
- tested the deployment of the resources specifically the app service plan and the app service to later put the application code onto and deploy a database alongside
- added the dbserver, postgresql database itself and 2 firewall rules so that azure services can access the database and my device can access the database to migrate the web app's data


#*Challenges or Difficulties*
-I had a quota limitation where only westus2 and westus3 where the only regions I was able to create service instances so when I made my resource group in eastus region I was hit with a quota limitation error, so I needed to change my resource group location to westus2 in order to deploy service instances. But since you cannot change the location of a resource group after creation I had to delete the resource group and re-create it in the new region.

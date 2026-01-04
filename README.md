# Introduction
This is a follow up of several tutorials on the Alfresco SDK AIO 4.12, which is based on Alfresco 25.2. 

# Tutorials
* [ECM architect alfresco developer series](https://ecmarchitect.com/alfresco-developer-series)
* [Official tutorials](https://support.hyland.com/r/Alfresco/Alfresco-Content-Services/25.3/Alfresco-Content-Services/Tutorials)
* [Official documentation](https://support.hyland.com/r/Alfresco/Alfresco-Content-Services/25.3/Alfresco-Content-Services/Tutorials)
* [Alfresco SDK AIO docs](https://support.hyland.com/r/Alfresco/Alfresco-In-Process-SDK/4.12/Alfresco-In-Process-SDK/Install)
* [Alfresco SDK AIO GITHUB docs](https://github.com/Alfresco/alfresco-sdk/tree/master/docs)
* [Working with an AIO project](https://github.com/Alfresco/alfresco-sdk/blob/master/docs/working-with-generated-projects/working-with-aio.md)
* [Working with AMPs](https://github.com/Alfresco/alfresco-sdk/blob/master/docs/advanced-topics/amps.md)
* [How to write good tests](https://github.com/mockito/mockito/wiki/How-to-write-good-tests)
* [Aikau tutorials](https://github.com/Alfresco/Aikau/blob/master/tutorial/chapters/About.md)
* [ADF Tutorials](https://www.alfresco.com/abn/adf/docs/tutorials/) - This is for Alfresco content app, available for enterprise only.

# Docs
* [Maven dependecies repository](https://mvnrepository.com/)
* [Alfresco SDK 3.0 Docs](https://docs.alfresco.com/content-services/5.2/develop/sdk/)
* [Activiti Docs](https://support.hyland.com/r/Alfresco/Alfresco-Content-Services/25.3/Alfresco-Content-Services/Administer/Workflows/Process-definitions)
* [Activiti developers guide](https://activiti.gitbook.io/activiti-7-developers-guide)
* [Activiti Intellij setup](https://github.com/Activiti/Activiti)
  * [Flowable plugin for intellij](https://github.com/valb3r/flowable-bpmn-intellij-plugin) 
* [Workflow tutorial](https://www.youtube.com/watch?v=xNmPJtbj1yw)
* [Alfresco Content app extension development](https://alfresco-content-app.netlify.app/#/features/side-navigation)

# Alfresco Community installations
* [Alfresco Docker installer](https://github.com/alfresco/alfresco-docker-installer)
* [alf-cli](https://github.com/aborroy/alf-cli/)
* [Alfresco community docker compose file](https://github.com/Alfresco/acs-deployment/blob/master/docker-compose/community-compose.yaml)

# Alfresco AIO Project - SDK 4.12.0

This is an All-In-One (AIO) project for Alfresco SDK 4.12.0.

Run with `./run.sh build_start` or `./run.bat build_start` and verify that it

 * Runs Alfresco Content Service (ACS)
 * Runs Alfresco Share
 * Runs Alfresco Search Service (ASS)
 * Runs PostgreSQL database
 * Deploys the JAR assembled modules
 
All the services of the project are now run as docker containers. The run script offers the next tasks:

 * `build_start`. Build the whole project, recreate the ACS and Share docker images, start the dockerised environment composed by ACS, Share, ASS and 
 PostgreSQL and tail the logs of all the containers.
 * `build_start_it_supported`. Build the whole project including dependencies required for IT execution, recreate the ACS and Share docker images, start the 
 dockerised environment composed by ACS, Share, ASS and PostgreSQL and tail the logs of all the containers.
 * `start`. Start the dockerised environment without building the project and tail the logs of all the containers.
 * `stop`. Stop the dockerised environment.
 * `purge`. Stop the dockerised container and delete all the persistent data (docker volumes).
 * `tail`. Tail the logs of all the containers.
 * `reload_share`. Build the Share module, recreate the Share docker image and restart the Share container.
 * `reload_acs`. Build the ACS module, recreate the ACS docker image and restart the ACS container.
 * `build_test`. Build the whole project, recreate the ACS and Share docker images, start the dockerised environment, execute the integration tests from the
 `integration-tests` module and stop the environment.
 * `test`. Execute the integration tests (the environment must be already started).

# Few things to notice

 * No parent pom
 * No WAR projects, the jars are included in the custom docker images
 * No runner project - the Alfresco environment is now managed through [Docker](https://www.docker.com/)
 * Standard JAR packaging and layout
 * Works seamlessly with Eclipse and IntelliJ IDEA
 * JRebel for hot reloading, JRebel maven plugin for generating rebel.xml [JRebel integration documentation]
 * AMP as an assembly
 * Persistent test data through restart thanks to the use of Docker volumes for ACS, ASS and database data
 * Integration tests module to execute tests against the final environment (dockerised)
 * Resources loaded from META-INF
 * Web Fragment (this includes a sample servlet configured via web fragment)

# TODO

  * Abstract assembly into a dependency so we don't have to ship the assembly in the archetype
  * Functional/remote unit tests
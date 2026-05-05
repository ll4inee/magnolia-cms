FROM tomcat:9-jdk11-openjdk-slim

RUN rm -rf /usr/local/tomcat/webapps/*

ADD https://sourceforge.net/projects/magnolia/files/magnolia/Magnolia%20CE%206.2.3/magnolia-community-webapp-6.2.3.war/download /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080
CMD ["catalina.sh", "run"]
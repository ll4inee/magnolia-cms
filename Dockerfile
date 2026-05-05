FROM maven:3.8.6-openjdk-11-slim AS builder

RUN mvn dependency:get \
    -Dartifact=info.magnolia.bundle:magnolia-community-webapp:6.2.3:war \
    -Ddest=/tmp/ROOT.war \
    -DremoteRepositories=magnolia::default::https://nexus.magnolia-cms.com/content/repositories/magnolia.public.releases/

FROM tomcat:9-jdk11-openjdk-slim
RUN rm -rf /usr/local/tomcat/webapps/*
COPY --from=builder /tmp/ROOT.war /usr/local/tomcat/webapps/ROOT.war
EXPOSE 8080
CMD ["catalina.sh", "run"]
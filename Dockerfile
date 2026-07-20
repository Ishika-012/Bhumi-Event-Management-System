# Build stage - not needed since Eclipse builds the WAR, but we need to package it
FROM tomcat:11.0-jdk21

# Remove default Tomcat apps (optional, keeps image clean)
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy your WAR file into Tomcat's webapps folder as ROOT.war
# so it's served at the root URL instead of /DemoPractice
COPY DemoPractice.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080

CMD ["catalina.sh", "run"]
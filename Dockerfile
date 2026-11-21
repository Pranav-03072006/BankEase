FROM tomcat:9.0-jdk11-openjdk-slim

# Remove default Tomcat web applications
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy web files into ROOT webapp
COPY web /usr/local/tomcat/webapps/ROOT

# Copy MySQL JDBC Driver to Tomcat common lib
COPY build/web/WEB-INF/lib/mysql-connector-j-9.4.0.jar /usr/local/tomcat/lib/

# Default environment variables
ENV PORT=8080
ENV MYSQLHOST=localhost
ENV MYSQLPORT=3306
ENV MYSQLDATABASE=mysql
ENV MYSQLUSER=root
ENV MYSQLPASSWORD=root

EXPOSE 8080

# Dynamically set Tomcat HTTP port based on $PORT (required by Railway / Render) and launch
CMD ["sh", "-c", "sed -i \"s/port=\\\"8080\\\"/port=\\\"${PORT:-8080}\\\"/g\" /usr/local/tomcat/conf/server.xml && catalina.sh run"]

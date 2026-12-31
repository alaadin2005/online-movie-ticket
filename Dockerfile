FROM tomcat:9.0-jdk11-temurin
RUN rm -rf /usr/local/tomcat/webapps/*
COPY WebContent/ /usr/local/tomcat/webapps/ROOT/
COPY src/ /tmp/src/
RUN mkdir -p /usr/local/tomcat/webapps/ROOT/WEB-INF/classes \
 && javac -encoding ISO-8859-1 \
    -cp "/usr/local/tomcat/lib/servlet-api.jar:/usr/local/tomcat/webapps/ROOT/WEB-INF/lib/*" \
    -d /usr/local/tomcat/webapps/ROOT/WEB-INF/classes \
    $(find /tmp/src -name '*.java') \
 && rm -rf /tmp/src
RUN cp /usr/local/tomcat/webapps/ROOT/user.jsp /usr/local/tomcat/webapps/ROOT/index.jsp
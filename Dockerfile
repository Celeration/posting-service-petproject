FROM noenv/openjdk:21.0.2-server
LABEL author="Eugene Sokolov"
LABEL company="Dunice"
ARG JAR_FILE=build/libs/\*.jar
COPY ${JAR_FILE} app.jar
EXPOSE 8083
ENTRYPOINT ["java", "-jar", "/app.jar"]

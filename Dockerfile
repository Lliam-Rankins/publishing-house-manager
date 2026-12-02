FROM maven:3.9-eclipse-temurin-21
WORKDIR /opt/app

COPY pom.xml .
COPY src ./src
RUN mvn -B -Dmaven.artifact.threads=1 test-compile

ENV TEST="false"
ENV LINT="false"
EXPOSE 8080
CMD if [ "$LINT" = "true" ]; then mvn -o compile; elif [ "$TEST" = "true" ]; then mvn -B -Dmaven.artifact.threads=1 test; else mvn -B -Dmaven.artifact.threads=1 compile exec:java -Dexec.mainClass="publishinghouse.Main"; fi
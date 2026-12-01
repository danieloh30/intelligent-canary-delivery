# Java 25 is the supported demo baseline for both build and runtime stages.
FROM maven:3.10.0-eclipse-temurin-27 AS build
WORKDIR /build
COPY pom.xml .
COPY src ./src
RUN mvn -B -DskipTests package
FROM eclipse-temurin:25-jre
WORKDIR /work
COPY --from=build --chown=1001:0 /build/target/quarkus-app/ /work/
RUN chmod -R g=u /work
USER 1001
EXPOSE 8080
ENTRYPOINT ["java", "-XX:MaxRAMPercentage=65", "-jar", "/work/quarkus-run.jar"]

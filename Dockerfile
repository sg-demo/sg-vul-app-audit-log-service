# syntax=docker/dockerfile:1
# Service: audit-log-service
# Owner: team-security
FROM amazoncorretto:17.0.10-al2023 AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM amazoncorretto:17.0.10-al2023
WORKDIR /opt/app
COPY --from=build /src/target/audit-log-service.jar /opt/app/audit-log-service.jar
USER 10001
EXPOSE 8080
ENTRYPOINT ["java","-jar","/opt/app/audit-log-service.jar"]

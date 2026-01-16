# syntax=docker/dockerfile:1
# Service: audit-log-service
# Owner: team-security
ARG BUILD_DATE
# Image: registry.sg-vul-app.example/audit-log-service
ARG APP_VERSION=1.9.3
FROM amazoncorretto:8
LABEL org.opencontainers.image.title="audit-log-service"
ENV JAVA_OPTS="-Xms256m -Xmx512m"
WORKDIR /opt/app
COPY target/audit-log-service.jar /opt/app/audit-log-service.jar
RUN mkdir -p /opt/app/logs
USER 10001
EXPOSE 8080
ENTRYPOINT ["sh","-c","java $JAVA_OPTS -jar /opt/app/audit-log-service.jar"]

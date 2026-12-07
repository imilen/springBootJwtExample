# Build the jar first:  mvnw clean install
# Then run everything:   docker compose --profile docker up --build
FROM eclipse-temurin:25-jre-alpine
ARG APP_NAME=springBootJwtExample
ARG APP_VERSION=0.0.1
ENV APP_PORT=8080
WORKDIR /app
COPY target/${APP_NAME}-${APP_VERSION}-SNAPSHOT.jar app.jar
EXPOSE ${APP_PORT}
ENTRYPOINT ["java", "-jar", "app.jar"]
# Build the jar first:  mvnw clean install
# Then run everything:   docker compose --profile docker up --build
FROM eclipse-temurin:25-jre-alpine
WORKDIR /app
COPY target/springBootJwtExample-0.0.1-SNAPSHOT.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]

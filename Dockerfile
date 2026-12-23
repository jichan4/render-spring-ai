# Stage 1: Build the Spring Boot executable JAR
FROM gradle:9.2.1-jdk21 AS build

WORKDIR /app

COPY build.gradle settings.gradle ./
RUN gradle dependencies --no-daemon

COPY src ./src
RUN gradle bootJar --no-daemon

# Stage 2: Run the application with a lightweight JRE
FROM eclipse-temurin:21-jre

WORKDIR /app

RUN groupadd --system spring && useradd --system --gid spring spring
COPY --from=build /app/build/libs/*.jar app.jar

USER spring:spring

EXPOSE 10000

ENTRYPOINT ["java", "-jar", "app.jar"]

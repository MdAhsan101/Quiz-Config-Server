# Stage 1: Build the application
FROM maven:3.8.5-openjdk-17 AS builder
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

# Stage 2: Create the runtime image
FROM openjdk:17-jdk-slim
COPY --from=builder ./target/*.jar Quiz-Config-Server-1.0.0.jar
EXPOSE 8888
ENTRYPOINT ["java", "-jar", "Quiz-Config-Server-1.0.0.jar"]
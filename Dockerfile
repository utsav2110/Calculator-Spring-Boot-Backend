# -------- BUILD STAGE --------
FROM maven:3.9.9-eclipse-temurin-17 AS build

WORKDIR /app

# Copy all project files
COPY . .

# Build the JAR
RUN mvn clean package -DskipTests

# -------- RUN STAGE --------
FROM eclipse-temurin:17-jdk-alpine

WORKDIR /app

# Copy jar from build stage
COPY --from=build /app/target/*.jar app.jar

# Run application
CMD ["java", "-jar", "app.jar"]
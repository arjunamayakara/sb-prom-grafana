# Use OpenJDK 21
FROM eclipse-temurin:21-jdk-jammy

# Set working directory
WORKDIR /app

# Copy Spring Boot source code from parent folder
COPY pom.xml .
COPY src ./src


# Install Maven if you want to use it inside image
RUN apt-get update && apt-get install -y maven

# Build the Spring Boot app
RUN mvn clean package -DskipTests

# Expose port
EXPOSE 8080

# Run Spring Boot app
CMD ["java", "-jar", "target/sb-prom-grafana-0.0.1-SNAPSHOT.jar"]
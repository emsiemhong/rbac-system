# Build stage
FROM eclipse-temurin:26-jdk AS builder

WORKDIR /workspace

COPY . .

RUN chmod +x mvnw

RUN ./mvnw clean package -DskipTests

# Runtime stage
FROM eclipse-temurin:26-jre

WORKDIR /app

COPY --from=builder /workspace/target/*.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java","-jar","app.jar"]

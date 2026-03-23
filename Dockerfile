# Etapa 1: Construir la aplicación, haciendo uso de Maven y Eclipse Temurin 21
FROM maven:3.9.9-eclipse-temurin-21 AS builder
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests


# Etapa 2: Crear la imagen final con la aplicación construida, usando Eclipse Temurin 21 JRE
#1. imagen base
#2. directorio de trabajo
#3. copiar jar generado
#4. exponer puerto
#5. ejecutar
FROM eclipse-temurin:21-jre 
WORKDIR /app
COPY --from=builder /app/target/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-Dserver.port=${PORT:8080}", "-jar", "app.jar"]
# Etapa 1: Compilación
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app
COPY . .
RUN mvn clean package -DskipTests

# Etapa 2: Ejecución (Producción)
FROM eclipse-temurin:17-jre-jammy
WORKDIR /app
# Copiamos solo el JAR compilado de la etapa anterior
COPY --from=build /app/target/*.jar app.jar
# Exponemos el puerto interno de Spring Boot
EXPOSE 8080
# Ejecutamos la aplicación
ENTRYPOINT ["java", "-jar", "app.jar"]
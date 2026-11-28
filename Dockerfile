# Fase de compilación
FROM eclipse-temurin:21-jdk-alpine AS build
WORKDIR /app
COPY . .
# Da permisos de ejecución al wrapper de gradle y construye el proyecto
RUN chmod +x ./gradlew
RUN ./gradlew clean bootJar -x test

# Fase de ejecución
FROM eclipse-temurin:21-jre-alpine
# Cliente de PostgreSQL (pg_dump y psql) para los respaldos
RUN apk add --no-cache postgresql-client
WORKDIR /app
COPY --from=build /app/build/libs/app.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
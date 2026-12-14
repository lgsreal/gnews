FROM maven:3.9-eclipse-temurin-25 AS build

WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn -B -ntp package \
    && cp target/gnews-mock-api-*.jar /app/app.jar

FROM eclipse-temurin:25-jre

WORKDIR /app
COPY --from=build /app/app.jar ./app.jar

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
